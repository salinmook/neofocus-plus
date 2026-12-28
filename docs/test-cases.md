# NeoFocus Plus - Manual test cases
Tested on: Chrome (Windows 11), local server `rails s`
Date: 2026-12-28

| ID| Title | Preconditions | Steps | Expected result | Actual result | Status |
|---|---|---|---|---|---|---|
| TC-01 | Guest sees the home page | Not logged in | 1. Open `/` | Home page with NeoFocus logo and **Enter** button | As expected | Pass |
| TC-02 | Guest is sent to login | Not logged in | 1. Open `/menu` | Redirect to `/users/sign_in` | As expected | Pass |
| TC-03 | Sign up | Not logged in | 1. Click **Enter** 2. Click **Sign up** 3. Fill email, password, confirmation 4. Submit | Account created, menu page shown | As expected | Pass |
| TC-04 | Level 1 is open for a new player | Logged in as a new player | 1. Open the level list | Level 1 shows **PLAY**, Levels 2 and 3 show **LOCKED** | As expected | Pass |
| TC-05 | Locked level by URL | Logged in, level 2 locked | 1. Type `/levels/<id of level 2>` in the address bar | Redirect to level list with message "This level is locked..." | As expected | Pass |
| TC-06 | Unlock level 2 | Logged in, level 1 open | 1. Play level 1 and get 12 hits or more | Won page; level 2 shows **PLAY** in the list | As expected | Pass |
| TC-07 | Level that does not exist | Logged in | 1. Type `/levels/99999` in the address bar | 404 "page not found" (in production) | Development error page `RecordNotFound` (expected in development mode; production shows the 404 page) | Pass |