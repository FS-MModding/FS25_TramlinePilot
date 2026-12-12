# Tramline Pilot: how to use it

## Getting started

- You need Farming Simulator 25 in single player and a sprayer or fertiliser spreader. AutoDrive is only needed for refills.
- **Install:** download `FS25_TramlinePilot.zip` from [Releases](https://github.com/FS-MModding/FS25_TramlinePilot/releases). Put it, still zipped, in `Documents/My Games/FarmingSimulator2025/mods`, then tick Tramline Pilot in the mod list when you load your savegame.

1. Stand on the field and press Right Ctrl+M.
2. Set Tramline spacing to your boom or spreading width.
3. Pick a Direction and the Headland: the number of headland passes, or a soil strip (see below).
4. Press Enter to generate the tramlines.
5. Fill your sprayer or spreader and drive onto the amber headland tramline.
6. When the green Start here flag shows, press Alt+T.
7. Press Alt+T or Alt+Q to stop.

## Setting up a field

- **Direction:** longest edge, vehicle heading, A-B points (Alt+1, Alt+2), an angle, or as stored.
- **Tramline spacing:** your boom or spreading width (6-60 m).
- **Headland:** 0-4 passes (tramlines round the field edge), or a soil strip 6-30 m wide at the ends with no headland tramline (see "Crops grown to the end of the field").
- **Headland direction:** as the vehicle faces, or clockwise / anticlockwise. Clockwise or anticlockwise sends the worker round the headland that way. Where it turns off the headland into the tramlines, and back onto the headland when they are done, there is one curve each (going that way round) instead of two. The tramlines are still done up and down, turning one way at one end and the other way at the other end. With Back into corners, each corner gets one corner tramline (from the side the worker comes round to) instead of two.
- **Worker turns:** along the headland tramline, or loops where they fit.
- **Turn radius:** your machine's turning circle (4-15 m).
- **Headland corners:** round, or back into corners (self-propelled sprayers, mounted sprayers and spinners).
- **Spray headland:** first, last or skip.
- **Work speed / Turn speed:** for spraying or spreading, and for turns. Each field keeps its own, and a change counts straight away, without generating again. A new field starts with the speeds you set last.
- **Refill with AutoDrive:** on or off.
- **Create tramlines in crop:** no, wheel tracks or a full lane.
- **Wheel track width:** the distance between your sprayer's wheel centres (1.50-4.00 m). The width of the machine you are sitting in is marked "your vehicle".
- **Show lines:** off, this field or all fields.
- **Precision Farming tramlines:** on, off on tramline fields, or off everywhere.
- **Buttons:** Enter generates, Space opens Saved wheelings, Clear field deletes the layout, Esc goes back.

**Joined fields:** if you have joined two or more of your fields by ploughing or cultivating the land between them, Tramline Pilot plans them as one field. Open the menu on any part of it; the header shows the fields, for example "Fields 9 + 18 (joined)". To plan them separately again, sell one of them or put grass back between them, then generate again.

## Crops grown to the end of the field (soil strip)

For potatoes, onions and other crops grown right to the end of the field, with no wheelings on the headland:

1. In the menu, set Headland to Soil strip and pick its width: the strip of bare soil you leave at the ends when you plant.
2. Sit in the sprayer you will use when you press Generate. The turns are worked out for it: its length, where its boom is, and whether it can back up.
3. With Create tramlines in crop on, the crop on the strip is cleared as well, so it is bare soil to turn on.
4. Drive to the start of the first tramline (the green flag) and press Alt+T.

At the end of each tramline the boom stays on until all of it is past the crop. The worker drives about 2 m further onto the strip and folds there. It turns round on the strip, drives into the next tramline until the boom is over the edge of the crop and unfolds. Then it backs out onto the strip to where its turn finished and sprays forwards from there. That way the crop at the ends is sprayed right to the edge, even where the end of the field is at an angle to the tramlines.

Where the strip is too narrow to turn round in one go, it does a three-point turn. Self-propelled and mounted sprayers can back up. A trailed sprayer turns forwards only, so it needs a wider strip; it unfolds where the boom is just short of the crop and sprays on from there.

The tramlines stop where the strip begins. Along the sides of the field the crop goes right to the edge.

**Fields in parts:** where the edge of the field cuts across the tramlines, for example a notch in one end, some tramlines stop short and the field splits into parts. The menu tells you how many. Between the parts the worker keeps the boom folded and stays on the strip and the tramlines: it turns along the strip to another tramline, and where it has to get to the other end of the field it drives down a tramline. It does the parts in the order with the least driving between them. The ground lines show the whole course joined up: the ways between the parts are drawn like the turns, for the job you would start from where you are standing. They are worked out in the background, so they appear a moment after you drive onto the field.

## Seeing your tramlines

- Press Alt+4 to show or hide the lines.
- White lines are the main tramlines; amber lines are the headland tramlines.
- A green line shows where the worker sprays or spreads next; blue shows where it drives with the boom off.
- A green flag marks where the course starts and a chequered flag where it finishes.
- Last sprayed here (Last spread here for a spreader) marks where an unfinished job stopped.
- Field gate marks where AutoDrive takes over for a refill.

## Spraying or spreading with the AI worker

1. Drive onto a tramline: the headland tramline for a new job, or a main tramline to start from there.
2. Press Alt+T. The worker sprays or spreads the field and never leaves the tramlines. It stops at the end of the course.
3. Press Alt+T or Alt+Q to stop. Alt+Q also works from outside the vehicle.
4. To carry on, press Alt+T again:
   - On the spot where it stopped, it carries on.
   - Anywhere else, choose Drive back there, Carry on from here or New job.

- With Back into corners, the sprayer or spinner reverses into sharp headland corners so none are missed (not trailed machines). With a Headland direction set it always backs into a corner from the same side.
- A front tank on the tractor, or any other tank the game feeds the sprayer from, counts as part of the tank. When the sprayer's own tank runs dry the worker sprays on from it, and it stops (or goes to refill) only when that is empty too. A front tank with a pump is switched on when it is needed.
- An unfinished job is kept when you save, so you can carry on another day.

## Refilling with AutoDrive

**Set it up once per field:**

1. In AutoDrive, put a marker at the field edge: the field gate.
2. Set that marker as the sprayer's AutoDrive target.
3. Set your refill point as the sprayer's 2nd target.
4. In the menu, set Refill with AutoDrive to On.

**When the tank or hopper runs empty:**

1. The worker folds up (if it has to) and drives on the tramlines to the gate.
2. AutoDrive takes it to refill and brings it back.
3. The worker drives back to where it ran out and carries on.

- If AutoDrive is stopped on the way, start AutoDrive again or press Alt+T on the field.

## Saved wheelings

1. Every layout is saved when you press Generate.
2. Next season, open the menu on the field and press Space (Saved wheelings).
3. Pick the one you want, then press Generate.

- Saved wheelings work in every savegame on the same map.

## Tramlines in the crop and Precision Farming

- **Create tramlines in crop:** choose Wheel tracks or Full lane and set Wheel track width to match your sprayer's wheels (a full lane is 1 m wider), then press Generate. The crop is removed along the tramlines straight away.
- **Precision Farming tramlines:** choose Off on tramline fields or Off everywhere, so Precision Farming's seeders don't make their own tramlines.

## Keys

| Key | Action |
| --- | --- |
| Right Ctrl+M | Setup menu |
| Alt+T | Start or stop the worker |
| Alt+Q | Stop the worker |
| Alt+4 | Show or hide the lines |
| Alt+1 / Alt+2 | Set points A and B |

**Handy console commands:**
- `tlNewJob` forgets an unfinished job.
- `tlRefill` refills now.
- `tlPaint` creates the tramlines in the crop. Add a width, e.g. `tlPaint tracks 2.25`.
- `tlWheelings`, `tlLoad` and `tlSave` handle saved wheelings.
- `tlReport` adds a bug-report snapshot to the mod's log.

## If something goes wrong

- **"Drive onto the headland tramline":** you are not on a tramline; drive to the amber marker.
- **"Turn round":** the field's Headland direction is clockwise or anticlockwise and the vehicle faces the other way. Turn round on the headland tramline, or on a tramline face the way it is driven.
- **It won't back into corners:** it needs a self-propelled sprayer or a mounted sprayer or spinner, a headland pass and Back into corners.
- **Refill doesn't start:** check the AutoDrive target is a marker at the field edge and the 2nd target is the refill point.
- **"The sprayer is empty - it gets nothing from the extra tank":** the front tank still has spray in it, but the sprayer gets none. Check the tank holds something the sprayer can spray, and that it can be switched on. The mod's log lists each extra tank with how full it is.
- **The unfinished job has gone:** it is dropped when you generate a different layout.
- **No lines:** press Alt+4.
- **It can't follow the corners:** set Turn radius to your machine's turning circle.
- **Gaps in the wheel tracks:** press Generate again with Create tramlines in crop set to Wheel tracks.
- **Turns don't fit on the soil strip:** the menu says how many. Make the strip wider (in the menu and when you plant), or the turn radius smaller. Generate again sitting in the sprayer you will use. A tramline that runs into a side of the field where it tapers has no strip to turn on at that end. Where the ends of the field are at an angle to the tramlines, a long self-propelled sprayer needs more room: on a field with ends at about 30 degrees, a 9 m sprayer needed a 12 m strip where 10 m was too narrow for most turns.
- **The worker goes over the crop between parts of the field:** only where a turn on the way doesn't fit on the strip (see above), or where the strip and the tramlines don't join two parts at all. Starting from another part can help: try starting where the field's ends are squarest to the tramlines.
- **The boom folds while part of it is still over the crop:** the menu says at how many tramline ends there is no room to drive the whole boom off the crop. That happens where the end of the field is at an angle to the tramlines, or meets a side of the field. Make the strip wider, or pick a Direction that runs the tramlines more square to the ends.
- **Joined fields are planned separately:** the fields must be on land your farm owns, and the land between them must be field ground all the way across (ploughed or cultivated, not grass). Contract fields are planned as the map has them. Generate the layout again after joining them.
- **The headland goes round a line across the field:** on maps where two fields were joined by taking out a hedge or wall, the ground where it stood isn't field. Tramline Pilot plans straight over a strip like that (up to about 8 m wide) when nothing stands in it, but keeps going round it if a hedge, wall, fence or trees are still there.

## Reporting a bug

- **The mod's own log:** Tramline Pilot writes `TramlinePilot_log.txt` to `Documents/My Games/FarmingSimulator2025/modSettings/FS25_TramlinePilot`. The session before is kept as `TramlinePilot_log_previous.txt`.
- **What's in it:** the mod's messages, the machine and settings of every job, and any error with what the worker was doing. Your Windows user name is left out.
- **When something goes wrong:** [open a bug report](https://github.com/FS-MModding/FS25_TramlinePilot/issues/new/choose) and drag that file into it, saying what happened. With the developer console on, type `tlReport` straight away to add a snapshot of the field, the job and the vehicle.
- **If the worker hits a script error:** it stops and brakes, and the error goes in the log.
