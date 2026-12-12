# Changelog

## 1.2.0.6 (12 December 2026)

### Fixes

- **Front tanks and other extra tanks now count** ([issue #3](https://github.com/FS-MModding/FS25_TramlinePilot/issues/3)). Once a sprayer's own tank is empty, the game feeds it from a front tank on the tractor, or from another tank on the tractor or behind it. The worker didn't count that tank, so it stopped, or went to refill, as soon as the sprayer's own tank ran dry.
  - It now sprays on from the extra tank, and stops or goes to refill only when that is empty too.
  - It also starts with the sprayer's own tank empty, if the extra tank has spray in it.
  - A front tank with a pump works only while it is switched on. The worker no longer stops in the moment the game switches it on. If the sprayer still gets nothing from it, the worker stops after a second or two and says why.
  - A tank holding something the sprayer can't spray doesn't count.
  - The mod's log lists each extra tank with how full it is.

## 1.2.0.5 (21 November 2026)

### Fixes

- The wheel tracks cut in the crop are now 0.5 m wide on maps with a finer ground grid (0.125 m, for example maps set up for the Row Crop System). Before, a track there was one grid cell wide and too thin to see.

## 1.2.0.4 (17 November 2026)

### Changes

- **Soil strip fields in parts: the course is drawn joined up.** The ground lines (Alt+4) now show the ways between the parts as well, drawn like the turns, so you see the whole course from the start to the finish flag. They show the job you would start from where you are standing, or the job under way.
- The ways between the parts are now worked out in the background, a little each frame, so the game no longer stops for a few seconds after you press Generate on a field in parts. The lines between the parts and the finish flag appear a moment after you drive onto the field. If you start the worker before that, it finishes the work first (a second or two, once).

## 1.2.0.3 (17 November 2026)

### Fixes

- **Soil strip: no more driving over the crop from one part of the field to the next.** Where the edge of the field cuts across the tramlines (a notch, or a bend in an end), some tramlines stop short and the field splits into parts. Before, the worker drove straight from the end of one part to the start of the next, over the crop.
  - It now keeps to the soil strip and the tramlines: it turns along the strip to another tramline, and where it has to get to the other end of the field it drives down a tramline with the boom folded.
  - It does the parts in the order that needs the least driving between them.
  - Where a turn on the way doesn't fit on the strip, it goes over the crop only there, the way it does in the parts. It goes straight across only where the strip and the tramlines don't join two parts at all.
  - The ways between the parts are worked out the first time a worker sets off from a part with a machine. That takes a second or two; after that they are kept, and a job carried on after a reload takes the same ways.
- Long turns along a soil strip at an angle to the tramlines could not be planned. The planner cut short how far a turn may run along the strip; where the strip runs off at an angle the turn is longer.

## 1.2.0.2 (16 November 2026)

### Fixes

- Work speed and turn speed are now kept for each field. Before, setting them on one field set them for every field ([issue #2](https://github.com/FS-MModding/FS25_TramlinePilot/issues/2)).
  - They count straight away, without generating the layout again.
  - A new field starts with the speeds you set last.
  - Saved wheelings keep the speeds too.
  - In a savegame from an earlier version, every field keeps the speeds you had set.

## 1.2.0.1 (15 November 2026)

### Changes

- **Soil strip: no crop missed at the ends of the tramlines.**
  - At the end of a tramline the boom now stays on until all of it is past the crop. The worker then drives about 2 m further onto the strip before it folds.
  - Where the end of the field is at an angle to the tramlines, the crop goes on further at one end of the boom. The boom now covers that as well.
  - At the start of the next tramline the worker still unfolds in the tramline. It then backs out onto the strip to where its turn finished and sprays forwards from there, so the boom comes on just before the crop starts.
  - A trailed sprayer can't back out, so it unfolds where the boom is just short of the crop and sprays on from there.
  - The worker now drives right up to the spot where it folds. Before, it could stop up to 0.8 m short.
  - Where a strip is only just wide enough, the worker drives out less than 2 m if that lets it turn round, or turn round without backing up.
  - The turns now keep the rear wheels off the crop too, on machines that steer from the middle (the rear axle well behind the point they steer by).
  - The menu tells you how many tramline ends have no room on the strip to get the whole boom off the crop before folding, for example where the end of the field meets a side at an angle. The boom sprays as far as it can there.

### Fixes

- Carrying on after a stop in the middle of a soil strip turn no longer unfolds the boom and folds it again where the worker stands.
- When backing up on a soil strip, the worker's log said it was backing into a headland corner.

## 1.2.0.0 (15 November 2026)

### New

- **Soil strip at the ends, for crops grown to the end of the field (potatoes, onions):** a new Headland choice, Soil strip 6-30 m, for fields with no headland tramline.
  - The tramlines stop at a strip of bare soil that wide at the ends of the field. Along the sides the crop goes right to the edge.
  - At the end of each tramline the worker drives on until the boom has left the crop, folds it, turns round on the strip, then unfolds lined up with the next tramline and sprays back up it.
  - Where the strip is too narrow to turn round in one go, it does a three-point turn (forwards, back, forwards). Self-propelled sprayers and mounted sprayers can back up; trailed sprayers turn forwards only, so they need a wider strip.
  - The turns are worked out for the machine you sit in when you press Generate: its length, where its boom is, and whether it can back up. When the worker starts, they are worked out again for the machine it drives.
  - With Create tramlines in crop on, the crop on the strip is cleared too, so the worker turns on bare soil.
  - The menu tells you if any turns don't fit. Make the strip wider or the turn radius smaller.
  - The menu row is now called Headland: 0-4 passes, or a soil strip.
  - A soil strip field starts at the start of its first tramline (the green flag). Refill with AutoDrive needs a headland tramline, so it is off on these fields.

### Changes

- On a field without a headland tramline, a worker started while it stands in the first tramline, facing along it, now sets off from there instead of driving round to come in at its end.

## 1.1.0.2 (14 November 2026)

### New

- **Joined fields:** fields you have joined by ploughing or cultivating the land between them now count as one field, the way the game's own workers see them.
  - Open the setup menu on any part of it. The outline goes round the whole joined field, with one headland round all of it.
  - The menu header shows which fields are joined, for example "Fields 9 + 18 (joined)".
  - The tramlines, the worker, the lines in the field and Precision Farming all treat it as one field.
  - This works on land your farm owns. Contract fields are planned as the map has them.
  - To plan them separately again, sell one of them or put grass back between them, then generate the layout again.

### Fixes

- The headland no longer crosses itself in an X or splits into two loops on fields with stepped edges. Some maps (maps made with maps4fs, for example) paint field ground in 2 m squares, so every slanting edge is a staircase. Field 9 on Needham Hall Farm was one of these. The headland is now always one ring, a steady distance in from the edge.
- On those fields the worker could ask you to turn round when you were already facing the right way. That came from the crossed headland and is fixed with it.

## 1.1.0.1 (12 November 2026)

### Fixes

- On fields made from two old fields, where a hedge or wall between them has been taken out, the headland no longer splits in two round the strip where it stood. The strip isn't field ground, so the outline used to go round it. Tramline Pilot now plans straight over a strip like that (up to about 8 m wide) when the map has it as one field and nothing stands in it. Where a hedge, wall, fence or trees are still there, it still goes round.

## 1.1.0.0 (11 November 2026)

### New

- **Headland direction:** a new row in the setup menu, under Headland passes (it needs at least one headland pass). Choose As the vehicle faces, Clockwise or Anticlockwise.
  - With Clockwise or Anticlockwise, the worker always goes round the headland that way.
  - Where it turns off the headland into the tramlines, and back onto the headland when they are done, there is one curve each (going that way round) instead of two. Where a curve doesn't fit, that part of the field keeps both and the menu tells you.
  - The tramlines are still done up and down, turning one way at one end and the other way at the other end.
  - With Back into corners, the worker backs into each corner from the same side, so each corner needs one corner tramline instead of two.
  - If you start facing the wrong way, the worker won't set off. The start marker shows "Turn round" and which way the field goes.
  - Saved wheelings remember the direction.
  - As the vehicle faces works as before.
- **Mod log for bug reports:** Tramline Pilot keeps its own log in Documents/My Games/FarmingSimulator2025/modSettings/FS25_TramlinePilot/TramlinePilot_log.txt. The session before is kept as TramlinePilot_log_previous.txt. The log has the mod's messages, the machine and settings of every job and any error, without your Windows user name.
- **tlReport:** a console command that adds a snapshot of the field, the job and the vehicle to the log. Use it straight after something goes wrong.
- **Bug reports and suggestions** now go to [github.com/FS-MModding/FS25_TramlinePilot/issues](https://github.com/FS-MModding/FS25_TramlinePilot/issues). The link is in the mod's description too.

### Fixes

- Tramlines made in the crop no longer turn into another crop. On a map with extra crops they showed as the last crop in the list (onion, for example) on the crop map ([issue #1](https://github.com/FS-MModding/FS25_TramlinePilot/issues/1)).
- The worker now brakes to a stop at the end of the job. Before, it could drive off with cruise control still on.
- If the worker hits a script error, it now stops and brakes instead of driving on unsteered, and the error goes in the log.

## 1.0.0.0 (9 November 2026)

- First release: tramline layouts for every field, tramlines shown in the field and made in the crop, saved wheelings, and an AI worker that sprays or spreads only on the tramlines, with AutoDrive refills.
