---
title: "Pippi Algebra – A Thought Experiment"
subtitle: "How deliberately wrong results give rise to a consistent alternative algebra"
lang: en-GB
date: "31 December 2026 · extended and formally verified version"
geometry: margin=25mm
fontsize: 11pt
documentclass: scrartcl
colorlinks: true
linkcolor: teal
---

*Note on this translation: this is an English translation of the German document `Pippi-Algebra_ein_Gedankenexperiment.md`. The labels in the figures and the user interface of the HTML calculator are in German.*

# Abstract

Can there be an algebra in which $2\times3=4$, $4+3=9$ and $3\times3=6$ are mathematically correct statements, without giving the digits arbitrary new meanings? This thought experiment develops an affirmative answer, subject to one important clarification: the digits still denote the usual real numbers, but the arithmetic operations are newly defined. A new multiplication sign $\circledast$ and a new addition sign $\oplus$ prevent confusion with ordinary arithmetic.

The starting point is the scaled multiplication $a\circledast b=\tfrac23ab$. With it, the two desired multiplication equations already hold. A suitable power transformation yields an addition that distributes with this multiplication. Its only free exponent is determined so that $4\oplus3=9$ holds as well. The subsequent extension to the whole real line gives an ordered field that is isomorphic to $\mathbb R$.

The result is neither a refutation of classical mathematics nor the discovery of a new kind of number. It is an alternative coordinate representation of a familiar algebraic system, defined through an isomorphism. That is precisely why it can be studied rigorously: the laws of arithmetic, neutral elements, powers, roots, logarithms, trigonometric functions, equations and matrices can all be transferred consistently. A scientific HTML calculator demonstrates the operations, shows classical coordinates and computes the back-transformation.

The extended version also proves that the uniquely determined Pippi constant is irrational. This theorem and the basic algebraic structure are formally verified by 66 Lean 4 theorems using Mathlib. A conditional transcendence statement under Schanuel's conjecture marks the limit of the number-theoretic insight. Two graphical representations show the transformation of individual values and of entire geometric objects.

**Keywords:** irrationality, formal verification, ordered field, transport of algebraic structure, isomorphism, nonlinear addition, scaled multiplication, numerical arithmetic, thought experiment.

## Contents

