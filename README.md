# Links page

The church's links page: streams, social media and the Tell The Truth podcast. Most people reach it
from a stream or a social media profile. Plain HTML and CSS, no JavaScript and no build step.

- `public/` is the whole site. Links are in `public/index.html`.
- Colors, fonts and the logo come from the church design guide (`church_design/guide.md`).
- `images/scene-tall.svg` is the phone artwork, `scene-wide.svg` is for wider screens, and `share.jpg` is the
  picture shown when the page is shared.

To see it: `python3 -m http.server --directory public 8765`, then open http://localhost:8765/.

The page still links to the old website for live streaming, listening live and "Our website". Change those
three before the Wix site is turned off.

Today's address is links.mountainviewbaptistchurch.org (a DigitalOcean app). It is moving to
links.mountainviewbaptist.church: when it does, change the address in the `canonical` and `og:` tags in
`public/index.html`.
