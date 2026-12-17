# bitkoman — GPU-майнер RinCoin (RinHash)

🇷🇺 Русский | [🇬🇧 English below](#bitkoman--rincoin-rinhash-gpu-miner)

Готовый GPU-майнер монеты **RinCoin (RIN)**, алгоритм **RinHash**. Для Windows, с поддержкой NVIDIA, AMD и Intel. Размер порции подбирается автоматически под каждую карту.

> ⚠️ Это сборка с **закрытым исходным кодом** — в репозитории распространяется только готовый бинарник. Собрать из исходников нельзя, см. раздел «Лицензия».

## Что это и как работает

RinCoin использует алгоритм **RinHash**: цепочка **BLAKE3 → Argon2d → SHA3-256**. Майнер подключается к пулу по стандартному стратум-протоколу и перебирает хэши на GPU.

## Поддержка видеокарт

Сборка **OpenCL** — работает на NVIDIA GTX 1000+ (Pascal), AMD RX 470+ (GCN) и Intel.

Размер порции (`CHUNK`) подбирается автоматически и кэшируется в `tune_cache.json`.

## Как скачать и запустить

1. Нажми синюю кнопку **Code** вверху страницы → **zip** (в блоке «Download source code»). Скачается архив со всеми файлами.
   Или скачай по отдельности: [`bitkoman.exe`](https://gitlab.com/bitkoman-group/bitkoman_miner/-/raw/main/bitkoman.exe?inline=false) и [`start.bat`](https://gitlab.com/bitkoman-group/bitkoman_miner/-/raw/main/start.bat?inline=false).
2. Распакуй архив в любую папку. Рядом должны лежать `bitkoman.exe` и `start.bat`.
3. Открой `start.bat` в блокноте и впиши **свой** кошелёк RIN в строку `WALLET`.
4. Запусти `start.bat`.

В папке нужны только `start.bat` и `bitkoman.exe`.

### Настройки (в `start.bat`)

| Параметр | Назначение                                                        |
|----------|-------------------------------------------------------------------|
| `WALLET` | твой кошелёк RIN для выплат                                        |
| `WORKER` | имя воркера                                                        |
| `POOL`   | пул `host:port` (по умолчанию `eu.rplant.xyz:17148`)              |
| `CHUNK`  | `auto` (авто-подбор) или число                                    |
| `EXTRA`  | доп. флаги: `--no-tls`, `--devices 0,1`, `--batch 32768`, `--hpg 8` |

## Дев-фи (комиссия разработчика)

**Размер: 5 %.** Майнер часть времени майнит на кошелёк автора — примерно **5 минут из каждого цикла майнинга**, то есть около 5 % общего времени. Остальные 95 % времени добыча идёт на твой кошелёк.

Дев-фи **раскрыт честно**: факт переключения и его размер видно прямо в логе майнера во время работы. Он зашит в бинарник; снимать, блокировать или перенаправлять его запрещено лицензией.

## Антивирус

Бинарник **упакован** (защита кода от правки). Некоторые антивирусы могут **ложно** пометить упакованный `.exe`. Если это мешает — добавь файл в исключения антивируса. Проверить файл можно на VirusTotal.

## Лицензия

Проприетарное ПО с **закрытым исходным кодом**, © 2026 bitk0man. Бесплатный запуск бинарника для майнинга разрешён; реверс-инжиниринг, модификация, снятие дев-фи и продажа — запрещены. Полный текст — в файле [`LICENSE`](LICENSE).

---
Автор: [github.com/bitk0man](https://github.com/bitk0man)

<br>

# bitkoman — RinCoin (RinHash) GPU miner

[🇷🇺 Русский выше](#bitkoman--gpu-майнер-rincoin-rinhash) | 🇬🇧 English

A ready-to-run GPU miner for **RinCoin (RIN)**, algorithm **RinHash**. Windows, with NVIDIA, AMD and Intel support. Work size is tuned automatically per GPU.

> ⚠️ This is a **closed-source** build — only the compiled binary is distributed in this repository. It cannot be built from source; see the License section.

## What it is and how it works

RinCoin uses the **RinHash** algorithm: a **BLAKE3 → Argon2d → SHA3-256** chain. The miner connects to a pool over the standard stratum protocol and searches for hashes on the GPU.

## GPU support

**OpenCL** build — runs on NVIDIA GTX 1000+ (Pascal), AMD RX 470+ (GCN) and Intel.

The work size (`CHUNK`) is tuned automatically and cached in `tune_cache.json`.

## How to download and run

1. Click the blue **Code** button at the top of the page → **zip** (under "Download source code"). You get an archive with all files.
   Or download them separately: [`bitkoman.exe`](https://gitlab.com/bitkoman-group/bitkoman_miner/-/raw/main/bitkoman.exe?inline=false) and [`start.bat`](https://gitlab.com/bitkoman-group/bitkoman_miner/-/raw/main/start.bat?inline=false).
2. Extract the archive to any folder. `bitkoman.exe` and `start.bat` must be next to each other.
3. Open `start.bat` in a text editor and put **your own** RIN wallet in the `WALLET` line.
4. Run `start.bat`.

Only `start.bat` and `bitkoman.exe` are needed in the folder.

### Settings (in `start.bat`)

| Field    | Meaning                                                           |
|----------|-------------------------------------------------------------------|
| `WALLET` | your RIN payout wallet                                            |
| `WORKER` | worker name                                                       |
| `POOL`   | pool `host:port` (default `eu.rplant.xyz:17148`)                 |
| `CHUNK`  | `auto` (auto-tune) or a number                                    |
| `EXTRA`  | extra flags: `--no-tls`, `--devices 0,1`, `--batch 32768`, `--hpg 8` |

## Developer fee

**Fee: 5 %.** The miner mines to the developer's wallet for part of the time — about **5 minutes out of each mining cycle**, i.e. roughly 5 % of total time. The other 95 % goes to your wallet.

The fee is **openly disclosed**: the switch and its size are shown in the miner's log while it runs. It is built into the binary; blocking, disabling or redirecting it is prohibited by the license.

## Antivirus

The binary is **packed** (code-tampering protection). Some antivirus engines may raise a **false** positive on the packed `.exe`. If it gets in the way, add the file to your antivirus exclusions. You can scan the file on VirusTotal.

## License

Proprietary, **closed-source** software, © 2026 bitk0man. Running the binary for mining is free; reverse engineering, modification, removing the developer fee and selling are not allowed. Full text in [`LICENSE`](LICENSE).

---
Author: [github.com/bitk0man](https://github.com/bitk0man)