| Foundations | Further development and application |
|---|---|
| [1. The Starting Question](#the-starting-question) | [8. Scientific Functions](#scientific-functions) |
| [2. Pippi Multiplication](#pippi-multiplication) | [9. Equations and Systems of Equations](#equations-and-systems-of-equations) |
| [3. Pippi Addition](#pippi-addition) | [10. Pippi Matrix Arithmetic](#pippi-matrix-arithmetic) |
| [4. The Universal Transformation](#the-universal-transformation) | [11. Implementation of the Scientific Calculator](#implementation-of-the-scientific-calculator) |
| [5. An Axiomatic View](#an-axiomatic-view) | [12. Didactic Value](#didactic-value) |
| [6. Computing in the Pippi Field](#computing-in-the-pippi-field) | [13. Limits of the Thought Experiment and Outlook](#limits-of-the-thought-experiment-and-outlook) |
| [7. Powers, Roots and Factorials](#powers-roots-and-factorials) | [14. Formal Verification with Lean 4](#formal-verification-with-lean-4) |
| [Appendix A: Complete Lean Source Code](#appendix-a.-complete-lean-source-code) | [15. Conclusion](#conclusion) |

# 1. The Starting Question

## 1.1 Three unusual calculations

The playful arithmetic of Pippi Longstocking motivates three conditions. In our notation they read:

```math
2\circledast3=4,\qquad
4\oplus3=9,\qquad
3\circledast3=6.
```

We do not treat these statements as claims about classical addition and multiplication, but as requirements for constructing an alternative algebra. This changes the question fundamentally: instead of asking whether a false statement can become true, we ask which mathematical structure satisfies the given statements.

The equals sign keeps its usual meaning. The equation $2\circledast3=4$ says that the newly defined binary operation, applied to the values 2 and 3, really does yield the real number ordinarily written as 4. The ordinary statement $2\times3=6$, by contrast, remains just as true as before.

The origin of the example is humorous. The construction itself, however, is meant to meet verifiable mathematical requirements: the operations should be closed and well defined, satisfy familiar laws of arithmetic and be systematically related to ordinary mathematics.

## 1.2 What cannot be achieved with a different number base?

A positional system with a different base changes how multi-digit numbers are written. Valid single digits, however, keep their values. If 2, 3, 4 and 6 have their ordinary values and ordinary multiplication applies, no change of base can turn $2\times3$ into the number 4.

Modular arithmetic does not meet both requirements at once either. The first multiplication would require $6\equiv4\pmod m$; the second $9\equiv6\pmod m$. Hence $m$ would have to divide both 2 and 3. Since $\gcd(2,3)=1$, the only positive integer modulus left is $m=1$. This trivial case no longer distinguishes any residue classes and is not the intended algebra.

Merely re-encoding the digits could produce matching equations. That, however, would be a change of notation, for instance by using a different digit symbol for an existing value. Here we deliberately take another route: the symbols 2, 3, 4 and so on keep their usual real values. New operations act on these values.

## 1.3 What does "the same numbers" mean?

The underlying set is $\mathbb R$. The number 3 is still 3 on the ordinary real number line. The natural numbers **inside** a field, however, cannot be chosen freely: they arise from repeatedly adding the multiplicative identity. Since this identity is not the ordinary number 1 in our model, the internal natural numbers and the ordinary numerals part company.

This distinction is crucial. One cannot keep all ordinary numerical values, all ordinary operations and the usual Peano successors and then also demand the three desired equations. By "Pippi number" we therefore mean an element of the unchanged set of real numbers, evaluated with Pippi operations. It is not a new encoding of digits, but a different algebraic interpretation of the same set.

# 2. Pippi Multiplication

## 2.1 The simplest approach

We first look for a multiplication of the form

```math
a\circledast b=k\,ab.
```

Here $ab$ denotes the ordinary product. The first condition $2\circledast3=4$ gives $6k=4$, hence $k=\tfrac23$. The second multiplication condition gives $9k=6$ and therefore the same factor. The two conditions are thus compatible.

Pippi multiplication is defined as

```math
\boxed{a\circledast b=\frac23 ab.}
```

Examples:

```math
2\circledast3=\frac23\cdot2\cdot3=4,
```

```math
3\circledast3=\frac23\cdot3\cdot3=6.
```

| a | b | Ordinary product | Pippi product |
|---:|---:|---:|---:|
| 2 | 3 | 6 | 4 |
| 3 | 3 | 9 | 6 |
| 4 | 6 | 24 | 16 |
| 1 | 3 | 3 | 2 |
| 1.5 | 7 | 10.5 | 7 |
| -3 | 4 | -12 | -8 |

The construction is deliberately simple. Within the family $kab$, the conditions determine $k=\tfrac23$ uniquely. It does not follow that the three initial conditions uniquely determine every conceivable algebra. One could investigate other families of operations. Our choice has the advantage of simplicity and later permits a particularly transparent transformation.

## 2.2 Neutral element and inverses

In ordinary multiplication, 1 is the neutral element. For the newly defined multiplication we instead look for an element $\mathbf1_P$ such that

```math
a\circledast\mathbf1_P=a.
```

For $a\ne0$ this gives $\tfrac23\mathbf1_P=1$ and hence

```math
\boxed{\mathbf1_P=\frac32.}
```

So the ordinary number 1 is no longer the multiplicative identity. This is not an inconsistency but an immediate consequence of the definition. A field needs a multiplicative neutral element; it does not have to be labelled with the ordinary symbol 1 if we leave the values of the underlying set unchanged.

For $a\ne0$, the multiplicative inverse satisfies $a\circledast a^{-1_P}=\tfrac32$. This gives

```math
a^{-1_P}=\frac{9}{4a}.
```

The Pippi reciprocal of 3 is therefore 0.75. The check $3\circledast0.75=1.5$ shows the correct meaning of the inverse. As in any field, division by zero is excluded.

# 3. Pippi Addition

## 3.1 Why not simply add two?

Starting from $4+3=7$, one could superficially obtain the desired 9 by defining addition as $a+b+2$. This operation is indeed commutative and associative, but its neutral element would be -2, and in general the scaled multiplication would not distribute over it. A collection of rules that fit individually is not yet a consistent field.

We therefore need an addition that is systematically compatible with the multiplication. On the non-negative numbers, a power transformation suggests itself:

```math
a\oplus b=(a^p+b^p)^{1/p},\qquad a,b\ge0,\ p>0.
```

It is homogeneous, commutative and associative. The neutral element remains 0. Homogeneity means that for a non-negative ordinary factor $c$ the equation

```math
c(a\oplus b)=(ca)\oplus(cb)
```

holds. This makes the operation compatible with the scaled multiplication as well.

## 3.2 Determining the exponent

The third initial condition forces

```math
(4^p+3^p)^{1/p}=9.
```

Equivalently,

```math
\left(\frac49\right)^p+\left(\frac13\right)^p=1.
```

Setting $g(p)=(4/9)^p+(1/3)^p-1$, we have $g(0)=1>0$ and $g(1)=\tfrac79-1=-\tfrac29<0$. The function is continuous. Its derivative is

```math
g'(p)=\left(\frac49\right)^p\ln\left(\frac49\right)
+\left(\frac13\right)^p\ln\left(\frac13\right).
```

Both logarithms are negative. Hence $g'(p)<0$, so $g$ is strictly decreasing. By the intermediate value theorem there is exactly one solution in $(0,1)$, and by monotonicity there is no other positive solution.

The scientific calculator determines the parameter by bisection. It starts with the interval $[0,1]$ and halves it until numerical precision is exhausted. The value is approximately

```math
\boxed{p\approx0.731773941349524.}
```

The mathematical definition uses the exact, implicitly determined parameter, not its rounded decimal value. Thus $4\oplus3=9$ is an exact equality in theory. The calculator displays numerical approximations.

## 3.3 How does the addition differ?

For $p\in(0,1)$, the sum of positive numbers becomes larger than the ordinary sum. For example, $4\oplus3=9>7$. For identical positive summands one obtains

```math
a\oplus a=2^{1/p}a.
```

Since $1/p>1$, the factor $2^{1/p}$ is greater than 2. The arithmetic effects therefore pull in opposite directions: for positive factors, the Pippi product is one third smaller than the ordinary product, whereas Pippi addition of positive numbers accelerates growth.

The numerical behaviour is not a constant additive shift but nonlinear. This very nonlinearity is necessary to achieve both the third equation and algebraic consistency.

## 3.4 The Pippi constant: existence, uniqueness and irrationality

**Definition.** The Pippi constant $p$ is the unique real number for which

```math
\boxed{4^p+3^p=9^p.}
```

The derivation in Section 3.2 already proves that $0<p<1$. The function $g$ considered there is in fact strictly decreasing on all of $\mathbb R$, so there is no other real solution. Its continuity and its signs at 0 and 1 give existence. Within the family made precise in Section 5.4, the constant is therefore forced by the three initial conditions, not merely by numerical fitting.

A high-precision numerical evaluation gives

```math
p\approx0.73177394134952437564037166626614794.
```

This decimal representation serves only for orientation. The following number-theoretic proof is exact and uses no numerical approximation.

### Theorem: The Pippi constant is irrational

**Claim.** $p\notin\mathbb Q$.

**Proof.** Suppose $p$ were rational. Since $p>0$, there would be positive integers $m,n$ with $p=m/n$. Dividing the defining equation by $3^p$ gives

```math
\left(\frac43\right)^p+1=3^p.
```

Let $z=3^{m/n}$. Then $z$ satisfies the monic polynomial equation

```math
z^n-3^m=0.
```

An algebraic element is called **integral over $\mathbb Z$** (an algebraic integer) if it is a root of a monic polynomial with integer coefficients. So $z$ is an algebraic integer. Algebraic integers form a ring; in particular, $z-1$ is an algebraic integer, and so is every natural power of it.

The rearranged defining equation, however, gives

```math
(z-1)^n=\left(\frac43\right)^m=\frac{4^m}{3^m}.
```

Thus the rational number $4^m/3^m$ would be an algebraic integer. Every rational algebraic integer is an ordinary integer. This can be shown directly: if a fully reduced fraction $a/b$ with $b>0$ is a root of a monic polynomial of degree $d$ with integer coefficients, then multiplying the polynomial equation by $b^d$ shows that $b$ divides $a^d$. Since $\gcd(a,b)=1$, it follows that $b=1$.

On the other hand, $4^m=2^{2m}$ and $3^m$ have no common prime factors. The fraction $4^m/3^m$ is therefore fully reduced, and its denominator is $3^m>1$. Consequently it is **not** an integer.

This is a contradiction. The assumption of a rational exponent is false. Hence

```math
\boxed{p\in\mathbb R\setminus\mathbb Q.}\qquad\square
```

This proof is reproduced in Chapter 14 with the proof assistant Lean 4. There the integrality properties of algebraic integers, the passage from $\mathbb R$ to $\mathbb Q$ and the contradiction in the rational denominator are formally checked.

## 3.5 Is the Pippi constant even transcendental?

A real number is called algebraic if it is a root of a non-zero polynomial with rational coefficients; otherwise it is called transcendental. Irrationality alone does not prove transcendence, as $\sqrt2$ illustrates.

The preceding proof rules out rational exponents, but not, in principle, algebraic irrational ones. There is, however, a precise conditional statement: under the classical Schanuel conjecture, the Pippi constant is transcendental.

### Theorem (conditional on Schanuel's conjecture)

Assuming Schanuel's conjecture, $p$ is transcendental.

**Prerequisites.** The Gelfond–Schneider theorem, in the real form needed here, states: if $a>0$ is algebraic with $a\ne1$ and $b$ is algebraic irrational, then $a^b$ is transcendental [1]. Schanuel's conjecture states that for complex numbers $z_1,\ldots,z_k$ that are linearly independent over $\mathbb Q$, the field generated by these numbers and their exponentials has transcendence degree at least $k$ over $\mathbb Q$ [2]. The transcendence degree measures the maximum number of algebraically independent elements of a field extension.

**Proof under this assumption.** Suppose, contrary to the claim, that $p$ is algebraic. By Section 3.4, $p$ would then have to be algebraic irrational. Let $L_2=\ln 2$ and $L_3=\ln 3$.

First, $L_2/L_3$ is irrational: if this positive quotient were equal to $r/s$ with positive integers $r,s$, it would follow that $2^s=3^r$. This contradicts unique prime factorisation. If $L_2/L_3$ were algebraic irrational, then $3^{L_2/L_3}=2$ would be transcendental by Gelfond–Schneider, although 2 is algebraic. Hence $L_2/L_3$ is transcendental.

Now consider the four real numbers

```math
L_2,\quad L_3,\quad pL_2,\quad pL_3.
```

A rational linear relation would have the form

```math
(q_1+q_3p)L_2+(q_2+q_4p)L_3=0,
\qquad q_i\in\mathbb Q.
```

If $q_1+q_3p\ne0$, then $L_2/L_3$ could be written as a quotient of algebraic numbers, contradicting its transcendence. So $q_1+q_3p=0$. Since $L_3\ne0$, it follows that $q_2+q_4p=0$ as well. The irrationality of $p$ forces $q_1=q_2=q_3=q_4=0$. The four numbers are therefore linearly independent over $\mathbb Q$.

By Schanuel's conjecture, the field

```math
K=\mathbb Q(L_2,L_3,pL_2,pL_3,2,3,2^p,3^p)
```

then has transcendence degree at least 4 over $\mathbb Q$. The assumption that $p$ is algebraic implies, however, that adjoining $p$ does not increase the transcendence degree. In the correspondingly extended field, $L_2,L_3,2^p,3^p$ suffice as additional generators.

Moreover, the defining equation gives

```math
(2^p)^2+3^p-(3^p)^2=0.
```

This is a non-trivial polynomial relation between $2^p$ and $3^p$. These two elements can therefore contribute at most one to the transcendence degree. Together with $L_2$ and $L_3$ we obtain

```math
\mathrm{trdeg}_{\mathbb Q}K\le3.
```

This contradicts the lower bound of 4. Under Schanuel's assumption, $p$ therefore cannot be algebraic and is consequently transcendental. $\square$

**Status:** The proof of existence and uniqueness and the irrationality are proven unconditionally and formalised in Lean. The transcendence statement is here a mathematically derived theorem that depends on Schanuel; it has not been formalised in Lean. This document does not claim an unconditional proof of transcendence. The mere decimal expansion of the Pippi constant provides no evidence for it.

# 4. The Universal Transformation

## 4.1 Coordinates and back-transformation

On the non-negative real numbers we define

```math
T(x)=\left(\frac23x\right)^p.
```

The inverse function is

```math
T^{-1}(y)=\frac32y^{1/p}.
```

The functions are strictly monotone and mutually inverse. They do not merely transform individual symbols but all numerical values continuously. The classical coordinate of a Pippi element is $T(x)$; the label $x$ on the original number line is nevertheless retained.

For addition we have

```math
T(a\oplus b)=\left(\frac23\right)^p(a^p+b^p)=T(a)+T(b).
```

Correspondingly, for multiplication:

```math
T(a\circledast b)=\left(\frac23\cdot\frac23ab\right)^p=\left(\frac23a\right)^p\left(\frac23b\right)^p=T(a)T(b).
```

These two identities are the foundation of the whole thought experiment. An expression is translated into classical coordinates, evaluated conventionally and then transformed back.

## 4.2 Extension to negative numbers

The original power formula on the non-negative numbers alone does not permit arbitrary negative results. For a scientific calculator this is impractical. A bijective extension therefore uses the sign function:

```math
\boxed{T(x)=\mathrm{sgn}(x)
\left(\frac{2|x|}{3}\right)^p,\quad x\in\mathbb R.}
```

With $\mathrm{sgn}(0)=0$, the inverse map is

```math
\boxed{U(y)=T^{-1}(y)=\frac32\mathrm{sgn}(y)|y|^{1/p}.}
```

Both maps are continuous, strictly monotone and bijective on the whole real line. All four basic operations can thus be defined uniformly:

```math
a\oplus b=U(T(a)+T(b)),\qquad a\ominus b=U(T(a)-T(b)).
```

```math
a\circledast b=U(T(a)T(b)),\qquad a\oslash b=U(T(a)/T(b)),\quad b\ne0.
```

For negative values too, multiplication simplifies to $\tfrac23ab$ and division to $\tfrac{3a}{2b}$. The additive inverse of $a$ is still $-a$, because $T$ and $U$ are odd functions.

For addition there is also a direct formula with signed powers. With $s(x)=\mathrm{sgn}(x)|x|^p$,

```math
a\oplus b=\mathrm{sgn}(s(a)+s(b))
|s(a)+s(b)|^{1/p}.
```

The scaling factors cancel there. Subtraction is addition of the ordinary negative value. Thus $4\ominus4=0$, and for example $3\ominus9=-4$, since $4\oplus3=9$.

## 4.3 What is transformed?

| Value x | Classical coordinate T(x) (approx.) |
|---:|---:|
| -3 | -1.660680 |
| 0 | 0 |
| 1 | 0.743260 |
| 1.5 | 1 |
| 2 | 1.234318 |
| 3 | 1.660680 |
| 4 | 2.049806 |
| 6 | 2.757857 |
| 9 | 3.710486 |

The table illustrates why no contradiction with ordinary mathematics arises. We have $T(2)T(3)\approx2.049806=T(4)$. The ordinary product $2\cdot3$ is nevertheless 6: these are different calculations.

For $4\oplus3$ we add $T(4)$ and $T(3)$ and obtain approximately $3.710486=T(9)$. Transforming this coordinate back gives exactly 9. Had we added the ordinary values 4 and 3 directly, we would have obtained 7.

## 4.4 Geometric representation of a calculation

The following figure illustrates a complete calculation in Pippi coordinates. The blue curve is the forward map $T$, the orange curve the inverse map $U=T^{-1}$. The two diagrams deliberately swap the roles of the axes: on the left we go from Pippi coordinates to classical coordinates, on the right in the opposite direction.

![Figure 1 – Forward and back transformation of the Pippi product $2\circledast3=4$.](Pippi_Transformation.png){width=100%}

The guide lines mark the inputs, their classical coordinates and the back-translated result:

| Step | Operation | Value |
|---|---|---:|
| 1 | First input $a$ | 2 |
| 2 | Second input $b$ | 3 |
| 3 | Classical coordinate $T(a)$ | 1.234318 |
| 4 | Classical coordinate $T(b)$ | 1.660680 |
| 5 | Classical product $c=T(a)T(b)$ | 2.049806 |
| 6 | Pippi result $U(c)$ | 4 |

In the left panel, the input 2 is mapped by the blue curve to about 1.2343; similarly, the input 3 is mapped to about 1.6607. Multiplying these two classical coordinates gives $c\approx2.049806$. The green point on the blue curve is therefore at the classical height $T(4)=c$.

In the right panel, the same classical value is read as the horizontal input of the inverse function. The corresponding point lies at height 4. The equation therefore reads exactly

```math
2\circledast3=U(T(2)\cdot T(3))=4.
```

The diagram illustrates why the seemingly strange result does not contradict classical mathematics. It is not 2 and 3 that are multiplied in the ordinary way, but their transformed coordinates. Only the back-transformation yields the output 4. Applying the same steps to addition, one would replace the classical product in between with the sum.

In a common numerical coordinate system, the inverse curve is the reflection of $T$ in the line $y=x$. In the separate presentation of Figure 1, inversion corresponds to swapping the mathematical meaning of the axes. The rounded coordinates are illustrative values; the algebraic equation is exact.

## 4.5 Two-dimensional grid distortion: the Pippi plane

For points or vectors in the plane, the transformation is applied componentwise:

```math
\Phi(x,y)=(T(x),T(y)),\qquad
\Phi^{-1}(u,v)=(U(u),U(v)).
```

If addition and multiplication by scalars are defined componentwise according to Pippi arithmetic, the classical vector space structure can be transferred to the Pippi plane. $\Phi$ respects these operations; it is, however, not a linear map with respect to the unchanged ordinary vector space operations.

A continuous illustration of the transition is obtained by the graphical interpolation

```math
M_\alpha(x)=(1-\alpha)x+\alpha T(x),\qquad 0\le\alpha\le1.
```

Applied to the plane, $\Phi_\alpha(x,y)=(M_\alpha(x),M_\alpha(y))$. The end points correspond to the unchanged Pippi representation ($\alpha=0$) and the classical coordinates ($\alpha=1$). The intermediate states are a visualisation, not additional Pippi number systems. Since $M_\alpha$ is continuous, strictly monotone and unbounded in both directions, each of these intermediate states is continuous and invertible as a coordinate transformation.

![Figure 2 – Grid, unit circle, line and vectors at 0 %, 65 % and 100 % of the forward map. Equal axis scaling in all panels.](Pippi_2D_Gitter.png){width=100%}

### What the grid cells show

The blue grid represents integer lines of the original coordinates. Vertical lines $x=k$ become vertical lines $u=T(k)$; horizontal lines remain horizontal. The coordinate axes stay in place. Only the spacing of the grid lines changes.

For $x\ne0$ we have

```math
T'(x)=p\left(\frac23\right)^p|x|^{p-1}.
```

Since $p<1$, this derivative grows strongly near zero and decreases with increasing distance from the origin. Small intervals near zero can be stretched locally, while further out they are increasingly compressed. This is a statement about local derivatives, not a claim that every whole unit interval near zero must become larger. In particular, the grid cells shown are no longer of equal size.

### Why the Pippi unit circle does not look like an ordinary circle

The Pippi unit is $1_P=U(1)=1.5$. The Pippi unit circle is the set of points for which

```math
\mathrm{Pow}_P(x,2)\oplus
\mathrm{Pow}_P(y,2)=1_P
```

holds. Applying $T$ gives

```math
T(x)^2+T(y)^2=1.
```

The coordinates of the classical image therefore lie exactly on the ordinary unit circle. In Pippi coordinates the same condition reads

```math
\left|\frac{2x}{3}\right|^{2p}
+\left|\frac{2y}{3}\right|^{2p}=1.
```

This curve is a superellipse with exponent $2p\approx1.463548$. Its intercepts with the axes are $(\pm1.5,0)$ and $(0,\pm1.5)$, because the Pippi radius is one unit. In the course of the transformation, the violet curve in Figure 2 turns into an ordinary circle of radius 1.

### Why Pippi lines become classical lines

A Pippi line with Pippi coefficients $a,b,c$ satisfies

```math
(a\circledast x)\oplus(b\circledast y)=c.
```

In the classical coordinate system $(u,v)=\Phi(x,y)$ this becomes

```math
T(a)u+T(b)v=T(c).
```

Concretely, the orange curve in the figure is the preimage of the classical line $v=0.65u+0.25$. In ordinary original coordinates it is generally curved, but it is a line in the transferred algebraic sense. After the complete forward map it is straight in the Euclidean sense. Pippi lines through the origin remain geometrically straight too, because the signed power map is homogeneous for positive scalars.

### Vectors and a concrete point

The green arrows show vectors with origin $(0,0)$; the marked point is initially $P=(3,2)$. Its coordinates change as follows:

| State | Coordinates of the point |
|---|---|
| Pippi coordinates ($\alpha=0$) | (3.0000, 2.0000) |
| Interpolation ($\alpha=0.65$) | (2.1294, 1.5023) |
| Classical coordinates ($\alpha=1$) | (1.6607, 1.2343) |

The vector space isomorphism preserves vector addition and scalar multiplication if the operations, including the scalars, are transformed consistently. Ordinary lengths, areas, angles and linear interpolation, by contrast, are not invariant in general. If one defines a Pippi metric by pulling back the ordinary Euclidean metric, the complete map is an isometry with respect to this specially defined metric. That is an additional definition, not a claim about unchanged Euclidean distances.

Figure 2 thus illustrates the difference between preserving algebraic structure and preserving geometric shape. It complements the one-dimensional representation: there, individual values are transported; here, entire subsets and vectors of a plane.

# 5. An Axiomatic View

## 5.1 Ordered field

The structure

```math
\mathcal P=(\mathbb R,\oplus,\circledast,<)
```

with the operations defined above is an ordered field. The proof follows from transporting the field structure via $T$. The map

```math
T:\mathcal P\longrightarrow(\mathbb R,+,\cdot,<)
```

is bijective, preserves addition and multiplication and is strictly monotone. All field and order axioms are therefore inherited. This is a general mathematical construction often referred to as transport of structure.

| Property | Result in Pippi algebra |
|---|---|
| Closure under addition | For all real a, b |
| Closure under multiplication | For all real a, b |
| Associativity | Holds for addition and multiplication |
| Commutativity | Holds for addition and multiplication |
| Distributivity | Holds |
| Additive neutral element | 0 |
| Multiplicative neutral element | 1.5 |
| Additive inverse of a | -a |
| Multiplicative inverse of a non-zero a | 9/(4a) |
| Ordinary order of the values | Is preserved |
| Completeness | Is preserved via the order isomorphism |

On the non-negative real numbers alone, by contrast, there is only a semiring structure: negative additive inverses are missing. The scientific calculator therefore uses the extension to all of $\mathbb R$. In particular, the construction is a complete ordered field, not a number system essentially different from the real numbers.

## 5.2 The distributive law as a sample proof

For arbitrary real $a,b,c$ we have

```math
T(a\circledast(b\oplus c))=T(a)(T(b)+T(c)).
```

```math
T(a)(T(b)+T(c))=T(a)T(b)+T(a)T(c).
```

```math
T(a)T(b)+T(a)T(c)=T((a\circledast b)\oplus(a\circledast c)).
```

Since $T$ is injective, it follows that

```math
a\circledast(b\oplus c)
=(a\circledast b)\oplus(a\circledast c).
```

Instead of laborious case-by-case checks, it suffices to show that the transformation preserves structure and is bijective. This highlights the mathematical advantage of the chosen approach.

## 5.3 The natural numbers in the new field

The internal number one is $\mathbf1_P=U(1)=1.5$. The internal number two arises from adding two identity elements:

```math
\mathbf2_P=\mathbf1_P\oplus\mathbf1_P=U(2).
```

In general, the internal natural number is $\mathbf n_P=U(n)=\tfrac32n^{1/p}$. It differs from the ordinary numeral $n$, unless the two happen to coincide.

| Ordinary count n | Internal Pippi number U(n) (approx.) |
|---:|---:|
| 0 | 0 |
| 1 | 1.500000 |
| 2 | 3.867777 |
| 3 | 6.731279 |
| 4 | 9.973134 |
| 6 | 17.356726 |

If the symbols 2 and 3 consistently denoted the internal natural numbers $\mathbf2_P$ and $\mathbf3_P$, their product would be the internal number $\mathbf6_P$, as in every field of characteristic zero. The humorous initial equation works precisely because its digits are **ordinary labels of the underlying set**, while the operations come from the alternative algebra.

## 5.4 Uniqueness within a narrow family of models

The chosen multiplication forces the factor $2/3$ as long as we consider the family $kab$. Now let $T$ be a continuous, strictly increasing, structure-preserving map that translates this multiplication into ordinary multiplication and takes the value zero at zero. Its multiplicative identity must be mapped to 1.

Setting $F(u)=T(1.5u)$ for $u>0$, it follows that

```math
F(uv)=F(u)F(v).
```

A positive continuous multiplicative function of this kind can be written as $F(u)=u^p$: the logarithm $H(t)=\ln F(e^t)$ satisfies the additive Cauchy equation $H(s+t)=H(s)+H(t)$, and continuity forces $H(t)=pt$. Strict monotonicity means $p>0$. The condition $4\oplus3=9$ determines this exponent uniquely.

This uniqueness holds only under the stated regularity and model assumptions. Without these prerequisites, alternative constructions are possible. The thought experiment does not claim to have found the only possible Pippi algebra.

# 6. Computing in the Pippi Field

## 6.1 Notation

| Symbol | Operation | Definition |
|---|---|---|
| $\oplus$ | Addition | $U(T(a)+T(b))$ |
| $\ominus$ | Subtraction | $U(T(a)-T(b))$ |
| $\circledast$ | Multiplication | $\tfrac23ab$ |
| $\oslash$ | Division | $\tfrac{3a}{2b}$, $b\ne0$ |
| $=$ | Equality | Ordinary equality of values |

For nested expressions we use the usual order of operations: brackets, powers, multiplication and division, and finally addition and subtraction. This convention is part of the notation, not an additional field axiom.

## 6.2 A worked example

Consider the expression

```math
(3\circledast5)\oplus
6\circledast(7\circledast8).
```

The multiplication steps give

```math
3\circledast5=10,
\qquad 7\circledast8=\frac{112}{3},
```

```math
6\circledast\frac{112}{3}=\frac{448}{3}.
```

Now the Pippi addition follows:

```math
10\oplus\frac{448}{3}
=\left(10^p+\left(\frac{448}{3}\right)^p\right)^{1/p}
\approx178.249125206.
```

The classical comparison calculation with the same labelled numbers is

```math
(3\cdot5)+6(7\cdot8)=351.
```

The result 351 is not the classical coordinate of the Pippi result. The **isomorphic** classical calculation is rather

```math
(T(3)T(5))+T(6)(T(7)T(8)).
```

Only applying $U$ to its value afterwards yields the Pippi result. The calculator therefore shows the comparison calculation and the coordinate calculation separately.

## 6.3 Reciprocal and percent

Pippi division is the inverse of the Pippi product. For example, $6\oslash3=3$, because $3\circledast3=6$. The reciprocal of an element is the Pippi unit divided by that element. This gives the formula $9/(4a)$ already known.

The scientific calculator defines the percent sign as the transferred classical function $f(y)=y/100$. Thus

```math
a\%_P=U(T(a)/100).
```

This convention differs from ordinary division of the labelled value by 100, and also from Pippi division by a denominator labelled 100. A fully transferred division by the classical number 100 corresponds to Pippi division by the element $U(100)$.

# 7. Powers, Roots and Factorials

## 7.1 Powers with an ordinary exponent

For powers, two interpretations have to be kept apart. First, an exponent $n$ is an ordinary natural count of factors. Repeated Pippi multiplication gives, for $n\ge1$,

```math
\boxed{\mathrm{Pow}_P(a,n)=
\left(\frac23\right)^{n-1}a^n.}
```

For $n=0$, the empty product is defined as $\mathbf1_P=1.5$, for $a\ne0$. Negative integer exponents correspond to repeated multiplication of the Pippi inverse. In general, the calculator uses

```math
\mathrm{Pow}_P(a,n)=U(T(a)^n),
```

wherever the ordinary real power is defined. In particular, a non-integer ordinary exponent with a positive base serves as a continuous extension. $0^0$ and negative powers of zero are treated as undefined in the implementation.

| Expression | Pippi result | Ordinary result |
|---|---:|---:|
| $3^2$ | 6 | 9 |
| $3^3$ | 12 | 27 |
| $3^4$ | 24 | 81 |
| $3^5$ | 48 | 243 |
| $3^0$ | 1.5 | 1 |
| $(-3)^2$ | 6 | 9 |
| $3^{-1}$ | 0.75 | 1/3 |

In the calculator, the symbol `^` stands for this count interpretation. It is right-associative; in a nested exponent expression, its result is evaluated in the active system, but the resulting labelled value is then used as an ordinary exponent. This is an explicit decision about the calculator's notation, not a necessary property of the field.

## 7.2 The fully transferred power

Alternatively, the exponent itself can be understood as a Pippi element. It is then transformed by $T$ as well:

```math
\boxed{\mathrm{Pow}_{PP}(a,b)=U(T(a)^{T(b)}).}
```

The calculator calls this operation `powp(a;b)`. Thus, for example,

```math
\mathrm{Pow}_{PP}(a,U(2))=\mathrm{Pow}_P(a,2).
```

A user must therefore not expect `powp(3;2)` to give the same result as `3^2`: the ordinary label 2 is not the internal Pippi element $U(2)$. For a fully structure-preserving version of $x^y$, this additional transformation of the second argument is essential.

## 7.3 Roots

The $n$-th root with an ordinary positive degree $n$ is the inverse of the corresponding power on its domain:

```math
\mathrm{Root}_P(a,n)=U(\sqrt[n]{T(a)}).
```

For $a\ge0$ and $n>0$ one obtains

```math
\boxed{\mathrm{Root}_P(a,n)=
\sqrt[n]{\left(\frac32\right)^{n-1}a}.}
```

For odd integer degrees, the root can be extended to negative numbers. For even degrees, the root of a negative number is undefined in the real number system; nor do even powers have a two-sided inverse function on all of $\mathbb R$.

| Expression | Pippi result | Classical |
|---|---:|---:|
| $\sqrt{4}$ | 2.449490 | 2 |
| $\sqrt{6}$ | 3 | 2.449490 |
| $\sqrt{24}$ | 6 | 4.898979 |
| $\sqrt[3]{12}$ | 3 | 2.289428 |
| $\sqrt[3]{-12}$ | -3 | -2.289428 |

The functions `sqrt(a)`, `cbrt(a)` and `root(a;n)` use fixed or ordinary degrees. With `rootp(a;b)`, the degree of the root is also interpreted as a Pippi element: $n=T(b)$. Degree zero is excluded.

## 7.4 Two definitions of the factorial

The factorial once again illustrates the difference between an ordinary count and a Pippi element. One natural construction multiplies the ordinarily labelled numbers 1 to $n$ with Pippi multiplication:

```math
\mathrm{FactN}_P(n)
=1\circledast2\circledast\cdots\circledast n
=\left(\frac23\right)^{n-1}n!
```

for ordinary integers $n\ge1$, and $\mathrm{FactN}_P(0)=1.5$. Thus $3!_P=8/3$, since $1\circledast2=4/3$ and $(4/3)\circledast3=8/3$.

The fully transferred factorial, by contrast, is

```math
\mathrm{Fact}_P(a)=U(T(a)!),
```

where $T(a)$ must be a non-negative integer. For the internal element $U(3)$ the result is $U(6)\approx17.356726$. The two functions have different domains and must not be confused. The calculator offers both: `n!` or `factn(n)` for ordinarily labelled factors, and `fact(a)` for the transported classical factorial.

# 8. Scientific Functions

## 8.1 General transport of functions

For every classical real function $f:D\subseteq\mathbb R^k\to\mathbb R$ we define the Pippi counterpart

```math
\boxed{f_P(x_1,\ldots,x_k)=
 U(f(T(x_1),\ldots,T(x_k))).}
```

The domain is transformed as well: a combination of inputs is admissible if the transformed values lie in the original classical domain. Functions thereby inherit their composition relations. If $g$ is the inverse function of $f$, then $g_P(f_P(x))=x$ also holds on the corresponding domains.

The advantage of this rule is that no new algebra has to be invented for each scientific function. The classical implementations can be used. The change of coordinates is systematic, and the question of the mathematical properties of a transferred function reduces to a familiar one.

## 8.2 Exponential function and logarithms

The transferred functions are

```math
\exp_P(x)=U(e^{T(x)}),\qquad
\ln_P(x)=U(\ln(T(x))).
```

The logarithm requires $T(x)>0$, or equivalently $x>0$. We have $\ln_P(\exp_P(x))=x$ for real $x$. The familiar exponential equation carries over too:

```math
\exp_P(a\oplus b)=\exp_P(a)\circledast\exp_P(b).
```

In the Pippi field, Euler's number $e$ becomes the element $e_P=U(e)\approx5.882650$. Accordingly, $\exp_P(\mathbf1_P)=e_P$ and $\exp_P(0)=\mathbf1_P=1.5$.

The base-10 and base-2 logarithms are $U(\log_{10}(T(x)))$ and $U(\log_2(T(x)))$. With a freely chosen base argument, the logarithm has to be fully transferred to both arguments: $U(\log_{T(b)}(T(x)))$. The classical base must be positive and different from 1; in the Pippi system we therefore need $b>0$ and $b\ne1.5$.

## 8.3 Trigonometric functions

For the sine, for example,

```math
\sin_P(x)=U(\sin(T(x))).
```

Cosine, tangent and the inverse trigonometric functions are transferred in the same way. The constant $\pi_P=U(\pi)\approx7.169148$ is the Pippi counterpart of pi. An angle of classically $\pi/2$ corresponds to the element $U(\pi/2)$, not to the conventional number $\pi/2$ as a Pippi input.

This gives

```math
\sin_P(U(\pi/2))=U(1)=1.5.
```

So the Pippi sine is bounded by the labelled values -1.5 and 1.5; its classical coordinate stays in the interval $[-1,1]$. The familiar trigonometric identity becomes

```math
\sin_P(x)^2_P\oplus\cos_P(x)^2_P=\mathbf1_P.
```

Here the squared values are computed with Pippi multiplication. The right-hand side is the Pippi identity element, not the ordinary 1.

The calculator supports RAD and DEG. The angle measure is interpreted in classical coordinates: in DEG mode, the Pippi input $U(90)\approx702.499780$ corresponds to a right angle. Degree mode is thus consistently tied to the transfer rule. Hyperbolic functions and their inverses are independent of the angle measure.

## 8.4 Further functions

Hyperbolic sine, hyperbolic cosine, hyperbolic tangent, absolute value, sign, minimum, maximum and rounding functions can be transferred as well. Since $T$ is strictly monotone, the Pippi minimum and maximum agree with the ordinary choice of the smaller or larger value. Because $T$ is odd, the absolute value also agrees with the ordinary absolute value.

Among other things, the transferred sign function returns $\mathbf1_P$ instead of the ordinary 1 for positive arguments. The transferred floor operator returns internal integer elements: $\mathrm{floor}_P(x)=U(\lfloor T(x)\rfloor)$. This distinguishes it from rounding an ordinary real approximation for display on screen. The latter is not a Pippi operation but presentation.

# 9. Equations and Systems of Equations

## 9.1 Linear equations

A Pippi-linear equation reads

```math
a\circledast x\oplus b=c.
```

For $a\ne0$ it follows that

```math
x=(c\ominus b)\oslash a.
```

Alternatively, it can be solved in classical coordinates. With $z=T(x)$ we get

```math
T(a)z+T(b)=T(c).
```

The classical solution $z$ is translated back into a Pippi value with $U$. If $a=0$, the usual degenerate cases arise: either every value is a solution or no value satisfies the equation.

## 9.2 Quadratic equations

For

```math
a\circledast x^2_P\oplus b\circledast x\oplus c=0
```

one obtains the classical quadratic equation

```math
T(a)z^2+T(b)z+T(c)=0.
```

The discriminant in classical coordinates determines the number of real solutions. Back-transformation gives the Pippi solutions. The scientific calculator uses a numerically more favourable variant of the quadratic formula to reduce cancellation when the solutions differ greatly in size.

For example, the equation with $a=1.5$, $b=0$, $c=-6$ reads

```math
x^2_P\oplus(-6)=0.
```

Since $1.5$ is the Pippi unit, it simplifies to $x\circledast x=6$. The two real solutions are $x=3$ and $x=-3$. The classical equation with the same ordinarily labelled coefficients would instead be $1.5x^2-6=0$, with solutions $\pm2$.

# 10. Pippi Matrix Arithmetic

## 10.1 Componentwise transformation

For a matrix $A=(a_{ij})$ we define

```math
\mathcal T(A)=(T(a_{ij})).
```

This transformation of the entries must not be confused with the usual matrix function in the sense of a spectral decomposition. It is componentwise. Addition and the matrix product are defined with Pippi operations on the entries. Then

```math
\mathcal T(A\oplus B)=\mathcal T(A)+\mathcal T(B),
```

```math
\mathcal T(A\circledast B)=\mathcal T(A)\mathcal T(B),
```

where the second product denotes the ordinary matrix product in classical coordinates.

The Pippi identity matrix has 1.5 on the main diagonal and 0 elsewhere. $\mathcal T$ maps it to the classical identity matrix. Inverses, determinants and transposition can be transferred accordingly.

```math
\det_P(A)=U(\det(\mathcal T(A))).
```

The rank differs from the determinant: it describes a dimension, that is, an ordinary count. The rank is therefore not transformed back with $U$. It is invariant under the field isomorphism.

## 10.2 A concrete example

The system

```math
\begin{pmatrix}2&1\\1&3\end{pmatrix}
\circledast
\begin{pmatrix}x_1\\x_2\end{pmatrix}
=
\begin{pmatrix}4\\9\end{pmatrix}
```

denotes a matrix product in the Pippi field, meaning that the products and sums inside the matrix multiplication are Pippi operations. The classical coordinate equation is approximately

```math
\begin{pmatrix}
1.234318&0.743260\\
0.743260&1.660680
\end{pmatrix}
\begin{pmatrix}z_1\\z_2\end{pmatrix}
=
\begin{pmatrix}2.049806\\3.710486\end{pmatrix}.
```

Solving classically and transforming back componentwise gives

```math
\begin{pmatrix}x_1\\x_2\end{pmatrix}
\approx
\begin{pmatrix}0.475738417\\3.976971877\end{pmatrix}.
```

The ordinary comparison calculation with the original numbers as classical matrix entries yields $x_1=0.6$ and $x_2=2.8$. The differing solutions demonstrate the distinction between the alternative algebra and ordinary arithmetic with the same labelled values.

## 10.3 Under- and overdetermined systems

Gauss–Jordan elimination can be applied to rectangular matrices in the same way. If the transformed system is inconsistent, the Pippi system has no solution. With full column rank and consistency, the solution is unique. Free variables yield a solution set consisting of a particular solution and linear combinations of basis vectors of the null space.

In the back-transformation, the linear combinations must be expressed with Pippi operations. If $z=z_0+\sum_i\lambda_iw_i$ is the classical representation, then componentwise

```math
x=x_0\oplus\bigoplus_i t_i\circledast v_i,
\qquad t_i=U(\lambda_i).
```

The values $x_0, v_i$ are the componentwise back-transformations of the classical vectors. The number of free parameters is preserved.

# 11. Implementation of the Scientific Calculator

## 11.1 Architecture

The HTML calculator consists of HTML, CSS and JavaScript and needs no external library or network connection. Its interface distinguishes between the scientific calculator, matrices and systems of linear equations, and single linear and quadratic equations. The computational logic is organised into independent functions.

The expression parser breaks number inputs, constants, operators, brackets and function arguments down into an abstract syntax tree. No JavaScript code from user input is executed. Precedence and the handling of signs are implemented by recursive descent. Scientific functions are only evaluated from an explicitly defined set.

The evaluator has a Pippi mode and a classical mode. In Pippi mode it works either with directly simplified formulas, such as the scaled product, or with the transformation into classical coordinates. For each calculation step it can show the visible value and its classical coordinates.

Pseudocode for a fully transferred function:

```text
p = unique positive root of
    (4/9)^p + (1/3)^p - 1 = 0

T(x) = sign(x) * (2 * abs(x) / 3)^p
U(y) = 1.5 * sign(y) * abs(y)^(1/p)

PIPPI_FUNCTION(f, args):
    coordinates = map(T, args)
    value = f(coordinates)
    return U(value)
```

The control flow is deterministic. No AI is needed at runtime. Matrices and equations are solved by applying classical numerical methods to transformed data. This makes the construction particularly instructive for software development: one semantic translation function is enough to transport existing algorithms into a different algebraic representation.

## 11.2 Scientific feature set

| Area | Supported operations |
|---|---|
| Basic arithmetic | Addition, subtraction, multiplication, division |
| Powers | Ordinary exponents, fully transformed exponents |
| Roots | Square, cube and general roots, transformed root degree |
| Logarithms | ln, log10, log2, logarithm with arbitrary base |
| Functions | exp, absolute value, sign, reciprocal, min, max, rounding functions |
| Trigonometry | sin, cos, tan, inverse functions, atan2, RAD/DEG |
| Hyperbolic functions | sinh, cosh, tanh and inverse functions |
| Factorials | Ordinary count of Pippi factors, fully transferred factorial |
| Constants | pi, e, one, Ans, volatile memory |
| Matrices | Addition, subtraction, product, scalar multiplication, transposition, determinant, inverse, rank |
| Equations | Single real linear and quadratic equations; systems of linear equations |
| Transparency | Comparison in classical mode, coordinate calculation, back-transformation and calculation steps |

A clarification on the matrix functions: scalar multiplication means $sA$, not the inner product of two vectors. An inner product can, however, be evaluated as the product of a row matrix and a column matrix. The systems of linear equations support unique, inconsistent and underdetermined cases.

## 11.3 Input conventions and examples

The HTML calculator provides Pippi operator symbols. User input may also contain the familiar ASCII operators; the active mode determines the semantics. Commas and points are decimal separators. Multiple function arguments are separated by semicolons, for example `root(12;3)`. Exponentiation is right-associative. A unary minus binds more weakly than a power, so `-3^2` is interpreted as the negative of a square.

| Input | Pippi mode | Classical mode |
|---|---:|---:|
| `2*3` | 4 | 6 |
| `4+3` | 9 | 7 |
| `3^2` | 6 | 9 |
| `sqrt(6)` | 3 | 2.449490 |
| `root(12;3)` | 3 | 2.289428 |
| `ln(exp(3))` | 3 | 3 |
| `3!` | 2.666667 | 6 |
| `rec(3)` | 0.75 | 1/3 |
| `sin(pi/(one+one))` | 1.5 | 1 |

The last example reads the constant `one` as the multiplicative identity in each system. The comparison uses the same syntax but system-dependent constants. When the two ordinarily labelled numbers 3 and 2 are entered, by contrast, the same labels are read in both modes.

## 11.4 Numerical limits

The scientific calculator uses standard double-precision JavaScript floating-point numbers. This entails rounding, potential overflow or underflow, cancellation near zero and limited representability of large numbers. The mathematical equality $4\oplus3=9$ is exact; its numerical computation may nevertheless deviate slightly. The display uses up to twelve significant digits, and the implementation tolerates very small relative rounding deviations, for instance when subtracting nearly equal numbers.

For Gauss–Jordan elimination and rank determination, rows are scaled and pivot tolerances are used. A nearly singular matrix may therefore be treated numerically as singular. Results of an ill-conditioned system should be verified by checking residuals and, if necessary, with higher-precision algorithms.

Functions remain restricted to their real domains. Complex numbers, symbolic manipulation of equations, general nonlinear systems, automatic differentiation and arbitrary precision are not implemented. These restrictions concern the calculator, not necessarily the mathematical possibility of defining further structures via a suitable isomorphism.

# 12. Didactic Value

## 12.1 Keeping rules and concepts apart

The thought experiment is well suited to clarifying the difference between a symbol, a value and an operation. A plus sign denotes ordinary addition only if its semantics are fixed accordingly. A field axiom, in turn, demands certain relationships between abstract operations, not a particular typographical notation.

The claim that mathematics is arbitrary would nevertheless be wrong. Once the operations are defined, their consequences follow necessarily. We cannot assert an additional equality at will without checking whether it contradicts the definitions. Mathematics leaves room in the choice of structures, but within a structure it is strictly bound by rules.

Pippi algebra shows this connection particularly well: an unfamiliar identity element of 1.5 is permissible. The claim that 1 is nevertheless the neutral element, on the other hand, would be false in the chosen system. Calculating differently therefore requires not less but more conceptual discipline.

## 12.2 Change of coordinates and semantics

A related principle appears again and again in mathematics and computer science: problems can be translated into a suitable representation, solved there and translated back. Here this translation is exact and structure-preserving. The transformation does not replace understanding of the problem, but it allows existing methods to be reused.

In software terms, the approach can be described as a semantic adapter. The input language uses Pippi operators, a transformation layer translates them into ordinary algebraic operations, and an output layer presents the results in Pippi representation again. An important ingredient is the defined meaning of constants, arguments and exponents, because otherwise outwardly identical expressions receive different interpretations.

## 12.3 Exercises

1. Compute $6\circledast9$ and check the difference from the classical product.
2. Show that $a\circledast1.5=a$ holds, whereas $a\circledast1$ does not yield $a$ in general.
3. Determine $9\ominus3$ without numerical exponentiation, using the initial equations.
4. Check that $(-3)\circledast(-3)=6$ and $(-3)\oplus3=0$.
5. Determine $\sqrt{54}_P$ and check the result by squaring.
6. Show why the internal Pippi number two is the element $U(2)$ and not the ordinary label 2.
7. State the Pythagorean theorem in Pippi notation for the transferred quantities of a right-angled triangle.
8. Compare `3^2` with `powp(3;2)` and explain why the exponents are interpreted differently.
9. Compute the Pippi determinant of the Pippi identity matrix and compare it with the classical value.
10. Check whether the system $2\circledast x\oplus3=9$ has the solution 3. Justify your answer.

**Hints for solutions:** 1: 36. 2: Scaled multiplication gives $\tfrac23a\cdot1.5=a$. 3: 4. 4: Product 6, sum 0. 5: 9. 6: Repeated addition of the identity element yields $U(1+1)$. 7: $a^2_P\oplus b^2_P=c^2_P$, if the quantities were transferred by $U$ from a classical geometry. 8: `3^2` uses the ordinary exponent 2, whereas `powp` translates the exponent with $T$. 9: The Pippi determinant is 1.5, classical coordinate 1. 10: Yes, since $2\circledast3=4$ and $4\oplus3=9$.

# 13. Limits of the Thought Experiment and Outlook

The construction produces no new theorems about ordinary multiplication, no refutation of ordinary addition and no new physics. An isomorphism means precisely that the algebraic structure remains the same in its essential properties. Every suitably translated algebraic statement formulated in the Pippi field has a corresponding statement in the classical field.

The methods could be developed further: complex numbers by an explicit transport of structure onto suitable coordinates, polynomials and factorisation, symbolic term rewriting, numerical root finding, and analysis with precisely specified notions of derivative. In geometry, one would have to clarify whether lengths, areas and angles are regarded as transferred classical quantities or as ordinarily labelled measurements. In analysis, it is equally crucial which difference quotients and limits are defined and which quantities are transformed. Such extensions could not be justified by merely changing a symbol.

A further research question of the thought experiment would be the classification of other operations that satisfy the same three equations. Our construction favours continuity, preservation of order, simple multiplication and the availability of an explicit inverse transformation. Other models could prioritise other axioms, such as discreteness or a finite underlying set. They would not automatically be equivalent and would have to be checked for consistency separately.

A sensible next practical step would be a complete symbolic algebra adapter: it could translate expressions in Pippi notation into a classical computer algebra system, simplify them there and transform the results back. For numerical questions, the HTML calculator already shows how far this approach carries.

# 14. Formal Verification with Lean 4

## 14.1 Proof assistant and objective

While the mathematical chapters contain proofs for human readers, a proof assistant has to reproduce every logical inference in a formalised mathematical environment. Lean 4 is an interactive proof assistant whose kernel checks proof terms against the formal type theory. Mathlib provides, among other things, the real numbers, power functions, field axioms and the theory of algebraic integers.

Pippi arithmetic was implemented as a self-contained Lean namespace. The complete source file comprises **420 lines and 66 theorems** (state of formalisation as of 31 December 2026). It was successfully checked in the official Lean web editor with Lean **4.38.0-rc2 and Mathlib**. The compiler output contained no errors and no warnings; the final six messages were the results of the axiom check. No proof gaps with `sorry` or `admit` and no self-introduced axioms are used.

The formalisation is not a formally verified implementation of the HTML calculator. It verifies the exact algebraic specification on real numbers. The general transfer rule provides a basis for further functions; the individual numerical algorithms, the 2D diagrams, matrix operations, logarithmic and trigonometric functions were not each formalised separately in this file.

## 14.2 Definition and proof of the Pippi constant

Lean first defines the continuous, strictly decreasing function

```math
f(x)=(4/9)^x+(1/3)^x.
```

The intermediate value theorem is used to prove that a solution exists in the interval $(0,1)$. `Classical.choose` defines $p$ from this existence proof. Monotonicity gives uniqueness, and algebraic rearrangement yields the original defining equation.

~~~lean
noncomputable def p : ℝ := Classical.choose root_exists

theorem p_spec : 0 < p ∧ p < 1 ∧ rootFun p = 1 :=
  Classical.choose_spec root_exists

theorem p_unique (x : ℝ) (h : rootFun x = 1) : x = p :=
  rootFun_strictAnti.injective (h.trans p_spec.2.2.symm)
~~~

The complete source code in the appendix also contains the auxiliary lemmas needed for these statements. `noncomputable` means here that the exact real constant and the construction built on it are not themselves defined as an executable numerical algorithm. The calculator's numerical computations and the formal exact definition are deliberately kept separate.

## 14.3 The formal construction of the field

The signed power function makes it possible to handle negative numbers and zero. The mutually inverse functions $T$ and $U$ are defined on all of $\mathbb R$. Lean proves that they invert each other, that $T$ is strictly monotone and that it is compatible with all four basic operations.

A new data type `Number` wraps the ordinary set of reals without changing its standard Mathlib instances. The isomorphism becomes the source of the field structure of this new type:

~~~lean
structure Number where
  val : ℝ

noncomputable def numberEquiv : Number ≃ ℝ where
  toFun x := T x.val
  invFun y := ⟨U y⟩
  left_inv x := by cases x; simp [U_T]
  right_inv y := T_U y

noncomputable instance : Field Number := numberEquiv.field
~~~

`Number` thus has a valid Mathlib field structure. On the ordinary set of reals, the alternative operations are defined with the Lean symbols `⊕ₚ`, `⊖ₚ`, `⊛ₚ` and `⊘ₚ`; the suffix avoids clashes with existing Lean notation. The theorems `field_add_val` and `field_mul_val` connect the abstract field instance with exactly these previously defined operations.

For example, the distributive law is reduced to an ordinary real distributive law by applying the injective $T$ to both sides:

~~~lean
theorem left_distrib (a b c : ℝ) :
    a ⊛ₚ (b ⊕ₚ c) = (a ⊛ₚ b) ⊕ₚ (a ⊛ₚ c) := by
  apply T_injective
  simp only [T_mul, T_add]
  ring
~~~

This is precisely the approach of Chapter 5 in formally machine-checkable form. The order compatibilities proved in addition concern the ordinary order of the underlying set of reals. Completeness also follows mathematically from the monotone field isomorphism; the source code registers a `Field` instance, not a separate complete ordered field instance.

## 14.4 Overview of the central formally proven statements

| Statement | Lean theorem(s) |
|---|---|
| Continuity, decrease, existence | `rootFun_continuous`, `rootFun_strictAnti`, `root_exists` |
| $0<p<1$ and uniqueness | `p_spec`, `p_unique` |
| $4^p+3^p=9^p$ | `p_equation` |
| $2\circledast3=4$ | `two_mul_three` |
| $3\circledast3=6$ | `three_mul_three` |
| $4\oplus3=9$ | `four_add_three` |
| Inverse maps and bijectivity | `U_T`, `T_U`, `T_injective`, `T_surjective` |
| Addition, subtraction, multiplication, division under $T$ | `T_add`, `T_sub`, `T_mul`, `T_div` |
| Commutativity and associativity | `add_comm`, `add_assoc`, `mul_comm`, `mul_assoc` |
| Additive identity 0, multiplicative identity 1.5, inverses | `add_zero`, `add_neg`, `mul_one`, `mul_inv` |
| Distributivity | `left_distrib`, `right_distrib` |
| Scaled division | `div_eq_scaled` |
| Order and positivity | `T_strictMono`, `add_lt_add_left`, `mul_pos` |
| Function transport and composition | `T_lift`, `lift_comp`, `lift_id` |
| Natural powers, $3^2_P=6$ | `pow_zero`, `pow_succ`, `pow_two`, `three_squared` |
| Square root of non-negative squares, $\sqrt{6}_P=3$ | `sqrt_of_square`, `sqrt_six` |
| Irrationality of $p$ | `p_not_nat_ratio`, `p_irrational` |

One small convention distinguishes the Lean field from the user interface: Mathlib totalises division by zero (the value is zero). Lean also defines the empty natural product at exponent 0 for every base. The calculator, by contrast, reports an error for division by zero and for $0^0$. The guarded rules on their ordinary domains agree.

## 14.5 Formal irrationality

The proof strategy corresponds to Section 3.4. Lean first proves that $p\ne m/n$ for arbitrary positive $m,n\in\mathbb N$. `IsIntegral ℤ` expresses the property of being integral over the integers. `IsIntegral.of_pow` and the ring closure rules carry this property from $3^m$ to $3^p$, $3^p-1$ and the corresponding powers. The theorem that $\mathbb Z$ is integrally closed in $\mathbb Q$ forces the denominator of $(4/3)^m$ to be 1. With `Rat.den_pow`, the actual reduced denominator turns out to be $3^m$, which gives the contradiction.

The final theorem then rules out every rational representation of $p$ via the canonical numerator and denominator:

~~~lean
theorem p_irrational : Irrational p := by
  intro ⟨q, hq⟩
  have hqpos : (0 : ℝ) < (q : ℝ) := hq ▸ p_pos
  have hn : 0 < q.num := Rat.num_pos.mpr (Rat.cast_pos.mp hqpos)
  have hm : 0 < q.num.toNat := by omega
  have hcast : ((q.num.toNat : ℕ) : ℝ) = (q.num : ℝ) := by
    exact_mod_cast Int.toNat_of_nonneg hn.le
  apply p_not_nat_ratio q.num.toNat q.den hm q.den_pos
  rw [hcast, ← Rat.cast_def, hq]
~~~

In Mathlib, `Irrational p` is defined as $p$ not belonging to the set of rational embeddings in $\mathbb R$. It is therefore not merely a test of finitely many fractions but the general formal exclusion of all rational numbers.

## 14.6 Axiom check and reproducibility

The six `#print axioms` commands at the end of the source file check the foundations of the central proofs. For each of the theorems `p_equation`, `four_add_three`, `left_distrib`, `field_mul_val`, `sqrt_six` and `p_irrational`, only the three foundations usual in Lean were reported:

~~~text
[propext, Classical.choice, Quot.sound]
~~~

In particular, `sorryAx` appeared in none of these reports. The axioms used are propositional extensionality, classical choice and quotient soundness. The proof thus uses the established classical foundation of Lean; none of the Pippi equations was assumed as an axiom.

The file `Pippi_Arithmetik.lean` can be opened in the [official Lean web editor](https://live.lean-lang.org/) in an environment with Mathlib. For a local Lean/Mathlib installation of a compatible version, the check command is for example `lake env lean Pippi_Arithmetik.lean`. The complete source file is reproduced unchanged in Appendix A.

The limit of the statement is important: the geometry graphics and the conditional transcendence statement of Section 3.5 are mathematical supplements to this document, but not formally verified Lean theorems of their own. In particular, it would be misleading to infer transcendence from the successful Lean verification of irrationality.

# 15. Conclusion

The initial question can be answered with a clear mathematical distinction. No, the usual numbers and usual operations cannot simply be made to give the desired results. Yes, the same real numbers can carry an alternative, mathematically consistent algebra.

The scaled multiplication

```math
a\circledast b=\frac23ab
```

and the addition defined via a strictly increasing power transformation satisfy all three Pippi equations. The unique parameter within the chosen family is $p\approx0.731773941349524$. The signed extension to $\mathbb R$ yields a complete ordered field that is isomorphic to classical real algebra via $T$.

The Pippi constant is provably irrational. The field structure, the three initial equations, the mutual transformation, selected laws for powers and roots and the irrationality proof are formally verified with Lean 4. In this work, transcendence remains a conditional consequence.

The thought experiment combines a humorous starting point with a central mathematical principle: the choice of representation and of operations can change without any loss of internal consistency. The scientific calculator lets this idea be experienced and shows, for every result, its relationship to ordinary algebra.

**Pippi algebra does not calculate wrongly. It calculates according to other, precisely defined rules.**

---

*Methodological note:* This document is a self-contained derivation of our thought experiment and not a comprehensive literature review. The standard number-theoretic results for the conditional transcendence statement are referenced below. The concepts used (field, isomorphism, Cauchy equation, Gaussian elimination) belong to established mathematics; the Pippi notation and the choice of numerical conventions are specific to this model.


## Literature and technical references

[1] Gelfond–Schneider theorem, presentation and proof in the mathematical lecture notes of the University of Oxford, Section 3.2: [The Gelfond-Schneider Theorem](https://people.maths.ox.ac.uk/pila/Nex.pdf).

[2] *Some remarks on Schanuel's conjecture*, Annals of Pure and Applied Logic 108 (2001), pp. 15–18, [DOI: 10.1016/S0168-0072(00)00039-7](https://doi.org/10.1016/S0168-0072(00)00039-7).

[3] Lean 4, official [web editor with Mathlib](https://live.lean-lang.org/). Verification of the accompanying source file on 31 December 2026 with Lean 4.38.0-rc2.

# Appendix A. Complete Lean Source Code

The following code is the unchanged, machine-checked content of the file `Pippi_Arithmetik.lean`. It contains the definitions, 66 theorems and the six axiom checks. The separate source file is preferable for direct copying or compiling.

~~~lean
import Mathlib

/-! Pippi arithmetic: exact constant and signed power transport. -/
namespace Pippi
noncomputable section

noncomputable def rootFun (x : ℝ) : ℝ := (4 / 9 : ℝ) ^ x + (1 / 3 : ℝ) ^ x

theorem rootFun_continuous : Continuous rootFun := by
  unfold rootFun
  exact (Real.continuous_const_rpow (by norm_num : (4 / 9 : ℝ) ≠ 0)).add
    (Real.continuous_const_rpow (by norm_num : (1 / 3 : ℝ) ≠ 0))

theorem rootFun_strictAnti : StrictAnti rootFun := by
  intro x y h
  unfold rootFun
  have h₁ := Real.rpow_lt_rpow_of_exponent_gt (by norm_num : (0 : ℝ) < 4 / 9)
    (by norm_num : (4 / 9 : ℝ) < 1) h
  have h₂ := Real.rpow_lt_rpow_of_exponent_gt (by norm_num : (0 : ℝ) < 1 / 3)
    (by norm_num : (1 / 3 : ℝ) < 1) h
  linarith

theorem root_exists : ∃ x : ℝ, 0 < x ∧ x < 1 ∧ rootFun x = 1 := by
  have hm : (1 : ℝ) ∈ Set.Icc (rootFun 1) (rootFun 0) := by
    constructor <;> norm_num [rootFun, Real.rpow_one, Real.rpow_zero]
  obtain ⟨x, hx, heq⟩ := intermediate_value_Icc' (a := (0 : ℝ)) (b := 1)
    (by norm_num) rootFun_continuous.continuousOn hm
  refine ⟨x, ?_, ?_, heq⟩
  · by_contra! hn
    have h := rootFun_strictAnti.antitone hn
    rw [heq] at h
    norm_num [rootFun, Real.rpow_zero] at h
  · by_contra! hn
    have h := rootFun_strictAnti.antitone hn
    rw [heq] at h
    norm_num [rootFun, Real.rpow_one] at h

noncomputable def p : ℝ := Classical.choose root_exists

theorem p_spec : 0 < p ∧ p < 1 ∧ rootFun p = 1 := Classical.choose_spec root_exists

theorem p_pos : 0 < p := p_spec.1

theorem p_lt_one : p < 1 := p_spec.2.1

theorem p_unique (x : ℝ) (h : rootFun x = 1) : x = p :=
  rootFun_strictAnti.injective (h.trans p_spec.2.2.symm)

theorem p_equation : (4 : ℝ) ^ p + (3 : ℝ) ^ p = (9 : ℝ) ^ p := by
  have h := p_spec.2.2
  unfold rootFun at h
  rw [Real.div_rpow (by norm_num : (0 : ℝ) ≤ 4) (by norm_num : (0 : ℝ) ≤ 9)] at h
  rw [show (1 / 3 : ℝ) = 3 / 9 by norm_num,
    Real.div_rpow (by norm_num : (0 : ℝ) ≤ 3) (by norm_num : (0 : ℝ) ≤ 9)] at h
  rw [← add_div] at h
  simpa using (div_eq_iff (ne_of_gt (Real.rpow_pos_of_pos (by norm_num : (0 : ℝ) < 9) p))).mp h

noncomputable def spow (q x : ℝ) : ℝ := if 0 ≤ x then x ^ q else -((-x) ^ q)

theorem spow_nonneg (q : ℝ) {x : ℝ} (hx : 0 ≤ x) : spow q x = x ^ q := by
  simp [spow, hx]

theorem spow_neg_branch (q : ℝ) {x : ℝ} (hx : x < 0) : spow q x = -((-x) ^ q) := by
  simp [spow, not_le.mpr hx]

theorem spow_zero {q : ℝ} (hq : 0 < q) : spow q 0 = 0 := by
  simp [spow, Real.zero_rpow (ne_of_gt hq)]

theorem spow_one (x : ℝ) : spow 1 x = x := by
  by_cases hx : 0 ≤ x
  · rw [spow_nonneg 1 hx, Real.rpow_one]
  · rw [spow_neg_branch 1 (lt_of_not_ge hx), Real.rpow_one, neg_neg]

theorem spow_neg {q : ℝ} (hq : 0 < q) (x : ℝ) : spow q (-x) = -spow q x := by
  rcases lt_trichotomy x 0 with h | h | h
  · rw [spow_neg_branch q h, spow_nonneg q (by linarith : 0 ≤ -x), neg_neg]
  · subst x
    simp [spow_zero hq]
  · rw [spow_neg_branch q (by linarith : -x < 0), spow_nonneg q h.le, neg_neg]

theorem spow_comp (r q x : ℝ) : spow q (spow r x) = spow (r * q) x := by
  by_cases hx : 0 ≤ x
  · rw [spow_nonneg r hx, spow_nonneg q (Real.rpow_nonneg hx r),
      spow_nonneg (r * q) hx, Real.rpow_mul hx]
  · have hn := lt_of_not_ge hx
    have hp : (0 : ℝ) < -x := by linarith
    rw [spow_neg_branch r hn, spow_neg_branch q (neg_neg_of_pos (Real.rpow_pos_of_pos hp r)),
      neg_neg, spow_neg_branch (r * q) hn, Real.rpow_mul hp.le]

theorem spow_mul_nonneg (q : ℝ) {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    spow q (a * b) = spow q a * spow q b := by
  rw [spow_nonneg q (mul_nonneg ha hb), spow_nonneg q ha, spow_nonneg q hb,
    Real.mul_rpow ha hb]

theorem spow_mul {q : ℝ} (hq : 0 < q) (a b : ℝ) : spow q (a * b) = spow q a * spow q b := by
  by_cases ha : 0 ≤ a
  · by_cases hb : 0 ≤ b
    · exact spow_mul_nonneg q ha hb
    · have hb' : 0 ≤ -b := by linarith
      calc
        spow q (a * b) = spow q (-(a * -b)) := by congr 1; ring
        _ = -spow q (a * -b) := spow_neg hq _
        _ = -(spow q a * spow q (-b)) := by rw [spow_mul_nonneg q ha hb']
        _ = spow q a * spow q b := by rw [spow_neg hq]; ring
  · have ha' : 0 ≤ -a := by linarith
    by_cases hb : 0 ≤ b
    · calc
        spow q (a * b) = spow q (-(-a * b)) := by congr 1; ring
        _ = -spow q (-a * b) := spow_neg hq _
        _ = -(spow q (-a) * spow q b) := by rw [spow_mul_nonneg q ha' hb]
        _ = spow q a * spow q b := by rw [spow_neg hq]; ring
    · have hb' : 0 ≤ -b := by linarith
      calc
        spow q (a * b) = spow q (-a * -b) := by congr 1; ring
        _ = spow q (-a) * spow q (-b) := spow_mul_nonneg q ha' hb'
        _ = spow q a * spow q b := by rw [spow_neg hq, spow_neg hq]; ring

theorem spow_strictMono {q : ℝ} (hq : 0 < q) : StrictMono (spow q) := by
  intro a b hab
  by_cases ha : 0 ≤ a
  · have hb := ha.trans hab.le
    rw [spow_nonneg q ha, spow_nonneg q hb]
    exact Real.rpow_lt_rpow ha hab hq
  · have ha' := lt_of_not_ge ha
    by_cases hb : 0 ≤ b
    · rw [spow_neg_branch q ha', spow_nonneg q hb]
      have h := Real.rpow_pos_of_pos (show 0 < -a by linarith) q
      have h' := Real.rpow_nonneg hb q
      linarith
    · have hb' := lt_of_not_ge hb
      rw [spow_neg_branch q ha', spow_neg_branch q hb']
      have h := Real.rpow_lt_rpow (show 0 ≤ -b by linarith) (show -b < -a by linarith) hq
      linarith

noncomputable def T (x : ℝ) : ℝ := spow p ((2 / 3) * x)
noncomputable def U (y : ℝ) : ℝ := (3 / 2) * spow (1 / p) y

theorem U_T (x : ℝ) : U (T x) = x := by
  unfold U T
  rw [spow_comp, show p * (1 / p) = 1 by field_simp [ne_of_gt p_pos], spow_one]
  ring

theorem T_U (y : ℝ) : T (U y) = y := by
  unfold T U
  rw [show (2 / 3 : ℝ) * (3 / 2 * spow (1 / p) y) = spow (1 / p) y by ring,
    spow_comp, show (1 / p) * p = 1 by field_simp [ne_of_gt p_pos], spow_one]

theorem T_injective : Function.Injective T := fun a b h => by
  have h' := congrArg U h
  simpa only [U_T] using h'

theorem T_surjective : Function.Surjective T := fun y => ⟨U y, T_U y⟩

theorem T_strictMono : StrictMono T := by
  intro a b hab
  exact spow_strictMono p_pos (by change (2 / 3 : ℝ) * a < (2 / 3 : ℝ) * b; linarith)

theorem T_zero : T 0 = 0 := by
  unfold T
  rw [mul_zero, spow_zero p_pos]

theorem T_one : T (3 / 2) = 1 := by
  unfold T
  rw [show (2 / 3 : ℝ) * (3 / 2) = 1 by norm_num]
  simp [spow, Real.one_rpow]

theorem T_neg (a : ℝ) : T (-a) = -T a := by
  unfold T
  rw [mul_neg, spow_neg p_pos]

noncomputable def add (a b : ℝ) : ℝ := U (T a + T b)
noncomputable def sub (a b : ℝ) : ℝ := U (T a - T b)
noncomputable def mul (a b : ℝ) : ℝ := (2 / 3) * a * b
noncomputable def div (a b : ℝ) : ℝ := U (T a / T b)

scoped infixl:65 " ⊕ₚ " => add
scoped infixl:65 " ⊖ₚ " => sub
scoped infixl:70 " ⊛ₚ " => mul
scoped infixl:70 " ⊘ₚ " => div

theorem T_add (a b : ℝ) : T (a ⊕ₚ b) = T a + T b := T_U _
theorem T_sub (a b : ℝ) : T (a ⊖ₚ b) = T a - T b := T_U _
theorem T_div (a b : ℝ) : T (a ⊘ₚ b) = T a / T b := T_U _

theorem T_mul (a b : ℝ) : T (a ⊛ₚ b) = T a * T b := by
  unfold T mul
  rw [show (2 / 3 : ℝ) * ((2 / 3) * a * b) = ((2 / 3) * a) * ((2 / 3) * b) by ring]
  exact spow_mul p_pos _ _

theorem T_nonnegative {x : ℝ} (hx : 0 ≤ x) : T x = (2 / 3 : ℝ) ^ p * x ^ p := by
  unfold T
  rw [spow_nonneg p (mul_nonneg (by norm_num) hx), Real.mul_rpow (by norm_num) hx]

theorem two_mul_three : (2 : ℝ) ⊛ₚ 3 = 4 := by norm_num [mul]
theorem three_mul_three : (3 : ℝ) ⊛ₚ 3 = 6 := by norm_num [mul]

theorem four_add_three : (4 : ℝ) ⊕ₚ 3 = 9 := by
  apply T_injective
  rw [T_add, T_nonnegative (by norm_num : (0 : ℝ) ≤ 4),
    T_nonnegative (by norm_num : (0 : ℝ) ≤ 3), T_nonnegative (by norm_num : (0 : ℝ) ≤ 9),
    ← mul_add, p_equation]

/-! The field laws and its compatibility with the usual real order. -/
theorem add_comm (a b : ℝ) : a ⊕ₚ b = b ⊕ₚ a := by
  apply T_injective
  simp only [T_add]
  ring

theorem add_assoc (a b c : ℝ) : (a ⊕ₚ b) ⊕ₚ c = a ⊕ₚ (b ⊕ₚ c) := by
  apply T_injective
  simp only [T_add]
  ring

theorem add_zero (a : ℝ) : a ⊕ₚ 0 = a := by
  apply T_injective
  simp [T_add, T_zero]

theorem zero_add (a : ℝ) : 0 ⊕ₚ a = a := by rw [add_comm, add_zero]

theorem add_neg (a : ℝ) : a ⊕ₚ (-a) = 0 := by
  apply T_injective
  simp [T_add, T_neg, T_zero]

theorem mul_comm (a b : ℝ) : a ⊛ₚ b = b ⊛ₚ a := by
  apply T_injective
  simp only [T_mul]
  ring

theorem mul_assoc (a b c : ℝ) : (a ⊛ₚ b) ⊛ₚ c = a ⊛ₚ (b ⊛ₚ c) := by
  apply T_injective
  simp only [T_mul]
  ring

theorem mul_one (a : ℝ) : a ⊛ₚ (3 / 2) = a := by
  apply T_injective
  simp [T_mul, T_one]

theorem one_mul (a : ℝ) : (3 / 2) ⊛ₚ a = a := by rw [mul_comm, mul_one]

theorem mul_zero (a : ℝ) : a ⊛ₚ 0 = 0 := by norm_num [mul]

theorem zero_mul (a : ℝ) : 0 ⊛ₚ a = 0 := by rw [mul_comm, mul_zero]

theorem left_distrib (a b c : ℝ) : a ⊛ₚ (b ⊕ₚ c) = (a ⊛ₚ b) ⊕ₚ (a ⊛ₚ c) := by
  apply T_injective
  simp only [T_mul, T_add]
  ring

theorem right_distrib (a b c : ℝ) : (a ⊕ₚ b) ⊛ₚ c = (a ⊛ₚ c) ⊕ₚ (b ⊛ₚ c) := by
  apply T_injective
  simp only [T_mul, T_add]
  ring

theorem T_ne_zero {a : ℝ} (ha : a ≠ 0) : T a ≠ 0 := by
  intro h
  apply ha
  exact T_injective (h.trans T_zero.symm)

theorem mul_inv (a : ℝ) (ha : a ≠ 0) : a ⊛ₚ U ((T a)⁻¹) = 3 / 2 := by
  apply T_injective
  rw [T_mul, T_U, T_one]
  exact mul_inv_cancel₀ (T_ne_zero ha)

theorem div_eq_scaled (a b : ℝ) : a ⊘ₚ b = (3 / 2) * (a / b) := by
  by_cases hb : b = 0
  · subst b
    have hz : a ⊘ₚ 0 = 0 := by
      apply T_injective
      rw [T_div, T_zero, div_zero]
    rw [hz]
    norm_num
  · have h : ((3 / 2 : ℝ) * (a / b)) ⊛ₚ b = a := by
      unfold mul
      field_simp
    have h' := congrArg T h
    rw [T_mul] at h'
    apply T_injective
    rw [T_div]
    exact ((eq_div_iff (T_ne_zero hb)).mpr h').symm

theorem sub_eq_add_neg (a b : ℝ) : a ⊖ₚ b = a ⊕ₚ (-b) := by
  apply T_injective
  rw [T_sub, T_add, T_neg]
  ring

theorem zero_ne_one : (0 : ℝ) ≠ 3 / 2 := by norm_num

theorem add_lt_add_left (a b c : ℝ) (h : a < b) : c ⊕ₚ a < c ⊕ₚ b := by
  apply T_strictMono.lt_iff_lt.mp
  rw [T_add, T_add]
  linarith [T_strictMono h]

theorem mul_pos (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : 0 < a ⊛ₚ b := by
  unfold mul
  positivity

noncomputable def coordinateEquiv : ℝ ≃ ℝ where
  toFun := T
  invFun := U
  left_inv := U_T
  right_inv := T_U

/-! Function transport: composition is preserved, independently of the function. -/
noncomputable def lift (f : ℝ → ℝ) (a : ℝ) : ℝ := U (f (T a))

theorem T_lift (f : ℝ → ℝ) (a : ℝ) : T (lift f a) = f (T a) := T_U _

theorem lift_comp (f g : ℝ → ℝ) (a : ℝ) : lift f (lift g a) = lift (f ∘ g) a := by
  apply T_injective
  simp [T_lift]

theorem lift_id (a : ℝ) : lift id a = a := by
  simp [lift, U_T]

noncomputable def pow (a : ℝ) (n : ℕ) : ℝ := U ((T a) ^ n)

theorem pow_zero (a : ℝ) : pow a 0 = 3 / 2 := by
  apply T_injective
  simp [pow, T_U, T_one]

theorem pow_succ (a : ℝ) (n : ℕ) : pow a (n+1) = pow a n ⊛ₚ a := by
  apply T_injective
  simp [pow, T_U, T_mul, _root_.pow_succ]

theorem pow_two (a : ℝ) : pow a 2 = a ⊛ₚ a := by
  apply T_injective
  simp [pow, T_U, T_mul, _root_.pow_two]

theorem three_squared : pow 3 2 = 6 := by rw [pow_two, three_mul_three]


/-! A bundled field on a fresh type, without altering the usual real field. -/
structure Number where
  val : ℝ

noncomputable def numberEquiv : Number ≃ ℝ where
  toFun x := T x.val
  invFun y := ⟨U y⟩
  left_inv x := by cases x; simp [U_T]
  right_inv y := T_U y

noncomputable instance : Field Number := numberEquiv.field

theorem field_add_val (a b : Number) : (a + b).val = a.val ⊕ₚ b.val := rfl

theorem field_mul_val (a b : Number) : (a * b).val = a.val ⊛ₚ b.val := by
  change U (T a.val * T b.val) = a.val ⊛ₚ b.val
  apply T_injective
  rw [T_U, T_mul]

noncomputable def sqrt (a : ℝ) : ℝ := lift Real.sqrt a

theorem sqrt_of_square (a : ℝ) (ha : 0 ≤ a) : sqrt (a ⊛ₚ a) = a := by
  apply T_injective
  rw [sqrt, T_lift, T_mul]
  have hT : 0 ≤ T a := by rw [← T_zero]; exact T_strictMono.monotone ha
  rw [← _root_.pow_two, Real.sqrt_sq hT]

theorem sqrt_six : sqrt 6 = 3 := by
  rw [← three_mul_three]
  exact sqrt_of_square 3 (by norm_num)

/-! Irrationality: a rational exponent makes a nonintegral rational integral. -/
theorem p_not_nat_ratio (m n : ℕ) (hm : 0 < m) (hn : 0 < n) :
    p ≠ (m : ℝ) / n := by
  intro hp
  have hnR : (n : ℝ) ≠ 0 := by exact_mod_cast (ne_of_gt hn)
  have raise (x : ℝ) (hx : 0 ≤ x) : (x ^ p) ^ n = x ^ m := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hx, hp, div_mul_cancel₀ _ hnR, Real.rpow_natCast]
  have int3 : IsIntegral ℤ ((3 : ℝ) ^ p) := by
    apply IsIntegral.of_pow hn
    rw [raise 3 (by norm_num)]
    simpa using (isIntegral_algebraMap (R := ℤ) (A := ℝ) (x := 3)).pow m
  have h3pos : 0 < (3 : ℝ) ^ p := Real.rpow_pos_of_pos (by norm_num) _
  have h9 : (9 : ℝ) ^ p = (3 : ℝ) ^ p * (3 : ℝ) ^ p := by
    rw [show (9 : ℝ) = 3 * 3 by norm_num, Real.mul_rpow (by norm_num) (by norm_num)]
  have heq : (4 / 3 : ℝ) ^ p = (3 : ℝ) ^ p - 1 := by
    rw [Real.div_rpow (by norm_num) (by norm_num)]
    apply (div_eq_iff (ne_of_gt h3pos)).2
    have h := p_equation
    rw [h9] at h
    nlinarith
  have hint : IsIntegral ℤ (((4 / 3 : ℝ) ^ p) ^ n) := by
    rw [heq]
    exact (int3.sub isIntegral_one).pow n
  rw [raise (4 / 3) (by norm_num)] at hint
  have hrat : IsIntegral ℤ ((4 / 3 : ℚ) ^ m) := by
    apply (isIntegral_algebraMap_iff (R := ℤ) (A := ℚ) (B := ℝ)).mp
    push_cast
    exact hint
  obtain ⟨z, hz⟩ := (IsIntegrallyClosed.isIntegral_iff (R := ℤ) (K := ℚ)).mp hrat
  change (z : ℚ) = (4 / 3 : ℚ) ^ m at hz
  have hd := congrArg Rat.den hz
  rw [Rat.den_pow] at hd
  have hzden : (z : ℚ).den = 1 := by simp
  have h43den : (4 / 3 : ℚ).den = 3 := by norm_num [Rat.div_def]
  rw [hzden, h43den] at hd
  have hlt : 1 < (3 : ℕ) ^ m := one_lt_pow₀ (by norm_num) (ne_of_gt hm)
  omega

theorem p_irrational : Irrational p := by
  intro ⟨q, hq⟩
  have hqpos : (0 : ℝ) < (q : ℝ) := hq ▸ p_pos
  have hn : 0 < q.num := Rat.num_pos.mpr (Rat.cast_pos.mp hqpos)
  have hm : 0 < q.num.toNat := by omega
  have hcast : ((q.num.toNat : ℕ) : ℝ) = (q.num : ℝ) := by
    exact_mod_cast Int.toNat_of_nonneg hn.le
  apply p_not_nat_ratio q.num.toNat q.den hm q.den_pos
  rw [hcast, ← Rat.cast_def, hq]

end
end Pippi


#print axioms Pippi.p_equation
#print axioms Pippi.four_add_three
#print axioms Pippi.left_distrib
#print axioms Pippi.field_mul_val
#print axioms Pippi.sqrt_six
#print axioms Pippi.p_irrational
~~~
