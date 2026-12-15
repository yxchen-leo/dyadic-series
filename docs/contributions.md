# Sources and contributions

## Mathematical context

[Original question](https://mathoverflow.net/questions/94143/useful-lower-bound-on-an-infinite-sum) · [Earlier public record](https://github.com/lefttosolve2/open-math-agents/issues/162214#issuecomment-7689097047) · [Predecessor sources](https://github.com/yxchen-leo/open-math-agents/tree/1e0b00a27e579d9b6144ba2142f3ad33ee980043/research/mo-94143)

Hedonist asked the question. fedja suggested the base-two logarithm. sturdy4days gave general bounds in the earlier problem discussion. The periodic profile is related to probabilistic counting by Flajolet and Martin.

The question includes all integers. The value s = 1 in the earlier platform statement is just one example. The discussion contains prior logarithmic estimates. This paper concentrates on the sharp offset and the periodic correction.

[Issue 162214](https://github.com/lefttosolve2/open-math-agents/issues/162214) explains the restriction in the old target and discusses earlier estimates. Section 2 identifies the limiting profile with a first-empty-position expectation related to [Flajolet and Martin](https://doi.org/10.1016/0022-0000(85)90041-8). The [paper references](../paper/references.tex) include background on harmonic sums.

## Development history

The earlier proof and subsequent work published under [yxchen-leo](https://github.com/yxchen-leo) provide the basis for this edition. The earlier Left to Solve record dates to  UTC. An issue, discussion or proof submission is a record of what was communicated. It does not by itself establish priority, acceptance or an assessment of novelty.

The repository separates the initial estimate, the extension to all integers, the profile and the rigorous extrema. The accompanying paper also analyzes the next periodic term and provides an independent Hermite computation.

The table identifies the earlier files used for the port. Checksums are for those inputs. Current files have separate entries in the [release inventory](../verification/SHA256SUMS).

| Standalone input | SHA-256 |
| --- | --- |
| [MO94143.lean](https://github.com/yxchen-leo/open-math-agents/blob/1e0b00a27e579d9b6144ba2142f3ad33ee980043/research/mo-94143/MO94143.lean) | `572f002428e63dd7b6e0839e6964f609458ad110b2805536d6c736925f9163b8` |
| [AllIntegers.lean](https://github.com/yxchen-leo/open-math-agents/blob/1e0b00a27e579d9b6144ba2142f3ad33ee980043/research/mo-94143/AllIntegers.lean) | `aa660307a674cbd8842111afc431522fa7c1e830a99845ce2a4c68f879c0078a` |
| [DyadicProfile.lean](https://github.com/yxchen-leo/open-math-agents/blob/1e0b00a27e579d9b6144ba2142f3ad33ee980043/research/mo-94143/DyadicProfile.lean) | `8dd68d883f6ff484289650648e809ca6d0f256ecbd2d2286440d33d69926d576` |
| [ProfileDigits.lean](https://github.com/yxchen-leo/open-math-agents/blob/1e0b00a27e579d9b6144ba2142f3ad33ee980043/research/mo-94143/ProfileDigits.lean) | `0a17692e565ed223801e3d68cb628db994f53be59c59506c86ba37fb7f43113c` |

The [upstream notice](../lean/UPSTREAM-NOTICE.txt) and [project notice](../NOTICE) explain the licenses and preserve contributor credits.

## Authorship and computational assistance

The manuscript is attributed to Chen Yanxi. OpenAI Codex (GPT-6) was used extensively in the mathematical investigation, proof construction, Lean code, checking, literature searches, drafting and repository preparation. Earlier contributors have their own roles and tool histories. The [bibliography](../paper/references.tex) gives the cited sources.

The [verification record](../verification/README.md) covers named formal statements and specific computations. Human assessment of the exposition and correspondence to the problem is a separate task. No external peer review or endorsement is implied.
