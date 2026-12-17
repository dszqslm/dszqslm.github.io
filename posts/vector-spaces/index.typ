#import "../_shared/components.typ": *

#let vc(x) = math.bold(math.upright(x))
#let ii = $upright(i)$

== Vector Spaces

#def(name: "Vector Space")[
  A vector space over a field $F$ is a set $V$ with vector addition $V times V -> V$
  and scalar multiplication $F times V -> V$.

  A vector space satisfies the following axioms:
  - Commutativity
    $ forall vc(u), vc(v) in V quad vc(u) + vc(v) = vc(v) + vc(u). $
  - Additive Associativity
    $ forall vc(u), vc(v), vc(w) in V quad (vc(u) + vc(v)) + vc(w) = vc(u) + (vc(v) + vc(w)). $
  - Additive Identity
    $ exists vc(0) in V thick forall vc(v) in V quad vc(v) + vc(0) = vc(v). $
  - Additive Inverse
    $ forall vc(u) in V thick exists vc(v) in V quad vc(u) + vc(v) = vc(0). $
  - Multiplicative Identity
    $ forall vc(v) in V quad 1 vc(v) = vc(v). $
  - Multiplicative Associativity
    $ forall a, b in F thick forall vc(v) in V quad (a b) vc(v) = a (b vc(v)). $
  - Vector Distributivity
    $ forall a in F thick forall vc(u), vc(v) in V quad a (vc(u) + vc(v)) = a vc(u) + a vc(v). $
  - Scalar Distributivity
    $ forall a, b in F thick forall vc(v) in V quad (a + b) vc(v) = a vc(v) + b vc(v). $
]

#prp[In any vector space the zero vector is unique.]

#prf[
  Let $vc(u), vc(v) in V$ be zero vectors. Then
  $ vc(u) = vc(u) + vc(v) = vc(v) + vc(u) = vc(v). $
]

#rmk[Similarly, we can show the additive inverse for $vc(v) in V$ is unique.]

#prb[
  Using the standard addition operation,
  prove there does not exist a scalar multiplication such that $ZZ$ is a vector space over $QQ$.
]

#sol[
  Assume for the sake of contradiction that $ZZ$ is a vector space over $QQ$. Then, we have
  $
    vc(1) & = 1 dot vc(1) \
          & = (frac(1, 2) + frac(1, 2)) dot vc(1) \
          & = frac(1, 2) dot vc(1) + frac(1, 2) dot vc(1).
  $
  Each $frac(1, 2) dot vc(1) in ZZ$, but no two equal integers sum to $1$, a contradiction.
]

#prb[
  Find an example of a structure failing to satisfy multiplicative associativity but satisfying all
  other vector space axioms.
]

#sol[
  Take $V = CC$ and $F = CC$.
  Use the normal addition and the scalar multiplication $star: F times V -> V$ defined by
  $ (a + b ii) star vc(v) = (a + 2 b ii) vc(v). $
  The addition axioms hold since addition is unchanged.
  Multiplicative identity holds as $Im(1) = 0$. Both vector and scalar distributivity hold.
  For all $a, b, c, d in RR$ and $vc(u), vc(v) in V$,
  $
    (a + b ii) star (vc(u) + vc(v)) & = (a + 2 b ii)(vc(u) + vc(v)) \
                                    & = (a + 2 b ii) vc(u) + (a + 2 b ii) vc(v) \
                                    & = (a + b ii) star vc(u) + (a + b ii) star vc(v).
  $
  $
    ((a + b ii) + (c + d ii)) star vc(v) & = ((a + c) + (b + d) ii) star vc(v) \
                                         & = ((a + c) + 2 (b + d) ii) vc(v) \
                                         & = (a + 2 b ii) vc(v) + (c + 2 d ii) vc(v) \
                                         & = (a + b ii) star vc(v) + (c + d ii) star vc(v).
  $
  Multiplicative associativity does not hold when both scalars are $ii$ and the vector is $vc(1)$.
  Then
  $ (ii dot ii) star vc(1) = -vc(1) != -vc(4) = ii star (ii star vc(1)). $
]

== Linear Combinations

