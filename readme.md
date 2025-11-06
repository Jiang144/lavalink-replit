# Lavalink Server for DigitalOcean App Platform

A ready-to-use Lavalink server setup for DigitalOcean App Platform, perfect for Discord music bots.

## 🚀 Quick Start - DigitalOcean Deployment

### Option 1: Deploy via DigitalOcean Dashboard

1. **Fork or clone this repository** to your GitHub account
2. **Go to DigitalOcean App Platform** and click "Create App"
3. **Connect your GitHub repository**
4. **Select the repository** and branch (main)
5. **DigitalOcean will auto-detect** the `app.yaml` configuration
6. **Review and deploy** - The server will automatically build and start

### Option 2: Deploy via CLI

```bash
# Install doctl (DigitalOcean CLI)
# Then authenticate:
doctl auth init

# Deploy the app
doctl apps create --spec app.yaml
```

## 📋 Configuration

### Default Settings
- **Port:** 8080 (automatically set by DigitalOcean via PORT env var)
- **Password:** `Rk@77999` (change this in `app.yaml` or `application.yml`)
- **Address:** 0.0.0.0 (accessible from anywhere)

### Environment Variables

You can configure the following environment variables in DigitalOcean App Platform:

- `PORT` - Server port (default: 8080, set automatically by DigitalOcean)
- `JAVA_OPTS` - Java runtime options (default: `-Xmx512M -XX:+UseG1GC`)
- `LAVALINK_PASSWORD` - Server password (set as SECRET in app.yaml)

### Customizing Configuration

Edit `application.yml` to customize:
- Server port and address
- Password (highly recommended to change!)
- Audio sources (YouTube, SoundCloud, etc.)
- Audio filters and quality settings

### Changing the Password

**IMPORTANT:** Change the default password in `app.yaml`:

```yaml
envs:
  - key: LAVALINK_PASSWORD
    value: "your_secure_password_here"
    scope: RUN_TIME
    type: SECRET
```

Or edit `application.yml`:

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
        # Host: your-app-name.ondigitalocean.app
        # Port: 8080 (or check your app's assigned port)
        # Password: (from application.yml or LAVALINK_PASSWORD env var)
        pass
```

## 🔧 Using with discord.js

```javascript
const { Manager } = require("erela.js");

const manager = new Manager({
    nodes: [{
        host: "your-app-name.ondigitalocean.app", // Your DigitalOcean app URL
        port: 8080, // Check your app's assigned port
        password: "Rk@77999" // Change this!
    }],
    // ... other options
});
```

## 🐳 Docker Deployment

This setup uses Docker for containerized deployment. The `Dockerfile` will:
- Use OpenJDK 17 JRE
- Download Lavalink automatically on first run
- Configure the server with your settings

### Building Locally

```bash
docker build -t lavalink-server .
docker run -p 8080:8080 -e PORT=8080 lavalink-server
```

## 📝 Notes

- The server automatically downloads Lavalink on first run
- The server runs on port 8080 by default (configurable via PORT env var)
- DigitalOcean App Platform handles scaling and health checks automatically
- The default password should be changed for security
- Make sure your app has sufficient resources (at least 512MB RAM)

## 💰 Pricing

DigitalOcean App Platform pricing:
- **Basic-XXS**: $5/month (512MB RAM, 1GB storage) - Good for testing
- **Basic-XS**: $12/month (1GB RAM, 2GB storage) - Recommended for production
- **Basic-S**: $24/month (2GB RAM, 4GB storage) - For high-traffic bots

## 🔒 Security

- **Change the default password** in `app.yaml` or `application.yml`
- Use DigitalOcean's SECRET type for sensitive environment variables
- Consider restricting access if needed
- Enable firewall rules if necessary

## 📚 Resources

- [Lavalink Documentation](https://lavalink.dev/)
- [Lavalink GitHub](https://github.com/lavalink-devs/Lavalink)
- [DigitalOcean App Platform Docs](https://docs.digitalocean.com/products/app-platform/)
- [Discord Bot Examples](https://github.com/lavalink-devs/Lavalink)

## 🐛 Troubleshooting

**Server won't start:**
- Check DigitalOcean app logs in the dashboard
- Verify `application.yml` syntax is correct
- Ensure Docker build completed successfully
- Check that Java 17+ is available (handled by Dockerfile)

**Can't connect from bot:**
- Verify the port matches your app's assigned port
- Check password matches in both bot and server
- Ensure your app is running (check DigitalOcean dashboard)
- Verify the app URL is correct

**Performance issues:**
- Upgrade to a larger instance size in DigitalOcean
- Reduce `bufferDurationMs` and `frameBufferDurationMs` in `application.yml`
- Lower `opusEncodingQuality` if CPU usage is high
- Adjust `JAVA_OPTS` to allocate more memory if needed

**Build failures:**
- Check Docker build logs in DigitalOcean dashboard
- Verify all files are committed to your repository
- Ensure `Dockerfile` and `app.yaml` are in the root directory

## 🔄 Updating Lavalink

To update to a newer version of Lavalink:

1. Edit `start.sh` and change `LAVALINK_VERSION`
2. Commit and push to your repository
3. DigitalOcean will automatically rebuild and redeploy

Or update via environment variable (if you modify the script to read it).
