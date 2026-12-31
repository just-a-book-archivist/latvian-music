% Printed page 35: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 22
% kopf T1: \key c \major \time 4/4

oben = {
  \tempo "Pitkalt, haledalt." << { a'4^\p b'4 c''4 b'4 } \\ { a'4 b'4 c''4 b'4 } >> |  % T1 S1
  << { c''4^\< d''4 \after 8 \! e''4 e''4^\fermata } \\ { c''4 a'4 b'4 b'4 } >> |  % T2 S1
  << { e''4^\< f''4\! g''4^\f f''8[ e''8] } \\ { c''4 c''4 e''4 d''8[ c''8] } >> |  % T3 S1
  << { d''4^\> \after 8 \! d''4 e''4^\fermata } \\ { c''4 b'4 c''4 } >> r4 |  % T4 S2
  << { g''4^\f f''4 e''8[ d''8] c''4 } \\ { e''4 d''8[ c''8] b'4 a'4 } >> |  % T5 S2
}

unten = {
  << { a4 b4 c'4 b4 } \\ { a4_\p b4 c'4 b4 } >> |  % T1 S1
  << { a4 a4 a4 gis4 } \\ { a4_\< f4 \after 8 \! e4 e4_\fermata } >> |  % T2 S1
  << { a4 a4 c'4 a8[ g8] } \\ { a4_\< f4\! c4_\f d8[ e8] } >> |  % T3 S1
  << { a4 g4 g4 } \\ { f4_\> \after 8 \! g4 c4_\fermata } >> r4 |  % T4 S2
  << { c'8[ b8] a4 gis4 a4 } \\ { c4_\f d4 e4 a4 } >> |  % T5 S2
}
