# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Abuku et al.’s Problem 42 on nimber domination under the enforce operator

## Original statement

    Let $A$ and $B$ be any jointly short impartial rulesets on a common set of positions $X$, and let $E=A\odot B$ be their enforce combination. Suppose $A$ dominates $B$, so that $O_E(x)=O_A(x)$ for every $x\in X$. Must the enforce nimber $G^E(x)$ equal the ordinary nimber $G_A(x)$ for every $x\in X$?

## Source or original work

    Tomoaki Abuku, Shun-ichi Kimura, Hironori Kiya, Urban Larsson, Indrajit Saha, Koki Suetsugu and Takahiro Yamashita, Enforce and selective operators of combinatorial games, arXiv:2311.01006v2 (24 August 2024). Published as International Journal of Game Theory 53 (2024), 1249–1273, DOI 10.1007/s00182-024-00910-6. §8, Problem 42, printed and PDF p. 23. [Problem 42](https://arxiv.org/pdf/2311.01006v2#page=23)

## Definitions and assumptions

    Each option map $f_R:X\to\mathcal P(X)$, for $R\in\{A,B\}$, assigns the same options to either player. Joint shortness means that from each starting position there is a finite bound on the length of every play that uses the union $f_A(z)\cup f_B(z)$ at each position $z$. Play is normal, so a player with no legal move loses. In $E$, the opponent chooses which of $f_A(x)$ and $f_B(x)$ is available before each move.
    
    The perfect-play outcome is $P$ if the previous player wins and $N$ if the player to move wins. In $A$, a position is $P$ exactly when all $A$-options are $N$. In $E$, a position is $P$ exactly when one of the two option sets consists entirely of $N$-positions of $E$. With $\operatorname{mex}(S)$ the least nonnegative integer outside $S$, the nimbers satisfy
    
    $$
    \begin{aligned}
    G_A(x)&=\operatorname{mex}\{G_A(y)\mid y\in f_A(x)\},\\
    G^E(x)&=\operatorname{mex}\bigl(\{G^E(y)\mid y\in f_A(x)\}\cap
      \{G^E(y)\mid y\in f_B(x)\}\bigr).
    \end{aligned}
    $$
