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

## Where it runs

Two copies, on purpose, until the old address moves:

| Address | Served by | Updated by |
|---|---|---|
| links.mountainviewbaptist.church | The church's edge box: Caddy, from `/var/www/links/current` | `with-do-church make deploy` |
| links.mountainviewbaptistchurch.org | A DigitalOcean static app | Every push to `main` |

After a change to the page: commit, push, then `make deploy`. Only committed files are deployed. The new website's
released pages will be served from the edge box the same way.

First time on a new computer: copy `deploy/ansible/vars.example.yml` to `vars.yml` and fill it in.

## Moving the old address

1. At Wix, change the `links` CNAME to `links.mountainviewbaptist.church`.
2. When `dig +short links.mountainviewbaptistchurch.org` shows the edge box, turn on `old_domains` in `vars.yml` and
   run `make deploy`. Until that finishes the old address shows a certificate error, so do it straight away. Don't
   turn it on earlier: Caddy can't get the certificate before the DNS moves.
3. Change the address in the `canonical` and `og:` tags in `public/index.html`, then commit, push and deploy.
4. Delete the DigitalOcean app.
