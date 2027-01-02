# NeoFocus Plus - Manual test cases

- **Tested on:** Chrome (Windows 11), Firefox (Windows 11), Chrome DevTools device emulation (iPhone SE, Pixel 7)
- **Not tested:** real phones (app not deployed), Safari (no Apple device)
- **Date:** 2026-12-28 to 2027-01-02

| ID| Title | Preconditions | Steps | Expected result | Actual result | Status |
|---|---|---|---|---|---|---|
| TC-01 | Guest sees the home page | Not logged in | 1. Open `/` | Home page with NeoFocus logo and **Enter** button | As expected | Pass |
| TC-02 | Guest is sent to login | Not logged in | 1. Open `/menu` | Redirect to `/users/sign_in` | As expected | Pass |
| TC-03 | Sign up | Not logged in | 1. Click **Enter** 2. Click **Sign up** 3. Fill email, password, confirmation 4. Submit | Account created, menu page shown | As expected | Pass |
| TC-04 | Level 1 is open for a new player | Logged in as a new player | 1. Open the level list | Level 1 shows **PLAY**, Levels 2 and 3 show **LOCKED** | As expected | Pass |
| TC-05 | Locked level by URL | Logged in, level 2 locked | 1. Type `/levels/<id of level 2>` in the address bar | Redirect to level list with message "This level is locked..." | As expected | Pass |
| TC-06 | Unlock level 2 | Logged in, level 1 open | 1. Play level 1 and get 12 hits or more | Won page; level 2 shows **PLAY** in the list | As expected | Pass |
| TC-07 | Level that does not exist | Logged in | 1. Type `/levels/99999` in the address bar | 404 "page not found" (in production) | Development error page `RecordNotFound` (expected in development mode; production shows the 404 page) | Pass |
| TC-08 | Unlocked level by URL | Logged in as a new player | 1. Type `/levels/<id of level 1>` in the address bar | Game page opens with timer and shapes | As expected | Pass |
| TC-09 | Timer counts down | Logged in, on level 1 | 1. Start level 1 2. Watch the timer bar for 50 seconds | Timer bar shrinks and ends after about 50 seconds (not 25) | As expected | Pass |
| TC-10 | Correct click scores a hit | Logged in, on level 1 | 1. Click the shape that has no pair | A new round appears with new shapes | As expected | Pass |
| TC-11 | Wrong click | Logged in, on level 1 | 1. Click a shape that has a pair | An x appears on the shape, the round does not change | Circle: x visible but hard to see. Octagon: x cut in half. Star: no x at all | Fail |
| TC-11 (retest) | Wrong click after fix | Logged in, on level 1 | 1. Click a shape that has a pair (star, octagon, pentagon, circle, square) | An x appears in the center of every shape | As expected | Pass |
| TC-12 | Pause stops the timer | Logged in, on level 1 | 1. Click the pause button (top right) 2. Wait 10 seconds 3. Click **Continue** | Time bar does not move while the menu is open, then continues | As expected | Pass |
| TC-13 | Lost page | Logged in, on level 1 | 1. Play level 1 and get fewer than 12 hits | Lost page shows HITS and SCORE (e.g. "200 Points") | As expected | Pass |
| TC-14 | Score not saved (offline) | Logged in, on level 1 | 1. Open DevTools > Network > **Offline** 2. Wait until the timer ends | Message "Could not save your score." with a **Try again** button | As expected | Pass |
| TC-15 | Change avatar with the arrow | Logged in, on profile page | 1. Click the right arrow next to the avatar 2. Reload the page | The new avatar is still shown | As expected | Pass |
| TC-16 | Change name | Logged in, on profile page | 1. Type a new name (20 letters or fewer) 2. Reload the page | The new name is still shown | As expected | Pass |

## Firefox (Windows 11)

| ID | Status | Notes |
|---|---|---|
| TC-01 | Pass | |
| TC-02 | Pass | |
| TC-03 | Pass | |
| TC-04 | Pass | |
| TC-05 | Pass | |
| TC-06 | Pass | |
| TC-07 | Pass | |
| TC-08 | Pass | |
| TC-09 | Pass | |
| TC-10 | Pass | |
| TC-11 | Pass | Tested after the fix|
| TC-12 | Pass | |
| TC-13 | Pass | |
| TC-14 | Pass | |
| TC-15 | Pass | |
| TC-16 | Pass | |

## Mobile (Chrome DevTools device emulation)
 
| ID | iPhone SE | Pixel 7 | Notes |
|---|---|---|---|
| TC-01 | Pass | Pass | Works, but the phone frame is drawn inside the phone screen (black border and notch take space) |
| TC-02 | Pass | Pass | |
| TC-03 | Pass | Pass | |
| TC-04 | Pass | Pass | |
| TC-05 | Pass | Pass | |
| TC-06 | Pass | Pass | |
| TC-07 | Pass | Pass | |
| TC-08 | Pass | Pass | |
| TC-09 | Pass | Pass | Game works, but in some rounds shapes are cut off at the edges, overlap each other, or cover the pause button |
| TC-10 | Pass | Pass | |
| TC-11 | Pass | Pass | Tested after the fix |
| TC-12 | Pass | Pass | |
| TC-13 | Pass | Pass | |
| TC-14 | Pass | Pass | |
| TC-15 | Pass | Pass | |
| TC-16 | Pass | Pass | |

Note: on iPad Mini (768 × 1024) the phone frame is stretched tall and narrow.