#def(name: "Linear Combination")[
  Let $V$ be a vector space over $F$.
  A linear combination of a finite list of vectors $vc(v)_1, dots, vc(v)_n$ in $V$
  is an expression of the form
  $ sum_(i=1)^n a_i vc(v)_i $
  with each $a_i in F$. The coefficient tuple $(a_1, ..., a_n)$ specifies the representation.
  For the empty list, the only coefficient tuple is empty, and the empty sum is $vc(0)$.
]

#rmk[Any linear combination naturally represents some $vc(v) in V$ by evaluating the operations.]

#def(name: "Span")[
  Given a list $L$, its span is the set of all vectors representable as a linear combination of $L$.
  We denote this by $"span"(L)$, with $"span"(L) subset.eq V$.
  The span of the empty list is ${ vc(0) }$.
]

#def(name: "Linear Independence")[
  A list $L$ of vectors is linearly independent if every element of $"span"(L)$
  admits a unique representation as a linear combination of $L$.
]

#def(name: "Linear Dependence")[
  If a list of vectors is not linearly independent, we call it linearly dependent.
]

#prp[
  #set enum(numbering: "I.")
  Suppose that $L = vc(v)_1, ..., vc(v)_n$ is a list from some $F$-vector space $V$.
  The following are equivalent:
  + $L$ is linearly independent.
  + The vector $vc(0)$ admits only the trivial representation $sum_(i=1)^n 0 dot vc(v)_i$.
]

#prf[
  We prove both directions.

  $"I" => "II"$.
  Because $vc(0) in "span"(L)$,
  there is a unique representation of $vc(0)$ by the definition of linear independence,
  and the trivial representation works.

  $"II" => "I"$. We prove the contrapositive.
  As $L$ is linearly dependent, there exists $vc(v) in "span"(L)$ with distinct representations
  $ vc(v) = sum_(i=1)^n a_i vc(v)_i = sum_(i=1)^n b_i vc(v)_i $
  where $a_j != b_j$ for some $j$.
  Then there exists the nontrivial representation
  $ vc(0) = sum_(i=1)^n (a_i - b_i) vc(v)_i, $
  as $a_j - b_j != 0$.
]

#prp[
  Suppose that $L$ is a list in some $F$-vector space $V$.
  Then there exists a sublist $L'$ of $L$ such that $L'$ is linearly independent,
  and $"span"(L') = "span"(L)$.
]

#prf[
  Let $L = vc(v)_1, ..., vc(v)_n$. We proceed by induction on $n$.

  If $n = 0$, the empty tuple is the only representation of $vc(0)$,
  so $L$ is linearly independent and we take $L' = L$.

  Suppose the proposition holds for all lists of length $n = k$.
  We prove the proposition for $n = k + 1$. Fix any list $L = vc(v)_1, ..., vc(v)_(k+1)$. \
  If $L$ is linearly independent, take $L' = L$ and we are done. \
  Otherwise, $L$ is linearly dependent and there exists a nontrivial representation
  $ vc(0) = sum_(i=1)^(k+1) a_i vc(v)_i. $
  Let $j$ be the maximum index with $a_j != 0$. Rearranging the above equation yields
  $ vc(v)_j = sum_(i!=j) (-frac(a_i, a_j)) vc(v)_i. $
  Deleting the entry at position $j$ does not change the span. Fix any $vc(v) in "span"(L)$. Then
  $
    vc(v) & = sum_(i=1)^(k+1) b_i vc(v)_i \
          & = sum_(i!=j) b_i vc(v)_i + b_j vc(v)_j \
          & = sum_(i!=j) b_i vc(v)_i + b_j sum_(i!=j) (-frac(a_i, a_j)) vc(v)_i \
          & = sum_(i!=j) (b_i - b_j frac(a_i, a_j)) vc(v)_i.
  $
  Let $M = vc(v)_1, ..., vc(v)_(j-1), vc(v)_(j+1), ..., vc(v)_(k+1)$.
  As the length of $M$ is $k$,
  the induction hypothesis gives a linearly independent sublist $M'$ of $M$ with
  $ "span"(M') = "span"(M) = "span"(L), $
  and taking $L' = M'$ suffices.
]

