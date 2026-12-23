# The ordered orbit of five and its least period under the prime and factor pair rule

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

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Cycles and escape in an iteration using primes and closest factor pairs

https://raw.githubusercontent.com/oeis/oeisdata/9b59c758280f870fb681f548fc4827e5ee2fc91c/seq/A399/A399797.seq

Paper 6b2b8e3348baa47a9b8b3f55 / 5 / root

SHA-256: a329a53eb7a3556013df3e9db35c034950da70d9e2f855ae85e2758348cc9d9f

Chen Honghao, OEIS A399797, revision sixty, lines two through five and eleven through twenty three. The orbit of five for multiplier two and its return.

%S A399797 5,11,23,47,95,24,10,7,15,8,6,5,11,23,47,95,24,10,7,15,8,6,5,11,23,47,
%T A399797 95,24,10,7,15,8,6,5,11,23,47,95,24,10,7,15,8,6,5,11,23,47,95,24,10,7,
%U A399797 15,8,6,5,11,23,47,95,24,10,7,15,8,6,5
%N A399797 Nontrivial cycle starting with 5 under the map: x -> A063655(x) if x is composite, x -> A072055(m) if x is the m-th prime.
%C A399797 The map operates on integers n >= 2. If n is composite, it is mapped to A063655(n). If n = p_m where p_m is the m-th prime, it is mapped to k*p_m + 1. This sequence corresponds to k=2 (via A072055(m)).
%C A399797 For k=1, it is observed that every starting integer n >= 2 eventually enters a cycle.
%C A399797 Conjecture 1: For k=2 (this sequence), every starting integer n >= 2 eventually enters this nontrivial cycle or the trivial cycle A010709.
%C A399797 Conjecture 2: There exists some multiplier k and a starting integer n >= 2 such that the orbit diverges.
%H A399797 <a href="/index/Rec#order_11">Index entries for linear recurrences with constant coefficients</a>, signature (0,0,0,0,0,0,0,0,0,0,1).
%F A399797 a(n) = a(n-11).
%e A399797 a(0) = 5.
%e A399797 a(1) = 11 (5 is prime).
%e A399797 a(2) = 23 (11 is prime).
%e A399797 a(3) = 47 (23 is prime).
%e A399797 a(4) = 95 (47 is prime).
%e A399797 a(5) = 5 + 19 = 24 (since 95 = 5 * 19).
%e A399797 a(6) = 4 + 6 = 10 (since 24 = 4 * 6).
%e A399797 a(7) = 2 + 5 = 7 (since 10 = 2 * 5).
%e A399797 a(8) = 15 (7 is prime).
%e A399797 a(9) = 3 + 5 = 8 (since 15 = 3 * 5).
%e A399797 a(10) = 2 + 4 = 6 (since 8 = 2 * 4).
%e A399797 a(11) = 2 + 3 = 5 (since 6 = 2 * 3), which closes the cycle.
