# interpret-curl (CLI + Skill) / (CLI + Skill)

## RO

### Descriere
`interpret-curl` transformă răspunsuri JSON (de la `curl` sau alte API-uri) într-un tabel clar, afișat în terminal. Este gândit pentru utilizare rapidă în fluxuri de lucru cu OpenCode deja instalat, mai ales pentru interogări ANAF (CUI / TVA), dar poate fi extins și pentru alte API-uri JSON.

### Ce include
- `install_interpret_curl_in_opencode.sh` — instalare automată (CLI + skill) pentru OpenCode
- `bin/interpret-curl` — scriptul CLI
- `bin/interpret-curl-bigpickle` — wrapper care rulează prin OpenCode cu modelul Big Pickle doar pe durata execuției
- `SKILL.md` — instrucțiunile skill-ului pentru agent/OpenCode
- `README.1st` — ghid de instalare (RO/EN, instalarea primul lucru) + cerințe

### Cerințe
- OpenCode deja instalat (`opencode` în `PATH`)
- `bash`, `curl`, `jq`, `unzip`

### Instalare (OpenCode deja instalat)
Vezi `README.1st` pentru pașii completi. Varianta rapidă:

```bash
chmod +x ./install_interpret_curl_in_opencode.sh
./install_interpret_curl_in_opencode.sh
```

### Utilizare concretă
CLI direct:
```bash
CUI=14399840
interpret-curl --cui "$CUI"
```

În OpenCode, folosind Big Pickle doar pe durata execuției (apoi revii automat la modelul anterior din sesiunea ta, deoarece rularea este separată):
```bash
CUI=14399840
opencode run --model opencode/big-pickle "Folosește @interpret-curl pentru CUI $CUI și afișează rezultatul ca tabel."
```

Sau direct (CUI în comandă / wrapper):
```bash
opencode run --model opencode/big-pickle "Folosește @interpret-curl pentru CUI 14399840 și afișează rezultatul ca tabel."
# sau
interpret-curl-bigpickle --cui 14399840
```

### Ce face skill-ul (`SKILL.md`)
Skill-ul oferă agentului instrucțiuni reproducibile pentru a:
- prelua JSON dintr-un răspuns API (direct sau din stdin),
- extrage câmpuri relevante cu `jq`,
- afișa rezultatul într-un format tabelar ușor de citit.

---

## EN

### Description
`interpret-curl` turns JSON responses (from `curl` or other APIs) into a clean, readable terminal table. It is designed for quick use in workflows where OpenCode is already installed, especially for ANAF lookups (Romanian company CUI / VAT), but it can be adapted for other JSON APIs.

### What's included
- `install_interpret_curl_in_opencode.sh` — automatic installer (CLI + skill) for OpenCode
- `bin/interpret-curl` — CLI script
- `bin/interpret-curl-bigpickle` — wrapper that runs through OpenCode using Big Pickle only for the execution duration
- `SKILL.md` — skill instructions for the agent/OpenCode
- `README.1st` — installation guide (RO/EN, installation first) + requirements

### Requirements
- OpenCode already installed (`opencode` in `PATH`)
- `bash`, `curl`, `jq`, `unzip`

### Installation (OpenCode already installed)
See `README.1st` for full steps. Quick version:

```bash
chmod +x ./install_interpret_curl_in_opencode.sh
./install_interpret_curl_in_opencode.sh
```

### Concrete usage
Direct CLI:
```bash
CUI=14399840
interpret-curl --cui "$CUI"
```

In OpenCode, using Big Pickle only for the execution duration (then you automatically return to your previous model in your session because this is a separate run):
```bash
CUI=14399840
opencode run --model opencode/big-pickle "Use @interpret-curl for CUI $CUI and show the result as a table."
```

Or directly (CUI in command / wrapper):
```bash
opencode run --model opencode/big-pickle "Use @interpret-curl for CUI 14399840 and show the result as a table."
# or
interpret-curl-bigpickle --cui 14399840
```

### What the skill does (`SKILL.md`)
The skill gives the agent reproducible instructions to:
- read JSON from an API response (directly or via stdin),
- extract key fields with `jq`,
- print the result as an easy-to-read table.
