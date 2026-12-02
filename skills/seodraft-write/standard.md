# The editorial standard

What the rules check on the body, and the habits that keep a draft from failing them. The numbers the rules hold every workspace to are in [Thresholds](#thresholds); the workspace skill repeats them next to the workspace settings. When a rule fails, its message names the sentence, the phrase or the count: fix what it names.

## Title and keyword

The term goes in the first 60 characters of the title and once in the intro. Rules: `keyword-title`, `keyword-intro`.

## Intro

Guidance: five to twelve sentences, inside the rule's range. Preview what the reader gets, then proof that you can deliver it (a real number, a credential, a result: one of your evidence pieces), then a second, specific preview of something further down. Close with one sentence that pushes into the first section. Rule: `intro-length`.

## Every H2 opens with the answer

The first sentence under each H2 answers the heading in one definitive sentence of six words or more. A question, a deferral to later, a reference back to an earlier section or a short fragment all fail. Qualify after you answer. This is the rule with the most value: an AI cites the self-contained passage, and most AI Overview citations come from the top third of a page. Rule: `answer-first`.

## Paragraphs and sentences

Guidance: one to three sentences per paragraph, inside the rule's range, with varied lengths: short, then long, then short. A page of identical sentences reads as machine-written. Rules: `paragraph-length`, `sentence-variety`. Write in the active voice.

## The tics the rules count

The rules return the exact phrase or sentence that fails. Fix that text.

- **Filler phrases.** Fixed expressions that occupy a sentence without adding a fact: openers about the present age, announcements that something is worth noting, stock verbs for exploring a subject, stock nouns for a revolution. Any hit fails as `filler-phrases`, in either language. Delete the phrase. If the sentence still stands, keep it. If it collapses, delete the sentence.
- **Contrastive negation.** A sentence that affirms one thing by denying another, in any of its shapes, including the one split over two sentences and the one whose affirmed half is a bare "yes". One per article is allowed, counting the title, the tldr and the H2s. A second one fails as `contrastive-negation`. Before you keep one, delete the negated half and read the sentence again. When the shorter sentence says the same thing, keep it shorter. Keep the contrast only where the reader believes the thing you deny, and name that belief with its number.
- **Hedging.** Words that withdraw a claim while making it. Past the hedging threshold, the rules advise `hedging`. State the claim, then its limit.
- **Closing maxims.** A paragraph ends on its last concrete fact. A closing line that restates the paragraph as a verdict adds nothing: write the fact or the procedure that produced the verdict, and let the reader draw it.
- **Mechanical triads.** Three adjectives, three examples, three clauses, every time. Vary the count.
- **Bold-label lists.** At most one list of "**Label**: text" bullets per article. Rule: `bold-list-pattern`.

Quoting a banned phrase still trips its rule: the rules match text, whatever the intent. An article about these tics quotes a fragment or describes the tic in its own words.

## Evidence in every section

Each main H2 carries a number, a name or a first-hand detail. A section with none of them is a section the reader already read somewhere else.

## Images

Where a screenshot, a chart or a table helps, write `![descriptive alt](image:slot-1)` on its own line and declare it in `brief.imageSlots`. The person uploads the image. Until then, the export drops the line.

## Table of contents

With `includeToc: true`, put a plain list of links to the H2s inside the intro, before the first heading. A heading of its own would open with a list, and the rules block that as `answer-first`. With `includeToc: false`, no list at all.

## Call to action

With `includeCta: true`, one call to action inside the closing section, after the next step. With `includeCta: false`, none.

## Internal links

Pick targets by topic (title, description, headings) from the articles in `review`, `approved` and `published`, never by slug similarity. Weave in at least `internalLinksMin` of them. Write each link as a relative path to the target's slug (`[words](/slug)`): an absolute URL to your own domain counts as external. When the workspace has no such article, `internal-links-min` fails and writing does not fix it: say so and invent no slug. When `get_post` carries `expectedLinks`, a spoke links to its hub and a hub to its spokes. Each one carries a `suggestion`: the words to link, from the searches the target already ranks for. It is advice, and no rule checks it.

## The closing

A specific heading that names the decision the article helps the reader make, then the next step, then one internal resource. A heading that only announces an ending fails as `generic-closing`. When the article reviewed ten tools, the closing narrows them to two. When it taught five tactics, it names the one to start with.

## Review before you save

Ten checks, on the text:

1. The term sits in the first 60 characters of the title and once in the intro.
2. The intro runs five to twelve sentences, with a preview, a proof and a second preview.
3. Each H2's first sentence answers the heading, definitively, in six words or more.
4. Each main section carries a number, a name or a first-hand detail.
5. No filler phrase. At most one contrastive negation, and it survives the delete test. No paragraph closes on a maxim.
6. Paragraphs run one to three sentences, and their lengths vary.
7. The closing names a decision, a next step and an internal resource.
8. Every declared image slot is in the body, and every slot in the body is declared.
9. The template differs from the last two articles with a brief, in any stage.
10. Internal links point to real slugs, chosen by topic.

## Thresholds

Global constants of the rules, the same for every workspace. A rule fails or advises when a draft crosses them.

- `evidenceTraceMinChars`: 25. An evidence text this long or longer, in characters, has to appear in the article.
- `evidenceMin`: 3. Pieces of accepted evidence a brief needs.
- `introMinSentences`: 3. Fewest sentences in the intro.
- `introMaxSentences`: 14. Most sentences in the intro.
- `answerMinWords`: 6. Fewest words in the sentence that opens each H2.
- `keywordTitleWindow`: 60. The term appears within this many characters of the title.
- `longTermWords`: 4. A term of this many words or more is matched in part.
- `longTermCoverage`: 0.7. Share of a long term's words the title carries.
- `thinContentWords`: 900. Fewer words than this is advised as thin.
- `paragraphMaxSentences`: 4. Most sentences in a paragraph before it is advised.
- `sentenceVarietyMinSentences`: 15. Sentences an article needs before their variety is measured.
- `sentenceVarietyMinStdev`: 4. Least spread of sentence lengths, in words.
- `boldListRatio`: 0.7. Share of bold-label bullets that makes a bold-label list.
- `boldListMinBullets`: 4. Fewest bullets a list needs to count.
- `hedgesPer1000Max`: 8. Most hedges per 1,000 words before it is advised.
- `contrastsMax`: 1. Contrastive negations allowed per article.
