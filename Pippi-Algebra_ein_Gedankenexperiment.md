---
title: "Pippi-Algebra – ein Gedankenexperiment"
subtitle: "Wie aus absichtlich falschen Rechenergebnissen eine konsistente alternative Algebra entsteht"
lang: de-DE
date: "31. Dezember 2026 · erweiterte und formal verifizierte Fassung"
geometry: margin=25mm
fontsize: 11pt
documentclass: scrartcl
colorlinks: true
linkcolor: teal
---

# Zusammenfassung

Kann eine Algebra existieren, in der $2\times3=4$, $4+3=9$ und $3\times3=6$ mathematisch korrekte Aussagen sind, ohne den Ziffern beliebige neue Bedeutungen zu geben? Dieses Gedankenexperiment entwickelt eine bejahende Antwort unter einer wichtigen Präzisierung: Die Ziffern bleiben Bezeichnungen der üblichen reellen Zahlen, die Rechenoperationen werden jedoch neu definiert. Ein neues Multiplikationszeichen $\circledast$ und ein neues Additionszeichen $\oplus$ verhindern die Verwechslung mit der gewöhnlichen Arithmetik.

Ausgangspunkt ist die skalierte Multiplikation $a\circledast b=\tfrac23ab$. Damit gelten die beiden gewünschten Multiplikationsgleichungen bereits. Eine geeignete Potenztransformation liefert eine mit dieser Multiplikation distributive Addition. Ihr einziger freier Exponent wird so bestimmt, dass auch $4\oplus3=9$ gilt. Die anschließende Erweiterung auf die gesamte reelle Zahlengerade ergibt einen angeordneten Körper, der zu $\mathbb R$ isomorph ist.

Das Ergebnis ist weder eine Widerlegung der klassischen Mathematik noch die Entdeckung eines neuen Zahlentyps. Es ist eine alternative, über einen Isomorphismus definierte Koordinatendarstellung eines bekannten algebraischen Systems. Gerade deshalb lässt es sich präzise untersuchen: Die Rechengesetze, neutralen Elemente, Potenzen, Wurzeln, Logarithmen, trigonometrischen Funktionen, Gleichungen und Matrizen können konsistent übertragen werden. Ein wissenschaftlicher HTML-Taschenrechner demonstriert die Rechenoperationen, zeigt klassische Koordinaten und berechnet die Rücktransformation.

Die erweiterte Fassung beweist außerdem, dass die eindeutig bestimmte Pippi-Konstante irrational ist. Dieser Satz und die grundlegende algebraische Struktur werden durch 66 Lean-4-Theoreme mit Mathlib formal verifiziert. Eine bedingte Transzendenzaussage unter der Schanuel-Vermutung präzisiert die Grenze der zahlentheoretischen Erkenntnis. Zwei grafische Darstellungen zeigen die Transformation einzelner Rechenwerte und ganzer geometrischer Objekte.

**Schlüsselbegriffe:** Irrationalität, formale Verifikation, angeordneter Körper, Transport algebraischer Struktur, Isomorphismus, nichtlineare Addition, skalierte Multiplikation, numerische Arithmetik, Gedankenexperiment.

## Inhaltsübersicht

