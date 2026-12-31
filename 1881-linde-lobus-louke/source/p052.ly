% Printed page 52: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 34
% kopf T1: \key f \major \time 4/4

oben = {
  \tempo "Allegro maestoso." << { c''2^\f d''4 d''4 } \\ { a'2 bes'4 bes'4 } >> |  % T1 S1
  << { c''4. a'8 f'2 } \\ { a'4. a'8 f'2 } >> |  % T2 S1
  << { f''2 e''4 d''4 } \\ { d''2 c''4 bes'4 } >> |  % T3 S1
  << { c''2^> d''2^> } \\ { a'2 a'2 } >> |  % T4 S1
  << { bes'2 c''4 c''4 } \\ { g'2 g'4 g'4 } >> |  % T5 S2
  << { a'2^\< a'4 \after 8 \! b'4 } \\ { f'2 f'4 a'4 } >> |  % T6 S2
  << { c''2^\> \after 4 \! b'2 } \\ { a'2 gis'2 } >> |  % T7 S2
  << { a'2 } \\ { a'2 } >> r2 \bar ":|." |  % T8 S2
  << { bes'2 a'4 g'4 } \\ { g'!2 f'4 e'4 } >> |  % T9 S3
  << { a'4. a'8 a'2 } \\ { f'4. f'8 a'2 } >> |  % T10 S3
  << { f''4.( e''8) d''4 cis''4 } \\ { a'4.( bes'8) a'4 g'4 } >> |  % T11 S3
  << { d''2 c''2 } \\ { f'2 bes'2 } >> |  % T12 S3
}

unten = {
  << { f2 f4 f4 } \\ { f,2-\tweak X-offset #-2 _\f bes,4 d4 } >> |  % T1 S1
  << { f4. f8 f2 } \\ { f4. f8 f2 } >> |  % T2 S1
  << { f2 f4 f4 } \\ { bes,2 bes,4 d4 } >> |  % T3 S1
  << { f2 fis2 } \\ { f2_> d2_> } >> |  % T4 S1
  << { g2 e4 e4 } \\ { g2 c4 c4 } >> |  % T5 S2
  << { \once \override NoteColumn.force-hshift = #1.1 f2 f4 f4 } \\ { \once \override NoteColumn.force-hshift = #0 f4_\<( e4) d4 \after 8 \! d4 } >> |  % T6 S2
  << { e2 e4_( d4) } \\ { e2_\> \after 4 \! e,2 } >> |  % T7 S2
  << { c2 } \\ { a,2 } >> r2 \bar ":|." |  % T8 S2
  << { e2 f4 g4 } \\ { c2 c4 c4 } >> |  % T9 S3
  << { f4. f8 a4( g4) } \\ { f4. f8 f4( e4) } >> |  % T10 S3
  << { f4( g4) f4 e4 } \\ { d4( g,4) a,4 a,4 } >> |  % T11 S3
  << { d2 e2 } \\ { bes,2 c2 } >> |  % T12 S3
}