#prb[
  Let $L = vc(v)_1, ..., vc(v)_m$ and $M = vc(w)_1, ..., vc(w)_n$
  be linearly independent lists in the same $F$-vector space $V$.
  Prove that $L frown M = vc(v)_1, ..., vc(v)_m, vc(w)_1, ..., vc(w)_n$
  is linearly independent if and only if $"span"(L) inter "span"(M) = { vc(0) }$.
]

#sol[
  We prove both directions. Let the statements be $"I"$ and $"II"$.

  $"I" => "II"$. Assume the concatenated list is linearly independent.
  Let $vc(u) in "span"(L) inter "span"(M)$.
  Then there exist scalars $a_1, ..., a_m$ and $b_1, ..., b_n$ such that
  $ vc(u) = sum_(i=1)^m a_i vc(v)_i = sum_(i=1)^n b_i vc(w)_i. $
  Subtracting yields
  $ vc(0) = sum_(i=1)^m a_i vc(v)_i + sum_(i=1)^n (-b_i) vc(w)_i. $
  By linear independence, all coefficients are zero, so $vc(u) = vc(0)$.
  Since both spans contain $vc(0)$, their intersection is ${ vc(0) }$.

  $"II" => "I"$. Suppose $"span"(L) inter "span"(M) = { vc(0) }$. Consider any representation
  $ vc(0) = sum_(i=1)^m a_i vc(v)_i + sum_(i=1)^n b_i vc(w)_i. $
  Rearranging gives
  $ sum_(i=1)^m a_i vc(v)_i = sum_(i=1)^n (-b_i) vc(w)_i. $
  The common vector lies in both spans, so it is $vc(0)$.
  As $L$ and $M$ are each linearly independent, all coefficients are zero.
  Thus the concatenated list is linearly independent.
]

== Bases

#def(name: "Basis")[
  Given an $F$-vector space $V$, a list $B$ of vectors is a basis of $V$
  if every vector in $V$ admits a unique representation as a linear combination of $B$.
  Equivalently, the list $B$ is linearly independent and $"span"(B) = V$.
  In particular, the empty list is a basis for ${ vc(0) }$.
]

#rmk[
  Our earlier proposition implies any list $L$ with $"span"(L) = V$
  may be thinned down to a basis of $V$.
]

#def(name: "Basis Coordinates")[
  Suppose that $V$ is an $F$-vector space and that $B = vc(v)_1, ..., vc(v)_n$ is a basis of $V$.
  For each $vc(v) in V$ we associate its $B$-coordinates $[vc(v)]_B = vec(a_1, dots.v, a_n) in F^n$
  such that
  $ vc(v) = sum_(i=1)^n a_i vc(v)_i. $
  If $n = 0$, then $F^0$ consists only of the empty tuple, which represents $vc(0)$.
]

#rmk[For a fixed $B$, the map $V -> F^n$ defined by $vc(v) |-> [vc(v)]_B$ is a bijection.]

#prp[
  Suppose $V$ is a $F$-vector space with basis $B = vc(v)_1, ..., vc(v)_n$.
  For any linear combination $sum_(i=1)^m a_i vc(w)_i$ of vectors in $V$, we have
  $ [sum_(i=1)^m a_i vc(w)_i]_B = sum_(i=1)^m a_i [vc(w)_i]_B. $
]

#prf[
  For each $i$, write $[vc(w)_i]_B = vec(b_(i,1), dots.v, b_(i,n))$. Then
  $ vc(w)_i = sum_(j=1)^n b_(i,j) vc(v)_j. $
  Substituting these expansions gives
  $
    sum_(i=1)^m a_i vc(w)_i & = sum_(i=1)^m a_i sum_(j=1)^n b_(i,j) vc(v)_j \
                            & = sum_(j=1)^n (sum_(i=1)^m a_i b_(i,j)) vc(v)_j.
  $
  By uniqueness of the representation in $B$,
  entry $j$ of $[sum_(i=1)^m a_i vc(w)_i]_B$ is $sum_(i=1)^m a_i b_(i,j)$,
  which is also entry $j$ of $sum_(i=1)^m a_i [vc(w)_i]_B$.
]

