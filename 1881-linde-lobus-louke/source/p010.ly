% Printed page 10: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% kopf T1: \key c \minor \time 2/4

oben = {
  << { g'4 c''8^\pp b'8 } \\ { g'4 g'8 g'8 } >> |  % T1 S1
  << { c''2~^\< } \\ { g'2~ } >> |  % T2 S1
  << { c''4 d''4 } \\ { g'4 g'4 } >> |  % T3 S1
  << { ees''4 \after 8 \! ees''4 } \\ { c''4 c''4 } >> |  % T4 S1
  << { d''4^\fermata g''8^\ff g''8 } \\ { b'4 ees''8 ees''8 } >> |  % T5 S2
  << { g''4( f''4) } \\ { ees''4( d''4) } >> |  % T6 S2
  << { ees''4 d''8 d''8 } \\ { c''4 bes'8 g'8 } >> |  % T7 S2
  << { d''4(^\> \after 8 \! c''4) } \\ { fis'2 } >> |  % T8 S2
  << { b'4 c''8^\f^\< d''8 } \\ { g'4 c''8 c''8 } >> |  % T9 S3
  << { ees''4( d''4) } \\ { c''4( b'4) } >> |  % T10 S3
  << { \after 4. \! c''2 } \\ { c''2 } >> |  % T11 S3
  << { d''4^\> b'4 } \\ { a'4 g'4 } >> |  % T12 S3
  %{dauer 1/4%} << { \after 8. \! c''4^\fermata } \\ { g'4 } >> \bar "|." |  % T13 S3
}

unten = {
  << { g4 g8 g8 } \\ { g,4 ees8_\pp ees8 } >> |  % T1 S1
  << { g4( f4 } \\ { ees4(_\< d4 } >> |  % T2 S1
  << { ees4) d4 } \\ { c4) b,4 } >> |  % T3 S1
  << { g4 g4 } \\ { c8[ d8] ees8[ \after 16 \! f8] } >> |  % T4 S1
  << { g4 bes!8 bes8 } \\ { g4_\fermata ees8_\ff g8 } >> |  % T5 S2
  << { bes4( aes4) } \\ { bes4( bes,4) } >> |  % T6 S2
  << { g4 g8 g8 } \\ { c4 g,8 bes,8 } >> |  % T7 S2
  << { a2 } \\ { \after 4. \! d2_\> } >> |  % T8 S2
  << { g4 aes!8 aes8 } \\ { g4 aes!8_\f_\< f8 } >> |  % T9 S3
  << { g4( f4) } \\ { c4( d4) } >> |  % T10 S3
  << { g2 } \\ { \after 4. \! ees2 } >> |  % T11 S3
  << { fis4 d4 } \\ { d4_\> g,4 } >> |  % T12 S3
  %{dauer 1/4%} << { ees4 } \\ { \after 8. \! c4_\fermata } >> \bar "|." |  % T13 S3
}
