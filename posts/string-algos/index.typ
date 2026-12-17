#let string(body) = quote(math.mono(body))
#let dts = $thin dots.c thin$

== Prefix Function

Given a string $s$ of length $n$, the prefix function computes an array $pi$,
where $pi_i$ is the length of the longest proper prefix of $s_(0:i+1)$ that is also a suffix of it.
Formally, for $0 <= i < n$,

$ pi_i = max { k in [0, i] mid(|) s_(0:k) = s_(i-k+1:i+1) }. $

For example,

$
  string("abcabcd") & quad mapsto.long quad [0, 0, 0, 1, 2, 3, 0] \
  string("aabaaab") & quad mapsto.long quad [0, 1, 0, 1, 2, 2, 3].
$

We compute the $pi_i$ in increasing order of $i$, starting with $pi_0 = 0$.
Note that for $i >= 1$, dropping the last character of a nonempty border of $s_(0:i+1)$
leaves a border of $s_(0:i)$, so $pi_i <= pi_(i-1) + 1$.
Let $j = pi_(i-1)$. If $s_i = s_j$, then $pi_i = j + 1$.
Otherwise, we check the next largest border length $j' < j$.
Because $s_(0:j)$ and $s_(0:i)$ share the same length $j$ suffix, we have $j' = pi_(j-1)$.
We then check whether $s_i = s_(j')$. If not, we continue with $j'' = pi_(j'-1)$, and so on.
If the current index is ever $0$, simply compare $s_i$ with $s_0$.

$
  j  & := pi_(i-1) \
  j' & := pi_(j-1)
