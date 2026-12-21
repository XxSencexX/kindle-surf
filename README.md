# Kindle Surf

An open-source KUAL extension that gives supported jailbroken Amazon Kindles a simple, readable web launcher for the built-in browser, including a YouTube-friendly entry point.

## What this does

- Opens the Kindle's built-in browser to a lightweight web hub.
- Provides shortcuts for YouTube mobile, YouTube search, Wikipedia, and a custom URL.
- Uses the Kindle browser rather than attempting to replace Amazon's networking stack.
- Keeps the launcher small and dependency-free.

## Important limitations

Kindle Surf does not unlock cellular service, bypass Amazon account controls, or guarantee video playback. Kindle browsers and codecs vary by model and firmware; most e-ink Kindles can browse text and low-bandwidth pages, but YouTube video playback may be unavailable or impractical. The YouTube shortcut is useful where the device browser supports the mobile site, and otherwise still provides search and link access.

This extension is intended for devices that already have a working jailbreak and KUAL installed. Use it only on hardware you own, and keep a recovery path before modifying a Kindle.

## Install

1. Copy the `extensions/kindle-surf` folder to the Kindle's `extensions` folder.
2. Eject the Kindle safely.
3. Open KUAL and choose **Kindle Surf**.

The extension calls the documented browser property interface when available:

```sh
lipc-set-prop com.lab126.browser url "https://m.youtube.com/"
```

If the browser property service is unavailable, the launcher prints a diagnostic in `/mnt/us/kindle-surf.log`.

## Configuration

Edit `config.env` before copying the extension if you want a different home page:

```sh
KINDLE_SURF_HOME="https://m.youtube.com/"
```

## Development

The project is shell-only so it can run on older Kindle Linux environments. Run the host-side smoke test with:

```sh
./tests/smoke-test.sh
```

## License

Kindle Surf is free and open-source software under the GNU General Public License v3.0. See [LICENSE](LICENSE).

Amazon, Kindle, KUAL, and YouTube are trademarks of their respective owners. This project is not affiliated with or endorsed by Amazon or Google.
