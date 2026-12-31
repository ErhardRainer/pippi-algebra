# Pippi-Algebra – ein Gedankenexperiment

> **2 ⊛ 3 = 4 · 4 ⊕ 3 = 9 · 3 ⊛ 3 = 6**
>
> Maschinengeprüft. Und trotzdem ist nichts an der Mathematik kaputt: **Unser ⊕ ist nicht euer +.**

![Tafelbild: links die Pippi-Koordinaten mit dem Einheitskreis als Superellipse, rechts die gewöhnliche reelle Ebene, verbunden durch den Isomorphismus T(x)](pippi_tafel.png)

Die Pippi-Algebra ist die gewöhnliche reelle Arithmetik in anderen Koordinaten. Die Zahlen behalten ihre Beschriftung, nur die Rechenoperationen bedeuten etwas anderes. Heraus kommt ein konsistenter, angeordneter Körper, in dem die drei Rechnungen oben wahr sind.

Das Projekt ist eine augenzwinkernde Antwort auf Schlagzeilen über „gelöste“ Mathematikrätsel, mit ernst gemeintem Kern: **Ein maschinell geprüfter Beweis ist nur so aussagekräftig wie die Definitionen, auf denen er steht.**

*[English summary below](#english-summary).*

---

## Inhalt

- [Was liegt in diesem Repository?](#was-liegt-in-diesem-repository)
- [Die Idee in zwei Minuten](#die-idee-in-zwei-minuten)
- [Ausprobieren: der Pippi-Rechner](#ausprobieren-der-pippi-rechner)
- [Die Pippi-Konstante](#die-pippi-konstante)
- [Der Einheitskreis, der keiner zu sein scheint](#der-einheitskreis-der-keiner-zu-sein-scheint)
- [Formale Verifikation mit Lean 4](#formale-verifikation-mit-lean-4)
- [Was bewiesen ist und was nicht](#was-bewiesen-ist-und-was-nicht)
- [Das Preprint](#das-preprint)
- [Drei Fragen an jede Durchbruchsmeldung](#drei-fragen-an-jede-durchbruchsmeldung)
- [Entstehung](#entstehung)
- [Lizenz](#lizenz)

## Was liegt in diesem Repository?

| Datei | Inhalt |
|---|---|
| [Pippi-Algebra_ein_Gedankenexperiment.pdf](Pippi-Algebra_ein_Gedankenexperiment.pdf) | Das Preprint (62 Seiten): Herleitungen, Beweise, Visualisierungen und der vollständige Lean-Code im Anhang |
| [Pippi-Algebra_ein_Gedankenexperiment.md](Pippi-Algebra_ein_Gedankenexperiment.md) | Kompaktere Kernfassung in Markdown (Kapitel 1–14 und Fazit), mit beiden Abbildungen und dem Lean-Code |
| [Pippi-Algebra_A_Thought_Experiment.md](Pippi-Algebra_A_Thought_Experiment.md) | Englische Übersetzung der Markdown-Kernfassung |
| [Pippi_Arithmetik.lean](Pippi_Arithmetik.lean) | Die Formalisierung in Lean 4 mit Mathlib: 66 Theoreme, ohne `sorry` |
| [Pippi-Rechner.html](Pippi-Rechner.html) | Wissenschaftlicher Taschenrechner in einer einzigen HTML-Datei |
| [Pippi_Transformation.png](Pippi_Transformation.png) | Abbildung: 2 ⊛ 3 = 4 als Hin- und Rücktransformation |
| [Pippi_2D_Gitter.png](Pippi_2D_Gitter.png) | Abbildung: die Pippi-Ebene auf dem Weg zur klassischen Ebene |
| [pippi_tafel.png](pippi_tafel.png) | Das Tafelbild zur Idee |

## Die Idee in zwei Minuten

### 1. Die Multiplikation

Gesucht ist eine Operation mit 2 ⊛ 3 = 4 und 3 ⊛ 3 = 6. Ein Skalierungsfaktor genügt, und er passt zu beiden Gleichungen:

```math
a \circledast b = \tfrac{2}{3}\,ab
```

### 2. Die Addition

Naheliegend wäre „a + b + 2“. Das verträgt sich aber nicht mit der Multiplikation: Es entstünde kein Körper. Stattdessen nimmt man eine Potenzaddition, für nichtnegative Zahlen

```math
a \oplus b = \left(a^p + b^p\right)^{1/p}
```

und bestimmt den Exponenten $p$ so, dass 4 ⊕ 3 = 9 gilt.

### 3. Der Trick: ein Koordinatenwechsel

Alles lässt sich in einer Abbildung zusammenfassen:

```math
T(x) = \mathrm{sgn}(x)\left(\frac{2|x|}{3}\right)^{p} \qquad T^{-1}(y) = \tfrac{3}{2}\,\mathrm{sgn}(y)\,|y|^{1/p}
```

Jede Pippi-Rechnung heißt: **hin mit T, gewöhnlich rechnen, zurück mit T⁻¹.**

```math
a \oplus b = T^{-1}\big(T(a)+T(b)\big) \qquad a \circledast b = T^{-1}\big(T(a)\cdot T(b)\big)
```

So sieht das für 2 ⊛ 3 = 4 aus: Links werden 2 und 3 mit T abgebildet und die Koordinaten gewöhnlich multipliziert (≈ 2,05). Rechts führt T⁻¹ (im Bild U genannt) dieses Produkt auf 4 zurück.

![Zwei Diagramme: links die Kurve T mit den Werten T(2), T(3) und T(4), rechts die Umkehrfunktion U, die 2,049806 auf 4 abbildet](Pippi_Transformation.png)

Subtraktion ⊖ und Division ⊘ folgen genauso. Weil $T$ bijektiv und streng monoton ist, überträgt sich die gesamte Körper- und Ordnungsstruktur der reellen Zahlen.

### 4. Was dadurch anders wird

| Begriff | Gewöhnlich | Pippi |
|---|---|---|
| Neutrales Element der Addition | 0 | 0 |
| Neutrales Element der Multiplikation | 1 | **1,5** |
| Additives Inverses von a | −a | −a |
| Kehrwert von a ≠ 0 | 1/a | 9/(4a) |
| Division a durch b | a/b | 3a/(2b) |
| 3² (Exponent als Anzahl) | 9 | **6** |
| √6 | ≈ 2,449 | **3** |
| 1 + 1 | 2 | ≈ 2,579 |

Die letzte Zeile zeigt den Haken: „1“ ist hier nicht die Eins. Die interne Zahl Zwei entsteht als 1,5 ⊕ 1,5 ≈ 3,868. Die Ausgangsgleichungen funktionieren gerade deshalb, weil die Ziffern gewöhnliche Beschriftungen bleiben, während die Operationen aus der neuen Algebra stammen.

## Ausprobieren: der Pippi-Rechner

[Pippi-Rechner.html](Pippi-Rechner.html) herunterladen und im Browser öffnen. Kein Build, kein Server, keine externen Bibliotheken, funktioniert offline.

**Funktionen**

- Umschalten zwischen **Pippi-Algebra** und **klassischer Algebra**, mit Ergebnisvergleich
- Rechenweg mit den klassischen Koordinaten jedes Schritts und Rücktransformation
- Potenzen, Wurzeln, Logarithmen, trigonometrische und hyperbolische Funktionen (RAD/DEG), Fakultäten, Speicher und Verlauf
- Matrizen bis 10 × 10: Addition, Subtraktion, Produkt, Skalarmultiplikation, Transposition, Determinante, Inverse, Rang, lineare Gleichungssysteme
- Lineare und quadratische Gleichungen (reelle Lösungen)

**Zum Eintippen**

| Eingabe | Pippi | Klassisch |
|---|---|---|
| `2*3` | 4 | 6 |
| `4+3` | 9 | 7 |
| `3^2` | 6 | 9 |
| `3^3` | 12 | 27 |
| `sqrt(6)` | 3 | ≈ 2,449 |
| `root(12;3)` | 3 | ≈ 2,289 |
| `3!` | ≈ 2,667 | 6 |
| `rec(3)` | 0,75 | ≈ 0,333 |
| `sin(pi/(one+one))` | 1,5 | 1 |

**Eingaberegeln:** `+ - * /` werden im Pippi-Modus als ⊕ ⊖ ⊛ ⊘ gelesen. Dezimalpunkt oder -komma sind beide erlaubt, Funktionsargumente trennt ein Semikolon.

**Zwei Feinheiten**

- `a^n` und `root(a;n)` lesen `n` als gewöhnliche Anzahl. `powp(a;b)` und `rootp(a;b)` transformieren auch den Exponenten bzw. Grad. Deshalb ist `powp(3;2)` (≈ 3,529) etwas anderes als `3^2` (= 6).
- `n!` multipliziert die Zahlen 1 bis n mit ⊛. `fact(a)` überträgt die klassische Fakultät vollständig über T.

Der Rechner arbeitet mit Gleitkommazahlen und ist **nicht** formal verifiziert. Er veranschaulicht die Algebra, er beweist sie nicht.

## Die Pippi-Konstante

$p$ ist die eindeutige reelle Lösung von

```math
4^p + 3^p = 9^p, \qquad p \approx 0{,}731773941349524
```

**Existenz und Eindeutigkeit:** $(4/9)^p + (1/3)^p$ ist stetig und streng fallend, bei 0 größer als 1 und bei 1 kleiner als 1.

**Irrationalität:** Wäre $p = m/n$, dann wäre $z = 3^{m/n}$ eine ganz-algebraische Zahl. Die Definitionsgleichung liefert $(z-1)^n = 4^m/3^m$. Also wäre der gekürzte Bruch $4^m/3^m$ mit Nenner größer als 1 ganz-algebraisch und damit eine ganze Zahl. Widerspruch. Dieser Beweis ist in Lean formalisiert (`p_irrational`).

**Transzendenz:** Hier ist Vorsicht angebracht.

- Das Preprint zeigt: *Falls* die Schanuel-Vermutung gilt, ist $p$ transzendent.
- Im Dezember 2026 hat OpenAI einen in Lean formalisierten Beweisanspruch für die Schanuel-Vermutung veröffentlicht. Andrew V. Sutherland (MIT) hat die formalen Aussagen unabhängig geprüft, [ausdrücklich aber nicht, ob sie den Behauptungen der Arbeit entsprechen](https://dataconomy.com/2026/12/15/openai-claims-ai-solutions-to-major-number-theory-problems/).
- Eine [abgeschlossene mathematische Begutachtung steht aus](https://www.datacamp.com/blog/OpenAI-claimed-proof-schanuels-conjecture) (Stand: 31. Dezember 2026).
- **Die Lean-Datei in diesem Repository enthält keinen Transzendenzbeweis.**

## Der Einheitskreis, der keiner zu sein scheint

Der Pippi-Einheitskreis erfüllt in klassischen Koordinaten $T(x)^2 + T(y)^2 = 1$. In den gewöhnlich beschrifteten Koordinaten heißt das

```math
\left|\tfrac{2x}{3}\right|^{2p} + \left|\tfrac{2y}{3}\right|^{2p} = 1
```

Das ist eine Superellipse mit Exponent $2p \approx 1{,}46$ und Achsenschnittpunkten bei ±1,5. Algebraisch ist es ein Kreis, euklidisch sieht er nicht so aus.

![Drei Ansichten der Ebene bei 0 %, 65 % und 100 % Transformation: Die Superellipse wird zum Kreis, die gekrümmte Pippi-Gerade zur Geraden](Pippi_2D_Gitter.png)

Von links nach rechts wird die Transformation schrittweise eingeblendet:

- Der violette **Pippi-Einheitskreis** wird zum gewöhnlichen Kreis mit Radius 1.
- Die orange **Pippi-Gerade** ist anfangs gekrümmt und am Ende gerade.
- Die **Gitterlinien** ändern ihre Abstände, die Achsen bleiben liegen.
- Der Punkt **P = (3; 2)** wandert nach ≈ (1,66; 1,23).

Der Zwischenzustand bei 65 % dient nur der Veranschaulichung und ist kein eigenes Rechensystem.

## Formale Verifikation mit Lean 4

### Prüfen

Am einfachsten im Browser: den Inhalt von [Pippi_Arithmetik.lean](Pippi_Arithmetik.lean) in den [Lean-Webeditor](https://live.lean-lang.org) einfügen.

Lokal, innerhalb eines Lean-Projekts mit Mathlib:

```bash
lake env lean Pippi_Arithmetik.lean
```

Laut Preprint wurde die Datei am 31. Dezember 2026 mit **Lean 4.38.0-rc2** und Mathlib im Webeditor ohne Fehler und Warnungen geprüft. Das Repository legt keine Mathlib-Version fest; mit anderen Versionen können Anpassungen nötig sein.

Die sechs `#print axioms`-Befehle am Dateiende sollten jeweils nur die üblichen Lean-Grundlagen ausgeben:

```text
[propext, Classical.choice, Quot.sound]
```

Kein `sorryAx`, keine selbst eingeführten Axiome.

### Die wichtigsten Theoreme

| Aussage | Theoreme im Namensraum `Pippi` |
|---|---|
| Existenz und Eindeutigkeit von p | `root_exists`, `p_spec`, `p_unique`, `p_equation` |
| Die drei Ausgangsgleichungen | `two_mul_three`, `four_add_three`, `three_mul_three` |
| T ist bijektiv und monoton | `U_T`, `T_U`, `T_injective`, `T_surjective`, `T_strictMono` |
| Strukturtransport | `T_add`, `T_sub`, `T_mul`, `T_div` |
| Körpergesetze | `add_comm`, `add_assoc`, `mul_comm`, `mul_assoc`, `left_distrib`, `right_distrib`, `mul_inv` |
| Ordnung | `add_lt_add_left`, `mul_pos` |
| Potenzen und Wurzeln | `three_squared`, `sqrt_of_square`, `sqrt_six` |
| Irrationalität | `p_not_nat_ratio`, `p_irrational` |

In der Datei heißen die Operationen `⊕ₚ`, `⊖ₚ`, `⊛ₚ`, `⊘ₚ`. Ein eigener Typ `Number` erhält eine Mathlib-`Field`-Instanz, ohne die gewöhnliche Arithmetik auf ℝ zu verändern.

Eine Konvention weicht vom Rechner ab: Mathlib setzt die Division durch null auf null, der Rechner meldet einen Fehler.

## Was bewiesen ist und was nicht

| Status | Inhalt |
|---|---|
| ✅ In Lean geprüft | Konstante p, ihre Irrationalität, Koordinatentransformation, die drei Gleichungen, Körpergesetze, ausgewählte Ordnungs-, Potenz- und Wurzelaussagen |
| 📝 Mathematisch hergeleitet, nicht in Lean | Analysis, Differenzial- und Integralrechnung, Differenzialgleichungen, Geometrie, Statistik, komplexe Zahlen, Zahlentheorie, Optimierung |
| ❓ Bedingt | Transzendenz von p (unter der Schanuel-Vermutung) |
| ❌ Nicht behauptet | Neue Rechengesetze, neue Physik, wissenschaftliche Priorität; die klassische Arithmetik wird nicht widerlegt |

Die Eindeutigkeit der Konstruktion gilt nur innerhalb der gewählten Modellfamilie (skalierte Multiplikation, stetiger und streng monotoner Strukturtransport). Drei Gleichungen allein legen nicht jede denkbare Algebra fest.

## Das Preprint

[**Pippi-Algebra – ein Gedankenexperiment**](Pippi-Algebra_ein_Gedankenexperiment.pdf): *Wie aus absichtlich falschen Rechenergebnissen eine konsistente alternative Algebra entsteht.*

Es gibt zwei Fassungen:

- **[PDF](Pippi-Algebra_ein_Gedankenexperiment.pdf), 62 Seiten:** die vollständige Fassung, zusätzlich mit Pippi-Analysis, Statistik, Geometrie, Zahlentheorie, Optimierung und der Einordnung des externen Schanuel-Beweises.
- **[Markdown](Pippi-Algebra_ein_Gedankenexperiment.md):** die Kernfassung zu Algebra, Rechner und Lean-Verifikation, ohne diese Erweiterungen. Auch [auf Englisch](Pippi-Algebra_A_Thought_Experiment.md).

Die folgenden Kapitelangaben beziehen sich auf das PDF.

**Lesepfad für fünf Minuten:** Kapitel 1, Abschnitt 4.1 und Abschnitt 24.5.

| Interesse | Kapitel |
|---|---|
| Konstruktion der Algebra | 1–5 |
| Irrationalität und Transzendenz | 3.4–3.5 |
| Rechnen, Funktionen, Gleichungen, Matrizen | 6–10 |
| Rechner und Didaktik (mit Übungsaufgaben) | 11–12 |
| Lean-Verifikation | 14, Anhang A |
| Pippi-Analysis und weitere Gebiete | 15–23 |
| Einordnung und Fazit | 24–25 |

## Drei Fragen an jede Durchbruchsmeldung

Lean prüft, ob ein Beweis zur präzise formulierten Aussage passt. Es prüft nicht, ob die Aussage das bedeutet, was die Schlagzeile verspricht. `two_mul_three` beweist 2 ⊛ 3 = 4 in einer einzigen Zeile, eben weil ⊛ so definiert wurde.

1. **Was genau wurde definiert?**
2. **Was genau wurde bewiesen?**
3. **Und wer hat geprüft, dass beides zur Behauptung passt?**

Das ist keine Kritik an Lean oder an formaler Verifikation. Es ist eine Einladung zu genauerer Wissenschaftskommunikation.

## Entstehung

Idee und Fragestellung: **Erhard Rainer**. ChatGPT (OpenAI) hat bei Herleitungen, Lean-Code, Textentwurf und Grafiken unterstützt. Die Verantwortung für den Inhalt liegt beim Autor.

Die Inspiration kommt aus der spielerischen Rechenwelt von Pippi Langstrumpf.

Fehler gefunden oder eine weitere Erweiterung formalisiert? Issues und Pull Requests sind willkommen.

## Lizenz

© 2026 Erhard Rainer

| Inhalt | Lizenz |
|---|---|
| Code: [Pippi_Arithmetik.lean](Pippi_Arithmetik.lean) und [Pippi-Rechner.html](Pippi-Rechner.html) | [Apache License 2.0](LICENSE) |
| Preprint in allen Fassungen (einschließlich Text und Abbildungen), README und Bilddateien | [CC BY 4.0](LICENSE-CC-BY-4.0) |

Der im Preprint abgedruckte Lean-Code darf auch unter der Apache License 2.0 genutzt werden.

Dieses Projekt ist ein unabhängiges Gedankenexperiment. Es steht in keiner Verbindung zu den Rechteinhabern von *Pippi Langstrumpf* und wird von ihnen nicht unterstützt. Die Lizenzen gewähren keine Rechte an diesem Namen oder dieser Figur.

---

## English summary

**Pippi Algebra** is a thought experiment in which `2 ⊛ 3 = 4`, `4 ⊕ 3 = 9` and `3 ⊛ 3 = 6` are all true. It does not break mathematics: it is ordinary real arithmetic in different coordinates.

```math
T(x) = \mathrm{sgn}(x)\left(\frac{2|x|}{3}\right)^{p}, \qquad 4^p + 3^p = 9^p, \qquad p \approx 0.7318
```

Transform with T, compute as usual, transform back. **Our ⊕ is not your +.**

- **Preprint:** [core version in English (Markdown)](Pippi-Algebra_A_Thought_Experiment.md) · [full version in German, 62 pages (PDF)](Pippi-Algebra_ein_Gedankenexperiment.pdf)
- **Lean 4 formalisation** (66 theorems, no `sorry`): [Pippi_Arithmetik.lean](Pippi_Arithmetik.lean)
- **Scientific calculator** (single HTML file, German UI, works offline): [Pippi-Rechner.html](Pippi-Rechner.html)

Irrationality of p is verified in Lean. Transcendence follows only *if* Schanuel's conjecture holds, and is not part of this formalisation. The analysis, geometry and statistics chapters of the preprint are derived mathematically but not formalised.

Lean checks whether a proof matches a precisely formalised statement, not whether that statement means what the headline promises. So ask: What was actually defined? What was actually proved? And who checked that both match the claim?

Developed with the help of ChatGPT.

**License:** code under [Apache 2.0](LICENSE); texts and figures under [CC BY 4.0](LICENSE-CC-BY-4.0). © 2026 Erhard Rainer. This project is not affiliated with or endorsed by the rights holders of *Pippi Longstocking*.