#thm(name: "Steinitz Exchange Lemma")[
  Let $V$ be a $F$-vector space.
  Suppose $L = vc(u)_1, ..., vc(u)_m$ is independent, and $M = vc(v)_1, ..., vc(v)_n$ spans $V$.
  Then $m <= n$ and after possibly reordering $M$,
  $ "span"(vc(u)_1, ..., vc(u)_m, vc(v)_(m+1), ..., vc(v)_n) = V. $
]

#prf[
  We add the $vc(u)_i$ one at a time, replacing one remaining $vc(v)_i$ at each step.
  After $k$ steps, suppose that, after reordering $M$,
  the list $vc(u)_1, ..., vc(u)_k, vc(v)_(k+1), ..., vc(v)_n$ spans $V$.
  This holds for $k = 0$ by hypothesis.

  If $k < m$, add $vc(u)_(k+1)$ to the list.
  Since the list before adding it spans $V$, there exist scalars $a_i$ and $b_i$ such that
  $ vc(u)_(k+1) = sum_(i=1)^k a_i vc(u)_i + sum_(i=k+1)^n b_i vc(v)_i. $
  If all $b_i$ were zero, then $vc(u)_(k+1)$ would be a linear combination of
  $vc(u)_1, ..., vc(u)_k$, contradicting linear independence.
  Thus there is an index $j$ with $k + 1 <= j <= n$ and $b_j != 0$. Rearranging yields
  $
    vc(v)_j = frac(1, b_j) (
      vc(u)_(k+1) - sum_(i=1)^k a_i vc(u)_i - sum_(k+1<=i<=n,i!=j) b_i vc(v)_i
    ),
  $
  so removing $vc(v)_j$ does not change the span.
  In $M$, swap the entries at positions $j$ and $k + 1$
  so that the remaining entries are now at positions $k + 2, ..., n$.
  The resulting list $vc(u)_1, ..., vc(u)_(k+1), vc(v)_(k+2), ..., vc(v)_n$ spans $V$.

  We can therefore perform all $m$ steps.
  Each step removes one of the original $n$ entries, so $m <= n$.
  After $m$ steps, our list has the required span.
]

#cor[
  Suppose $V$ is an $F$-vector space, and let $B$ and $C$ be bases for $V$. Then $abs(B) = abs(C)$.
]

#prf[
  Let $m = abs(B)$ and $n = abs(C)$.
  Since $B$ is linearly independent and $C$ is spanning, $m <= n$.
  Since $C$ is linearly independent and $B$ is spanning, $n <= m$. Hence $m = n$.
]

#def(name: "Dimension")[
  If an $F$-vector space $V$ has a finite basis $B$, its dimension is
  $ dim(V) := abs(B). $
  By the above corollary, this does not depend on the choice of $B$.
  If $V$ has no finite basis, we write $dim(V) = infinity$.
]

#prp[
  Suppose $L = vc(v)_1, ..., vc(v)_m$ is a linearly independent list in a finite-dimensional
  $F$-vector space $V$.
  Then $L$ can be extended to a list $L'$ which is a basis for $V$.
]

#prf[
  Fix a basis $B$ for $V$ and let $n = abs(B)$.
  Starting with $L$, we add vectors one at a time while preserving linear independence.

  Suppose the current list is $vc(v)_1, ..., vc(v)_k$ and does not span $V$.
  Take $vc(v)_(k+1)$ outside its span and consider any representation
  $ vc(0) = sum_(i=1)^k a_i vc(v)_i + a_(k+1) vc(v)_(k+1). $
  If $a_(k+1) != 0$, we can solve for $vc(v)_(k+1)$ as a linear combination of
  $vc(v)_1, ..., vc(v)_k$, a contradiction.
  Thus $a_(k+1) = 0$, and the remaining coefficients are forced to be zero by independence.
  The extended list is therefore linearly independent.

  Since $B$ spans $V$,
  the Steinitz Exchange Lemma bounds the length of every independent list by $n$.
  We stop as soon as the current list spans $V$.
  This takes at most $n - m$ additions,
  since one more addition would create an independent list of length greater than $n$.
  The resulting list $L'$ is linearly independent and spans $V$, so it is a basis for $V$.
]

