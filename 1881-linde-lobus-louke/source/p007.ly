% Printed page 7: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% kopf T1: \key c \major \time 2/4

oben = {
  << { d''8 d''8 g''4 } \\ { b'8 b'8 b'4 } >> |  % T1 S1
  << { c''8^\p c''8 b'8 g'8 } \\ { a'8 a'8 g'8 g'8 } >> |  % T2 S1
  << { c''8 e''8 d''8 g''16[ f''16] } \\ { g'8 c''8 b'8 b'8 } >> |  % T3 S1
  << { e''8 e''8 d''8 d''8 } \\ { c''8 c''8 b'8 b'8 } >> |  % T4 S2
  << { c''8 c''8 c''4 } \\ { g'8 g'8 g'4 } >> \bar "|." |  % T5 S2
}

unten = {
  << { g8 g8 g4 } \\ { g8 d16[ b,16] g,4 } >> |  % T1 S1
  << { e8 e8 e16[ f16] e16[ d16] } \\ { a,16_\p[ b,16] c16[ a,16] e16[ f16] e16[ d16] } >> |  % T2 S1
  << { e8 g8 g8 g8 } \\ { c8 c8 g8 g,8 } >> |  % T3 S1
  << { g8 g8 g8 f8 } \\ { c16[ d16] e16[ c16] g8 g,8 } >> |  % T4 S2
  << { f8 e16[ d16] e4 } \\ { c8 c8 c4 } >> \bar "|." |  % T5 S2
}
