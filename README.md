# Lavalink Server for Replit

A ready-to-use Lavalink server configuration for hosting on Replit.

## Setup Instructions

1. **Import this project into Replit**
   - Create a new Replit project
   - Import this repository

2. **Configure the password**
   - Open `application.yml`
   - Change the `password` field from `"youshallnotpass"` to your own secure password
   - Save the file

3. **Run the server**
   - Click the "Run" button in Replit
   - Wait for Lavalink to download and start (first run may take a minute)
   - You'll see logs indicating the server is running

4. **Get your server URL**
   - Click the "Open in new tab" button next to the webview
   - Copy the URL from the new tab
   - Remove the `https://` prefix (e.g., if URL is `https://lavalink-replit.yourusername.repl.co`, use `lavalink-replit.yourusername.repl.co`)

5. **Connect your Discord bot**
   - Host: The URL you copied (without `https://`)
   - Port: `443`
   - Password: The password you set in `application.yml`

## Keep Server Running 24/7

To prevent Replit from sleeping:

1. Use a service like [Freshping](https://www.freshworks.com/website-monitoring/) or [UptimeRobot](https://uptimerobot.com/)
2. Set up an HTTP monitor with:
   - URL: `https://your-replit-url.repl.co/metrics`
   - Interval: Every 5 minutes
3. This will keep your server awake by sending periodic requests

## Features

- Pre-configured for Replit (port 443)
- Supports multiple audio sources (YouTube, SoundCloud, Bandcamp, Twitch, Vimeo)
- Audio filters enabled (volume, equalizer, karaoke, timescale, etc.)
- YouTube and SoundCloud search enabled
- Optimized buffer settings for better performance

## Troubleshooting

- **Server won't start**: Make sure Java 11+ is available in Replit
- **Connection refused**: Check that port 443 is set correctly
- **Authentication failed**: Verify the password in `application.yml` matches your bot's configuration

