# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Relative dimension of posets with planar diagrams

## Original statement

    Does there exist a constant $C\ge 0$ such that $\operatorname{rdim}(P)\le C$ for every finite poset $P$ that admits a planar diagram? The same constant must work for all such posets, regardless of their size.

## Source or original work

    Dürrschnabel, Hodor, Micek, Stumme and Trotter, Relative Dimension of Posets, arXiv:2609.05166v1, Section Four, Question Three, page nine.

## Definitions and assumptions

    A planar diagram places the vertices at distinct points of the plane and draws each cover relation as a straight segment that rises from the smaller vertex to the larger one. The segments may meet only at common endpoints, and no vertex lies in the interior of a segment.
    
    A partial linear extension is a linear extension of the order induced on a subset of $P$. A local realizer is a finite set $\mathcal{L}$ of partial linear extensions. Every pair $x,y\in P$, including $x=y$, lies together in the domain of at least one member of $\mathcal{L}$. For each such ordered pair, $x\le_P y$ holds if and only if $x$ precedes or equals $y$ in every member whose domain contains both vertices. Thus both orientations of each incomparable pair must occur.
    
    For nonempty $P$, the relative dimension $\operatorname{rdim}(P)$ is the least relative frequency over all local realizers $\mathcal{L}$, where the relative frequency is
    $$
    \frac{\sum_{L\in\mathcal{L}}|\operatorname{dom}(L)|}{|P|}.
    $$
    The empty poset has relative dimension zero.
