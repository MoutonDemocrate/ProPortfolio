---
layout: post
title: Final Year Project - Post-Quantum Cryptography
description: Six months on the post-quantum migration, with the Université de Sherbrooke and the Banque Nationale du Canada
image: assets/images/pqc_benchmarks.png
---

# Preparing a bank for cryptography that does not exist yet

{: style="text-align: justify" }
For my final year project at the ENSEEIHT, I spent **six months** working under the direction of **Marc Frappier** at the **Université de Sherbrooke**, in partnership with the **Banque Nationale du Canada**. The question was a simple one to ask and a hard one to answer: how does an institution that runs on RSA and elliptic curves move to **post-quantum cryptography** without breaking everything it already has?

## Formalising the transition

{: style="text-align: justify" }
Most of the work was about making the problem describable before making it solvable. That meant building a **cryptographic register** — an inventory of every algorithm, key and certificate in use — and expressing it as a **CBOM** (Cryptographic Bill of Materials) in the **CycloneDX** format. On top of that sat the questions that actually make a migration possible or impossible: **cryptographic agility**, **governance**, hidden protocol dependencies, key derivation, interbank keys, and the trust states of the **HSMs** holding the root of trust. I also modelled part of it as an **ontology** in Turtle, to reason about the relationships rather than just list them.

## Verifying the theory in Rust

{: style="text-align: justify" }
Theory on its own is hard to trust, so I built the applications that go with it in **Rust**: a document signing tool talking to a key **vault**, applied to a concrete use case — signing a university diploma — and a **benchmarking suite** built on **Criterion** to measure what the migration actually costs.

{: style="text-align: justify" }
The chart above is the result: key generation, signature and verification times for **RSA-2048**, **ECDSA-P256**, **ML-DSA-65** and **SLH-DSA-128f/s**. Note the units on each row — they are not the same, and that is the entire point. ML-DSA signs in under a millisecond where SLH-DSA-128s takes several seconds, which is exactly the kind of trade-off a migration plan has to be built around.
