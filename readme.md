# Lavalink Server for Replit

A ready-to-use Lavalink server setup for Replit, perfect for Discord music bots.

## 🚀 Quick Start

1. **Fork this Repl** or create a new one from this template
2. **Click the "Run" button** - The server will automatically download and start Lavalink
3. **Use the connection details** in your Discord bot:
   - **Host:** `0.0.0.0` (or your Replit URL)
   - **Port:** `2333`
   - **Password:** `youshallnotpass`

## 📋 Configuration

### Default Settings
- **Port:** 2333
- **Password:** `youshallnotpass` (change this in `application.yml`)
- **Address:** 0.0.0.0 (accessible from anywhere)

### Customizing Configuration

Edit `application.yml` to customize:
- Server port and address
- Password (highly recommended to change!)
- Audio sources (YouTube, SoundCloud, etc.)
- Audio filters and quality settings

### Changing the Password

**IMPORTANT:** Change the default password in `application.yml`:

```yaml
lavalink:
  server:
    password: "your_secure_password_here"
```

## 🔧 Using with Discord.py (discord.py)

```python
import discord
from discord.ext import commands

class Music(commands.Cog):
    def __init__(self, bot):
        self.bot = bot

    @commands.command()
    async def play(self, ctx, *, query):
        # Connect to Lavalink
        # Host: your-repl-url.repl.co or 0.0.0.0
        # Port: 2333
        # Password: (from application.yml)
        pass
```

## 🔧 Using with discord.js

```javascript
const { Manager } = require("erela.js");

const manager = new Manager({
    nodes: [{
        host: "0.0.0.0", // or your Replit URL
        port: 2333,
        password: "youshallnotpass" // change this!
    }],
    // ... other options
});
```

## 📝 Notes

- The server automatically downloads Lavalink on first run
- The server runs on port 2333 by default
- Make sure your Replit has enough resources allocated
- The default password should be changed for security

## 🔒 Security

- **Change the default password** in `application.yml`
- Consider restricting access if needed
- Keep your Replit private if it contains sensitive configuration

## 📚 Resources

- [Lavalink Documentation](https://lavalink.dev/)
- [Lavalink GitHub](https://github.com/lavalink-devs/Lavalink)
- [Discord Bot Examples](https://github.com/lavalink-devs/Lavalink)

## 🐛 Troubleshooting

**Server won't start:**
- Check if Java is installed (should be automatic via replit.nix)
- Verify `application.yml` syntax is correct
- Check Replit console for error messages

**Can't connect from bot:**
- Verify the port is correct (2333)
- Check password matches in both bot and server
- Ensure Replit is set to "Always On" if needed

**Performance issues:**
- Reduce `bufferDurationMs` and `frameBufferDurationMs` in `application.yml`
- Lower `opusEncodingQuality` if CPU usage is high
