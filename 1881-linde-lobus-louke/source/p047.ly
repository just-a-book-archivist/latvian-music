% Printed page 47: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 30
% kopf T1: \key g \major \time 3/4

oben = {
  \tempo "Pitkalt." \partial 4 << { b'8. b'16 } \\ { g'8.-\tweak X-offset #-2 _\p g'16 } >> |  % T1 S1
  << { c''4 a'4 c''8. c''16 } \\ { a'4 fis'4 g'8. g'16 } >> |  % T2 S1
  << { b'4 a'4 g'8. b'16 } \\ { fis'4 fis'4 g'8. a'16 } >> |  % T3 S1
  << { e''4.-\tweak X-offset #-4 ^\markup { \italic "cresc." } d''8 d''8 cis''8 } \\ { b'4. b'8 a'8 a'8 } >> |  % T4 S2
  << { d''4 } \\ { a'4 } >> r4 << { d''8.-\tweak X-offset #-2 ^\f d''16 } \\ { a'8. a'16 } >> |  % T5 S2
  << { g''8[ fis''8] e''4 e''8. e''16 } \\ { d''4 c''4 bes'8. bes'16 } >> |  % T6 S2
}

unten = {
  \partial 4 << { d8. d16 } \\ { g,8.-\tweak X-offset #-2 _\p g,16 } >> |  % T1 S1
  << { d4 d4 e8. e16 } \\ { d4 d4 e8. e16 } >> |  % T2 S1
  << { fis4 dis!4 e8. fis16 } \\ { dis4 b,4 e8. b,16 } >> |  % T3 S1
  << { g4. f8 fis8 g!8 } \\ { g,4.-\tweak X-offset #-4 _\markup { \italic "cresc." } gis,8 a,8 a,8 } >> |  % T4 S2
  << { fis4 } \\ { d4 } >> r4 << { fis8. fis16 } \\ { d8.-\tweak X-offset #-2 _\f c!16 } >> |  % T5 S2
  << { g4 g4 g8. g16 } \\ { b,4 c4 cis8. cis16 } >> |  % T6 S2
}