| Grundlagen | Vertiefung und Anwendung |
|---|---|
| [1. Die Ausgangsfrage](#die-ausgangsfrage) | [8. Wissenschaftliche Funktionen](#wissenschaftliche-funktionen) |
| [2. Die Pippi-Multiplikation](#die-pippi-multiplikation) | [9. Gleichungen und Gleichungssysteme](#gleichungen-und-gleichungssysteme) |
| [3. Die Pippi-Addition](#die-pippi-addition) | [10. Pippi-Matrizenrechnung](#pippi-matrizenrechnung) |
| [4. Die universelle Transformation](#die-universelle-transformation) | [11. Implementierung des wissenschaftlichen Rechners](#implementierung-des-wissenschaftlichen-rechners) |
| [5. Axiomatische Betrachtung](#axiomatische-betrachtung) | [12. Didaktische Bedeutung](#didaktische-bedeutung) |
| [6. Rechnen im Pippi-Körper](#rechnen-im-pippi-körper) | [13. Grenzen des Gedankenexperiments und Ausblick](#grenzen-des-gedankenexperiments-und-ausblick) |
| [7. Potenzen, Wurzeln und Fakultäten](#potenzen-wurzeln-und-fakultäten) | [14. Formale Verifikation mit Lean 4](#formale-verifikation-mit-lean-4) |
| [Anhang A: Vollständiger Lean-Quellcode](#anhang-a-vollständiger-lean-quellcode) | [15. Fazit](#fazit) |

# 1. Die Ausgangsfrage

## 1.1 Drei ungewöhnliche Rechnungen

Die spielerische Rechenwelt von Pippi Langstrumpf motiviert drei Bedingungen. In unserer Notation lauten sie:

```math
2\circledast3=4,\qquad
4\oplus3=9,\qquad
3\circledast3=6.
```

Wir behandeln diese Aussagen nicht als Behauptungen über die klassische Addition und Multiplikation, sondern als Anforderungen an die Konstruktion einer alternativen Algebra. Damit ändert sich die Fragestellung grundlegend: Statt zu prüfen, ob eine falsche Aussage wahr wird, fragen wir, welche mathematische Struktur die vorgegebenen Aussagen erfüllt.

Das Gleichheitszeichen behält seine übliche Bedeutung. Die Gleichung $2\circledast3=4$ besagt, dass die neu definierte binäre Operation auf den Zahlenwerten 2 und 3 tatsächlich den gewöhnlich als 4 bezeichneten reellen Zahlenwert ergibt. Dagegen bleibt die gewöhnliche Aussage $2\times3=6$ unverändert richtig.

Der Ursprung des Beispiels ist humorvoll. Die Konstruktion selbst soll dagegen überprüfbaren mathematischen Anforderungen genügen: Die Operationen sollen abgeschlossen und wohldefiniert sein, vertraute Rechengesetze erfüllen und einen systematischen Zusammenhang mit der gewöhnlichen Mathematik besitzen.

## 1.2 Was lässt sich nicht durch eine andere Zahlenbasis erreichen?

Ein Stellenwertsystem mit anderer Basis verändert die Darstellung mehrstelliger Zahlen. Bei zulässigen einstelligen Ziffern bleiben ihre Werte jedoch erhalten. Wenn 2, 3, 4 und 6 ihre gewöhnlichen Werte besitzen und die gewöhnliche Multiplikation gilt, kann ein Basiswechsel aus $2\times3$ nicht die Zahl 4 machen.

Auch modulare Arithmetik löst nicht beide Anforderungen gleichzeitig. Die erste Multiplikation würde $6\equiv4\pmod m$ verlangen; die zweite $9\equiv6\pmod m$. Folglich müsste $m$ sowohl 2 als auch 3 teilen. Weil $\gcd(2,3)=1$, bleibt für einen ganzzahligen positiven Modul nur $m=1$. Dieser triviale Fall unterscheidet keine Restklassen mehr und entspricht nicht der beabsichtigten Algebra.

Eine reine Umkodierung der Ziffern könnte passende Gleichungen erzeugen. Das wäre allerdings eine Änderung der Notation, etwa indem ein anderes Ziffernsymbol für einen bestehenden Zahlenwert verwendet wird. Hier wird ausdrücklich ein anderer Weg gewählt: Die Zeichen 2, 3, 4 und so weiter behalten ihre üblichen reellen Werte. Neue Operationen arbeiten auf diesen Werten.

## 1.3 Was bedeutet „dieselben Zahlen“?

Die Trägermenge ist $\mathbb R$. Die Zahl 3 ist auf der gewöhnlichen reellen Zahlengeraden weiterhin 3. Allerdings sind die natürlichen Zahlen **innerhalb** eines Körpers nicht beliebig festgelegt: Sie entstehen durch wiederholte Addition des multiplikativen Einselements. Da dieses Einselement in unserem Modell nicht die gewöhnliche Zahl 1 ist, fallen die internen natürlichen Zahlen und die gewöhnlichen Zahlenbeschriftungen auseinander.

Diese Unterscheidung ist entscheidend. Man kann nicht gleichzeitig alle gewöhnlichen Zahlenwerte, alle gewöhnlichen Rechenoperationen und die üblichen Peano-Nachfolger beibehalten und dann die drei gewünschten Gleichungen verlangen. Unser Begriff „Pippi-Zahl“ meint also ein Element der unveränderten reellen Trägermenge, ausgewertet mit Pippi-Operationen. Es handelt sich nicht um eine neue Ziffernkodierung, aber um eine andere algebraische Interpretation derselben Trägermenge.

# 2. Die Pippi-Multiplikation

## 2.1 Der einfachste Ansatz

Wir suchen zunächst eine Multiplikation in der Form

```math
a\circledast b=k\,ab.
```

Hier bezeichnet $ab$ das gewöhnliche Produkt. Aus der ersten Bedingung $2\circledast3=4$ folgt $6k=4$, also $k=\tfrac23$. Die zweite Multiplikationsbedingung ergibt $9k=6$ und damit denselben Faktor. Die beiden Bedingungen sind also miteinander vereinbar.

Die Pippi-Multiplikation wird festgelegt als

```math
\boxed{a\circledast b=\frac23 ab.}
```

Beispiele:

```math
2\circledast3=\frac23\cdot2\cdot3=4,
```

```math
3\circledast3=\frac23\cdot3\cdot3=6.
```

| a | b | Gewöhnliches Produkt | Pippi-Produkt |
|---:|---:|---:|---:|
| 2 | 3 | 6 | 4 |
| 3 | 3 | 9 | 6 |
| 4 | 6 | 24 | 16 |
| 1 | 3 | 3 | 2 |
| 1,5 | 7 | 10,5 | 7 |
| -3 | 4 | -12 | -8 |

Die Konstruktion ist bewusst schlicht. Innerhalb der Familie $kab$ ist $k=\tfrac23$ durch die Bedingungen eindeutig festgelegt. Daraus folgt nicht, dass die drei Ausgangsbedingungen jede denkbare Algebra eindeutig bestimmen. Man könnte andere Operationsfamilien untersuchen. Unsere Wahl hat den Vorteil der Einfachheit und erlaubt später eine besonders transparente Transformation.

## 2.2 Neutrales Element und Inverses

In der gewöhnlichen Multiplikation ist 1 das neutrale Element. Für die neu definierte Multiplikation suchen wir stattdessen ein Element $\mathbf1_P$, so dass

```math
a\circledast\mathbf1_P=a.
```

Für $a\ne0$ liefert dies $\tfrac23\mathbf1_P=1$ und folglich

```math
\boxed{\mathbf1_P=\frac32.}
```

Die gewöhnliche Zahl 1 ist also nicht mehr das multiplikative Einselement. Das ist keine Inkonsistenz, sondern eine unmittelbare Konsequenz der Definition. Ein Körper benötigt ein multiplikatives neutrales Element; es muss nicht durch das gewöhnliche Symbol 1 beschriftet sein, wenn wir die Zahlenwerte der Trägermenge unverändert lassen.

Für $a\ne0$ erfüllt das multiplikative Inverse die Gleichung $a\circledast a^{-1_P}=\tfrac32$. Es ergibt sich

```math
a^{-1_P}=\frac{9}{4a}.
```

Der Pippi-Kehrwert von 3 ist daher 0,75. Die Probe $3\circledast0{,}75=1{,}5$ zeigt die korrekte Bedeutung des Inversen. Division durch null ist wie in einem gewöhnlichen Körper ausgeschlossen.

# 3. Die Pippi-Addition

## 3.1 Warum nicht einfach zwei dazuzählen?

Aus $4+3=7$ ließe sich die gewünschte 9 oberflächlich gewinnen, indem man die Addition als $a+b+2$ definiert. Diese Operation ist zwar kommutativ und assoziativ, ihr neutrales Element wäre aber -2, und die skalierte Multiplikation wäre im Allgemeinen nicht distributiv dazu. Eine Sammlung isoliert passender Rechenregeln ist noch kein konsistenter Körper.

Wir benötigen deshalb eine Addition, die sich systematisch mit der Multiplikation verträgt. Auf nichtnegativen Zahlen bietet sich eine Potenztransformation an:

```math
a\oplus b=(a^p+b^p)^{1/p},\qquad a,b\ge0,\ p>0.
```

Sie ist homogen, kommutativ und assoziativ. Das neutrale Element bleibt 0. Die Homogenität bedeutet, dass für einen nichtnegativen gewöhnlichen Faktor $c$ die Gleichung

```math
c(a\oplus b)=(ca)\oplus(cb)
```

gilt. Dadurch verträgt sich die Operation auch mit der skalierten Multiplikation.

## 3.2 Bestimmung des Exponenten

Die dritte Ausgangsbedingung erzwingt

```math
(4^p+3^p)^{1/p}=9.
```

Äquivalent ist

```math
\left(\frac49\right)^p+\left(\frac13\right)^p=1.
```

Setzen wir $g(p)=(4/9)^p+(1/3)^p-1$, so gilt $g(0)=1>0$ und $g(1)=\tfrac79-1=-\tfrac29<0$. Die Funktion ist stetig. Ihre Ableitung lautet

```math
g'(p)=\left(\frac49\right)^p\ln\left(\frac49\right)
+\left(\frac13\right)^p\ln\left(\frac13\right).
```

Beide Logarithmen sind negativ. Deshalb gilt $g'(p)<0$, wodurch $g$ streng monoton fällt. Nach dem Zwischenwertsatz gibt es genau eine Lösung in $(0,1)$, und wegen der Monotonie keine weitere positive Lösung.

Der wissenschaftliche Rechner bestimmt den Parameter per Bisektion. Er startet mit dem Intervall $[0,1]$ und halbiert es so lange, bis die numerische Genauigkeit ausgeschöpft ist. Der Wert beträgt näherungsweise

```math
\boxed{p\approx0{,}731773941349524.}
```

Die mathematische Definition verwendet den exakten, implizit bestimmten Parameter, nicht dessen gerundeten Dezimalwert. Somit ist $4\oplus3=9$ in der Theorie eine exakte Gleichheit. Der Taschenrechner zeigt numerische Näherungen an.

## 3.3 Wie unterscheidet sich die Addition?

Für $p\in(0,1)$ wird die Addition gleichgerichteter positiver Zahlen größer als die gewöhnliche Summe. Beispielsweise gilt $4\oplus3=9>7$. Für identische positive Summanden erhält man

```math
a\oplus a=2^{1/p}a.
```

Weil $1/p>1$, ist der Faktor $2^{1/p}$ größer als 2. Die arithmetischen Effekte sind damit gegenläufig: Bei positiven Faktoren ist das Pippi-Produkt um ein Drittel kleiner als das gewöhnliche Produkt; die Pippi-Addition positiver Zahlen beschleunigt dagegen das Wachstum.

Das Zahlenverhalten ist nicht konstant additiv verschoben, sondern nichtlinear. Gerade diese Nichtlinearität ist notwendig, damit sowohl die dritte Gleichung als auch die algebraische Konsistenz erreicht werden.

## 3.4 Die Pippi-Konstante: Existenz, Eindeutigkeit und Irrationalität

**Definition.** Die Pippi-Konstante $p$ ist die eindeutige reelle Zahl, für die

```math
\boxed{4^p+3^p=9^p.}
```

Die Herleitung in Abschnitt 3.2 beweist bereits, dass $0<p<1$ gilt. Die dort betrachtete Funktion $g$ ist sogar auf ganz $\mathbb R$ streng fallend, weshalb es keine weitere reelle Lösung gibt. Ihre Stetigkeit und die Vorzeichen bei 0 und 1 liefern die Existenz. Innerhalb der in Abschnitt 5.4 präzisierten Familie ergibt sich die Konstante somit zwingend aus den drei Ausgangsbedingungen, nicht erst durch eine numerische Anpassung.

Eine hochpräzise numerische Auswertung ergibt

```math
p\approx0{,}73177394134952437564037166626614794.
```

Diese Dezimaldarstellung dient lediglich der Orientierung. Der folgende zahlentheoretische Beweis ist exakt und verwendet keine numerische Näherung.

### Satz: Die Pippi-Konstante ist irrational

**Behauptung.** $p\notin\mathbb Q$.

**Beweis.** Angenommen, $p$ wäre rational. Wegen $p>0$ gäbe es positive ganze Zahlen $m,n$ mit $p=m/n$. Teilt man die Definitionsgleichung durch $3^p$, so erhält man

```math
\left(\frac43\right)^p+1=3^p.
```

Setzen wir $z=3^{m/n}$. Dann erfüllt $z$ die monische Polynomgleichung

```math
z^n-3^m=0.
```

Ein algebraisches Element heißt **ganz über $\mathbb Z$** (algebraische ganze Zahl), wenn es Nullstelle eines normierten Polynoms mit ganzzahligen Koeffizienten ist. Also ist $z$ algebraisch ganz. Algebraische ganze Zahlen bilden einen Ring; insbesondere ist $z-1$ algebraisch ganz und auch jede natürliche Potenz davon.

Aus der umgeformten Definitionsgleichung folgt aber

```math
(z-1)^n=\left(\frac43\right)^m=\frac{4^m}{3^m}.
```

Damit wäre die rationale Zahl $4^m/3^m$ algebraisch ganz. Jede rationale algebraische ganze Zahl ist eine gewöhnliche ganze Zahl. Dies lässt sich unmittelbar zeigen: Ist ein vollständig gekürzter Bruch $a/b$ mit $b>0$ Nullstelle eines normierten Polynoms vom Grad $d$ mit ganzzahligen Koeffizienten, dann ergibt die Multiplikation der Polynomgleichung mit $b^d$, dass $b$ den Wert $a^d$ teilt. Wegen $\gcd(a,b)=1$ folgt $b=1$.

Andererseits haben $4^m=2^{2m}$ und $3^m$ keine gemeinsamen Primfaktoren. Der Bruch $4^m/3^m$ ist daher vollständig gekürzt, und sein Nenner ist $3^m>1$. Er ist folglich **keine** ganze Zahl.

Das ist ein Widerspruch. Die Annahme eines rationalen Exponenten ist falsch. Damit gilt

```math
\boxed{p\in\mathbb R\setminus\mathbb Q.}\qquad\square
```

Dieser Beweis wird in Kapitel 14 mit dem Beweisassistenten Lean 4 nachvollzogen. Dort werden die Integraleigenschaft algebraischer ganzer Zahlen, der Übergang von $\mathbb R$ nach $\mathbb Q$ und der Widerspruch beim rationalen Nenner formal überprüft.

## 3.5 Ist die Pippi-Konstante sogar transzendent?

Eine reelle Zahl heißt algebraisch, wenn sie Nullstelle eines von null verschiedenen Polynoms mit rationalen Koeffizienten ist; andernfalls heißt sie transzendent. Die Irrationalität allein beweist keine Transzendenz, wie etwa $\sqrt2$ illustriert.

Der vorangegangene Beweis schließt rationale Exponenten aus, nicht aber grundsätzlich algebraische irrationale Exponenten. Es gibt jedoch eine präzise bedingte Aussage: Unter der klassischen Schanuel-Vermutung ist die Pippi-Konstante transzendent.

### Satz (bedingt durch die Schanuel-Vermutung)

Unter der Annahme der Schanuel-Vermutung folgt, dass $p$ transzendent ist.

**Voraussetzungen.** Der Satz von Gelfond-Schneider besagt in der hier benötigten reellen Form: Ist $a>0$ algebraisch mit $a\ne1$ und ist $b$ algebraisch irrational, dann ist $a^b$ transzendent [1]. Die Schanuel-Vermutung besagt, dass für über $\mathbb Q$ linear unabhängige komplexe Zahlen $z_1,\ldots,z_k$ der von diesen Zahlen und ihren Exponentialwerten erzeugte Körper Transzendenzgrad mindestens $k$ über $\mathbb Q$ besitzt [2]. Der Transzendenzgrad misst die maximale Anzahl algebraisch unabhängiger Elemente einer Körpererweiterung.

**Beweis unter dieser Annahme.** Nehmen wir entgegen der Behauptung an, $p$ sei algebraisch. Nach Abschnitt 3.4 müsste $p$ dann algebraisch irrational sein. Setzen wir $L_2=\ln 2$ und $L_3=\ln 3$.

Zunächst ist $L_2/L_3$ irrational: Wäre dieser positive Quotient gleich $r/s$ mit positiven ganzen $r,s$, so würde $2^s=3^r$ folgen. Das widerspricht der eindeutigen Primfaktorzerlegung. Wäre $L_2/L_3$ algebraisch irrational, dann wäre $3^{L_2/L_3}=2$ nach Gelfond-Schneider transzendent, obwohl 2 algebraisch ist. Folglich ist $L_2/L_3$ transzendent.

Nun betrachten wir die vier reellen Zahlen

```math
L_2,\quad L_3,\quad pL_2,\quad pL_3.
```

Eine rationale lineare Relation hätte die Form

```math
(q_1+q_3p)L_2+(q_2+q_4p)L_3=0,
\qquad q_i\in\mathbb Q.
```

Wäre $q_1+q_3p\ne0$, ließe sich $L_2/L_3$ als Quotient algebraischer Zahlen schreiben, im Widerspruch zu seiner Transzendenz. Also gilt $q_1+q_3p=0$. Da $L_3\ne0$, gilt ebenso $q_2+q_4p=0$. Die Irrationalität von $p$ erzwingt $q_1=q_2=q_3=q_4=0$. Die vier Zahlen sind somit über $\mathbb Q$ linear unabhängig.

Nach der Schanuel-Vermutung hat nun der Körper

```math
K=\mathbb Q(L_2,L_3,pL_2,pL_3,2,3,2^p,3^p)
```

Transzendenzgrad mindestens 4 über $\mathbb Q$. Aus der Annahme, dass $p$ algebraisch sei, folgt jedoch, dass das Hinzufügen von $p$ den Transzendenzgrad nicht erhöht. In dem entsprechend erweiterten Körper genügen $L_2,L_3,2^p,3^p$ als zusätzliche Erzeuger.

Außerdem gilt aufgrund der Definitionsgleichung

```math
(2^p)^2+3^p-(3^p)^2=0.
```

Dies ist eine nichttriviale polynomiale Relation zwischen $2^p$ und $3^p$. Diese beiden Elemente können also höchstens einen zum Transzendenzgrad beitragen. Zusammen mit $L_2$ und $L_3$ erhalten wir

```math
\mathrm{trdeg}_{\mathbb Q}K\le3.
```

Das widerspricht der unteren Schranke 4. Unter der Schanuel-Annahme kann $p$ somit nicht algebraisch sein, und ist folglich transzendent. $\square$

**Status:** Der Existenz- und Eindeutigkeitsbeweis sowie die Irrationalität sind unbedingt bewiesen und in Lean formalisiert. Die Transzendenzaussage ist hier ein mathematisch hergeleiteter, aber von Schanuel abhängiger Satz; sie wurde nicht in Lean formalisiert. Dieses Dokument beansprucht keinen unbedingten Transzendenzbeweis. Die bloße Dezimalentwicklung der Pippi-Konstante liefert dafür keinen Beleg.

# 4. Die universelle Transformation

## 4.1 Koordinaten und Rücktransformation

Wir definieren auf den nichtnegativen reellen Zahlen

```math
T(x)=\left(\frac23x\right)^p.
```

Die inverse Funktion ist

```math
T^{-1}(y)=\frac32y^{1/p}.
```

Die Funktionen sind streng monoton und gegenseitig invers. Sie verwandeln nicht lediglich einzelne Symbole, sondern sämtliche Zahlenwerte stufenlos. Die klassische Koordinate eines Pippi-Elements ist $T(x)$; die Beschriftung $x$ auf der Ausgangszahlengeraden bleibt dennoch erhalten.

Es gilt für die Addition

```math
T(a\oplus b)=\left(\frac23\right)^p(a^p+b^p)=T(a)+T(b).
```

Für die Multiplikation gilt entsprechend

```math
T(a\circledast b)=\left(\frac23\cdot\frac23ab\right)^p=\left(\frac23a\right)^p\left(\frac23b\right)^p=T(a)T(b).
```

Diese beiden Identitäten sind die Grundlage des gesamten Gedankenexperiments. Ein Ausdruck wird in klassische Koordinaten übersetzt, konventionell ausgewertet und anschließend rücktransformiert.

## 4.2 Erweiterung auf negative Zahlen

Die ursprüngliche Potenzformel auf nichtnegativen Zahlen allein erlaubt keine beliebigen negativen Ergebnisse. Für einen Wissenschaftsrechner ist das unpraktisch. Eine bijektive Erweiterung verwendet deshalb die Vorzeichenfunktion:

```math
\boxed{T(x)=\mathrm{sgn}(x)
\left(\frac{2|x|}{3}\right)^p,\quad x\in\mathbb R.}
```

Mit $\mathrm{sgn}(0)=0$ gilt für die inverse Abbildung

```math
\boxed{U(y)=T^{-1}(y)=\frac32\mathrm{sgn}(y)|y|^{1/p}.}
```

Diese beiden Abbildungen sind auf der gesamten reellen Zahlengeraden stetig, streng monoton und bijektiv. Damit können alle vier Grundoperationen einheitlich definiert werden:

```math
a\oplus b=U(T(a)+T(b)),\qquad a\ominus b=U(T(a)-T(b)).
```

```math
a\circledast b=U(T(a)T(b)),\qquad a\oslash b=U(T(a)/T(b)),\quad b\ne0.
```

Die Multiplikation vereinfacht sich auch bei negativen Werten zu $\tfrac23ab$, die Division zu $\tfrac{3a}{2b}$. Das additive Inverse von $a$ ist weiterhin $-a$, weil $T$ und $U$ ungerade Funktionen sind.

Für die Addition kann außerdem die direkte Formel mit vorzeichenbehafteten Potenzen angegeben werden. Mit $s(x)=\mathrm{sgn}(x)|x|^p$ gilt

```math
a\oplus b=\mathrm{sgn}(s(a)+s(b))
|s(a)+s(b)|^{1/p}.
```

Die skalierenden Faktoren heben sich dort auf. Subtraktion ist die Addition des gewöhnlichen negativen Zahlenwertes. So ergibt sich $4\ominus4=0$, und es ist beispielsweise $3\ominus9=-4$, da $4\oplus3=9$ gilt.

## 4.3 Was wird transformiert?

| Wert x | Klassische Koordinate T(x) (ca.) |
|---:|---:|
| -3 | -1,660680 |
| 0 | 0 |
| 1 | 0,743260 |
| 1,5 | 1 |
| 2 | 1,234318 |
| 3 | 1,660680 |
| 4 | 2,049806 |
| 6 | 2,757857 |
| 9 | 3,710486 |

Die Tabelle illustriert, warum kein Widerspruch zur gewöhnlichen Mathematik entsteht. So ist $T(2)T(3)\approx2{,}049806=T(4)$. Das gewöhnliche Produkt $2\cdot3$ ist dennoch 6: Es sind unterschiedliche Berechnungen.

Für $4\oplus3$ addieren wir $T(4)$ und $T(3)$ und erhalten ungefähr $3{,}710486=T(9)$. Die Rücktransformation dieser Koordinate ergibt genau 9. Würden wir hingegen die gewöhnlichen Werte 4 und 3 direkt addieren, erhielten wir 7.

## 4.4 Geometrische Darstellung eines Rechenvorgangs

Die folgende Abbildung veranschaulicht einen vollständigen Rechenvorgang in Pippi-Koordinaten. Die blaue Kurve ist die Hinabbildung $T$, die orange Kurve die inverse Abbildung $U=T^{-1}$. Die beiden Diagramme verwenden bewusst vertauschte Achsenrollen: links gehen wir von Pippi-Koordinaten zu klassischen Koordinaten, rechts in umgekehrter Richtung.

![Abbildung 1 – Hin- und Rücktransformation des Pippi-Produkts $2\circledast3=4$.](Pippi_Transformation.png){width=100%}

Die Hilfslinien markieren die Eingaben, ihre klassischen Koordinaten und das rückübersetzte Ergebnis:

| Schritt | Operation | Wert |
|---|---|---:|
| 1 | Erste Eingabe $a$ | 2 |
| 2 | Zweite Eingabe $b$ | 3 |
| 3 | Klassische Koordinate $T(a)$ | 1,234318 |
| 4 | Klassische Koordinate $T(b)$ | 1,660680 |
| 5 | Klassisches Produkt $c=T(a)T(b)$ | 2,049806 |
| 6 | Pippi-Ergebnis $U(c)$ | 4 |

In der linken Teilabbildung wird die Eingabe 2 an der blauen Kurve auf etwa 1,2343 abgebildet; analog wird die Eingabe 3 auf etwa 1,6607 abgebildet. Multipliziert man diese beiden klassischen Koordinaten, ergibt sich $c\approx2{,}049806$. Der grüne Punkt auf der blauen Kurve steht also bei der klassischen Höhe $T(4)=c$.

In der rechten Teilabbildung liest man den gleichen klassischen Wert als horizontale Eingabe der inversen Funktion. Der zugehörige Punkt liegt auf Höhe 4. Die Gleichung lautet deshalb exakt

```math
2\circledast3=U(T(2)\cdot T(3))=4.
```

Das Diagramm illustriert, warum der scheinbar ungewöhnliche Rechenwert kein Widerspruch zur klassischen Mathematik ist. Es werden nicht 2 und 3 gewöhnlich multipliziert, sondern ihre transformierten Koordinaten. Erst die Rücktransformation liefert die Ausgabe 4. Würde man die gleichen Schritte für die Addition anwenden, ersetzte man dazwischen das klassische Produkt durch die Summe.

Die inverse Kurve ist in einem gemeinsamen numerischen Koordinatensystem die Spiegelung von $T$ an der Geraden $y=x$. Bei der getrennten Darstellung in Abbildung 1 entspricht die Umkehrung dem Vertauschen der mathematischen Bedeutung der Achsen. Die gerundeten Koordinaten sind illustrative Werte; die algebraische Gleichung ist exakt.

## 4.5 Zweidimensionale Gitterverzerrung: die Pippi-Ebene

Für Punkte oder Vektoren in der Ebene wird die Transformation komponentenweise angewendet:

```math
\Phi(x,y)=(T(x),T(y)),\qquad
\Phi^{-1}(u,v)=(U(u),U(v)).
```

Definiert man Addition und Multiplikation mit Skalaren komponentenweise gemäß der Pippi-Arithmetik, dann lässt sich die klassische Vektorraumstruktur auf die Pippi-Ebene übertragen. $\Phi$ respektiert diese Operationen; es ist hingegen keine lineare Abbildung bezüglich der unveränderten gewöhnlichen Vektorraumoperationen.

Eine kontinuierliche Veranschaulichung des Übergangs erhält man durch die grafische Interpolation

```math
M_\alpha(x)=(1-\alpha)x+\alpha T(x),\qquad 0\le\alpha\le1.
```

Auf die Ebene angewendet ist $\Phi_\alpha(x,y)=(M_\alpha(x),M_\alpha(y))$. Die Endpunkte entsprechen der unveränderten Pippi-Darstellung ($\alpha=0$) und den klassischen Koordinaten ($\alpha=1$). Die Zwischenzustände sind eine Visualisierung, keine zusätzlichen Pippi-Rechensysteme. Aufgrund der Stetigkeit, strengen Monotonie und beidseitigen Unbeschränktheit von $M_\alpha$ ist jeder dieser Zwischenzustände als Koordinatentransformation stetig und invertierbar.

![Abbildung 2 – Gitter, Einheitskreis, Gerade und Vektoren bei 0 %, 65 % und 100 % Hinabbildung. Gleiche Achsenskalierung in allen Teilabbildungen.](Pippi_2D_Gitter.png){width=100%}

### Was die Gitterzellen zeigen

Das blaue Gitter repräsentiert ganzzahlige Linien der Ausgangskoordinaten. Vertikale Linien $x=k$ werden zu vertikalen Linien $u=T(k)$; horizontale Linien bleiben horizontal. Die Koordinatenachsen behalten ihre Lage. Lediglich die Abstände der Gitterlinien ändern sich.

Für $x\ne0$ gilt

```math
T'(x)=p\left(\frac23\right)^p|x|^{p-1}.
```

Da $p<1$ ist, wächst diese Ableitung in der Nähe von null stark an und nimmt mit wachsendem Abstand vom Ursprung ab. Kleine Abstandsintervalle nahe null können lokal gedehnt werden, weiter außen werden sie zunehmend gestaucht. Das ist eine Aussage über lokale Ableitungen, nicht darüber, dass jedes ganze Einheitsintervall nahe null größer werden müsste. Die gezeigten Gitterzellen sind insbesondere nicht mehr gleich groß.

### Warum der Pippi-Einheitskreis nicht wie ein gewöhnlicher Kreis aussieht

Die Pippi-Einheit ist $1_P=U(1)=1{,}5$. Der Pippi-Einheitskreis ist die Menge der Punkte, für die

```math
\mathrm{Pow}_P(x,2)\oplus
\mathrm{Pow}_P(y,2)=1_P
```

gilt. Anwenden von $T$ ergibt

```math
T(x)^2+T(y)^2=1.
```

Die Koordinaten des klassischen Bildes liegen also exakt auf dem gewöhnlichen Einheitskreis. In Pippi-Koordinaten lautet dieselbe Bedingung

```math
\left|\frac{2x}{3}\right|^{2p}
+\left|\frac{2y}{3}\right|^{2p}=1.
```

Diese Kurve ist eine Superellipse mit dem Exponenten $2p\approx1{,}463548$. Ihre Achsenschnittpunkte sind $(\pm1{,}5,0)$ und $(0,\pm1{,}5)$, weil der Pippi-Radius eine Einheit beträgt. Die violette Kurve in Abbildung 2 geht im Verlauf der Transformation in einen gewöhnlichen Kreis mit Radius 1 über.

### Warum Pippi-Geraden zu klassischen Geraden werden

Eine Pippi-Gerade mit den Pippi-Koeffizienten $a,b,c$ erfüllt

```math
(a\circledast x)\oplus(b\circledast y)=c.
```

Im klassischen Koordinatensystem $(u,v)=\Phi(x,y)$ wird daraus

```math
T(a)u+T(b)v=T(c).
```

Die orange Kurve in der Abbildung ist konkret das Urbild der klassischen Geraden $v=0{,}65u+0{,}25$. Sie ist in gewöhnlichen Ausgangskoordinaten im Allgemeinen gekrümmt, aber eine Gerade im übertragenen algebraischen Sinn. Nach der vollständigen Hinabbildung ist sie euklidisch geradlinig. Pippi-Geraden durch den Ursprung bleiben auch geometrisch gerade, weil die vorzeichenbehaftete Potenzabbildung für positive Skalare homogen ist.

### Vektoren und ein konkreter Punkt

Die grünen Pfeile zeigen Vektoren mit Ursprung $(0,0)$; der markierte Punkt hat anfangs $P=(3,2)$. Seine Koordinaten ändern sich wie folgt:

| Zustand | Koordinaten des Punkts |
|---|---|
| Pippi-Koordinaten ($\alpha=0$) | (3,0000; 2,0000) |
| Interpolation ($\alpha=0{,}65$) | (2,1294; 1,5023) |
| Klassische Koordinaten ($\alpha=1$) | (1,6607; 1,2343) |

Der Vektorraum-Isomorphismus erhält Vektoraddition und Skalarmultiplikation, wenn die Operationen samt Skalaren konsistent transformiert werden. Gewöhnliche Längen, Flächen, Winkel und lineare Interpolation sind dagegen nicht generell invariant. Definiert man eine Pippi-Metrik über Rücktransport der gewöhnlichen euklidischen Metrik, ist die vollständige Abbildung bezüglich dieser eigens definierten Metrik eine Isometrie. Das ist eine zusätzliche Definition, keine Behauptung über unveränderte euklidische Abstände.

Damit veranschaulicht Abbildung 2 den Unterschied zwischen algebraischer Strukturtreue und geometrischer Formtreue. Sie ergänzt die eindimensionale Darstellung: Dort werden einzelne Rechenwerte transportiert, hier ganze Teilmengen und Vektoren einer Ebene.

# 5. Axiomatische Betrachtung

## 5.1 Angeordneter Körper

Die Struktur

```math
\mathcal P=(\mathbb R,\oplus,\circledast,<)
```

ist mit den oben definierten Operationen ein angeordneter Körper. Der Beweis ergibt sich aus dem Transport der Körperstruktur über $T$. Die Abbildung

```math
T:\mathcal P\longrightarrow(\mathbb R,+,\cdot,<)
```

ist bijektiv, erhält Addition und Multiplikation und ist streng monoton. Alle Körper- und Ordnungsaxiome werden deshalb übernommen. Das ist eine allgemeine mathematische Konstruktion, die häufig als Transport von Struktur bezeichnet wird.

| Eigenschaft | Ergebnis in der Pippi-Algebra |
|---|---|
| Additive Abgeschlossenheit | Für alle reellen a, b |
| Multiplikative Abgeschlossenheit | Für alle reellen a, b |
| Assoziativität | Gilt für Addition und Multiplikation |
| Kommutativität | Gilt für Addition und Multiplikation |
| Distributivität | Gilt |
| Additives neutrales Element | 0 |
| Multiplikatives neutrales Element | 1,5 |
| Additives Inverses von a | -a |
| Multiplikatives Inverses von a ungleich 0 | 9/(4a) |
| Gewöhnliche Ordnung der Werte | Wird erhalten |
| Vollständigkeit | Wird über den Ordnungsisomorphismus erhalten |

Auf den nichtnegativen reellen Zahlen allein liegt dagegen nur eine Halbringstruktur vor: Negative additive Inverse fehlen. Der wissenschaftliche Rechner verwendet deshalb die Erweiterung auf ganz $\mathbb R$. Die Konstruktion ist insbesondere ein vollständiger angeordneter Körper, nicht ein von den reellen Zahlen wesentlich verschiedenes Zahlensystem.

## 5.2 Distributivgesetz als Beispielbeweis

Für beliebige reelle $a,b,c$ gilt

```math
T(a\circledast(b\oplus c))=T(a)(T(b)+T(c)).
```

```math
T(a)(T(b)+T(c))=T(a)T(b)+T(a)T(c).
```

```math
T(a)T(b)+T(a)T(c)=T((a\circledast b)\oplus(a\circledast c)).
```

Da $T$ injektiv ist, folgt

```math
a\circledast(b\oplus c)
=(a\circledast b)\oplus(a\circledast c).
```

Anstelle aufwendiger Einzelfallprüfungen reicht es aus, die Strukturtreue und Bijektivität der Transformation nachzuweisen. Das verdeutlicht den mathematischen Vorteil des gewählten Ansatzes.

## 5.3 Die natürlichen Zahlen im neuen Körper

Die interne Zahl eins ist $\mathbf1_P=U(1)=1{,}5$. Die interne Zahl zwei entsteht durch Addition zweier Einselemente:

```math
\mathbf2_P=\mathbf1_P\oplus\mathbf1_P=U(2).
```

Allgemein ist die interne natürliche Zahl $\mathbf n_P=U(n)=\tfrac32n^{1/p}$. Sie ist von der gewöhnlichen Beschriftung $n$ verschieden, sofern nicht zufällig Gleichheit vorliegt.

| Gewöhnliche Anzahl n | Internes Pippi-Zahlelement U(n) (ca.) |
|---:|---:|
| 0 | 0 |
| 1 | 1,500000 |
| 2 | 3,867777 |
| 3 | 6,731279 |
| 4 | 9,973134 |
| 6 | 17,356726 |

Wenn die Symbole 2 und 3 konsequent die internen natürlichen Zahlen $\mathbf2_P$ und $\mathbf3_P$ bezeichnen würden, dann wäre ihr Produkt die interne Zahl $\mathbf6_P$, wie in jedem Körper der Charakteristik null. Die humorvolle Ausgangsgleichung funktioniert gerade dadurch, dass ihre Ziffern **gewöhnliche Beschriftungen der Trägermenge** darstellen, während die Operationen aus der alternativen Algebra stammen.

## 5.4 Eindeutigkeit innerhalb einer engen Modellfamilie

Die gewählte Multiplikation zwingt den Faktor $2/3$, solange wir die Familie $kab$ betrachten. Nun sei $T$ eine stetige, streng wachsende strukturtreue Abbildung, welche diese Multiplikation in die gewöhnliche Multiplikation übersetzt und bei null den Wert null besitzt. Ihre multiplikative Identität muss auf 1 abgebildet werden.

Setzen wir für $u>0$ die Funktion $F(u)=T(1{,}5u)$, dann folgt

```math
F(uv)=F(u)F(v).
```

Eine positive stetige multiplikative Funktion dieser Form lässt sich mit $F(u)=u^p$ beschreiben: Der Logarithmus $H(t)=\ln F(e^t)$ erfüllt die additive Cauchy-Gleichung $H(s+t)=H(s)+H(t)$, und Stetigkeit erzwingt $H(t)=pt$. Strenge Monotonie bedeutet $p>0$. Die Bedingung $4\oplus3=9$ legt diesen Exponenten eindeutig fest.

Diese Eindeutigkeit gilt nur unter den genannten Regularitäts- und Modellannahmen. Ohne diese Voraussetzungen sind alternative Konstruktionen möglich. Das Gedankenexperiment erhebt keinen Anspruch darauf, die einzig mögliche Pippi-Algebra gefunden zu haben.

# 6. Rechnen im Pippi-Körper

## 6.1 Notation

| Zeichen | Operation | Definition |
|---|---|---|
| $\oplus$ | Addition | $U(T(a)+T(b))$ |
| $\ominus$ | Subtraktion | $U(T(a)-T(b))$ |
| $\circledast$ | Multiplikation | $\tfrac23ab$ |
| $\oslash$ | Division | $\tfrac{3a}{2b}$, $b\ne0$ |
| $=$ | Gleichheit | Gewöhnliche Gleichheit der Werte |

Für verschachtelte Ausdrücke verwenden wir dieselbe Operatorrangfolge wie sonst: Klammern, Potenzen, Multiplikation und Division, schließlich Addition und Subtraktion. Diese Konvention ist Teil der Notation, nicht ein zusätzliches Körperaxiom.

## 6.2 Durchgerechnetes Beispiel

Betrachten wir den Ausdruck

```math
(3\circledast5)\oplus
6\circledast(7\circledast8).
```

Die Multiplikationsschritte ergeben

```math
3\circledast5=10,
\qquad 7\circledast8=\frac{112}{3},
```

```math
6\circledast\frac{112}{3}=\frac{448}{3}.
```

Nun erfolgt die Pippi-Addition:

```math
10\oplus\frac{448}{3}
=\left(10^p+\left(\frac{448}{3}\right)^p\right)^{1/p}
\approx178{,}249125206.
```

Die klassische Vergleichsrechnung mit denselben beschrifteten Zahlen ist

```math
(3\cdot5)+6(7\cdot8)=351.
```

Das Ergebnis 351 ist nicht die klassische Koordinate des Pippi-Ergebnisses. Die **isomorphe** klassische Rechnung lautet vielmehr

```math
(T(3)T(5))+T(6)(T(7)T(8)).
```

Erst die anschließende Anwendung von $U$ auf ihren Wert liefert das Pippi-Ergebnis. Vergleichsrechnung und Koordinatenrechnung sind daher im Taschenrechner getrennt dargestellt.

## 6.3 Kehrwert und Prozent

Die Pippi-Division ist die Umkehrung des Pippi-Produkts. Zum Beispiel gilt $6\oslash3=3$, weil $3\circledast3=6$. Der Kehrwert eines Elements ist die Division der Pippi-Einheit durch dieses Element. Daraus folgt die bereits bekannte Formel $9/(4a)$.

Der wissenschaftliche Rechner definiert das Prozentzeichen als übertragene klassische Funktion $f(y)=y/100$. Also

```math
a\%_P=U(T(a)/100).
```

Diese Konvention unterscheidet sich von einer gewöhnlichen Division des beschrifteten Zahlenwertes durch 100 und auch von einer Pippi-Division durch einen Nenner, der mit 100 beschriftet ist. Eine vollständig übertragene Division durch die klassische Zahl 100 entspricht der Pippi-Division durch das Element $U(100)$.

# 7. Potenzen, Wurzeln und Fakultäten

## 7.1 Potenzen mit einem gewöhnlichen Exponenten

Bei Potenzen müssen zwei Interpretationen getrennt werden. Zunächst ist ein Exponent $n$ eine gewöhnliche natürliche Anzahl von Faktoren. Wiederholte Pippi-Multiplikation liefert für $n\ge1$

```math
\boxed{\mathrm{Pow}_P(a,n)=
\left(\frac23\right)^{n-1}a^n.}
```

Bei $n=0$ wird das leere Produkt als $\mathbf1_P=1{,}5$ definiert, für $a\ne0$. Negative ganze Exponenten entsprechen der wiederholten Multiplikation des Pippi-Inversen. Der Rechner verwendet allgemein

```math
\mathrm{Pow}_P(a,n)=U(T(a)^n),
```

soweit die reelle gewöhnliche Potenz definiert ist. Insbesondere dient ein nichtganzzahliger, gewöhnlicher Exponent bei positiver Basis als kontinuierliche Erweiterung. $0^0$ und negative Potenzen von null werden in der Implementierung als nicht definiert behandelt.

| Ausdruck | Pippi-Ergebnis | Gewöhnliches Ergebnis |
|---|---:|---:|
| $3^2$ | 6 | 9 |
| $3^3$ | 12 | 27 |
| $3^4$ | 24 | 81 |
| $3^5$ | 48 | 243 |
| $3^0$ | 1,5 | 1 |
| $(-3)^2$ | 6 | 9 |
| $3^{-1}$ | 0,75 | 1/3 |

Im Rechner steht das Zeichen `^` für diese Anzahl-Interpretation. Es ist rechtsassoziativ; bei einem verschachtelten Exponentenausdruck wird dessen Ergebnis im aktiven System ausgewertet, das daraus entstehende beschriftete Resultat jedoch als gewöhnlicher Exponent verwendet. Das ist eine explizite Entscheidung der Rechnernotation, keine notwendige Eigenschaft des Körpers.

## 7.2 Vollständig übertragene Potenz

Alternativ kann der Exponent selbst als Pippi-Element verstanden werden. Dann wird er zusätzlich mit $T$ transformiert:

```math
\boxed{\mathrm{Pow}_{PP}(a,b)=U(T(a)^{T(b)}).}
```

Der Rechner nennt diese Operation `powp(a;b)`. Damit ist zum Beispiel

```math
\mathrm{Pow}_{PP}(a,U(2))=\mathrm{Pow}_P(a,2).
```

Ein Benutzer darf daher nicht erwarten, dass `powp(3;2)` dasselbe ergibt wie `3^2`: Die gewöhnliche Beschriftung 2 ist nicht das interne Pippi-Element $U(2)$. Für eine vollständig strukturtreue Version von $x^y$ ist diese zusätzliche Transformation des zweiten Arguments wesentlich.

## 7.3 Wurzeln

Die $n$-te Wurzel mit gewöhnlichem positivem Grad $n$ ist die Umkehrung der entsprechenden Potenz auf ihrem jeweiligen Definitionsbereich:

```math
\mathrm{Root}_P(a,n)=U(\sqrt[n]{T(a)}).
```

Für $a\ge0$ und $n>0$ erhält man

```math
\boxed{\mathrm{Root}_P(a,n)=
\sqrt[n]{\left(\frac32\right)^{n-1}a}.}
```

Für ungerade ganzzahlige Grade kann die Wurzel auf negative Zahlen erweitert werden. Bei geraden Graden ist die Wurzel negativer Zahlen im reellen Zahlensystem nicht definiert; gerade Potenzen besitzen dabei auch keine zweiseitig eindeutige Umkehrfunktion auf ganz $\mathbb R$.

| Ausdruck | Pippi-Ergebnis | Klassisch |
|---|---:|---:|
| $\sqrt{4}$ | 2,449490 | 2 |
| $\sqrt{6}$ | 3 | 2,449490 |
| $\sqrt{24}$ | 6 | 4,898979 |
| $\sqrt[3]{12}$ | 3 | 2,289428 |
| $\sqrt[3]{-12}$ | -3 | -2,289428 |

Die Funktionen `sqrt(a)`, `cbrt(a)` und `root(a;n)` verwenden feste oder gewöhnliche Wurzelgrade. Mit `rootp(a;b)` wird auch der Wurzelgrad als Pippi-Element interpretiert: $n=T(b)$. Der Grad null ist ausgeschlossen.

## 7.4 Zwei Fakultätsdefinitionen

Die Fakultät veranschaulicht erneut den Unterschied zwischen einer gewöhnlichen Anzahl und einem Pippi-Element. Eine natürliche Konstruktion multipliziert die gewöhnlich beschrifteten Zahlen 1 bis $n$ mit der Pippi-Multiplikation:

```math
\mathrm{FactN}_P(n)
=1\circledast2\circledast\cdots\circledast n
=\left(\frac23\right)^{n-1}n!
```

für gewöhnliche ganze $n\ge1$, und $\mathrm{FactN}_P(0)=1{,}5$. So gilt $3!_P=8/3$, denn $1\circledast2=4/3$, und $(4/3)\circledast3=8/3$.

Die vollständig übertragene Fakultät ist dagegen

```math
\mathrm{Fact}_P(a)=U(T(a)!),
```

wobei $T(a)$ eine nichtnegative ganze Zahl sein muss. Beim internen Element $U(3)$ beträgt das Ergebnis $U(6)\approx17{,}356726$. Die beiden Funktionen besitzen unterschiedliche Definitionsbereiche und dürfen nicht verwechselt werden. Der Rechner bietet beide: `n!` beziehungsweise `factn(n)` für gewöhnlich beschriftete Faktoren, `fact(a)` für die transportierte klassische Fakultät.

# 8. Wissenschaftliche Funktionen

## 8.1 Allgemeiner Funktionstransport

Für jede klassische reelle Funktion $f:D\subseteq\mathbb R^k\to\mathbb R$ definieren wir den Pippi-Gegenpart

```math
\boxed{f_P(x_1,\ldots,x_k)=
 U(f(T(x_1),\ldots,T(x_k))).}
```

Der Definitionsbereich wird dabei ebenfalls transformiert: Eine Eingabekombination ist zulässig, wenn die transformierten Werte im ursprünglichen klassischen Definitionsbereich liegen. Funktionen übernehmen dadurch ihre Kompositionsbeziehungen. Wenn $g$ die inverse Funktion von $f$ ist, gilt auf den entsprechenden Definitionsbereichen auch $g_P(f_P(x))=x$.

Der Vorteil dieser Regel liegt darin, dass nicht für jede wissenschaftliche Funktion eine neue Algebra erfunden werden muss. Die klassischen Implementierungen können genutzt werden. Der Koordinatenwechsel ist systematisch und die Frage nach den mathematischen Eigenschaften einer übertragenen Funktion wird auf eine bekannte Frage reduziert.

## 8.2 Exponentialfunktion und Logarithmen

Die übertragenen Funktionen sind

```math
\exp_P(x)=U(e^{T(x)}),\qquad
\ln_P(x)=U(\ln(T(x))).
```

Der Logarithmus setzt $T(x)>0$ beziehungsweise $x>0$ voraus. Es gilt $\ln_P(\exp_P(x))=x$ für reelle $x$. Auch die bekannte Exponentialgleichung überträgt sich:

```math
\exp_P(a\oplus b)=\exp_P(a)\circledast\exp_P(b).
```

Die klassische Eulersche Zahl $e$ wird im Pippi-Körper zum Element $e_P=U(e)\approx5{,}882650$. Demnach ist $\exp_P(\mathbf1_P)=e_P$ und $\exp_P(0)=\mathbf1_P=1{,}5$.

Der Zehnerlogarithmus und Zweierlogarithmus sind jeweils $U(\log_{10}(T(x)))$ und $U(\log_2(T(x)))$. Bei einem frei angegebenen Basisargument ist der Logarithmus vollständig auf beide Argumente zu übertragen: $U(\log_{T(b)}(T(x)))$. Die klassische Basis muss positiv und verschieden von 1 sein; im Pippi-System muss daher $b>0$ und $b\ne1{,}5$ gelten.

## 8.3 Trigonometrische Funktionen

Für den Sinus gilt beispielsweise

```math
\sin_P(x)=U(\sin(T(x))).
```

Analog werden Kosinus, Tangens und die inversen trigonometrischen Funktionen übertragen. Die Konstante $\pi_P=U(\pi)\approx7{,}169148$ ist der Pippi-Gegenpart der Kreiszahl. Ein Winkel von klassisch $\pi/2$ entspricht dem Element $U(\pi/2)$, nicht der konventionellen Zahl $\pi/2$ als Pippi-Eingabe.

Damit ergibt sich

```math
\sin_P(U(\pi/2))=U(1)=1{,}5.
```

Der Pippi-Sinus ist also auf die beschrifteten Werte von -1,5 bis 1,5 beschränkt; seine klassische Koordinate bleibt im Intervall $[-1,1]$. Der bekannte trigonometrische Satz wird zu

```math
\sin_P(x)^2_P\oplus\cos_P(x)^2_P=\mathbf1_P.
```

Die quadrierten Werte sind hier mit Pippi-Multiplikation berechnet. Die rechte Seite ist das Pippi-Einselement und nicht die gewöhnliche 1.

Der Rechner unterstützt RAD und DEG. Das Winkelmaß wird in den klassischen Koordinaten interpretiert: Im DEG-Modus entspricht die Pippi-Eingabe $U(90)\approx702{,}499780$ einem rechten Winkel. Damit ist der Gradmodus konsequent mit der Transferregel verbunden. Hyperbelfunktionen und ihre Inversen sind vom Winkelmaß unabhängig.

## 8.4 Weitere Funktionen

Auch Hyperbelsinus, Hyperbelkosinus, Hyperbeltangens, Betrag, Signum, Minimum, Maximum und Rundungsfunktionen können übertragen werden. Da $T$ streng monoton ist, stimmen das Pippi-Minimum und Pippi-Maximum mit der gewöhnlichen Auswahl des kleineren oder größeren Zahlenwerts überein. Wegen der Ungeradheit von $T$ stimmt auch der Betrag mit dem gewöhnlichen Betrag überein.

Die übertragene Signumfunktion liefert unter anderem $\mathbf1_P$ statt der gewöhnlichen 1 für positive Argumente. Der übertragene Floor-Operator liefert interne ganze Elemente: $\mathrm{floor}_P(x)=U(\lfloor T(x)\rfloor)$. Das unterscheidet ihn von der Rundung zur Anzeige eines gewöhnlichen reellen Näherungswertes auf dem Bildschirm. Letztere ist keine Pippi-Rechenoperation, sondern Darstellung.

# 9. Gleichungen und Gleichungssysteme

## 9.1 Lineare Gleichungen

Eine Pippi-lineare Gleichung lautet

```math
a\circledast x\oplus b=c.
```

Für $a\ne0$ folgt

```math
x=(c\ominus b)\oslash a.
```

Alternativ kann sie in klassischen Koordinaten gelöst werden. Mit $z=T(x)$ ergibt sich

```math
T(a)z+T(b)=T(c).
```

Die klassische Lösung $z$ wird mit $U$ in den Pippi-Zahlenwert zurückübersetzt. Falls $a=0$, ergeben sich die üblichen degenerierten Fälle: Entweder sind alle Werte Lösungen oder kein Wert erfüllt die Gleichung.

## 9.2 Quadratische Gleichungen

Für

```math
a\circledast x^2_P\oplus b\circledast x\oplus c=0
```

entsteht die klassische quadratische Gleichung

```math
T(a)z^2+T(b)z+T(c)=0.
```

Die Diskriminante in den klassischen Koordinaten entscheidet über die Anzahl reeller Lösungen. Durch Rücktransformation erhält man die Pippi-Lösungen. Der wissenschaftliche Rechner verwendet eine numerisch günstigere Variante der quadratischen Lösungsformel, um Auslöschung bei stark unterschiedlich großen Lösungen zu reduzieren.

Beispielsweise lautet die Gleichung mit $a=1{,}5$, $b=0$, $c=-6$:

```math
x^2_P\oplus(-6)=0.
```

Da $1{,}5$ die Pippi-Einheit ist, vereinfacht sie sich zu $x\circledast x=6$. Beide reellen Lösungen sind $x=3$ und $x=-3$. Die klassische Gleichung mit denselben gewöhnlich beschrifteten Koeffizienten wäre dagegen $1{,}5x^2-6=0$ und hätte die Lösungen $\pm2$.

# 10. Pippi-Matrizenrechnung

## 10.1 Komponentenweise Transformation

Für eine Matrix $A=(a_{ij})$ definieren wir

```math
\mathcal T(A)=(T(a_{ij})).
```

Die Transformation der Einträge ist hier nicht mit der üblichen Matrixfunktion im Sinne einer Spektralzerlegung zu verwechseln. Sie ist komponentenweise. Addition und Matrizenprodukt werden mit den Pippi-Operationen auf den Einträgen definiert. Dann gilt

```math
\mathcal T(A\oplus B)=\mathcal T(A)+\mathcal T(B),
```

```math
\mathcal T(A\circledast B)=\mathcal T(A)\mathcal T(B),
```

wobei das zweite Produkt das gewöhnliche Matrizenprodukt in klassischen Koordinaten bezeichnet.

Die Pippi-Einheitsmatrix besitzt 1,5 auf der Hauptdiagonale und 0 außerhalb der Diagonale. Sie wird durch $\mathcal T$ auf die klassische Einheitsmatrix abgebildet. Entsprechend lassen sich Inverse, Determinanten und Transposition übertragen.

```math
\det_P(A)=U(\det(\mathcal T(A))).
```

Der Rang unterscheidet sich von der Determinante: Er beschreibt eine Dimension, also eine gewöhnliche Anzahl. Daher wird der Rang nicht mit $U$ zurücktransformiert. Er ist invariant unter dem Körperisomorphismus.

## 10.2 Ein konkretes Beispiel

Das System

```math
\begin{pmatrix}2&1\\1&3\end{pmatrix}
\circledast
\begin{pmatrix}x_1\\x_2\end{pmatrix}
=
\begin{pmatrix}4\\9\end{pmatrix}
```

bezeichnet ein Matrizenprodukt im Pippi-Körper, das heißt, Produkte und Summen innerhalb der Matrixmultiplikation sind Pippi-Operationen. Die klassische Koordinatengleichung wird näherungsweise

```math
\begin{pmatrix}
1{,}234318&0{,}743260\\
0{,}743260&1{,}660680
\end{pmatrix}
\begin{pmatrix}z_1\\z_2\end{pmatrix}
=
\begin{pmatrix}2{,}049806\\3{,}710486\end{pmatrix}.
```

Nach der klassischen Lösung und komponentenweisen Rücktransformation erhält man

```math
\begin{pmatrix}x_1\\x_2\end{pmatrix}
\approx
\begin{pmatrix}0{,}475738417\\3{,}976971877\end{pmatrix}.
```

Die gewöhnliche Vergleichsrechnung mit den ursprünglichen Zahlen als klassischen Matrixeinträgen liefert $x_1=0{,}6$ und $x_2=2{,}8$. Die unterschiedlichen Lösungen belegen die Unterscheidung zwischen alternativer Algebra und gewöhnlicher Arithmetik mit denselben beschrifteten Werten.

## 10.3 Unter- und überbestimmte Systeme

Die Gauß-Jordan-Elimination kann genauso für rechteckige Matrizen angewendet werden. Ist das transformierte System widersprüchlich, besitzt das Pippi-System keine Lösung. Bei vollem Spaltenrang und Konsistenz ist die Lösung eindeutig. Freie Variablen ergeben eine Lösungsmenge aus einer partikulären Lösung und Linearkombinationen von Basisvektoren des Nullraums.

Bei der Rücktransformation muss die Darstellung der Linearkombinationen mit Pippi-Operationen erfolgen. Ist $z=z_0+\sum_i\lambda_iw_i$ die klassische Darstellung, gilt komponentenweise

```math
x=x_0\oplus\bigoplus_i t_i\circledast v_i,
\qquad t_i=U(\lambda_i).
```

Die Werte $x_0, v_i$ sind die komponentenweisen Rücktransformationen der klassischen Vektoren. Die Anzahl der freien Parameter bleibt erhalten.

# 11. Implementierung des wissenschaftlichen Rechners

## 11.1 Architektur

Der HTML-Rechner besteht aus HTML, CSS und JavaScript und benötigt keine externe Bibliothek oder Netzverbindung. Seine Oberfläche unterscheidet zwischen Wissenschaftsrechner, Matrizen und linearen Gleichungssystemen sowie linearen und quadratischen Einzelgleichungen. Die Rechenlogik ist in eigenständige Funktionen gegliedert.

Der Ausdrucksparser zerlegt Zahleneingaben, Konstanten, Operatoren, Klammern und Funktionsargumente in einen abstrakten Syntaxbaum. Es wird kein JavaScript-Code aus Benutzereingaben ausgeführt. Die Prioritäten und die Behandlung von Vorzeichen erfolgen durch rekursiven Abstieg. Wissenschaftliche Funktionen werden nur aus einer ausdrücklich definierten Menge ausgewertet.

Der Auswerter besitzt einen Pippi- und einen klassischen Modus. Er arbeitet im Pippi-Modus entweder mit direkt vereinfachten Formeln, beispielsweise dem skalierten Produkt, oder mit der Transformation in klassische Koordinaten. Zu jedem Rechenschritt kann er den sichtbaren Wert und seine klassischen Koordinaten darstellen.

Pseudocode für eine vollständig übertragene Funktion:

```text
p = eindeutige positive Wurzel von
    (4/9)^p + (1/3)^p - 1 = 0

T(x) = sign(x) * (2 * abs(x) / 3)^p
U(y) = 1.5 * sign(y) * abs(y)^(1/p)

PIPPI_FUNCTION(f, args):
    coordinates = map(T, args)
    value = f(coordinates)
    return U(value)
```

Der Kontrollfluss ist deterministisch. KI wird nicht zur Laufzeit benötigt. Für Matrix- und Gleichungslösungen werden klassische numerische Verfahren auf transformierte Daten angewendet. Das macht die Konstruktion für die Softwareentwicklung besonders anschaulich: eine semantische Übersetzungsfunktion genügt, um vorhandene Algorithmen in eine andere algebraische Darstellung zu transportieren.

## 11.2 Wissenschaftlicher Funktionsumfang

| Bereich | Unterstützte Operationen |
|---|---|
| Grundrechenarten | Addition, Subtraktion, Multiplikation, Division |
| Potenzen | Gewöhnliche Exponenten, vollständig transformierte Exponenten |
| Wurzeln | Quadrat-, Kubik- und allgemeine Wurzeln, transformierter Wurzelgrad |
| Logarithmen | ln, log10, log2, Logarithmus mit freier Basis |
| Funktionen | exp, Betrag, Signum, Kehrwert, min, max, Rundungsfunktionen |
| Trigonometrie | sin, cos, tan, inverse Funktionen, atan2, RAD/DEG |
| Hyperbelfunktionen | sinh, cosh, tanh sowie inverse Funktionen |
| Fakultäten | Gewöhnliche Anzahl von Pippi-Faktoren, vollständig übertragene Fakultät |
| Konstanten | pi, e, one, Ans, flüchtiger Speicher |
| Matrizen | Addition, Subtraktion, Produkt, Skalarmultiplikation, Transposition, Determinante, Inverse, Rang |
| Gleichungen | Reelle lineare und quadratische Einzelgleichungen; lineare Gleichungssysteme |
| Transparenz | Vergleich im klassischen Modus, Koordinatenrechnung, Rücktransformation und Rechenweg |

Präzisierung zur Matrizenfunktion: Skalarmultiplikation bezeichnet $sA$, nicht das innere Produkt zweier Vektoren. Ein inneres Produkt lässt sich aber als Produkt einer Zeilen- mit einer Spaltenmatrix auswerten. Die linearen Gleichungssysteme unterstützen eindeutige, inkonsistente und unterbestimmte Fälle.

## 11.3 Eingabekonventionen und Beispiele

Im HTML-Rechner stehen Pippi-Rechenzeichen zur Verfügung. Benutzereingaben können auch die gewohnten ASCII-Operatoren enthalten; der aktive Rechenmodus bestimmt die Semantik. Kommas und Punkte sind Dezimaltrennzeichen. Mehrere Funktionsargumente werden mit Semikolon getrennt, beispielsweise `root(12;3)`. Die Potenzierung ist rechtsassoziativ. Ein unäres Minus bindet schwächer als eine Potenz, so dass `-3^2` als negatives Quadrat interpretiert wird.

| Eingabe | Pippi-Modus | Klassischer Modus |
|---|---:|---:|
| `2*3` | 4 | 6 |
| `4+3` | 9 | 7 |
| `3^2` | 6 | 9 |
| `sqrt(6)` | 3 | 2,449490 |
| `root(12;3)` | 3 | 2,289428 |
| `ln(exp(3))` | 3 | 3 |
| `3!` | 2,666667 | 6 |
| `rec(3)` | 0,75 | 1/3 |
| `sin(pi/(one+one))` | 1,5 | 1 |

Das letzte Beispiel liest die Konstante `one` in jedem System als multiplikatives Einselement. Der Vergleich benutzt die gleiche Syntax, aber systemabhängige Konstanten. Bei Eingabe der beiden gewöhnlich beschrifteten Zahlen 3 und 2 werden hingegen in beiden Modi dieselben Beschriftungen gelesen.

## 11.4 Numerische Grenzen

Der wissenschaftliche Rechner verwendet die üblichen JavaScript-Gleitkommazahlen doppelter Genauigkeit. Daraus folgen Rundung, potentieller Über- oder Unterlauf, Auslöschung nahe null und begrenzte Darstellbarkeit großer Zahlen. Die mathematische Gleichheit $4\oplus3=9$ ist exakt; ihre numerische Berechnung kann jedoch geringfügig abweichen. Die Anzeige verwendet bis zu zwölf signifikante Stellen und die Implementierung toleriert sehr kleine relative Rundungsabweichungen, etwa bei der Subtraktion fast gleicher Zahlen.

Für Gauß-Jordan-Elimination und Rangbestimmung werden Zeilen skaliert und Pivot-Toleranzen verwendet. Eine nahezu singuläre Matrix kann deshalb numerisch als singulär behandelt werden. Ergebnisse eines schlecht konditionierten Systems sollten durch Residuenprüfung und gegebenenfalls höherpräzise Algorithmen verifiziert werden.

Funktionen bleiben auf ihren reellen Definitionsbereich begrenzt. Komplexe Zahlen, symbolische Gleichungsumformung, allgemeine nichtlineare Gleichungssysteme, automatische Differentiation und beliebige Präzision sind nicht implementiert. Diese Einschränkungen betreffen den Rechner, nicht notwendigerweise die mathematische Möglichkeit, weitergehende Strukturen über einen geeigneten Isomorphismus zu definieren.

# 12. Didaktische Bedeutung

## 12.1 Regeln und Begriffe auseinanderhalten

Das Gedankenexperiment eignet sich dazu, den Unterschied zwischen einem Zeichen, einem Zahlenwert und einer Operation zu verdeutlichen. Ein Pluszeichen ist nur dann die gewöhnliche Addition, wenn seine Semantik entsprechend festgelegt ist. Ein Körperaxiom verlangt wiederum bestimmte Beziehungen zwischen abstrakten Operationen, nicht eine bestimmte typografische Schreibweise.

Die Behauptung, Mathematik sei beliebig, wäre dennoch falsch. Nachdem die Operationen definiert sind, ergeben sich ihre Konsequenzen zwingend. Wir können nicht nach Belieben eine zusätzliche Gleichheit behaupten, ohne zu prüfen, ob sie den Definitionen widerspricht. Mathematik lässt Spielraum bei der Wahl von Strukturen, ist innerhalb einer Struktur aber streng regelgebunden.

Die Pippi-Algebra zeigt diese Verbindung besonders gut: Ein ungewohntes Einselement von 1,5 ist zulässig. Die Behauptung, 1 sei trotzdem das neutrale Element, wäre dagegen im gewählten System falsch. Anders zu rechnen erfordert folglich nicht weniger, sondern mehr begriffliche Disziplin.

## 12.2 Koordinatenwechsel und Semantik

Ein verwandtes Prinzip begegnet in der Mathematik und Informatik immer wieder: Probleme können in eine geeignete Darstellung übersetzt, dort gelöst und anschließend zurückübersetzt werden. Hier ist diese Übersetzung exakt und strukturtreu. Die Transformation ersetzt nicht das Verständnis des Problems, ermöglicht aber die Wiederverwendung bestehender Verfahren.

In Softwareterminologie lässt sich der Ansatz als semantischer Adapter beschreiben. Die Eingabesprache nutzt Pippi-Operatoren, eine Transformationsschicht übersetzt sie in gewöhnliche algebraische Operationen, und eine Ausgabeschicht stellt die Ergebnisse wieder in der Pippi-Darstellung dar. Ein wichtiger Bestandteil ist die definierte Bedeutung von Konstanten, Argumenten und Exponenten, weil sonst äußerlich gleiche Ausdrücke unterschiedliche Interpretationen erhalten.

## 12.3 Übungsaufgaben

1. Berechne $6\circledast9$ und überprüfe den Unterschied zum klassischen Produkt.
2. Zeige, dass $a\circledast1{,}5=a$ gilt, während $a\circledast1$ im Allgemeinen nicht $a$ ergibt.
3. Bestimme $9\ominus3$ ohne numerische Potenzberechnung, indem du die Ausgangsgleichungen verwendest.
4. Überprüfe, dass $(-3)\circledast(-3)=6$ und $(-3)\oplus3=0$ gelten.
5. Bestimme $\sqrt{54}_P$ und prüfe das Ergebnis durch Quadrieren.
6. Zeige, weshalb die interne Pippi-Zahl zwei das Element $U(2)$ und nicht die gewöhnliche Beschriftung 2 ist.
7. Formuliere den Satz des Pythagoras in Pippi-Notation für die übertragenen Größen eines rechtwinkligen Dreiecks.
8. Vergleiche `3^2` mit `powp(3;2)` und erläutere, warum die Exponenten unterschiedlich interpretiert werden.
9. Berechne die Pippi-Determinante der Pippi-Einheitsmatrix und vergleiche sie mit dem klassischen Wert.
10. Prüfe, ob das System $2\circledast x\oplus3=9$ die Lösung 3 besitzt. Begründe deine Antwort.

**Lösungshinweise:** 1: 36. 2: Die skalierte Multiplikation ergibt $\tfrac23a\cdot1{,}5=a$. 3: 4. 4: Produkt 6, Summe 0. 5: 9. 6: Wiederholte Addition des Einselements liefert $U(1+1)$. 7: $a^2_P\oplus b^2_P=c^2_P$, wenn die Größen durch $U$ aus einer klassischen Geometrie übertragen wurden. 8: `3^2` verwendet den gewöhnlichen Exponenten 2, während `powp` den Exponenten mit $T$ übersetzt. 9: Die Pippi-Determinante ist 1,5, klassische Koordinate 1. 10: Ja, denn $2\circledast3=4$ und $4\oplus3=9$.

# 13. Grenzen des Gedankenexperiments und Ausblick

Die Konstruktion produziert keine neuen Theoreme über die gewöhnliche Multiplikation, keine Widerlegung der gewöhnlichen Addition und keine neue Physik. Ein Isomorphismus bedeutet gerade, dass die algebraische Struktur in wesentlichen Eigenschaften dieselbe bleibt. Jede im Pippi-Körper formulierte, angemessen übersetzte algebraische Aussage hat eine entsprechende Aussage im klassischen Körper.

Man könnte die Methoden weiterentwickeln: komplexe Zahlen durch einen expliziten Strukturtransport auf geeigneten Koordinaten, Polynome und Faktorisierung, symbolische Termumformung, numerische Nullstellensuche und Analysis mit genau spezifizierten Ableitungsbegriffen. In der Geometrie müsste geklärt werden, ob Längen, Flächen und Winkel als übertragene klassische Größen oder als gewöhnlich beschriftete Messwerte betrachtet werden. Bei der Analysis ist ebenso entscheidend, welche Differenzenquotienten und Grenzwerte definiert werden und welche Größen sich transformieren. Solche Erweiterungen ließen sich nicht einfach durch bloße Änderung eines Symbols begründen.

Eine weitere Forschungsfrage des Gedankenexperiments wäre die Klassifikation anderer Operationen, die dieselben drei Gleichungen erfüllen. Unsere Konstruktion bevorzugt Kontinuität, Ordnungserhalt, einfache Multiplikation und die Verfügbarkeit einer expliziten inversen Transformation. Andere Modelle könnten andere Axiome priorisieren, etwa Diskretheit oder eine endliche Trägermenge. Sie wären nicht automatisch gleichwertig und müssten separat auf Konsistenz geprüft werden.

Ein sinnvoller nächster praktischer Schritt wäre ein vollständiger symbolischer Algebra-Adapter: Er könnte Ausdrücke in Pippi-Notation in ein klassisches Computer-Algebra-System übersetzen, dort vereinfachen und die Ergebnisse zurücktransformieren. Für numerische Fragestellungen zeigt der HTML-Rechner schon, wie weit dieser Ansatz trägt.

# 14. Formale Verifikation mit Lean 4

## 14.1 Beweisassistent und Zielsetzung

Während die mathematischen Kapitel Beweise für menschliche Leser enthalten, muss ein Beweisassistent jede logische Schlussfolgerung in einer formalisierten mathematischen Umgebung nachvollziehen. Lean 4 ist ein interaktiver Beweisassistent, dessen Kernel Beweisterme gegen die formale Typentheorie prüft. Mathlib stellt unter anderem die reellen Zahlen, Potenzfunktionen, Körperaxiome und die Theorie algebraisch ganzer Zahlen bereit.

Die Pippi-Arithmetik wurde als eigenständiger Lean-Namensraum implementiert. Die komplette Quelldatei umfasst **420 Zeilen und 66 Theoreme** (Formalisierungsstand vom 31. Dezember 2026). Sie wurde im offiziellen Lean-Webeditor mit Lean **4.38.0-rc2 und Mathlib** erfolgreich geprüft. Die Ausgabe des Compilers enthielt keine Fehler und keine Warnungen; die abschließenden sechs Meldungen waren die Resultate der Axiomprüfung. Es werden keine Beweislücken mit `sorry` oder `admit` und keine selbst eingeführten Axiome verwendet.

Die Formalisierung ist keine formal verifizierte Implementierung des HTML-Taschenrechners. Sie verifiziert die exakte algebraische Spezifikation auf reellen Zahlen. Die allgemeine Übertragungsregel liefert eine Grundlage für weitere Funktionen; die einzelnen numerischen Algorithmen, die 2D-Diagramme, Matrizenoperationen, Logarithmus- und Trigonometriefunktionen wurden in dieser Datei nicht jeweils gesondert formalisiert.

## 14.2 Festlegung und Beweis der Pippi-Konstante

Lean definiert zunächst die stetige streng fallende Funktion

```math
f(x)=(4/9)^x+(1/3)^x.
```

Aus dem Zwischenwertsatz wird ein Existenzsatz für eine Lösung im Intervall $(0,1)$ bewiesen. `Classical.choose` definiert $p$ aus diesem Existenzbeweis. Die Monotonie liefert die Eindeutigkeit, und durch algebraische Umformung ergibt sich die ursprüngliche Definitionsgleichung.

~~~lean
noncomputable def p : ℝ := Classical.choose root_exists

theorem p_spec : 0 < p ∧ p < 1 ∧ rootFun p = 1 :=
  Classical.choose_spec root_exists

theorem p_unique (x : ℝ) (h : rootFun x = 1) : x = p :=
  rootFun_strictAnti.injective (h.trans p_spec.2.2.symm)
~~~

Der vollständige Quellcode im Anhang enthält auch die für diese Aussagen benötigten Hilfslemmata. `noncomputable` bedeutet hier, dass die exakte reelle Konstante und die darauf aufbauende Konstruktion nicht selbst als ausführbarer numerischer Algorithmus definiert sind. Numerische Berechnungen des Taschenrechners und die formale exakte Definition sind bewusst getrennt.

## 14.3 Die formale Konstruktion des Körpers

Die vorzeichenbehaftete Potenzfunktion erlaubt die Behandlung negativer Zahlen und der Null. Die Umkehrfunktionen $T$ und $U$ sind auf ganz $\mathbb R$ definiert. Lean beweist ihre gegenseitige Inversität, die strenge Monotonie von $T$ und die Verträglichkeit mit allen vier Grundrechnungsarten.

Ein neuer Datentyp `Number` umhüllt die gewöhnliche reelle Trägermenge, ohne deren standardmäßige Mathlib-Instanzen zu verändern. Der Isomorphismus wird zur Quelle für die Körperstruktur dieses neuen Typs:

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

Damit besitzt `Number` eine gültige Mathlib-Körperstruktur. Auf der gewöhnlichen reellen Trägermenge sind die alternativen Operationen mit den Lean-Zeichen `⊕ₚ`, `⊖ₚ`, `⊛ₚ` und `⊘ₚ` definiert; das Suffix vermeidet Konflikte mit vorhandener Lean-Notation. Der Nachweis `field_add_val` und `field_mul_val` verbindet die abstrakte Körperinstanz mit exakt diesen zuvor definierten Operationen.

Beispielsweise wird das Distributivgesetz durch Anwendung des injektiven $T$ auf beide Seiten auf ein gewöhnliches reelles Distributivgesetz zurückgeführt:

~~~lean
theorem left_distrib (a b c : ℝ) :
    a ⊛ₚ (b ⊕ₚ c) = (a ⊛ₚ b) ⊕ₚ (a ⊛ₚ c) := by
  apply T_injective
  simp only [T_mul, T_add]
  ring
~~~

Das ist gerade das Vorgehen aus Kapitel 5 in formal maschinenprüfbarer Form. Die zusätzlich bewiesenen Ordnungsverträglichkeiten betreffen die gewöhnliche Ordnung der reellen Trägermenge. Aus dem monotonen Körperisomorphismus folgt mathematisch auch die Vollständigkeit; im Quellcode wird eine `Field`-Instanz registriert, keine separate vollständige angeordnete Körperinstanz.

## 14.4 Übersicht der zentralen formal nachgewiesenen Aussagen

| Aussage | Lean-Theorem(e) |
|---|---|
| Stetigkeit, Abnahme, Existenz | `rootFun_continuous`, `rootFun_strictAnti`, `root_exists` |
| $0<p<1$ und Eindeutigkeit | `p_spec`, `p_unique` |
| $4^p+3^p=9^p$ | `p_equation` |
| $2\circledast3=4$ | `two_mul_three` |
| $3\circledast3=6$ | `three_mul_three` |
| $4\oplus3=9$ | `four_add_three` |
| Inverse Abbildungen und Bijektivität | `U_T`, `T_U`, `T_injective`, `T_surjective` |
| Addition, Subtraktion, Multiplikation, Division unter $T$ | `T_add`, `T_sub`, `T_mul`, `T_div` |
| Kommutativität und Assoziativität | `add_comm`, `add_assoc`, `mul_comm`, `mul_assoc` |
| Additionseinheit 0, Produkteinheit 1,5, Inverse | `add_zero`, `add_neg`, `mul_one`, `mul_inv` |
| Distributivität | `left_distrib`, `right_distrib` |
| Skalierte Division | `div_eq_scaled` |
| Ordnung und Positivität | `T_strictMono`, `add_lt_add_left`, `mul_pos` |
| Funktionstransport und Komposition | `T_lift`, `lift_comp`, `lift_id` |
| Natürliche Potenzen, $3^2_P=6$ | `pow_zero`, `pow_succ`, `pow_two`, `three_squared` |
| Quadratwurzel für nichtnegative Quadrate, $\sqrt{6}_P=3$ | `sqrt_of_square`, `sqrt_six` |
| Irrationalität von $p$ | `p_not_nat_ratio`, `p_irrational` |

Eine kleine Definitionskonvention unterscheidet den Lean-Körper und die Bedienoberfläche: Mathlib totalisiert die Division durch null (der Wert ist null). Lean definiert außerdem das leere natürliche Produkt bei Exponent 0 für jede Basis. Der Taschenrechner signalisiert dagegen für Division durch null beziehungsweise $0^0$ einen Fehler. Die abgesicherten Rechenregeln auf ihrem gewöhnlichen Definitionsbereich stimmen überein.

## 14.5 Formale Irrationalität

Die Beweisstrategie entspricht Abschnitt 3.4. Lean beweist zunächst für beliebige positive $m,n\in\mathbb N$, dass $p\ne m/n$ gilt. `IsIntegral ℤ` drückt die Eigenschaft aus, algebraisch ganz über den ganzen Zahlen zu sein. `IsIntegral.of_pow` und die Ringabschlussregeln übertragen diese Eigenschaft von $3^m$ auf $3^p$, $3^p-1$ und die entsprechenden Potenzen. Der Satz über den Integritätsabschluss von $\mathbb Z$ in $\mathbb Q$ erzwingt für $(4/3)^m$ den Nenner 1. Mit `Rat.den_pow` ergibt sich der tatsächlich gekürzte Nenner $3^m$, was zum Widerspruch führt.

Das abschließende Theorem schließt dann jede rationale Darstellung von $p$ über den kanonischen Zähler und Nenner aus:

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

Der Begriff `Irrational p` ist in Mathlib als Nichtzugehörigkeit von $p$ zur Menge der rationalen Einbettungen in $\mathbb R$ definiert. Es handelt sich somit nicht bloß um einen Test endlich vieler Brüche, sondern um den allgemeinen formalen Ausschluss sämtlicher rationaler Zahlen.

## 14.6 Axiomprüfung und Reproduzierbarkeit

Die sechs am Ende der Quelldatei stehenden Befehle `#print axioms` prüfen die Grundlagen der zentralen Beweise. Für jedes der Theoreme `p_equation`, `four_add_three`, `left_distrib`, `field_mul_val`, `sqrt_six` und `p_irrational` wurden ausschließlich die drei in Lean üblichen Grundlagen ausgegeben:

~~~text
[propext, Classical.choice, Quot.sound]
~~~

Insbesondere kam `sorryAx` in keinem dieser Berichte vor. Die verwendeten Axiome sind propositionale Extensionalität, klassische Auswahl und die Quotientengrundlage. Der Beweis verwendet somit das etablierte klassische Lean-Fundament; keine der Pippi-Gleichungen wurde als Axiom vorausgesetzt.

Die Datei `Pippi_Arithmetik.lean` kann im [offiziellen Lean-Webeditor](https://live.lean-lang.org/) in einer Umgebung mit Mathlib geöffnet werden. Für eine lokal vorhandene Lean/Mathlib-Installation mit kompatibler Version lautet der Prüfaufruf etwa `lake env lean Pippi_Arithmetik.lean`. Die vollständige Quelldatei befindet sich unverändert in Anhang A.

Wichtig ist die Grenze der Aussage: Die Geometriegrafiken und die bedingte Transzendenzaussage aus Abschnitt 3.5 sind mathematische Ergänzungen zu diesem Dokument, aber keine eigenständigen formal verifizierten Lean-Theoreme. Insbesondere wäre es irreführend, aus der erfolgreichen Lean-Verifikation der Irrationalität bereits die Transzendenz zu folgern.

# 15. Fazit

Die Ausgangsfrage lässt sich mit einer klaren mathematischen Unterscheidung beantworten. Nein, die üblichen Zahlen und üblichen Operationen können nicht einfach zu den gewünschten Ergebnissen führen. Ja, dieselben reellen Zahlen können eine alternative, mathematisch konsistente Algebra tragen.

Die skalierte Multiplikation

```math
a\circledast b=\frac23ab
```

und die über eine streng wachsende Potenztransformation definierte Addition erfüllen alle drei Pippi-Gleichungen. Der eindeutige Parameter innerhalb der gewählten Familie ist $p\approx0{,}731773941349524$. Durch die vorzeichenbehaftete Erweiterung auf $\mathbb R$ entsteht ein vollständiger angeordneter Körper, der mittels $T$ zur klassischen reellen Algebra isomorph ist.

Die Pippi-Konstante ist nachweislich irrational. Die Körperstruktur, die drei Ausgangsgleichungen, die wechselseitige Transformation, ausgewählte Potenz- und Wurzelgesetze sowie der Irrationalitätsbeweis sind mit Lean 4 formal verifiziert. Die Transzendenz bleibt in dieser Arbeit eine bedingte Folgerung.

Das Gedankenexperiment verbindet einen humorvollen Ausgangspunkt mit einem zentralen mathematischen Prinzip: Die Wahl der Darstellung und der Operationen kann sich ändern, ohne dass innere Konsistenz verloren geht. Der wissenschaftliche Taschenrechner macht diese Idee erfahrbar und zeigt zu jedem Ergebnis die Beziehung zur gewöhnlichen Algebra.

**Die Pippi-Algebra rechnet nicht falsch. Sie rechnet nach anderen, präzise definierten Regeln.**

---

*Methodischer Hinweis:* Dieses Dokument ist eine eigenständige Herleitung unseres Gedankenexperiments und keine umfassende Literaturstudie. Die zahlentheoretischen Standardresultate für die bedingte Transzendenzaussage sind nachstehend referenziert. Die verwendeten Begriffe (Körper, Isomorphismus, Cauchy-Gleichung, Gauß-Elimination) gehören zur etablierten Mathematik; die Pippi-Notation und die Wahl der numerischen Konventionen sind spezifisch für dieses Modell.


## Literatur und technische Referenzen

[1] Gelfond-Schneider-Theorem, Darstellung und Beweis in den mathematischen Vorlesungsnotizen der University of Oxford, Abschnitt 3.2: [The Gelfond-Schneider Theorem](https://people.maths.ox.ac.uk/pila/Nex.pdf).

[2] *Some remarks on Schanuel's conjecture*, Annals of Pure and Applied Logic 108 (2001), S. 15–18, [DOI: 10.1016/S0168-0072(00)00039-7](https://doi.org/10.1016/S0168-0072(00)00039-7).

[3] Lean 4, offizieller [Webeditor mit Mathlib](https://live.lean-lang.org/). Verifikation der beigefügten Quelldatei am 31. Dezember 2026 mit Lean 4.38.0-rc2.

# Anhang A. Vollständiger Lean-Quellcode

Der folgende Code ist der unveränderte, maschinell geprüfte Inhalt der Datei `Pippi_Arithmetik.lean`. Er enthält die Definitionen, 66 Theoreme sowie die sechs Axiomprüfungen. Der separate Quellcode ist zum direkten Kopieren oder Kompilieren vorzuziehen.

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
