# Credits

## Original work

`grow-coach` consolidates and adapts skills from
[grokbot-executive-coach](https://github.com/yanqingcheng/grokbot-executive-coach)
by **Yanqing Cheng** (MIT, Copyright (c) 2026 Yanqing Cheng).

| grow-coach reference | Original skills (source repo `skills/<name>`) |
|----------------------|-----------------------------------------------|
| `references/session-flow.md` | [`coaching-session`](https://github.com/yanqingcheng/grokbot-executive-coach/tree/main/skills/coaching-session), [`choose-coaching-subject`](https://github.com/yanqingcheng/grokbot-executive-coach/tree/main/skills/choose-coaching-subject), [`pivot-coaching-subject`](https://github.com/yanqingcheng/grokbot-executive-coach/tree/main/skills/pivot-coaching-subject) |
| `references/listening-moves.md` | [`coaching-working-map`](https://github.com/yanqingcheng/grokbot-executive-coach/tree/main/skills/coaching-working-map), [`say-it-back`](https://github.com/yanqingcheng/grokbot-executive-coach/tree/main/skills/say-it-back), [`broaden`](https://github.com/yanqingcheng/grokbot-executive-coach/tree/main/skills/broaden), [`make-distinct`](https://github.com/yanqingcheng/grokbot-executive-coach/tree/main/skills/make-distinct), [`stay-with`](https://github.com/yanqingcheng/grokbot-executive-coach/tree/main/skills/stay-with) |
| `references/real-point.md` | [`getting-to-the-real-point`](https://github.com/yanqingcheng/grokbot-executive-coach/tree/main/skills/getting-to-the-real-point), [`real-point-focusing`](https://github.com/yanqingcheng/grokbot-executive-coach/tree/main/skills/real-point-focusing), [`real-point-crux`](https://github.com/yanqingcheng/grokbot-executive-coach/tree/main/skills/real-point-crux), [`real-point-trust-dance`](https://github.com/yanqingcheng/grokbot-executive-coach/tree/main/skills/real-point-trust-dance) |
| `references/grow-question-bank.md` | [`questions-goal`](https://github.com/yanqingcheng/grokbot-executive-coach/tree/main/skills/questions-goal), [`questions-reality`](https://github.com/yanqingcheng/grokbot-executive-coach/tree/main/skills/questions-reality), [`questions-options`](https://github.com/yanqingcheng/grokbot-executive-coach/tree/main/skills/questions-options), [`questions-will`](https://github.com/yanqingcheng/grokbot-executive-coach/tree/main/skills/questions-will), [`questions-transfer`](https://github.com/yanqingcheng/grokbot-executive-coach/tree/main/skills/questions-transfer) |
| `references/strategy-coaching.md` | [`strategy-coaching`](https://github.com/yanqingcheng/grokbot-executive-coach/tree/main/skills/strategy-coaching) |
| `references/leadership-lens.md` | [`leadership-lens-questions`](https://github.com/yanqingcheng/grokbot-executive-coach/tree/main/skills/leadership-lens-questions), [`leadership-questions-situate`](https://github.com/yanqingcheng/grokbot-executive-coach/tree/main/skills/leadership-questions-situate), [`leadership-questions-gauge`](https://github.com/yanqingcheng/grokbot-executive-coach/tree/main/skills/leadership-questions-gauge), [`leadership-questions-exit`](https://github.com/yanqingcheng/grokbot-executive-coach/tree/main/skills/leadership-questions-exit), [`leadership-questions-delivery`](https://github.com/yanqingcheng/grokbot-executive-coach/tree/main/skills/leadership-questions-delivery) |

## What changed

- Version 1.3.0 adds citations at the point of each claim. Each named method, model, framework, quote, or figure names its work (author, title, year) and links to a numbered entry in `references/sources.md`. The coach maturity levels are credited to Clutterbuck and Megginson (2011), and the caution on rigid goals to Clutterbuck and Megginson (2009) with David, Clutterbuck and Megginson (2013). It also adds rules for mentor mode, asks the commitment check one question at a time, adds a check-in date, and adds a citation check to `scripts/validate.sh`.

- The source repo has 23 skills. Six local skills merged them. They became one skill (`SKILL.md`) with reference files.
  Version 1.0.0 had five reference files. Version 1.1.0 added the leadership lens and a skill map taken from the source README.
  Version 1.2.0 added nine reference files of researched background (see below), extra questions in the question bank, and a bibliography.
- `references/skill-map.md` keeps the "when you would reach for it" table and the "How coaching is shaped" note from the source [README](https://github.com/yanqingcheng/grokbot-executive-coach#skills-23). The install steps for the source platform are not kept.
- Links to the original platform were rewritten as relative links between the reference files.
- Platform-specific instructions were removed. The text now works for any topic and any coachee.
- The core `SKILL.md` adds a coaching stance: no advice, an opt-in "mentor mode", a commitment check
  (what, by when, confidence 1-10, obstacles, who will know), and an end recap that is saved only with consent.

## Skills folded in for version 1.2.0

Version 1.2.0 added research and three more skills as sources of ideas. Each upstream repository was opened first and its licence read. The text was summarised and rewritten in new words. Where the structure follows an upstream skill closely, its notice is kept below.

| grow-coach file | Source | Licence |
|-----------------|--------|---------|
| `references/session-prep-and-cycles.md` (prep sheet, five-stage cycle, practice design, feedback rhythm, GROW and PDCA, audit) | [`coaching-models`](https://github.com/andrewluxem/coaching-models/tree/main/skills/coaching-models) by Andrew Luxem | MIT |
| `references/grow-question-bank.md` additions, `references/pitfalls-and-scope.md` (pitfalls, when not to use GROW), `references/will-and-follow-through.md` (low-commitment handling, follow-up script) | [`apply-grow-coaching`](https://github.com/jeffreytse/grimoire-core/tree/main/skills/business/leadership/skills/apply-grow-coaching) by Jeffrey Tse (grimoire-core) | MIT |
| `references/will-and-follow-through.md` (WOOP, if-then plans, accountability table), `references/pitfalls-and-scope.md` (scope, safety, AI honesty), `references/grow-question-bank.md` additions | [`coaching-frameworks`](https://github.com/Muvon/octomind-tap/tree/master/skills/coaching-frameworks) by Muvon (octomind-tap, branch `master`) | Apache-2.0 |
| `references/coaching-models.md`, `references/choosing-a-method.md`, `references/evidence.md`, `references/examples.md`, `references/grow-background.md` | Original synthesis of the published sources in [SOURCES.md](SOURCES.md), and research compiled by Dmitry Kostyuk | MIT (this project) |

### MIT notices (kept because the structure follows these skills)

> MIT License. Copyright (c) 2026 Jeffrey Tse. Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions: The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software. THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
> (grimoire-core, <https://github.com/jeffreytse/grimoire-core/blob/main/LICENSE>)

> MIT License. Copyright (c) 2026 Andrew Luxem. The same permission notice and warranty disclaimer as above apply.
> (coaching-models, <https://github.com/andrewluxem/coaching-models/blob/main/LICENSE>)

### Apache-2.0 notice (Muvon coaching-frameworks)

The `coaching-frameworks` skill is licensed under the [Apache License 2.0](licenses/Apache-2.0.txt). The upstream repository gives the licence text but no named copyright holder inside it; the skill belongs to Muvon ([muvon.io](https://muvon.io)).

NOTICE. grow-coach contains ideas and structure derived from the `coaching-frameworks` skill in [Muvon/octomind-tap](https://github.com/Muvon/octomind-tap/tree/master/skills/coaching-frameworks). Changes: the text was summarised and rewritten in new words (it is not a copy); the content was split across the reference files named in the table above; the worked examples were replaced by new examples in other domains; Octomind-specific rules and settings were removed; the figures were re-checked at the primary papers; one unverified claim was not carried over. The same text is in [NOTICE](NOTICE), and a copy of the licence is in [licenses/Apache-2.0.txt](licenses/Apache-2.0.txt) (both also ship inside the skill folder). This notice does not imply that Muvon endorses grow-coach.

### What was not carried over

Claims in the upstream skills that could not be verified are left out. Examples: that coaching was the number one manager behavior in every Google survey, that GROW was formalised at McKinsey, and that people follow through three to four times more on self-generated solutions. See [SOURCES.md](SOURCES.md).

## Research compiled by Dmitry Kostyuk

The models, evidence, and "choosing a method" references also draw on research compiled by Dmitry Kostyuk. It profiles 18 coaches and thinkers, compares methods and operating systems, and reviews five meta-analyses. Its Works cited are in [SOURCES.md](SOURCES.md) as public citations. Figures were checked at the primary papers where possible, and marked "reported" where not.

## Trademark notice

GROW™ is a trademark of Performance Consultants. This project is independent and is not endorsed by Performance Consultants. It describes the widely published Goal-Reality-Options-Will structure, with attribution, in its own words. It does not claim any licence to the GROW™ name, logo, or training materials. Performance Consultants state on their [GROW model guide](https://www.performanceconsultants.com/resources/the-grow-model/) that using the original GROW™ model and its associated copyrighted materials needs a licence from them. If you need that, ask them.

## Packaging

Packaged for many agent harnesses by **Dmitry Kostyuk**.

## Ideas credited by the original skills

These works are credited only. None is reproduced.

- Jon Berger, *What Happens When You Are Not In The Room* - strategy structure (goal, challenge, approach). https://www.jonbergerleadership.com/home
- Eugene Gendlin, *Focusing* - the focusing section.
- CFAR and rationality-community write-ups on load-bearing beliefs and [double crux](https://www.lesswrong.com/w/double-crux).
- Bruce Ecker et al., *Unlocking the Emotional Brain* (ABC123V) - the trust dance section.
- Malcolm Ocean, Internal Trust Dancing / NNTD - https://malcolmocean.com/2021/08/internal-trust-dancing-date-scheduling-cancelling/
- GROW model: Graham Alexander, Alan Fine, Sir John Whitmore and colleagues (as popularized in *Coaching for Performance*).
