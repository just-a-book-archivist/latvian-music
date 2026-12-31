% Printed page 46: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 29
% kopf T1: \key d \major \time 4/4

oben = {
  \tempo "Rõemſaste, mõnuſaste." R1 |  % T1 S1
  << { a'4 d''8[ e''8] fis''4 d''4 } \\ { a'4 d''4 d''4 d''4 } >> |  % T2 S1
  << { g''4.-\tweak X-offset #-2 ^\f fis''8 e''4 d''4 } \\ { d''4. d''8_\> cis''4 \after 8 \! d''4 } >> |  % T3 S2
  << { cis''4. b'8 a'4^\fermata } \\ { \after 16 _\markup { \italic "rit." } a'4 gis'4 a'4 } >> r4 |  % T4 S2
  << { b'4-\tweak X-offset #-2 ^\f fis'8[ b'8] d''4 b'8[ d''8] } \\ { b'4 fis'8[ b'8] d''4 b'8[ d''8] } >> |  % T5 S2
  << { fis''4 fis''4 fis''4 fis'4 } \\ { fis''4 e''8[ d''8] cis''4 fis'4 } >> |  % T6 S3
  << { fis''4 d''4 d''4 d''8[ e''8] } \\ { d''4 d''8[ c''8] b'4 bes'4 } >> |  % T7 S3
  << { d''4 cis''4 d''4^\fermata } \\ { a'4 a'4 a'4 } >> r4 \bar "|." |  % T8 S3
}

unten = {
  << { d4 a,8[ d8] fis4 d8[ fis8] } \\ { d4-\tweak X-offset #-2 _\f a,8[ d8] fis4 d8[ fis8] } >> |  % T1 S1
  << { a4 a4 a4 fis4 } \\ { a4 fis8[ e8] d4 d4 } >> |  % T2 S1
  << { b4 a4 \once \override NoteColumn.force-hshift = #1.1 a4 a4 } \\ { b4-\tweak X-offset #-2 _\f a4 \once \override NoteColumn.force-hshift = #0 g4_\> \after 8 \! fis4 } >> |  % T3 S2
  << { a4 e8[ d8] cis4 } \\ { \after 16 _\markup { \italic "rit." } e4 <e, e>4 a,4_\fermata } >> r4 |  % T4 S2
  << { b,4 fis,8[ b,8] d4 b,8[ d8] } \\ { b,4-\tweak X-offset #-2 _\f fis,8[ b,8] d4 b,8[ d8] } >> |  % T5 S2
  << { fis4 cis'8[ b8] ais4 fis4 } \\ { fis4 fis4 fis4 fis4 } >> |  % T6 S3
  << { a!4 a4 g4 g4 } \\ { d4 fis4 g4 g,4 } >> |  % T7 S3
  << { fis4 e8[ g8] fis4 } \\ { a,4 a,4 d4_\fermata } >> r4 \bar "|." |  % T8 S3
}