$
$
  underbrace(
    overbrace(s_0 dts s_(j'-1), pi_(j-1)) dts overbrace(s_(j-j') dts s_(j-1), pi_(j-1)), pi_(i-1)
  ) dts underbrace(s_(i-j) dts overbrace(s_(i-j') dts s_(i-1), pi_(j-1)), pi_(i-1)) s_i
$
$
  s_(0:j) = s_(i-j:i) \
  s_(0:j') = s_(j-j':j) = s_(i-j':i)
$

As $pi_i$ increases by at most $1$ each iteration,
and each fallback of $j$ decreases $pi_i$ by at least $1$, the complexity is $O(n)$.

```cpp
#include <cstdint>
#include <vector>

template <typename It>
std::vector<std::int32_t> pfx_fn(It it_1, It it_2) {

    const std::int32_t n = it_2 - it_1;
    std::vector<std::int32_t> pi(n);

    for (std::int32_t i = 1; i < n; ++i) {
        auto& j = pi[i];
        j = pi[i - 1];
        while (j && it_1[i] != it_1[j]) {
            j = pi[j - 1];
        }
        j += it_1[i] == it_1[j];
    }

    return pi;

}
```

== Z Function

Given a string $s$ of length $n$, the Z function computes an array $z$,
where $z_i$ is the length of the longest common prefix of $s_(i:n)$ and $s$.
Formally, for $0 <= i < n$,

$ z_i = max { k in [0, n - i] mid(|) s_(i:i+k) = s_(0:k) }. $

For example,

$
  string("aaabaab") & quad mapsto.long quad [7, 2, 1, 0, 2, 1, 0] \
  string("abacaba") & quad mapsto.long quad [7, 0, 1, 0, 3, 0, 1].
$

We compute the $z_i$ in increasing order of $i$, starting with $z_0 = n$.
We maintain the interval $lr([ell, r))$ with maximal $r$ such that $s_(ell:r) = s_(0:r-ell)$,
initially with $ell = r = 0$.
If $i < r$, then $s_(i:r) = s_(i-ell:r-ell)$, so we can reuse the match at $i - ell$ up to $r$.
We start with $z_i = min(z_(i-ell), r - i)$ in this case and $z_i = 0$ otherwise.
We then increment $z_i$ while $i + z_i < n$ and $s_(i+z_i) = s_(z_i)$.
If $i + z_i > r$, we set $ell = i$ and $r = i + z_i$.

$ k := min(z_(i-ell), r - i) $
$
  underbrace(s_0 dts overbrace(s_(i-ell) dts s_(i-ell+k-1), k) dts s_(r-ell-1), r - ell) dts
  underbrace(s_ell dts overbrace(s_i dts s_(i+k-1), k) dts s_(r-1), r-ell) s_r
$
$
  s_(0:r-ell)       & = s_(ell:r) \
  s_(i-ell:i-ell+k) & = s_(i:i+k)
$

Since each naive increment of $z_i$ increases $r$ by at least $1$ and $r$ is bounded by $n$,
the complexity is $O(n)$.

```cpp
#include <algorithm>
#include <cstdint>
#include <vector>

template <typename It>
std::vector<std::int32_t> z_fn(It it_1, It it_2) {

    const std::int32_t n = it_2 - it_1;
    std::int32_t l = 0;
    std::int32_t r = 0;
    std::vector<std::int32_t> z(n);

    if (n) {
        z[0] = n;
    }

    for (std::int32_t i = 1; i < n; ++i) {
        if (i < r) {
            z[i] = std::min(z[i - l], r - i);
        }
        while (z[i] + i < n && it_1[i + z[i]] == it_1[z[i]]) {
            ++z[i];
        }
        if (i + z[i] > r) {
            l = i;
            r = i + z[i];
        }
    }

    return z;

}
```

== Manacher's Algorithm

Given a string $s$ of length $n$, Manacher's algorithm computes an array $d$,
where $d_i$ is the radius of the longest odd-length palindrome centered at $i$,
including the center. Formally, for $0 <= i < n$,

$ d_i = max { k in [1, min(i + 1, n - i)] mid(|) s_(i-k+1:i+k) = "rev"(s_(i-k+1:i+k)) }. $

For example,

$
  string("aabaaab")         & quad mapsto.long quad [1, 1, 3, 1, 3, 1, 1] \
  string("-a-b-c-b-c-b-a-") & quad mapsto.long quad [1, 2, 1, 2, 1, 4, 1, 8, 1, 4, 1, 2, 1, 2, 1].
$

We compute the $d_i$ in increasing order of $i$.
We maintain the palindrome $(ell, r)$ with maximal $r$ such that $s_(ell+1:r) = "rev"(s_(ell+1:r))$,
initially with $ell = r = 0$.
If $i < r$, its mirror at $ell + r - i$ has already been processed.
By symmetry, we start with $d_i = min(d_(ell+r-i), r - i)$, reusing the part within the palindrome.
Otherwise, we start with $d_i = 0$.
We then increment $d_i$ while both $0 <= i - d_i <= i + d_i < n$ and $s_(i-d_i) = s_(i+d_i)$.
If $i + d_i > r$, we set $ell = i - d_i$ and $r = i + d_i$.

$
  j & := ell + r - i \
  k & := min(d_j, r - i)
$
$
  s_0 dts s_ell dts underbrace(s_(j-k+1) dts s_j dts s_(j+k-1), 2k - 1) dts
  underbrace(s_(i-k+1) dts s_i dts s_(i+k-1), 2k - 1) dts s_r
$
$ s_(j-k+1:j+k) = s_(i-k+1:i+k) $

Since each naive increment of $d_i$ increases $r$ by at least $1$ and $r$ is bounded by $n$,
the complexity is $O(n)$.

```cpp
#include <algorithm>
#include <cstdint>
#include <vector>

template <typename It>
std::vector<std::int32_t> manacher(It it_1, It it_2) {

    const std::int32_t n = it_2 - it_1;
    std::int32_t l = 0;
    std::int32_t r = 0;
    std::vector<std::int32_t> d(n);

    for (std::int32_t i = 0; i < n; ++i) {
        if (i < r) {
            d[i] = std::min(d[l + r - i], r - i);
        }
        while (i - d[i] >= 0 && i + d[i] < n && it_1[i - d[i]] == it_1[i + d[i]]) {
            ++d[i];
        }
        if (i + d[i] > r) {
            l = i - d[i];
            r = i + d[i];
        }
    }

    return d;

}
```

== Duval Algorithm

A Lyndon word is a nonempty string that is lexicographically smaller than each of its nonempty
proper suffixes.
For a string $s$, its Lyndon factorization is a factorization $s = w_1 dts w_k$,
where each $w_i$ is a Lyndon word and $w_1 >= dots.c >= w_k$.

Given a string $s$ of length $n$, the Duval algorithm computes an array $a$ of factor boundaries,
where $0 = a_0 < dots.c < a_k = n$. Formally,

$ s = s_(a_0:a_1) s_(a_1:a_2) dts s_(a_(k-1):a_k) $

is the Lyndon decomposition of $s$. For example,

$
  string("babaabaab") & quad mapsto.long quad [0, 1, 3, 6, 9] \
  string("ababacaca") & quad mapsto.long quad [0, 8, 9].
$

We maintain three pointers, $0 <= i <= k < j <= n$.
The substring $s_(0:i)$ is completely factorized, while $s_(i:j)$ is undergoing factorization.
We start with $i = 0$. At the beginning of each scan, set $k = i$ and $j = i + 1$.
The scanned prefix $s_(i:j)$
consists of copies of a Lyndon word followed by a possibly empty proper prefix of that word.
The index $k$ points to the next character in the repetition.
If $s_j = s_k$, advance both $j$ and $k$.
If $s_j > s_k$, then $s_(i:j+1)$ is a new Lyndon word, so advance $j$ and reset $k = i$.

When $j = n$ or $s_j < s_k$, the repeated word has length $j - k$.
Each complete copy in $s_(i:j)$ is a factor,
and we append the starting indices to $a$ while advancing $i$.
Start the next scan at the resulting $i$, and append $n$ at the end.

$
  m := "length of Lyndon word" \
  c := "full copies of Lyndon word"
$
$
  s_0 dts underbrace(s_i dts s_(i+m-1), m) underbrace(s_(i+m) dts s_(i+2m-1), m) dts
  underbrace(s_(i+m(c-1)) dts s_k dts s_(i+c m-1), m) s_(i+c m) dts s_j
$
$
  j - k = m \
  s_(i:i+m) = s_(i+m:i+2m) = dots.c = s_(i+m(c-1):i+m c) \
  s_(i:j-m c) = s_(i+m c:j)
$

As each scan iterates over $O(m c)$ characters and the corresponding advances of $i$ by $m c$
sum to $n$, the complexity is $O(n)$.

```cpp
#include <cstdint>
#include <vector>

template <typename It>
std::vector<std::int32_t> duval(It it_1, It it_2) {

    const std::int32_t n = it_2 - it_1;
    std::vector<std::int32_t> a;
    std::int32_t i = 0;

    while (i < n) {
        std::int32_t j = i + 1;
        std::int32_t k = i;
        while (j < n && it_1[j] >= it_1[k]) {
            k = it_1[j] > it_1[k] ? i : k + 1;
            ++j;
        }
        while (i <= k) {
            a.push_back(i);
            i += j - k;
        }
    }

    a.push_back(n);

    return a;

}
```
