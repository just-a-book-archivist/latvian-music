% Printed page 26: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 16
% kopf T1: \key f \major \time 2/4

oben = {
  \partial 8 \tempo "Parajaste, tundmiſega." << { c''8 } \\ { c''8 } >> |  % T1 S1
  << { f''8 a'8 c''8 f'8 } \\ { c''8 a'8 g'8 f'8 } >> |  % T2 S1
  << { a'8 g'8 f'8 f'8 } \\ { e'8 e'8 f'8 f'8 } >> |  % T3 S1
  << { c''8 c''8 d''8 d''8 } \\ { g'8 c''8 c''8 b'8 } >> |  % T4 S2
  << { c''4 } \\ { c''4 } >> r8 << { a'8 } \\ { f'8 } >> |  % T5 S2
  << { a'8 a'8 a'8 a'8 } \\ { a'8 a'8 a'8 a'8 } >> |  % T6 S2
}

unten = {
  \partial 8 << { c'8 } \\ { c'8 } >> |  % T1 S1
  << { a8 f8 g8 f8 } \\ { f8 f8 e8 d8 } >> |  % T2 S1
  << { c8 c8 a,8 d8 } \\ { c8 bes,8 f,8 d8 } >> |  % T3 S1
  << { e8 e8 a8 g16[ f16] } \\ { c8 a,8 f,8 g,8 } >> |  % T4 S2
  << { e4 } \\ { c4 } >> r8 << { f8 } \\ { f,8 } >> |  % T5 S2
  << { f8 f8 f8 e8 } \\ { f8 e8 d8 c8 } >> |  % T6 S2
}
