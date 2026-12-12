--[[
    TramlinePainter.lua
    Marks the tramline layout on the ground right away, so you don't have to
    wait for the next sowing: every part the worker drives on (main
    tramlines, headland tramlines, the curves between them and any loops or
    crossings) is applied as a chain of short parallelograms written to the
    density maps: crop cleared and ground set to cultivated, only on field
    ground.

    Modes:
      PAINT_NONE    - overlay only, ground untouched
      PAINT_TRACKS  - two wheel tracks the field's wheel track width apart
                      (set in the menu, to match the sprayer's wheels), each
                      0.5 m wide: the ground and crop maps are a grid (0.5 m
                      on a 2 km map with 4096 maps), so there a track is the
                      chain of cells its centre line passes through - 0.5 m
                      across where it runs along the grid, ~0.35 m where it
                      runs diagonally. On a finer grid (0.125 m with 16384
                      maps, e.g. Row Crop System maps) a track is as many
                      cells across as it takes to stay 0.5 m wide
      PAINT_FULL    - one lane down the centre, the wheel track + 1 m wide
    A layout with a soil strip at the ends (no headland tramline): in either
    mode the crop on the strip is cleared too, so the worker turns on bare
    soil (the turns themselves are not marked).
]]

TramlinePainter = {}

TramlinePainter.PAINT_NONE   = 1
TramlinePainter.PAINT_TRACKS = 2
TramlinePainter.PAINT_FULL   = 3

TramlinePainter.TRACK_WIDTH   = 2.0   -- metres centre-to-centre between the two wheel tracks (default)
TramlinePainter.TRACK_MIN     = 1.5   -- metres, the range the menu offers (5 cm steps)
TramlinePainter.TRACK_MAX     = 4.0
TramlinePainter.STRIP_WIDTH   = 0.5   -- metres, width of each wheel track (one density-map pixel on a 0.5 m grid, more on a finer one)
TramlinePainter.LANE_EXTRA    = 1.0   -- metres a full lane is wider than the wheel track (half a tyre each side)

-- a wheel track width within the range, to the nearest 5 cm (default if nil)
function TramlinePainter.clampTrack(w)
    w = tonumber(w) or TramlinePainter.TRACK_WIDTH
    w = math.max(TramlinePainter.TRACK_MIN, math.min(TramlinePainter.TRACK_MAX, w))
    return math.floor(w * 20 + 0.5) / 20
end

-- width of a full lane for a wheel track width
function TramlinePainter.laneWidth(trackWidth)
    return TramlinePainter.clampTrack(trackWidth) + TramlinePainter.LANE_EXTRA
end
TramlinePainter.CHUNK_LEN     = 10    -- metres per density-map call on straights
TramlinePainter.CHUNK_OVERLAP = 0.6   -- metres each chunk runs past the next, so there are no gaps
TramlinePainter.CURVE_TOL     = 0.1   -- metres a straight piece may deviate from a curve

-- size of one ground cell in metres (terrain size / density map size)
function TramlinePainter.cellSize()
    if TramlinePainter.cell == nil then
        local size = 0.5
        local ok, res = pcall(function()
            local mapId = TramlineFieldUtil.getGroundMapId()
            local ts = g_currentMission.terrainSize
            if mapId ~= nil and ts ~= nil and ts > 0 and getDensityMapSize ~= nil then
                local n = getDensityMapSize(mapId)
                if n ~= nil and n > 0 then return ts / n end
            end
            return nil
        end)
        if ok and res ~= nil and res > 0.05 and res < 4 then size = res end
        TramlinePainter.cell = size
        TramlineLog.info("[TramlinePilot] ground cell size %.3f m", size)
    end
    return TramlinePainter.cell
end

-- Where the cell grid starts (0 or half a cell): a square half a cell across
-- in the middle of a cell must cover exactly one map pixel. Checked once.
function TramlinePainter.gridOffset(x, z, c)
    if TramlinePainter.offset == nil then
        local found = nil
        for _, o in ipairs({ 0, c * 0.5 }) do
            local i, j = math.floor((x - o) / c), math.floor((z - o) / c)
            local x0, z0 = i * c + o + c * 0.25, j * c + o + c * 0.25
            local n = TramlineFieldUtil.countPixels(x0, z0, x0 + c * 0.5, z0, x0, z0 + c * 0.5)
            if n == nil then break end
            TramlineLog.info("[TramlinePilot] ground grid check: offset %.2f -> %s pixel(s)", o, tostring(n))
            if n == 1 and found == nil then found = o end
        end
        TramlinePainter.offset = found or 0
    end
    return TramlinePainter.offset
end

local OFF, MUL = 1048576, 2097152           -- cell keys: (row + OFF) * MUL + (col + OFF)
local floor = math.floor

-- Every cell the straight (x1,z1)-(x2,z2) passes through. Where a line that
-- runs at an angle to the grid steps across a row (or column), the two cells
-- on either side of the step share an edge, so a track one cell wide stays
-- one unbroken strip at any angle. (Taking just one cell per column joined
-- those steps only at a corner: the crop grew through and an angled track
-- showed as a row of short slanted dashes.)
local function rasterize(cells, x1, z1, x2, z2, c)
    local i, j = floor(x1 / c), floor(z1 / c)
    local dx, dz = x2 - x1, z2 - z1
    local si = (dx > 0) and 1 or -1
    local sj = (dz > 0) and 1 or -1
    local huge = math.huge
    local tdx = (dx ~= 0) and math.abs(c / dx) or huge
    local tdz = (dz ~= 0) and math.abs(c / dz) or huge
    local tx = (dx ~= 0) and ((((si > 0) and (i + 1) or i) * c - x1) / dx) or huge
    local tz = (dz ~= 0) and ((((sj > 0) and (j + 1) or j) * c - z1) / dz) or huge
    cells[(j + OFF) * MUL + (i + OFF)] = true
    while true do
        if (tx < tz and tx or tz) > 1 then break end
        if tx < tz then
            i = i + si; tx = tx + tdx
        elseif tz < tx then
            j = j + sj; tz = tz + tdz
        else
            -- exactly through a grid corner: take a side cell too, edge to edge
            cells[(j + OFF) * MUL + (i + si + OFF)] = true
            i = i + si; j = j + sj
            tx = tx + tdx; tz = tz + tdz
        end
        cells[(j + OFF) * MUL + (i + OFF)] = true
    end
end

-- the cells of a polyline shifted sideways by 'lat' (each piece shifted along
-- its own normal, the pieces joined up at the bends)
local function rasterizeOffset(cells, pts, closed, lat, c)
    local n = #pts
    local last = closed and n or n - 1
    local px, pz = nil, nil
    local fx, fz = nil, nil
    for k = 1, last do
        local a, b = pts[k], pts[(k % n) + 1]
        local dx, dz = b[1] - a[1], b[2] - a[2]
        local l = math.sqrt(dx * dx + dz * dz)
        if l > 0.01 then
            local nx, nz = -dz / l * lat, dx / l * lat
            local ax, az, bx, bz = a[1] + nx, a[2] + nz, b[1] + nx, b[2] + nz
            if px ~= nil then rasterize(cells, px, pz, ax, az, c) end
            if fx == nil then fx, fz = ax, az end
            rasterize(cells, ax, az, bx, bz, c)
            px, pz = bx, bz
        end
    end
    if closed and px ~= nil then rasterize(cells, px, pz, fx, fz, c) end
end

-- Write the cells: runs along rows, then runs along columns, then single
-- cells, each as a parallelogram inside its cells (half a cell across), so
-- exactly those cells change. Returns the number of runs, ok
function TramlinePainter.paintCells(cells, c, o)
    o = o or 0
    local keys = {}
    for k in pairs(cells) do keys[#keys + 1] = k end
    table.sort(keys)
    local q = 0.25 * c
    local runs = 0
    local singles = {}
    local i = 1
    while i <= #keys do
        local k0 = keys[i]
        local j = i
        while j < #keys and keys[j + 1] == keys[j] + 1 do j = j + 1 end
        local row, col = floor(k0 / MUL) - OFF, (k0 % MUL) - OFF
        if j > i then
            local x0, z0 = col * c + q + o, row * c + q + o
            local len = (j - i) * c + 2 * q
            if not TramlineFieldUtil.cultivateArea(x0, z0, x0 + len, z0, x0, z0 + 2 * q) then return runs, false end
            runs = runs + 1
        else
            singles[#singles + 1] = (col + OFF) * MUL + (row + OFF)
        end
        i = j + 1
    end
    table.sort(singles)
    i = 1
    while i <= #singles do
        local k0 = singles[i]
        local j = i
        while j < #singles and singles[j + 1] == singles[j] + 1 do j = j + 1 end
        local col, row = floor(k0 / MUL) - OFF, (k0 % MUL) - OFF
        local x0, z0 = col * c + q + o, row * c + q + o
        local len = (j - i) * c + 2 * q
        if not TramlineFieldUtil.cultivateArea(x0, z0, x0 + 2 * q, z0, x0, z0 + len) then return runs, false end
        runs = runs + 1
        i = j + 1
    end
    return runs, true
end

-- Apply a strip of 'width' along the segment (x1,z1)-(x2,z2), shifted
-- sideways by 'lateral' metres. Returns false if the ground write failed.
local function paintStrip(x1, z1, x2, z2, width, lateral)
    local dx, dz = x2 - x1, z2 - z1
    local len = math.sqrt(dx * dx + dz * dz)
    if len < 0.02 then return true end
    dx, dz = dx / len, dz / len
    local nx, nz = -dz, dx
    x1, z1 = x1 + nx * lateral, z1 + nz * lateral

    local half = width * 0.5
    local chunks = math.max(1, math.ceil(len / TramlinePainter.CHUNK_LEN))
    local step = len / chunks
    -- short pieces of a curve: overlap a little less so they don't stick out
    local overlap = math.min(TramlinePainter.CHUNK_OVERLAP, step * 0.5 + 0.1)
    for i = 0, chunks - 1 do
        local sx, sz = x1 + dx * step * i, z1 + dz * step * i
        local cx, cz = sx - nx * half, sz - nz * half          -- start corner
        local wx, wz = sx + nx * half, sz + nz * half          -- across the strip
        local runLen = step + overlap
        local hx, hz = cx + dx * runLen, cz + dz * runLen      -- along the strip
        if not TramlineFieldUtil.cultivateArea(cx, cz, wx, wz, hx, hz) then
            return false
        end
    end
    return true
end

-- a polyline (open or closed) as straight pieces that follow it within CURVE_TOL
local function paintPolyline(pts, closed, width, offsets)
    if pts == nil or #pts < 2 then return 0, true end
    local simple = TramlineGeom.simplify(pts, TramlinePainter.CURVE_TOL, closed)
    local n = #simple
    local last = closed and n or n - 1
    local count = 0
    for i = 1, last do
        local a, b = simple[i], simple[(i % n) + 1]
        for _, lat in ipairs(offsets) do
            if not paintStrip(a[1], a[2], b[1], b[2], width, lat) then return count, false end
        end
        count = count + 1
    end
    return count, true
end

-- The ground cells of the soil strip in front of every tramline end (inside
-- the field, less than the strip width from the end), added to 'cells'
-- (cell size c, grid offset o). Returns how many.
function TramlinePainter.stripCells(geo, cells, c, o)
    local ctx = geo.strip
    if ctx == nil then return 0 end
    local G = TramlineGeom
    local poly, W, s = ctx.poly, ctx.W, geo.spacing or 24
    local dx, dz = geo.dirX, geo.dirZ
    local nx, nz = -dz, dx
    local n0 = 0
    for k in pairs(cells) do n0 = n0 + 1 end
    local step = c * 0.7
    -- the outermost tramlines' swaths reach on to the side of the field
    local hasK = {}
    for _, l in ipairs(geo.lines or {}) do if l.k ~= nil then hasK[l.k] = true end end
    for _, l in ipairs(geo.lines or {}) do
        local aLo = (l.k ~= nil and not hasK[l.k - 1]) and -s * 1.5 or -s * 0.5
        local aHi = (l.k ~= nil and not hasK[l.k + 1]) and s * 1.5 or s * 0.5
        for _, side in ipairs({ "A", "B" }) do
            local ex, ez, ux, uz = l[3], l[4], dx, dz
            if side == "A" then ex, ez, ux, uz = l[1], l[2], -dx, -dz end
            -- lines across the swath of this tramline, from a little inside
            -- the crop out to where the field ends (inside it all the way)
            for a = aLo, aHi + 1e-6, step do
                local ox, oz = ex + nx * a, ez + nz * a
                for _, iv in ipairs(G.clipLine(poly, ox, oz, ux, uz)) do
                    local t0, t1 = math.max(iv[1], -W), iv[2]
                    if iv[1] <= 0.5 and t1 > t0 then
                        for t = t0, t1, step do
                            local x, z = ox + ux * t, oz + uz * t
                            if TramlineGenerator.distEnd(ctx, x, z) < W then
                                local i, j = floor((x - o) / c), floor((z - o) / c)
                                cells[(j + OFF) * MUL + (i + OFF)] = true
                            end
                        end
                    end
                end
            end
        end
    end
    local n1 = 0
    for k in pairs(cells) do n1 = n1 + 1 end
    return n1 - n0
end

-- geo: output of TramlineGenerator.generate; mode: one of PAINT_*;
-- trackWidth: metres between the wheel centres (nil = TRACK_WIDTH).
-- Returns the number of pieces painted.
function TramlinePainter.paint(geo, mode, trackWidth)
    if geo == nil or mode == nil or mode == TramlinePainter.PAINT_NONE then return 0 end
    trackWidth = TramlinePainter.clampTrack(trackWidth)

    if mode == TramlinePainter.PAINT_TRACKS then
        -- two wheel tracks, one ground cell wide each
        local c = TramlinePainter.cellSize()
        local h = trackWidth * 0.5
        local o = nil
        local cells = {}
        -- A track is STRIP_WIDTH across. On the standard 0.5 m grid that is
        -- one cell (one centre line). On a finer grid (e.g. 0.125 m on a map
        -- prepared for the Row Crop System) one cell is too thin to see, so
        -- the track is several centre lines side by side, less than a cell
        -- apart, whose cells together make a solid strip STRIP_WIDTH wide.
        local subs = { 0 }
        local span = TramlinePainter.STRIP_WIDTH - c
        if span > 0.01 then
            local m = math.ceil(span / (c * 0.9)) + 1
            subs = {}
            for q = 0, m - 1 do subs[#subs + 1] = -span * 0.5 + span * q / (m - 1) end
        end
        local function track(pts, closed)
            if pts == nil or #pts < 2 then return end
            if o == nil then o = TramlinePainter.gridOffset(pts[1][1], pts[1][2], c) end
            local simple = TramlineGeom.simplify(pts, TramlinePainter.CURVE_TOL, closed)
            local shifted = {}
            for k, p in ipairs(simple) do shifted[k] = { p[1] - o, p[2] - o } end
            for _, d in ipairs(subs) do
                rasterizeOffset(cells, shifted, closed, -h + d, c)
                rasterizeOffset(cells, shifted, closed, h + d, c)
            end
        end
        for _, l in ipairs(geo.lines or {}) do track({ { l[1], l[2] }, { l[3], l[4] } }, false) end
        for _, loops in pairs(geo.rings or {}) do
            for _, lp in ipairs(loops) do track(lp, true) end
        end
        for _, cv in ipairs(geo.curves or {}) do track(cv, false) end
        if geo.strip ~= nil then
            if o == nil then o = TramlinePainter.gridOffset(geo.lines[1][1], geo.lines[1][2], c) end
            -- a tramline running into a tapering side ends at the field edge:
            -- nothing outside the field
            local ctx, removed = geo.strip, 0
            for k in pairs(cells) do
                local row, col = floor(k / MUL) - OFF, (k % MUL) - OFF
                local x, z = (col + 0.5) * c + o, (row + 0.5) * c + o
                if TramlineGeom.nearestEdgeDist(ctx.edgeIdx, x, z, 2) < 1.5 and not TramlineGeom.pointInPolygon(ctx.poly, x, z) then
                    cells[k] = nil
                    removed = removed + 1
                end
            end
            local ns = TramlinePainter.stripCells(geo, cells, c, o)
            TramlineLog.info("[TramlinePilot] soil strip: %d ground cells cleared (%d track cells outside the field left out)", ns, removed)
        end
        local n = 0
        for _ in pairs(cells) do n = n + 1 end
        local runs, ok = TramlinePainter.paintCells(cells, c, o or 0)
        if not ok then
            TramlineLog.error("[TramlinePilot] could not write the ground for the tramlines")
        end
        TramlineLog.info("[TramlinePilot] marked the wheel tracks %.2f m apart: %d ground cells (%.3f m, %d line(s) per track) in %d pieces", trackWidth, n, c, #subs, runs)
        return runs
    end

    local offsets, width = { 0 }, TramlinePainter.laneWidth(trackWidth)

    local pieces, ok = 0, true
    local function add(n, good)
        pieces = pieces + n
        if not good then ok = false end
    end
    for _, l in ipairs(geo.lines or {}) do
        if ok then add(paintPolyline({ { l[1], l[2] }, { l[3], l[4] } }, false, width, offsets)) end
    end
    for _, loops in pairs(geo.rings or {}) do
        for _, lp in ipairs(loops) do
            if ok then add(paintPolyline(lp, true, width, offsets)) end
        end
    end
    for _, c in ipairs(geo.curves or {}) do
        if ok then add(paintPolyline(c, false, width, offsets)) end
    end
    if ok and geo.strip ~= nil and geo.lines ~= nil and #geo.lines > 0 then
        local c = TramlinePainter.cellSize()
        local o = TramlinePainter.gridOffset(geo.lines[1][1], geo.lines[1][2], c)
        local cells = {}
        local ns = TramlinePainter.stripCells(geo, cells, c, o)
        local runs, good = TramlinePainter.paintCells(cells, c, o)
        add(runs, good)
        TramlineLog.info("[TramlinePilot] soil strip: %d ground cells cleared", ns)
    end
    if not ok then
        TramlineLog.error("[TramlinePilot] could not write the ground for the tramlines")
    end
    TramlineLog.info("[TramlinePilot] marked %d tramline pieces on the ground (mode %d)", pieces, mode)
    return pieces
end
