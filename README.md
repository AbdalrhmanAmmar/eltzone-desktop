<div align="center">

<img alt="Eltzone" title="Eltzone" src="resources/logos/raw/icon.png" width="200"/>

# Eltzone

Application to comfortably monitor your network traffic.<br>
Cross-platform. Intuitive. Reliable.

</div>

---

<div align="center">
<img alt="Overview page" title="Overview page" src="https://raw.githubusercontent.com/GyulyVGC/sniffnet/main/resources/repository/pages/overview.png" width="95%"/>
<img alt="Inspect page" title="Inspect page" src="https://raw.githubusercontent.com/GyulyVGC/sniffnet/main/resources/repository/pages/inspect.png" width="47%"/>
<img alt="Notifications page" title="Notifications page" src="https://raw.githubusercontent.com/GyulyVGC/sniffnet/main/resources/repository/pages/notifications.png" width="47%"/>
<img alt="Custom theme" title="Custom theme" src="https://raw.githubusercontent.com/GyulyVGC/sniffnet/main/resources/repository/pages/deep_cosmos.png" width="47%"/>
<img alt="Thumbnail mode" title="Thumbnail mode" src="https://raw.githubusercontent.com/GyulyVGC/sniffnet/main/resources/repository/pages/thumbnail.png" width="47%"/>
</div>

---

## Features

- Choose a **network adapter** of your PC to inspect
- Select a set of **filters** to apply to the observed traffic
- View overall **statistics** about your Internet traffic
- View **real-time charts** about traffic intensity
- Keep an eye on your network even when the application is **minimized**
- **Import** and **export** comprehensive capture reports as **PCAP files**
- Identify **6000+ upper layer services**, protocols, trojans, and worms
- Find out **domain name** and **ASN** of the hosts you are exchanging traffic with
- Identify connections in your **local network**
- Discover the **geographical location** of remote hosts
- Save your **favorite** network hosts
- Search and **inspect** each of your network connections in real time
- Set custom **notifications** to inform you when defined network events occur
- Choose the **style** that fits you the most, including custom themes support

## Docker

Run Eltzone in a browser via noVNC:

```bash
docker compose up -d --build
```

Then open [http://localhost:6080](http://localhost:6080) in your browser.

## Troubleshooting

### Missing dependencies

Most errors that may arise are likely due to your system missing required dependencies
to correctly analyze a network adapter.

### Rendering problems

If the interface glitches or icons appear black, set an environment variable to switch to the CPU renderer:

```sh
ICED_BACKEND=tiny-skia
```

## License

MIT OR Apache-2.0
