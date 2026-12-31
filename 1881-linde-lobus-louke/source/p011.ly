% Printed page 11: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 5
% kopf T1: \key c \major \time 4/4

oben = {
  \tempo "Parajaste." << { c''4^\f e''4 d''8[ b'8] g'4 } \\ { c''4 c''4 g'4 g'8[ f'8] } >> |  % T1 S1
  << { c''4 a'4 g'8[ f'8] e'4 } \\ { e'4 f'4 e'8[ d'8] c'4 } >> |  % T2 S1
  << { c''4.^\f d''8 e''4 g''4 } \\ { c''4. b'8 c''4 e''4 } >> |  % T3 S2
  << { f''4. e''8 d''4 } \\ { d''4. c''8 b'4 } >> r4 |  % T4 S2
  << { c''4^\p c''4 e''8[ d''8] c''4 } \\ { a'4 a'4 c''8[ b'8] a'4 } >> |  % T5 S2
}

unten = {
  R1_\f |  % T1 S1
  R1 |  % T2 S1
  << { c'4. g8 g4 g4 } \\ { c'4._\f g8 e4 c4 } >> |  % T3 S2
  << { g4. g8 g4 } \\ { g4. g8 g,4 } >> r4 |  % T4 S2
  << { e4 e4 e4 e4 } \\ { a,4_\p a,4 a,4 a,4 } >> |  % T5 S2
}