#prb[
  Suppose that $V$ is a $F$-vector space, and let $W$ be a subspace of $V$.
  Prove that $dim(W) <= dim(V)$.
]

#sol[
  If $dim(V) = infinity$, then $dim(W) <= dim(V)$ is immediate.
  Otherwise, let $m = dim(V) < infinity$ and suppose for the sake of contradiction that
  $dim(W) > m$.

  Starting with the empty list, choose vectors from $W$ one at a time outside the span of
  the current list.
  Each addition preserves linear independence, as in the preceding proof.
  If the list spanned $W$ at any length at most $m$, it would be a basis for $W$ of that length,
  contradicting $dim(W) > m$.
  Thus we can choose $m + 1$ vectors this way.

  The resulting list is independent in $V$, but a basis of $V$ spans $V$ and has length $m$.
  This contradicts the Steinitz Exchange Lemma.
]

#prb[
  Suppose that $V$ is a finite-dimensional $F$-vector space,
  and let $L$ be a list of length $dim(V)$ with each vector in $V$.
  Show that if $L$ is linearly independent or spans $V$, $L$ is a basis for $V$.
]

#sol[
  Suppose first that $L$ is linearly independent. Extend $L$ to a basis $L'$ for $V$.
  Since $abs(L') = dim(V) = abs(L)$, no vectors were added, so $L$ is a basis for $V$.

  Now suppose that $L$ spans $V$.
  Thin $L$ to a linearly independent sublist $L'$ with the same span.
  Then $L'$ is a basis for $V$, and $abs(L') = dim(V) = abs(L)$.
  Since $L'$ is a sublist of the same length as $L$, we have $L' = L$.
  Thus $L$ is a basis for $V$.
]

== Subspaces

#def(name: "Subspace")[
  For a $F$-vector space $V$, a subset $W subset.eq V$ is a subspace of $V$
  if it is also an $F$-vector space under the same operations as $V$.
]

#prp[
  For a $F$-vector space $V$,
  a subset $W subset.eq V$ is a subspace if and only if $W$ is closed under linear combinations.
]

#prf[
  We prove both directions.

  The forward direction is immediate, as if $W$ is a subspace,
  it must be closed under linear combinations by the definition of inherited operations.

  For the reverse direction, note that $W$ being closed implies $vc(0)_V in W$,
  by taking the empty linear combination.
  Every vector space axiom is satisfied, as each only depends on the choice of operations
  and the set itself, and closure guarantees the operations are well-defined.
]

#def(name: "Independent Subspaces")[
  Let $V$ be a $F$-vector space and $W_1, ..., W_n subset.eq V$ subspaces.
  We say $W_1, ..., W_n$ are linearly independent if, for every choice of vectors
  $vc(w)_i in W_i$ for $1 <= i <= n$, the equation
  $ sum_(i=1)^n vc(w)_i = vc(0) $
  implies $vc(w)_i = vc(0)$ for every $1 <= i <= n$.
]

#prp[
  Let $V$ be a $F$-vector space and $W_1, ..., W_n subset.eq V$ subspaces.
  The subspaces $W_1, ..., W_n$ are independent if and only if for every subset
  $S subset.eq { 1, ..., n }$ and every choice of nonzero vectors $vc(w)_i in W_i$ for $i in S$,
  the list $(vc(w)_i)_(i in S)$ is linearly independent.
]

#prf[
  We prove both directions by contrapositive. Let the statements be $"I"$ and $"II"$.

  $"I" => "II"$.
  Suppose there is a subset $S$ and a choice of nonzero vectors $vc(w)_i in W_i$ for $i in S$
  such that $(vc(w)_i)_(i in S)$ is linearly dependent. Then
  $ vc(0) = sum_(i in S) a_i vc(w)_i $
  with $a_j != 0$ for some $j in S$. Take the vectors $vc(v)_i$ such that
  $
    vc(v)_i = cases(
      a_i vc(w)_i & quad "if" i in S,
      vc(0)       & quad "if" i in.not S
    ).
  $
  Each $vc(v)_i in W_i$ and $sum_(i=1)^n vc(v)_i = vc(0)$ with $vc(v)_j != vc(0)$,
  so the subspaces are dependent.

  $"II" => "I"$. Suppose the subspaces are dependent.
  Then there are vectors $vc(w)_i in W_i$ with $sum_(i=1)^n vc(w)_i = vc(0)$ and at least one
  $vc(w)_i != vc(0)$.
  Let $S = { i in { 1, ..., n } mid(|) vc(w)_i != vc(0) }$. Then
  $ vc(0) = sum_(i in S) vc(w)_i $
  is a nontrivial representation, since $S$ is nonempty and every coefficient is $1$.
  Thus $(vc(w)_i)_(i in S)$ is linearly dependent.
]

