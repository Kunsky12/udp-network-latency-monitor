# UDP Latency Monitor

A minimal UDP echo server built with Node.js. It listens for incoming UDP packets and immediately reflects them back to the sender — useful for latency testing, network diagnostics, and game client connectivity checks.

---

## How It Works

1. A UDP socket is created and bound to port **9000**
2. Any packet received is sent straight back to the originating address and port
3. No processing, no state — pure echo

---

## Getting Started

### Prerequisites

- Node.js v14+

### Installation

```bash
git clone https://github.com/your-org/udp-echo-server.git
cd udp-echo-server
npm install
```

### Running

```bash
node index.js
```

The server binds to **UDP port 9000** on all interfaces.

---

## Testing

You can test it with `netcat`:

```bash
echo "ping" | nc -u 127.0.0.1 9000
```

Or with Node.js:

```js
const dgram = require('dgram');
const client = dgram.createSocket('udp4');

client.send('ping', 9000, '127.0.0.1', () => {
  client.on('message', (msg) => {
    console.log('Echo:', msg.toString()); // → "ping"
    client.close();
  });
});
```

---

## Use Cases

- **Game client connectivity checks** — verify a client can reach the server before establishing a full session
- **Network latency measurement** — measure round-trip time over UDP
- **Firewall / NAT testing** — confirm UDP traffic is passing through correctly

---

## License

ISC
