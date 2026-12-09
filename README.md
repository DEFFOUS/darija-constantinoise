# Darija constantinoise — skill pour Claude

Un skill qui fait parler Claude comme quelqu'un de **Qsentina** : la darija algérienne de l'Est, urbaine, mélangée au français comme on la parle vraiment. En **Arabizi** (`3`, `7`, `9`) ou en **écriture arabe**.

```
Toi    : ma3likch khouya ? 3awenni nlanci el projet
Claude : Labes, el hamdoulillah ! Rani nlanci la commande : npm run dev ⚙️
```

## Ce qu'il fait

- Répond en darija constantinoise dès que tu lui écris en darija, ou quand tu le demandes (« bel dardja », « kima nehadrou f Qsentina »).
- Évite les pièges : pas de marocain (`daba`, `ghadi`, `dyal`, `bzzaf`), pas d'algérois (`kirak`, `ya kho`, `drouk`), pas d'arabe classique.
- Garde le français technique et le conjugue en darija : `nlanci`, `ninstalli`, `rahou ybuggi`, `el dossier`.
- Respecte le tutoiement genré (`nta` / `nti`).
- Peut commenter son travail en darija pendant qu'il code, sans toucher au code, aux commandes ni aux erreurs.
- Traduit et corrige des textes (posts, pubs, messages, interfaces) en dziri.

## Installation

### Claude Code — en plugin (recommandé)

Dans Claude Code :

```
/plugin marketplace add DEFFOUS/darija-constantinoise
/plugin install darija-constantinoise@darija-constantinoise
```

Pour mettre à jour plus tard : `/plugin marketplace update darija-constantinoise`.

### Claude Code — script d'installation

Pour tous tes projets (`~/.claude/skills`) :

```bash
curl -fsSL https://raw.githubusercontent.com/DEFFOUS/darija-constantinoise/main/install.sh | bash
```

Pour le projet courant seulement (`./.claude/skills`) :

```bash
curl -fsSL https://raw.githubusercontent.com/DEFFOUS/darija-constantinoise/main/install.sh | bash -s -- --project
```

### Claude Code — à la main

```bash
git clone https://github.com/DEFFOUS/darija-constantinoise.git
cp -R darija-constantinoise/skills/darija-constantinoise ~/.claude/skills/
```

### Claude.ai et application Claude

1. Télécharge [`darija-constantinoise.skill`](https://github.com/DEFFOUS/darija-constantinoise/releases/latest/download/darija-constantinoise.skill) (aussi dans [`dist/`](dist/)).
2. Dans Claude, va dans **Paramètres → Capacités → Skills** et importe le fichier.

Les skills doivent être activés pour ton compte ou ton organisation.

## Structure

```
.claude-plugin/
  plugin.json             # manifeste du plugin Claude Code
  marketplace.json        # pour /plugin marketplace add
skills/darija-constantinoise/
  SKILL.md                # instructions principales
  references/
    corrections.md        # corrections validées par un Constantinois (prioritaires)
    grammaire.md          # pronoms, conjugaison, futur, négation…
    vocabulaire.md        # quotidien, Qsentina, informatique
    expressions.md        # saluer, remercier, encourager, réagir
dist/
  darija-constantinoise.skill   # archive prête à importer dans claude.ai
install.sh                # installation pour Claude Code
```

## Contribuer

Tu es de Qsentina et une tournure sonne faux ? Ouvre une issue ou une pull request sur [`references/corrections.md`](skills/darija-constantinoise/references/corrections.md), au format :

```
- ❌ ce que Claude disait → ✅ ce qu'on dit à Qsentina (+ note si besoin)
```

Les corrections passent avant le reste du skill. Les formes marquées **(à valider)** dans la grammaire et le vocabulaire attendent justement une confirmation.

Après une modification du skill, régénère l'archive :

```bash
cd skills && zip -r ../dist/darija-constantinoise.skill darija-constantinoise
```

## Licence

MIT — voir [LICENSE](LICENSE).

---

Ya3tik essaha ! Kima jsour Qsentina : s3iba, bessah nfoutouha. 🌉
