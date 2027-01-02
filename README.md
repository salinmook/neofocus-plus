
# NeoFocus Plus
A browser game that trains your focus: spot the one shape without a pair before the time runs out.

NeoFocus started as our final team project at the **Le Wagon** web development bootcamp (2025-2026).
This repository is my own continuation of it: I fixed the bugs I found, made the game rules data-driven,
closed security holes and added automated tests. The original team version is kept unchanged at 
[salinmook/neofocus](https://github.com/salinmook/neofocus).

## How the game works

- Each round shows several pairs of shapes and **one odd shape**. Click the odd one to score a hit.
- Each hit is worth 50 points. Wrong clicks are marked with an x.
- A level is passed when you reach its required number of hits before the time limit.
- Passing a level unlocks the next one and earns a trophy on your profile.

| Level | Shapes on screen | Hits to pass | Time |
|---|---|---|---|
| 1 | 7 | 12 | 50 s |
| 2 | 9 | 12 | 50 s |
| 3 | 11 | 10 | 50 s |

Hits to pass and time limit are stored in the database, so a level can be tuned (or a new one added)
from `db/seeds.rb` without touching the code.

## Tech stack

- Ruby 3.3.5, Ruby on Rails 7.1
- PostgreSQL
- Devise (sign up, log in, password reset)
- JavaScript with import maps, Turbo, Bootstrap 5, SCSS
- Minitest for automated tests

## Run it locally

Requirements: Ruby 3.3.5, PostgreSQL running.

```bash
git clone https://github.com/salinmook/neofocus-plus.git
cd neofocus-plus
bundle install
```

Create a `.env` file at the root of the project (it is git-ignored):

```
ADMIN_PASSWORD=choose-a-password
```

Then set up the database and start the server:

```bash
rails db:create db:migrate db:seed
rails s
```

Open http://localhost:3000 and sign up, or log in as `admin@neofocus.com` with the password from `.env`.

## Run the tests

```bash
rails test
```

## What I changed from the team version
### Bugs fixed
- **Pass rules were defined in three places with different values** (database, `game.js`, `user.rb`).
  They now all read `passing_hit` from the database.
- **The timer ran twice as fast**: `game.js` was loaded twice on the game page, so two timers ran at once.
- **The level time limit was ignored**: the game always used 50 seconds. It now uses `time_limit` from the database.
- **Levels could appear in the wrong order** after a level was updated (`Level.all` had no order).
- **Changing the avatar with the arrow button was not saved**; only clicking the picture saved it.
- **Deleting an account crashed** with a foreign key error when the user had scores. Scores are now deleted with the account.
- **Running the seeds twice** deleted all scores and changed level ids. Seeds can now be run safely any number of times.
- **The test suite did not run** (wrong route names, and minitest 6 is not compatible with Rails 7.1).
- **Guests could not open the home page**: they were always sent to the login page. Found by writing a controller test first.
- **The score on the won and lost pages had no space** ("600Points").
- **The wrong-click mark was hidden on some shapes** (star, octagon): it was placed in the corner, which the shape's `clip-path` cut off. Found by Manual testing.

### Security

- **Locked levels could be played** by typing their URL. They now redirect with a message.
- **Scores could be faked** from the browser console (e.g. sending `score: 99999`).
  The server now calculates the score itself from `hits`, validates `hits`
  (integer, not negative, not more than one per second of the time limit)
  and refuses scores for locked levels.
- **CSRF protection was turned off.** It is back on, and the game sends the token with its requests.
- **The admin password was written in the code.** It is now read from an environment variable.

### Smaller improvements

- Clear message with a **Try again** button when a score cannot be saved (e.g. network lost).
- Profile name limited to 20 characters, avatar must be one of the 5 available, 
  default avatar for new users.
- The profile update now returns an error status when saving fails, instead of always `200 OK`.
- Cleaned up the Gemfile (duplicate gem, database gem only in production) and other leftovers.

## How I tested 

- **Manual tests** in the browser for every fix, including boundary values
  (e.g. 550 vs 600 points to unlock a level) and failure cases (offline mode, invalid token).
- **Abuse tests** from the browser console: fake scores, negative or huge hits, scores sent to
  locked levels, requests without a CSRF token.
- **Network tab checks** to see whether a request was really sent 
  (this is how the avatar arrow bug was found).
- **Automated tests** with Minitest and fixtures (`rails test`): 25 tests for models (unlock rules with boundary values 599 vs 600, score validation) and controllers (login redirects, locked levels, score API, anti-cheat, profile update).
- **Checking that each test can fail**: for every test I broke the app code on purpose (e.g. `>=` changed to `>`) and made sure the test turned red, then restored the code.

## Next steps

- System tests with Capybara (real browser: sign up, play a level, avatar arrow)
- Responsive layout for real phones (the phone frame overflows small screens)
- Fix shapes that sometimes overlap or are cut off at the bottom of the game area
- A visible **Log out** button and a link to account settings
- Penalty for wrong clicks
- Email delivery for password reset
- More levels, then a new game

## Team (original project)
Built at Le Wagon with Maria Merino, Ryan Beatty and Trivon Punto.
