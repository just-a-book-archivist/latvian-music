% Printed page 29: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 18
% kopf T1: \key g \major \time 3/4

oben = {
  \partial 4 \tempo "Andante." << { d'4^\p } \\ { d'4 } >> |  % T1 S1
  << { a'8. g'16 g'4. b'8 } \\ { fis'8. g'16 g'4. g'8 } >> |  % T2 S1
  << { e''8.[ d''16] d''4 } \\ { c''8.[ b'16] b'4 } >> r8 << { d''8 } \\ { b'8 } >> |  % T3 S1
  << { e''4. d''8 a'8 b'8 } \\ { c''4. b'8 a'8 b'8 } >> |  % T4 S2
  << { g'4 } \\ { g'4 } >> r4 << { d'4 } \\ { d'4 } >> |  % T5 S2
  << { \after 8 ^\mf d''8. c''16 a'4. c''8 } \\ { b'8. a'16 fis'4. a'8 } >> |  % T6 S2
}

unten = {
  \partial 4 << { d4 } \\ { d4_\p } >> |  % T1 S1
  << { d8. d16 d4. d8 } \\ { d8. b,16 b,4. g,8 } >> |  % T2 S1
  << { g4 g4 } \\ { g,4 g,4 } >> r8 << { g8 } \\ { g8 } >> |  % T3 S1
  << { fis4. fis8 fis8 fis8 } \\ { d4. d8 d8 d8 } >> |  % T4 S2
  << { g4 } \\ { g,4 } >> r4 << { d4 } \\ { d4 } >> |  % T5 S2
  << { d8. d16 d4. d8 } \\ { \after 8 _\mf d8. d16 d4. d8 } >> |  % T6 S2
}
