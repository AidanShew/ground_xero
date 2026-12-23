# Fix Log
This is where I will document major changes/adjustments for each update in greater detail.
##### 12-23-2026:
- Added individual verse buttons to Guilts screen.
	- Verse 1 can now be unlocked (But it's still a place holder).
- Added ending screen after beating Treclops, will display stats.
- Adjusted positioning of main menu options.
- Added explosion sprite when soldiers are killed.
- Optimized code.

##### 12-22-2026:
- Added Book of Guilts Screen:
	- Will act as an achievement system of sorts.
	- Sample verse was added as "Verse One".
- Decreased scrolling text speed.
- Set scrolling text alpha to 1 so it doesn't flicker when going through menus.
- Added fade-in effect for when menus show up.

##### 12-21-2026:
- Added Chain System:
	- Kill 3 enemies and collect their "essence" to get a combo.
	- Get 3 combos to get a chain.
	- The higher your combo is, the higher your score will be, in the next update.
- "Essence" has been added.
	- As mentioned above, essence are small bullets dropped by killed enemies that the player must collect.
	- Collect all of them before they leave the screen to get a combo.
	- Their polarity will correlate with that of the enemy it originated from.
	- Collect the wrong polarity and you die.
	- Don't collect all of the essence, you will lose your chain and combo.
- Optimized code throughout the project, particularly in spr_create_enemy_soldier()
- Changed spr_warning sprite to a different temp sprite.
	- I'm unsure if I will add this to the game, it might make it too easy.

##### 12-16-2026:
- Added ability to remap directional movement keys.
	- Will save to player profile.
	- Deleted player movement text from obj_controls since it is now displayed on buttons.
- Moved main menu up a bit for readability.
- Added Book of Guilts button (Coming soon)
	- Outlined in README, Guilts will be FFEGX's achievement system of sorts.
- Readded Career button.
	- Will display high score saved to profile.
- Updated sounds on main menu.

##### 12-15-2026:
- Added ability to remap polarity and fire keys.
- Progress will now save to a json file.
- Added ability to delete player save file.

**Started Logging Changes**
- For previous change history, check commit messages for a brief description.

##### 10-12-2026:
- Adjusted enemy health amount and player damage.
	- Adjusted enemy health for circuit move type.
- Updated enemy red and blue sprites.
- Updated enemy red and blue bullet sprites.
- Adjusted sound effects for when enemies are hit. 
- Added background for the mission, it's just a test and will be replaced.
	- Added and updated background aseprite project file ( ~ffegx_sprites > Background)