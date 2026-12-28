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

https://links.mountainviewbaptist.church is served by the church's edge box: Caddy, from `/var/www/links/current`. The
new website's released pages will be served the same way.

After a change to the page: commit, push, then `with-do-church make deploy`. Only committed files are deployed.

First time on a new computer: copy `deploy/ansible/vars.example.yml` to `vars.yml` and fill it in.

## The old address

links.mountainviewbaptistchurch.org is an A record at Wix pointing to the edge box, which permanently redirects it here
(`old_domains` in `vars.yml`). If the edge box is replaced while the old domain is still ours, change that record by
hand. When the domain lapses, empty `old_domains` and deploy.
