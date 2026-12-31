% Printed page 31: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 19
% kopf T1: \key g \major \time 2/4

oben = {
  \tempo "Kiikudes." << { g'8^\p b'8 d''8 d''8 } \\ { g'8 g'8 b'8 b'8 } >> |  % T1 S1
  << { \after 16 ^\< g''8 d''8 b'8 \after 16 \! d''8 } \\ { b'8 g'8 g'8 b'8 } >> |  % T2 S1
  << { d''8^\> c''8 a'8 \after 16 \! c''8 } \\ { a'8 fis'8 d'8 fis'8 } >> |  % T3 S2
  << { b'8. a'16 g'8 } \\ { g'8 fis'8 g'8 } >> r8 |  % T4 S2
  << { g'8 b'8 d''8 d''8 } \\ { g'8 g'8 a'8 b'8 } >> |  % T5 S2
}

unten = {
  << { g8 d8 g8 d8 } \\ { g8 d8 g8 d8 } >> |  % T1 S1
  << { d8 d8 g8 g8 } \\ { \after 16 _\< g,8 b,8 d8 \after 16 \! g8 } >> |  % T2 S1
  << { fis8 d8 fis8 d8 } \\ { fis8_\> d8 fis8 \after 16 \! d8 } >> |  % T3 S2
  << { g8 d8 d8 } \\ { g8 d8 b,8 } >> r8 |  % T4 S2
  << { g8 g8 fis8 g8 } \\ { g8 g8 fis8 f8 } >> |  % T5 S2
}