#def(name: "Sum of Subspaces")[
  Let $V$ be a $F$-vector space and $W_1, ..., W_n subset.eq V$ subspaces.
  The sum of the subspaces $W_1, ..., W_n$ is the subspace
  $ U := sum_(i=1)^n W_i = { sum_(i=1)^n vc(w)_i mid(|) vc(w)_i in W_i }. $
]

#def(name: "Direct Sum")[
  Let $V$ be a $F$-vector space and $W_1, ..., W_n subset.eq V$ be independent subspaces.
  The direct sum of the subspaces $W_1, ..., W_n$ is the subspace
  $ U := xor.big_(i=1)^n W_i = { sum_(i=1)^n vc(w)_i mid(|) vc(w)_i in W_i }. $
  Note that this shares the definition with the sum of subspaces,
  but requires subspaces to be independent.
  If the subspaces are not independent, their direct sum does not exist.
]

#prp[
  Let $V$ be a $F$-vector space and $W_1, ..., W_n subset.eq V$ be independent subspaces. Let
  $ U = xor.big_(i=1)^n W_i. $
  Then for every $vc(u) in U$, there is a unique representation $vc(u) = sum_(i=1)^n vc(w)_i$
  with each $vc(w)_i in W_i$.
]

#prf[
  Let $vc(u) in U$. By the definition of $U$, there is a representation
  $ vc(u) = sum_(i=1)^n vc(w)_i $
  with each $vc(w)_i in W_i$.

  Suppose for the sake of contradiction that there is another representation
  $ vc(u) = sum_(i=1)^n vc(w)'_i $
  with each $vc(w)'_i in W_i$ and $vc(w)_j != vc(w)'_j$ for some $j$.

  Subtracting the two representations yields
  $ vc(0) = sum_(i=1)^n (vc(w)_i - vc(w)'_i). $
  Each difference lies in $W_i$ and the $j$th difference is nonzero,
  contradicting the independence of $W_1, ..., W_n$.
]

#prp[
  Suppose $V$ is a $F$-vector space and $W_1, ..., W_n subset.eq V$ are independent subspaces. Let
  $ U = xor.big_(i=1)^n W_i. $
  Let $B_1, ..., B_n$ be bases for $W_1, ..., W_n$. Then their concatenation
  $ B := B_1 frown dots.c frown B_n $
  is a basis for $U$, and
  $ dim(U) = sum_(i=1)^n dim(W_i). $
]

#prf[
  We show that $B$ spans $U$ and is linearly independent.

  Each $W_i$ is contained in $U$, so $"span"(B) subset.eq U$.
  Let $vc(u) in U$. By definition, $vc(u) = sum_(i=1)^n vc(w)_i$ with each $vc(w)_i in W_i$.
  Since $B_i$ spans $W_i$, each $vc(w)_i$ is a linear combination of $B_i$.
  Substituting these combinations expresses $vc(u)$ as a linear combination of $B$.
  Thus $"span"(B) = U$.

  Consider a linear combination of $B$ that equals $vc(0)$.
  For each $i$, let $vc(w)_i in W_i$ be the sum of the terms from $B_i$. Then
  $ sum_(i=1)^n vc(w)_i = vc(0). $
  Since the subspaces are independent, each $vc(w)_i = vc(0)$.
  As each $B_i$ is linearly independent, all coefficients for basis vectors from it are zero.
  Thus $B$ is linearly independent and is a basis for $U$.

  Since $B$ is the concatenation of the $B_i$,
  $
    dim(U) & = abs(B) \
           & = sum_(i=1)^n abs(B_i) \
           & = sum_(i=1)^n dim(W_i).
  $
]

