% Printed page 18: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 10
% kopf T1: \key a \major \time 4/4

oben = {
  \tempo "Pitkalt." << { a'4^\p cis''8[ d''8] e''4 d''8[ cis''8] } \\ { a'4 a'4 b'4 b'8[ a'8] } >> |  % T1 S1
  << { b'4 b'4 b'4 } \\ { a'4 a'4 gis'4 } >> r4 |  % T2 S1
  << { b'4^\mf d''8[ e''8] fis''4 e''8[ d''8] } \\ { b'4 b'8[ cis''8] d''4 cis''8[ b'8] } >> |  % T3 S2
  << { cis''4^\f fis''4 e''4 } \\ { a'4 d''4 cis''4 } >> r4 |  % T4 S2
  << { e''4 fis''8[ gis''8] a''4 gis''8[ fis''8] } \\ { b'4 b'8[ e''8] e''4 dis''4 } >> |  % T5 S2
}

unten = {
  << { a4 a4 gis4 fis8[ e8] } \\ { a4_\p fis4 e4 b,8[ cis8] } >> |  % T1 S1
  << { fis4 fis4 e4 } \\ { d4 dis4 e4 } >> r4 |  % T2 S1
  << { gis4 fis8[ e8] d4 e8[ fis8] } \\ { e4_\mf d8[ cis8] b,4 cis8[ d8] } >> |  % T3 S2
  << { e4 a8[ b8] cis'4 } \\ { e4_\f fis8[ gis8] a4 } >> r4 |  % T4 S2
  << { gis4 b4 a4 b4 } \\ { e4 dis8[ d8] cis4 b,8[ a8] } >> |  % T5 S2
}
