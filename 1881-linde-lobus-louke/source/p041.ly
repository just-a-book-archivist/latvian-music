% Printed page 41: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 26
% kopf T1: \key d \major \time 4/4

oben = {
  \tempo "Parajaste." \partial 4 << { a'4-\tweak X-offset #-2 ^\p } \\ { a'4 } >> |  % T1 S1
  << { d''4. d''8 e''8[ d''8] cis''8[ b'8] } \\ { a'4 a'4 b'4 g'4 } >> |  % T2 S1
  << { a'4. b'8 a'4 g'4 } \\ { fis'4. g'8 e'4 e'4 } >> |  % T3 S1
  << { fis'4 a'4 d''4. \once \override NoteColumn.force-hshift = #0 d'8 } \\ { d'4 fis'4 g'4. \once \override NoteColumn.force-hshift = #0.9 g'8 } >> |  % T4 S2
  << { \once \override NoteColumn.force-hshift = #0 d'4 } \\ { \once \override NoteColumn.force-hshift = #0.9 fis'4 } >> r4 r4 << { d''4-\tweak X-offset #-3 ^\pp } \\ { gis'4 } >> |  % T5 S2
  << { cis''4 e''4 d''4 fis''4 } \\ { a'4 a'4 a'4 d''4 } >> |  % T6 S2
}

unten = {
  \partial 4 << { a4 } \\ { a4-\tweak X-offset #-2 _\p } >> |  % T1 S1
  << { fis4 d4 d4 d4 } \\ { d4 fis,4 g,4 b,4 } >> |  % T2 S1
  << { d4. d8 cis4 cis4 } \\ { d4. d8 a,4 ais,4 } >> |  % T3 S1
  << { d4 d4 d4. d8 } \\ { b,4 c4 b,4 bes,4 } >> |  % T4 S2
  << { d4 } \\ { d4 } >> r4 r4 << { e4 } \\ { b,!4-\tweak X-offset #-3 _\pp } >> |  % T5 S2
  << { e4 g!4 fis4 a4 } \\ { a,4 a,4 fis4 d4 } >> |  % T6 S2
}
