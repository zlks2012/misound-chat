# MISOUND v2.0.0

Room feature update.

## Included

All v1.0.0 capabilities, plus:

- Ban-all now covers every member in the room, including members not seated.
- Room visibility switch posts a concrete system message: 公开 / 仅凭房号 / 隐身房间.
- Hand-raise state resets automatically after the member takes a seat.
- Lock and visibility control toasts are confirmed by server-synchronized state instead of stale local state.

## Verified

- `node --check server.js` passes.
- WebSocket regression suite: 11/11 pass (room create, join, seat ops, ban/unban, chat interception, all-down).
- Live checks: `wss://zwj.76jh.com/chat/ws` handshake and room list frame, site pages return `200`.

## Files

- `misound-chat-v2.0.0-source.zip`: full public source and design assets.
- `misound-chat-v2.0.0-site-deploy.zip`: deployment-ready site without TLS private keys.
