# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The ordered orbit of five and its least period under the prime and factor pair rule

## Original statement

    For a positive integer $k$, define $F_k$ on integers $x\ge2$. If $x$ is prime, put $F_k(x)=kx+1$. If $x$ is composite, put
    $$F_k(x)=\min\{u+v:u,v\in\mathbb Z_{>0},\ uv=x\}.$$
    The same multiplier is used at every step. Write $F_k^t$ for iteration and $F_k^0(x)=x$.
    
    Set $a(i)=F_2^i(5)$ for integers $i\ge0$. Verify the following description of the orbit.
    
    The first eleven values are pairwise distinct and form the ordered block
    $$B=(5,11,23,47,95,24,10,7,15,8,6).$$
    From index $0$ through $66$ the list consists of six copies of $B$ followed by one more $5$.
    
    The first positive return to $5$ occurs at step $11$. Thus $a(11)=5$ and $a(j)\ne5$ for $1\le j<11$. The recurrence $a(i+11)=a(i)$ holds for every $i\ge0$, with least positive period $11$.

## Source or original work

    Chen Honghao lists the orbit and recurrence in OEIS A399797. Paolo Xausa contributed code for the repeated list. YizhiJiao proved the return at step eleven in Open Math Agents. The ordered entries and first return are additional requirements here.

## Definitions and assumptions

    The multiplier is two and the start is five. Factor pairs consist of two positive integers, possibly equal. Indices start at zero.
