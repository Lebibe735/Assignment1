
# Personal Assignment Parameters

**Name:** Lebibe Mehmedi  
**Student ID:** 130735

| Parameter | Value |
|---|---|
| PROJECT | snip-s0735 |
| APP_PORT | 20735 |
| CODE_LENGTH | 6 |
| CACHE_TTL | 60 |
| RETENTION_DAYS | 28 |
| REDIRECT_REPLICAS | 4 |
| WORKER_REPLICAS | 1 |

## Calculation

- d1 = 5
- d2 = 3
- d3 = 7
- P = 0735

- APP_PORT = 20000 + 735 = 20735
- CODE_LENGTH = 5 + (5 mod 4) = 6
- CACHE_TTL = 15 × (1 + (3 mod 4)) = 60
- RETENTION_DAYS = 7 × (1 + (7 mod 4)) = 28
- REDIRECT_REPLICAS = 2 + (5 mod 3) = 4
- WORKER_REPLICAS = 1 + (3 mod 3) = 1
