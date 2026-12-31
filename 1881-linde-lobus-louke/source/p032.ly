% Printed page 32: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% kopf T1: \key g \major \time 2/4
% lied T4: 20
% kopf T4: \key g \major \time 6/8

oben = {
  << { g''8^\markup { \italic "cresc." } g''8 g''8 g''8 } \\ { c''8 f''8 e''8 d''8 } >> |  % T1 S1
  << { a''8.^\f g''16 fis''8 e''8^\markup { \italic "dim." } } \\ { e''8. e''16 a'8 a'8 } >> |  % T2 S1
  << { d''8 fis''8 g''4 } \\ { c''!8 c''8 b'4 } >> \bar "|." |  % T3 S1
  \partial 8 \tempo "Andante." << { d''8 } \\ { b'8_\p } >> |  % T4 S2
  << { d''4 c''8 c''4 a'8 } \\ { b'4 a'8 a'4 d'8 } >> |  % T5 S2
  << { a'4 g'8 g'4 g'8 } \\ { d'4 b8 b4 b8 } >> |  % T6 S2
}

unten = {
  << { g8 b8 c'8 g8 } \\ { e8_\markup { \italic "cresc." } d8 c8 b,8 } >> |  % T1 S1
  << { c'8. b16 a8 g8 } \\ { a,8._\f b,16 c8 cis8_\markup { \italic "dim." } } >> |  % T2 S1
  << { fis8 a8 g4 } \\ { d8 d8 g,4 } >> \bar "|." |  % T3 S1
  \partial 8 r8 |  % T4 S2
  R2. |  % T5 S2
  R2. |  % T6 S2
}
