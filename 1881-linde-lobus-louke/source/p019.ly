% Printed page 19: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% kopf T1: \key a \major \time 4/4
% lied T4: 11
% kopf T4: \key c \major \time 4/4

oben = {
  << { e''4 a''4 gis''4 } \\ { e''4 cis''8[ dis''8] e''4 } >> r4 |  % T1 S1
  << { cis''4^\p b'8[ cis''8] d''4 cis''8[ b'8] } \\ { e'4 fis'4 b'8[ a'8] gis'4 } >> |  % T2 S1
  << { a'4 a'4 a'4 } \\ { fis'4 fis'4 e'4 } >> r4 \bar "|." |  % T3 S1
  \partial 4 \tempo "Sammudes." << { g'4^\mf } \\ { g'4 } >> |  % T4 S2
  << { c''4 e''4 e''4 d''4 } \\ { g'4 c''4 c''4 b'4 } >> |  % T5 S2
  << { c''2 g'4 c''8[ d''8] } \\ { g'2 g'4 g'8[ b'8] } >> |  % T6 S2
  << { e''4 g''4 g''4 f''4 } \\ { c''4 e''4 e''4 d''4 } >> |  % T7 S2
}

unten = {
  << { b4 a4 b4 } \\ { gis4 fis4 e4 } >> r4 |  % T1 S1
  << { a4 fis4 fis4 eis4 } \\ { a,4_\p d8[ cis8] b,4 cis4 } >> |  % T2 S1
  << { fis4 d4 cis4 } \\ { fis4 d4 a,4 } >> r4 \bar "|." |  % T3 S1
  \partial 4 << { g4 } \\ { g4_\mf } >> |  % T4 S2
  << { e4 g4 g4 f4 } \\ { c4 c4 g4 g,4 } >> |  % T5 S2
  << { e2 e4 g4 } \\ { c2 c4 e8[ d8] } >> |  % T6 S2
  << { g4 g4 g4 g4 } \\ { c4 c4 g,4 b,4 } >> |  % T7 S2
}
