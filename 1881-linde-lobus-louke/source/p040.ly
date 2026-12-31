% Printed page 40: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 25
% kopf T1: \key bes \major \time 2/4

oben = {
  \tempo "Rõemſaste, kärmi." << { f''4-\tweak X-offset #-3 ^\mf bes'4 } \\ { bes'4 bes'4 } >> |  % T1 S1
  << { c''8 bes'8 c''8 bes'8 } \\ { a'8 bes'8 f'8 f'8 } >> |  % T2 S1
  << { c''4 bes'4 } \\ { a'4 bes'4 } >> |  % T3 S1
  << { ees''4-\tweak X-offset #-2 ^\f g''4 } \\ { bes'4 ees''4 } >> |  % T4 S1
  << { g''8 ees''8 g''8 f''8 } \\ { ees''8 c''8 ees''8 ees''8 } >> |  % T5 S2
  << { f''4 } \\ { d''4 } >> r4 |  % T6 S2
  << { f''4 f''4 } \\ { d''4 des''4 } >> |  % T7 S2
  << { f''8 f''8 g''8 f''8 } \\ { c''8 c''8 b'8 b'8 } >> |  % T8 S2
  << { ees''4 c''4 } \\ { c''4 c''4 } >> |  % T9 S3
  << { ees''4^\> ees''4 } \\ { c''4 bes'4 } >> |  % T10 S3
  << { f''8 ees''8 d''8 c''8 } \\ { a'8 c''8 bes'8 a'8 } >> |  % T11 S3
  << { \after 16 \! bes'4 } \\ { bes'4 } >> r4 \bar "|." |  % T12 S3
}

unten = {
  << { d'4 f4 } \\ { bes4-\tweak X-offset #-3 _\mf d4 } >> |  % T1 S1
  << { f8 f8 ees8 d8 } \\ { ees8 d8 a,8 bes,8 } >> |  % T2 S1
  << { ees4 d4 } \\ { f,4 bes,4 } >> |  % T3 S1
  << { bes4 bes4 } \\ { g4-\tweak X-offset #-2 _\f ees4 } >> |  % T4 S1
  << { c'8 bes8 a8 a8 } \\ { c8 c8 f8 f8 } >> |  % T5 S2
  << { bes4 } \\ { bes,4 } >> r4 |  % T6 S2
  << { bes4 bes4 } \\ { bes4 bes4 } >> |  % T7 S2
  << { c'8 c'8 d'8 g8 } \\ { aes8 aes8 g8 g8 } >> |  % T8 S2
  << { g4 ees4 } \\ { c4 c4 } >> |  % T9 S3
  << { g4 g4 } \\ { c4_\> c4 } >> |  % T10 S3
  << { f8 g16[ a16] bes8 \once \override NoteColumn.force-hshift = #0 ees8 } \\ { f8 f8 f8 \once \override NoteColumn.force-hshift = #0.9 <f, f>8 } >> |  % T11 S3
  << { d4 } \\ { \after 16 \! bes,4 } >> r4 \bar "|." |  % T12 S3
}
