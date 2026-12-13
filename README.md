# Stirling numbers at binomial-indexed columns

## Original statement

For all natural $n,k$, does $A(n,\binom{k}{2})=\left|s(n+k,k)\right|$ hold with unsigned Stirling numbers?

## Source or original work

Mikhail Kurkov, OEIS entry A396981, revision 45 of June 19, 2026.

## Definitions and assumptions

Use the natural-valued array with initial row one, initial column zero at positive rows, and the recurrence in the edition's heading. The positive column's block index is the least integer whose triangular number is at least that column.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Recurrences, Stirling numbers and harmonic columns in OEIS A396981

https://raw.githubusercontent.com/oeis/oeisdata/a127d46de33c653c365bc87c6eea87620fd4dba7/seq/A396/A396981.seq

File SHA-256: 70ab30cae0ec41e3eac39faf58f06fcf5e23635591b90876392184c09bf37e88

Formula, binomial-indexed columns, line 7

A(n, binomial(k,2)) = |Stirling1(n+k, k)|.
