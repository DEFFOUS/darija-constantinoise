# Darija constantinoise — skill ta3 Claude

Skill ykhalli Claude yahder kima wa7ed men **Qsentina** : darija ta3 ech-cherq, ta3 el mdina, mkhelta bel français kima nehadrou bessah. B **l'Arabizi** (`3`, `7`, `9`) wella bel **7rouf el 3arbiya**.

```
Ntouma : ma3likch khouya ? 3awenni nlanci el projet
Claude : Labes, el hamdoulillah ! Rani nlanci la commande : npm run dev ⚙️
```

## Wach ydir

- Yjaweb bel darija ta3 Qsentina ki tektboulou bel darija, wella ki tetelbouh (« bel dardja », « kima nehadrou f Qsentina »).
- Yeb3ed 3la les pièges : ma kayench el marocain (`daba`, `ghadi`, `dyal`, `bzzaf`), ma kayench l'algérois (`kirak`, `ya kho`, `drouk`), w ma kayench el fos7a.
- Ykhalli el français ta3 el technique kima rahou, w yconjugih bel darija : `nlanci`, `ninstalli`, `rahou ybuggi`, `el dossier`.
- Yferreq bin `nta` w `nti`.
- Yeqder yahki wach rahou ydir bel darija ki ycodi, bla ma ymess el code, les commandes wella les erreurs.
- Ytarjem w ysahhah les textes (posts, pubs, messages, interfaces) bel dziri.

## L'installation

### Claude Code — en plugin (hada howa el khir)

F Claude Code :

```
/plugin marketplace add DEFFOUS/darija-constantinoise
/plugin install darija-constantinoise@darija-constantinoise
```

Ila thebbou tmettiw à jour mba3d : `/plugin marketplace update darija-constantinoise`.

### Claude Code — b el script

L kamel les projets ta3kom (`~/.claude/skills`) :

```bash
curl -fsSL https://raw.githubusercontent.com/DEFFOUS/darija-constantinoise/main/install.sh | bash
```

Ghir l el projet li rakom fih (`./.claude/skills`) :

```bash
curl -fsSL https://raw.githubusercontent.com/DEFFOUS/darija-constantinoise/main/install.sh | bash -s -- --project
```

### Claude Code — b yeddkom

```bash
git clone https://github.com/DEFFOUS/darija-constantinoise.git
cp -R darija-constantinoise/skills/darija-constantinoise ~/.claude/skills/
```

### Claude.ai w l'application Claude

1. Téléchargiw [`darija-constantinoise.skill`](https://github.com/DEFFOUS/darija-constantinoise/raw/main/dist/darija-constantinoise.skill) (rahou f [`dist/`](dist/)).
2. F Claude, rouhou l **Paramètres → Skills** w importiw el fichier.

Lazem les skills ykounou activés f el compte wella f l'organisation ta3kom.

## La structure

```
.claude-plugin/
  plugin.json             # el manifeste ta3 el plugin Claude Code
  marketplace.json        # ta3 /plugin marketplace add
skills/darija-constantinoise/
  SKILL.md                # les instructions el kbar
  references/
    corrections.md        # corrections validés men 3and wa7ed men Qsentina (homa louwlin)
    grammaire.md          # les pronoms, la conjugaison, el futur, la négation…
    vocabulaire.md        # el quotidien, Qsentina, l'informatique
    expressions.md        # tsellem, tchkor, tchaje3, tréagi
dist/
  darija-constantinoise.skill   # l'archive wajda bech timportiwha f claude.ai
install.sh                # l'installation ta3 Claude Code
```

## T3awnouna

Ntouma men Qsentina w kayen kelma ma tsounich mlih ? Hellou issue wella pull request 3la [`references/corrections.md`](skills/darija-constantinoise/references/corrections.md), b had el format :

```
- ❌ wach kan yqoul Claude → ✅ wach nqoulou f Qsentina (+ note ila lazem)
```

Les corrections yfoutou qbel kamel el skill. Les formes li fihom **(à valider)** f la grammaire w el vocabulaire rahom ysennaw confirmation.

Ki tbeddlou el skill, régénériw l'archive :

```bash
cd skills && zip -r ../dist/darija-constantinoise.skill darija-constantinoise
```

## La licence

MIT — chofou [LICENSE](LICENSE).

---

Ya3tikom essaha ! Kima jsour Qsentina : s3iba, bessah nfoutouha. 🌉
