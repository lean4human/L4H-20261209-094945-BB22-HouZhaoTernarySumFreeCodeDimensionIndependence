# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hou–Zhao’s §4.2 question on dimension independence for ternary sum-free codes

## Original statement

    For integers $n\ge 2$ and $1\le s\le n-1$, put $V=\mathbb{F}_3^n$. A map $h\colon V\to V$ is $s$th-order sum-free if $\sum_{x\in A}h(x)\ne 0$ for every affine $s$-dimensional subspace $A$ of $V$.
    
    Let $A_s$ be a generator matrix of the ternary Reed–Muller code $R_3(2s-1,n)$, whose columns are indexed by $V$. This Reed–Muller code consists of the evaluations on $V$ of polynomials of total degree at most $2s-1$ and degree at most $2$ in each variable. Define $C_s(h)$ as the kernel over $\mathbb{F}_3$ of the parity-check matrix obtained by appending the $n$ coordinate rows of $h$ to $A_s$.
    
    For every such $n,s$ and every pair of $s$th-order sum-free maps $f,g\colon V\to V$, must $\dim_{\mathbb{F}_3} C_s(f)=\dim_{\mathbb{F}_3} C_s(g)$?

## Source or original work

    Xiang-dong Hou and Shujun Zhao, Further Results on Sum-Freedom of Binary and q-ary Functions, arXiv:2609.31489v1 (2026). DOI 10.48550/arXiv.2609.31489. §4.2, printed and PDF p. 14, first unnumbered question immediately after Theorem 4.6, dimension independence at q = 3. See also (1.1) on p. 1, (4.2) on p. 12, and (4.7) on p. 13.

## Definitions and assumptions

    Both maps use the same $n$ and $s$, with $n\ge 2$ and $1\le s\le n-1$. The sum runs over all points of each affine $s$-plane, including translates. The code uses one coordinate for every point of $V$, including zero. The only assumption on either map is $s$th-order sum-freedom.
