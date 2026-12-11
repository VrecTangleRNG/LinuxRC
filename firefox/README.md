# Firefox (The Internet Browser)
This customization is using a CSS config file method, so that I can customize it to the panel and even the web content itself.

### Steps
- Enter `about:config` and accept the warning
- Search for `toolkit.legacyUserProfileCustomizations.stylesheets`
- Toggle to `true`
- Copy this repo's `chrome` folder into `~/.mozilla/firefox/<a-very-random-strings>.default-release` by running: `cp chrome ~/.mozilla/firefox/<profile-id>.default-release`

### Customizing
Go into `~/.mozilla/firefox/<a-very-random-strings>.default-release/chrome` you will see two CSS files:
- `userChrome.css` to customize and overrides Firefox's UI
- `userContent.css` to overrides the web looks

Don't forget to add `!important` after each CSS argument to actually overrides the underlying CSS.
