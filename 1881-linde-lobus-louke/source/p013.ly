% Printed page 13: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 6
% kopf T1: \key bes \major \time 2/4

oben = {
  \tempo "Rõemſaste." << { c''8.-\tweak X-offset #-10.5 ^\markup { "Ükſikud." } -\tweak X-offset #-2 ^\p c''16 c''8 ees''8 } \\ { a'8. a'16 a'8 c''8 } >> |  % T1 S1
  << { d''8. c''16 bes'8 bes'8 } \\ { bes'8. a'16 bes'8 bes'8 } >> |  % T2 S1
  << { f''8. g''16 f''8 d''8 } \\ { bes'8. bes'16 bes'8 bes'8 } >> |  % T3 S2
  << { c''8. c''16 c''4 } \\ { a'8. bes'16 a'4 } >> \bar ".|:" |  % T4 S2
  << { ees''!8.^\markup { "kõik" } ees''16 ees''8 c''8 } \\ { c''8. c''16 c''8 g'8 } >> |  % T5 S2
  << { d''8. c''16 bes'8 bes'8 } \\ { a'8. a'16 g'8 g'8 } >> |  % T6 S3
  << { c''8. bes'16 a'8 f'8 } \\ { g'8. g'16 f'8 f'8 } >> |  % T7 S3
  << { bes'8. bes'16 bes'4 } \\ { f'8. g'16 f'4 } >> \bar ":|." |  % T8 S3
}

unten = {
  << { f8. f16 f8 f8 } \\ { f8._\p f16 f8 a,8 } >> |  % T1 S1
  << { f8. f16 f8 f8 } \\ { bes,8. ees16 d8 d8 } >> |  % T2 S1
  << { d8. ees16 d8 f8 } \\ { bes,8. bes,16 bes,8 d8 } >> |  % T3 S2
  << { f8. g16 f4 } \\ { f8. e16 f4 } >> \bar ".|:" |  % T4 S2
  << { g8. g16 g8 g8 } \\ { c8. c16 c8 ees8 } >> |  % T5 S2
  << { fis8. fis16 g8 g8 } \\ { d8. d16 g8 g8 } >> |  % T6 S3
  << { e8. e16 f8 f8 } \\ { c8. c16 f8 ees8 } >> |  % T7 S3
  << { d8. ees16 d4 } \\ { bes,8. bes,16 bes,4 } >> \bar ":|." |  % T8 S3
}
