% Printed page 28: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 17
% kopf T1: \key c \major \time 2/4

oben = {
  \tempo "Rõemſaste, kähku." << { c'8 e'16[ g'16] c''8 c''8 } \\ { c'8 e'16[ g'16] c''8 c''8 } >> |  % T1 S1
  << { d''8 c''8 b'8 a'8 } \\ { a'8 a'8 g'8 f'8 } >> |  % T2 S1
  << { g'8 a'16[ b'16] c''16[ d''16] e''8 } \\ { g'8 a'16[ b'16] c''16[ b'16] c''8 } >> |  % T3 S2
  << { d''8. \once \override NoteColumn.force-hshift = #1.1 d''16 d''4 } \\ { b'8. \once \override NoteColumn.force-hshift = #0 c''16 b'4 } >> |  % T4 S2
  << { g''8.^\f d''16 e''8 d''8 } \\ { d''8. b'16 c''8 b'8 } >> |  % T5 S2
  << { d''16[ c''16] b'16[ a'16] g'8 g'8 } \\ { b'16[ a'16] g'16[ fis'16] g'8 g'8 } >> |  % T6 S3
  << { c''8^\markup { \italic "rit." } c''8 c''8 f''8 } \\ { c''8 bes'8 a'8 d''8 } >> |  % T7 S3
  << { e''8. d''16 c''4 } \\ { c''8. b'16 c''4 } >> \bar "|." |  % T8 S3
}

unten = {
  << { c8 e16[ g16] c'16[ b16] a16[ g16] } \\ { c8 e16[ g16] c'16[ b16] a16[ g16] } >> |  % T1 S1
  << { a8 f8 f8 f8 } \\ { f8 f8 f8 f8 } >> |  % T2 S1
  << { g8 g8 g8 g8 } \\ { g8 f8 e16[ d16] c8 } >> |  % T3 S2
  << { g8. a16 g4 } \\ { g8. fis16 g4 } >> |  % T4 S2
  << { b8. g16 g8 g8 } \\ { g8. g16 g8 g8 } >> |  % T5 S2
  << { d8 d8 g16[ f!16] e16[ d16] } \\ { d8 d8 g16[ f16] e16[ d16] } >> |  % T6 S3
  << { e8 g8 f8 a8 } \\ { c8_\markup { \italic "rit." } e8 f8 f8 } >> |  % T7 S3
  << { g8. f16 e4 } \\ { g8. g,16 c4 } >> \bar "|." |  % T8 S3
}
