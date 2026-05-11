# truncate-digest

A Discourse plugin that truncates post excerpts in digest emails to a configurable maximum length.

## Why

By default, Discourse digest emails include full post excerpts which can make digest emails very long. This plugin adds a hard character limit to post excerpts in the **Popular Posts** section of the digest email.

## How It Works

The plugin overrides Discourse's `email_excerpt` helper to strip HTML and truncate the result to a configurable maximum length, cutting at a word boundary and appending `...`.

## Installation

Add the following to your `app.yml` under `hooks.after_code`:

```yaml
hooks:
  after_code:
    - exec:
        cd: $home/plugins
        cmd:
          - git clone https://github.com/you/truncate-digest.git
```

Then rebuild your container:

```bash
cd /var/discourse
./launcher rebuild app
```

### Docker Host Install (no Git)

If you prefer to keep the plugin on the host server without a Git repo, copy the plugin folder to:

```
/var/discourse/shared/standalone/truncate-digest/
```

Then in `app.yml`:

```yaml
hooks:
  after_code:
    - exec:
        cd: $home/plugins
        cmd:
          - cp -r /shared/standalone/truncate-digest .
```

Rebuild as above.

## Configuration

Once installed, go to **Admin → Site Settings** and search for:

| Setting | Default | Description |
|---|---|---|
| `digest_post_truncation_length` | 300 | Maximum number of characters to show in digest email post excerpts |

## File Structure

```
truncate-digest/
  plugin.rb
  config/
    settings.yml
  lib/
    email_excerpt_patch.rb
```

## Compatibility

Tested on Discourse stable. The plugin overrides the `email_excerpt` helper — if Discourse makes significant changes to this in a future release, the plugin may need to be updated.

## License

GPL-2.0