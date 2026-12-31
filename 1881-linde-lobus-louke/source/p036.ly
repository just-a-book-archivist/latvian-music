% Printed page 36: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% kopf T1: \key c \major \time 4/4

oben = {
  << { f''4 f''4 e''4 d''4 } \\ { c''4 c''4 c''4 b'4 } >> |  % T1 S1
  << { c''4^\p d''4 e''4 d''4 } \\ { a'4 a'8[ b'8] c''4 b'4 } >> |  % T2 S1
  << { \after 8 ^\markup { \italic "rit" } c''4 c''4 b'4^\fermata } \\ { a'4 a'4 gis'4 } >> r4 \bar "|." |  % T3 S1
}

unten = {
  << { a4 a4 g4 g4 } \\ { f4 <f, f>4 c4 g4 } >> |  % T1 S1
  << { a4 f4 g4 f4 } \\ { a4_\p d4 c4 d4 } >> |  % T2 S1
  << { \after 8 ^\markup { \italic "rit." } e4 e4 e4 } \\ { a,8[ b,8] c8[ d8] e4_\fermata } >> r4 \bar "|." |  % T3 S1
}
