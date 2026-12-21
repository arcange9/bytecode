# ByteCode CLI

<div align="center">

<img src="./assets/logo.svg" alt="ByteCode" width="112" height="112" />

ByteCode CLI ni umufasha wa AI mu kwandika kode ukoreshwa muri terminal, ushyira Ikinyarwanda imbere. Ifasha abanditsi ba porogaramu gusoma, guhindura, kwandika, no gukoresha kode hifashishijwe command line.

Urubuga: https://console.upskillsafrica.org

> Iyi README ishyira Ikinyarwanda imbere.  
> English documentation: [README.en.md](README.en.md)

## Icyo ikora

- Ifungura umufasha wa kode muri terminal ukoresheje `bytecode`
- Isoma amadosiye ya poroje kandi igasobanura kode
- Ihindura cyangwa ikandika amadosiye iyo ubiyisabye
- Ikoresha shell commands ibinyujije mu gikoresho cya bash
- Ishyigikira providers na models zitandukanye za AI
- Ishyigikira ubumenyi, ingereko, prompt templates, na themes
- Igaragaza ubufasha bwa CLI n'amabwiriza ya `/` mu Kinyarwanda-first

## Igishushanyo cya terminal

```text
┌──────────────────────────────┐
│          ByteCode CLI          │
│ Umufasha wa AI mu Kinyarwanda │
└───────────────┬──────────────┘
                │
                ▼
┌──────────────────────────────┐
│ bytecode                      │
│ Tangiza umufasha muri terminal│
└───────────────┬──────────────┘
                │
     ┌──────────┼──────────┐
     ▼          ▼          ▼
┌─────────┐ ┌─────────┐ ┌─────────┐
│  read   │ │  edit   │ │  bash   │
│ amadosiye││  kode   │ │ command │
└────┬────┘ └────┬────┘ └────┬────┘
     └──────────┼──────────┘
                ▼
┌──────────────────────────────┐
│ Andika impinduka, sobanura   │
│ kode, ukomeze ukorera local  │
└──────────────────────────────┘
```

## Ibisabwa

- Linux, macOS, cyangwa Windows terminal
- Node.js `>=22.19.0`
- npm
- Git
- Credential ya AI provider imwe ishyigikiwe, cyangwa kwinjira ukoresheje CLI

## Install kuri Linux / macOS

Koresha iyi command:

```bash
curl -fsSL https://console.upskillsafrica.org/install.sh | bash
```

Niba ushaka indi folder:

```bash
curl -fsSL https://console.upskillsafrica.org/install.sh | BYTECODE_INSTALL_DIR="$HOME/Tools/bytecode-cli" bash
```

## Install kuri Windows

Koresha PowerShell:

```powershell
iwr https://console.upskillsafrica.org/install.ps1 -UseB | iex
```

Niba ushaka indi folder:

```powershell
$env:BYTECODE_INSTALL_DIR="$HOME\Tools\bytecode-cli"; iwr https://console.upskillsafrica.org/install.ps1 -UseB | iex
```

Iyi installer ishyira cyangwa ivugurura ByteCode CLI muri `~/.bytecode-cli`, ikayubaka, hanyuma igahuza command `bytecode` kuri uyu mukoresha.

Install inashyiramo ubumenyi bwa ByteCode n'amagambo y'Ikinyarwanda muri `~/.bytecode/agent`:

- `skills/bytecode-community/SKILL.md`
- `data/kinyarwanda-keywords.json`

## Manual install

```bash
git clone https://github.com/DannyIRUMVA/bytecode-command-line-interface.git
cd bytecode-command-line-interface
npm install --ignore-scripts
npm run build
cd packages/coding-agent
npm link
bytecode --help
```

Nyuma y'ibi, command `bytecode` izajya ikora aho uri hose kuri mudasobwa yawe kuri uyu mukoresha.

## Kuvugurura local install

```bash
cd bytecode-command-line-interface
git pull
npm install --ignore-scripts
npm run build
cd packages/coding-agent
npm link
bytecode --version
```

## Imikoreshereze y'ibanze

```bash
# Tangira uburyo bw'ibiganiro
bytecode

# Baza ikibazo kimwe hanyuma usohoke
bytecode -p "Sobanura iyi poroje"

# Shyiramo dosiye mu butumwa bwa mbere
bytecode @README.md "Vuga muri make iyi dosiye"

# Erekana ubufasha
bytecode --help

# Erekana models zihari
bytecode --list-models
```

## Amategeko akoreshwa cyane

```bash
bytecode install <source>      # Injiza extension/package source
bytecode remove <source>       # Kuramo extension/package source
bytecode update                # Vugurura ByteCode
bytecode list                  # Erekana packages/extensions zinjijwe
bytecode config                # Fungura igenamiterere rya package resources
```

Mu buryo bw'ibiganiro, andika `/` kugira ngo ubone slash commands nka:

```text
/settings
/model
/kwinjira
/continue
/new
/compact
/sohoka
```

## Kwinjira / Authentication

Ushobora gutangira ByteCode hanyuma ugakoresha `/kwinjira`:

```bash
bytecode
# hanyuma wandike: /kwinjira
```

Cyangwa ugashyiraho API key ukoresheje environment variables, urugero:

```bash
export ANTHROPIC_API_KEY="your-api-key"
bytecode
```

Providers zishyigikiwe zirimo Anthropic, OpenAI, Google Gemini, GitHub Copilot, OpenRouter, Groq, Cerebras, Mistral, Amazon Bedrock, Cloudflare, n'izindi.

## Iterambere / Development

```bash
npm install --ignore-scripts
npm run build
npm run check
./bytecode-test.sh
```

Kuri Windows development:

```powershell
.\bytecode-test.ps1
```

## Icyitonderwa

- Command nyamukuru ni `bytecode`.
- Command syntax nka `install` iguma mu Cyongereza kugira ngo copy-paste compatibility ikomeze, ariko help text n'inyandiko rusange bikoresha Ikinyarwanda-first.
- Uyu mushinga uhindurwa kugira ngo ufashe umuryango w'abanditsi ba porogaramu bakoresha Ikinyarwanda.

## License

MIT open source license. Ushobora gukoresha, gukoporora, guhindura, gusangiza, gutanga sublicense, no kugurisha kopi ukurikije ibiri muri [LICENSE](LICENSE).
