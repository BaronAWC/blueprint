# [Blueprint][bp]

![Blueprint Logo](resources/icon/160x160.png)

This is a fork of Blueprint featuring TETR.IO's SRS+ kick table.

The bash scripts were modified as necessary to work on macOS. Development is untested on other platforms but may still work on Linux.

## Local Development

You may need to install Homebrew packages `node`, `wget`, and `imagemagick`.

This repo includes a script [dev.bash](scripts/dev.bash) to automatically set up a [http server][http-server-npm] to test the app. The script will automatically rebuild when changes are detected:

    $ ./scripts/dev.bash
    + ...
    + (omitted)
    + ...
    [watch] build finished, watching for changes...
    Compiled src/style/index.scss to .dev/index.css.
    Sass is watching for changes. Press Ctrl-C to stop.

The server most likely hosts on `localhost:8080`. Bear in mind, the dev server is *NOT* production ready!

## Deployment

Run [dist.bash](scripts/dist.bash) with the site URL to build a static site in `dist/`:

    $ ./scripts/dist.bash https://example.com/project

[bp]: https://bp.tali.software/
[fumen]: http://fumen.zui.jp/
[http-server-npm]: https://www.npmjs.com/package/http-server
