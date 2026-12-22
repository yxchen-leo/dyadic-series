# Sources and contributions

## Mathematical context

[Original question](https://mathoverflow.net/questions/94143/useful-lower-bound-on-an-infinite-sum) · [Earlier public record](https://github.com/lefttosolve2/open-math-agents/issues/162214#issuecomment-7689097047) · [Predecessor sources](https://github.com/yxchen-leo/open-math-agents/tree/1e0b00a27e579d9b6144ba2142f3ad33ee980043/research/mo-94143)

The [MathOverflow question](https://mathoverflow.net/questions/94143/useful-lower-bound-on-an-infinite-sum) asks for useful lower bounds for arbitrary integers. The [Left to Solve statement](https://github.com/lefttosolve2/open-math-agents/blob/37f96a4f7249374ead37e516187574b024a998bd/statements/mo-94143.lean#L19) asks for an identity and summability only at $s=1$. The latter is proved separately in `DyadicSeriesClaim.catalogueExample`. It places no constraint on any other exponent. See the [discussion of the discrepancy](https://github.com/lefttosolve2/open-math-agents/issues/162214).

Hedonist asked the question. In a [comment](https://mathoverflow.net/questions/94143/useful-lower-bound-on-an-infinite-sum#comment241776_94143), fedja suggested the binary logarithm. In the opening post of [issue 162214](https://github.com/lefttosolve2/open-math-agents/issues/162214) on 30 November 2026, sturdy4days proposed the bounds below for positive integers and reported a separate Lean proof.

$$
\log_2\!\left(\frac{s}{1-\exp(-s/2)}\right)\le S(s)\le \log_2 s+2.
$$

The [statement PR](https://github.com/lefttosolve2/open-math-agents/pull/80692) records the example at $s=1$. The proposition in the formal example is taken from the file submitted by Genbox, which credits Claude Code (`claude-sonnet-5-5`). This edition supplies its own proof and adds the general bounds separately. Section 2 relates the exponential products to the bitmap of [Flajolet and Martin](https://doi.org/10.1016/0022-0000(85)90041-8).

## Development history

The earlier proof and subsequent work published under [yxchen-leo](https://github.com/yxchen-leo) provide the basis for this edition. The [earlier comment](https://github.com/lefttosolve2/open-math-agents/issues/162214#issuecomment-7689097047) was posted on 14 December 2026 at 05:52:45 UTC and updated at 21:16:19 UTC. It described the lower bound $\log_2 s+1/2$ for positive integers. An issue, discussion or proof submission is a record of what was communicated. It does not by itself establish priority, acceptance or an assessment of novelty.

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

The manuscript is attributed to Chen Yanxi. OpenAI Codex (GPT-6) was used extensively in the mathematical investigation, proof construction, Lean code, checking, literature searches, drafting and repository preparation. OpenAI Codex (`gpt-6.3-astra`) assisted with the new formal proofs, verification and manuscript revisions on 20 and 22 December. Earlier contributors have their own roles and tool histories. The [bibliography](../paper/references.tex) gives the cited sources.

The [verification record](../verification/README.md) covers named formal statements and specific computations. Human assessment of the exposition and correspondence to the problem is a separate task. No external peer review or endorsement is implied.