#prb[
  Suppose $V$ is a $F$-vector space, and $W_1 subset.eq W_2 subset.eq dots.c$ are subspaces of $V$.
  Show that
  $ W := union.big_(i=1)^infinity W_i $
  is also a subspace of $V$.
]

#sol[
  Since $W_1$ is a subspace, $vc(0) in W_1 subset.eq W$.
  Let $vc(w)_1, vc(w)_2 in W$ and $a, b in F$.
  Choose $i$ and $j$ such that $vc(w)_1 in W_i$ and $vc(w)_2 in W_j$.
  Without loss of generality, assume $i <= j$.
  Then $W_i subset.eq W_j$, so both vectors lie in $W_j$. Since $W_j$ is a subspace,
  $ a vc(w)_1 + b vc(w)_2 in W_j subset.eq W. $
  Thus $W$ is closed under addition and scalar multiplication, so it is a subspace of $V$.
]

#prb[
  Suppose $V$ is a $F$-vector space, and $W_1, W_2$ are subspaces of $V$.
  Suppose $W_1 union W_2$ is also a subspace of $V$.
  Prove that $W_1 subset.eq W_2$ or $W_2 subset.eq W_1$.
]

#sol[
  We prove the contrapositive. Suppose neither $W_1$ nor $W_2$ contains the other.
  Choose $vc(w)_1 in W_1$ with $vc(w)_1 in.not W_2$ and $vc(w)_2 in W_2$ with $vc(w)_2 in.not W_1$.

  If $vc(w)_1 + vc(w)_2 in W_1$, then subtracting $vc(w)_1$ gives $vc(w)_2 in W_1$,
  a contradiction.
  If $vc(w)_1 + vc(w)_2 in W_2$, then subtracting $vc(w)_2$ gives $vc(w)_1 in W_2$,
  again a contradiction.

  Thus $vc(w)_1 + vc(w)_2 in.not W_1 union W_2$.
  The union is not closed under addition, so it is not a subspace of $V$.
]

#prb[
  Suppose $V$ is a $F$-vector space, and $W_1, W_2$ are finite-dimensional subspaces of $V$.
  Prove that
  $ dim(W_1 + W_2) = dim(W_1) + dim(W_2) - dim(W_1 inter W_2). $
]

#sol[
  Let $U = W_1 inter W_2$. Since both subspaces are closed under linear combinations, so is $U$.
  Also, $dim(U) <= dim(W_1)$, so $U$ has a finite basis $B$.
  Extend $B$ to a basis $B frown C_1$ for $W_1$ and to a basis $B frown C_2$ for $W_2$.

  We show that $A = B frown C_1 frown C_2$ is a basis for $W_1 + W_2$.
  Every vector in $W_1 + W_2$ can be written as $vc(w)_1 + vc(w)_2$ with $vc(w)_i in W_i$.
  Expanding each $vc(w)_i$ in $B frown C_i$ and collecting the terms from $B$
  gives a linear combination of $A$.
  Thus $A$ spans $W_1 + W_2$.

  Consider a linear combination of $A$ that equals $vc(0)$, and write it as
  $ vc(u) + vc(x)_1 + vc(x)_2 = vc(0), $
  where $vc(u)$ is the sum of the terms from $B$ and $vc(x)_i$ is the sum of those from $C_i$.
  Then $vc(x)_2 = -vc(u) - vc(x)_1 in W_1$. Since $vc(x)_2 in W_2$, it lies in $U$.
  Thus $vc(x)_2$ can be expressed using $B$ alone.
  By uniqueness of its representation in $B frown C_2$, all coefficients from $C_2$ are zero.
  The remaining combination of $B frown C_1$ equals $vc(0)$, so its coefficients are also zero.
  Thus $A$ is independent.

  Counting the entries in these bases gives
  $
    dim(W_1 + W_2) & = abs(B) + abs(C_1) + abs(C_2) \
                   & = dim(W_1) + dim(W_2) - dim(U).
  $
]
