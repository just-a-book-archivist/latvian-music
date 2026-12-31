% Printed page 37: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 23
% kopf T1: \key bes \major \time 3/4

oben = {
  \tempo "Andante." << { f''8. g''16 f''4 d''4 } \\ { d''8. ees''16 d''4 bes'4 } >> |  % T1 S1
  << { ees''8. g''16 c''4 c''4 } \\ { c''8. bes'16 a'4 a'4 } >> |  % T2 S1
  << { bes'8. bes'16 ees''4 ees''4 } \\ { bes'8. bes'16 c''4 c''4 } >> |  % T3 S2
  << { d''8. d''16 c''4 } \\ { bes'8. bes'16 a'4 } >> r4 |  % T4 S2
  << { d''8.-\tweak X-offset #-2 ^\f ees''16 f''4 f''4 } \\ { bes'8. c''16 d''4 d''4 } >> |  % T5 S2
  << { g''8. f''16 ees''8[ d''8] c''4 } \\ { d''8. d''16 c''4 g'4 } >> |  % T6 S3
  << { bes'8-\tweak X-offset #-2 ^\p d''8 \after 8 ^\markup { \italic "rit." } f''4 f''4 } \\ { bes'8 bes'8 ees''4 d''4 } >> |  % T7 S3
  << { ees''8 ees''8 d''4 } \\ { g'8 a'8 bes'4 } >> r4 \bar "|." |  % T8 S3
}

unten = {
  << { bes8. bes16 bes4 bes4 } \\ { bes,8. bes,16 bes,4 bes4 } >> |  % T1 S1
  << { g8. g16 f4 f4 } \\ { ees8. ees16 f4 ees4 } >> |  % T2 S1
  << { f8. f16 g4 f4 } \\ { d8. d16 c4 a,4 } >> |  % T3 S2
  << { f8. f16 f4 } \\ { bes,8. d16 f4 } >> r4 |  % T4 S2
  << { bes8. bes16 bes4 aes4 } \\ { bes8.-\tweak X-offset #-2 _\f bes16 bes4 bes,4 } >> |  % T5 S2
  << { g8. g16 g4 g4 } \\ { b,8. b,16 c8[ d8] ees4 } >> |  % T6 S3
  << { \once \override NoteColumn.force-hshift = #0 d8 f8 a4 bes4 } \\ { \once \override NoteColumn.force-hshift = #0.9 f8-\tweak X-offset #-2 _\p bes,8 \after 8 _\markup { \italic "rit" } f,4 bes,8[ d8] } >> |  % T7 S3
  << { f8 f8 f4 } \\ { f8 f8 bes,4 } >> r4 \bar "|." |  % T8 S3
}
