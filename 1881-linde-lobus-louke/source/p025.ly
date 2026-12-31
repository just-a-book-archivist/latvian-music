% Printed page 25: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 15
% kopf T1: \key ees \major \time 2/4

oben = {
  \tempo "Andante." << { ees''4^\p f''4^\markup { \italic "Solo." } } \\ { bes'4 bes'4 } >> |  % T1 S1
  << { ees''4 bes'4 } \\ { bes'4 bes'4 } >> |  % T2 S1
  << { ees''4 d''8[ c''8] } \\ { c''4 bes'8[ aes'8] } >> |  % T3 S1
  << { bes'8[ aes'8] g'4 } \\ { g'8[ f'8] ees'4 } >> |  % T4 S1
  << { ees''4 f''4 } \\ { c''4 d''4 } >> |  % T5 S1
  << { g''4 ees''4 } \\ { ees''4 ees''4 } >> |  % T6 S2
  << { aes''4 aes''4 } \\ { ees''4 ees''4 } >> |  % T7 S2
  << { aes''4 ~ aes''4^\fermata } \\ { ees''4( d''4) } >> |  % T8 S2
  << { g''8^\f^\markup { \italic "Tutti" } g''8 f''8 f''8 } \\ { ees''8 ees''8 d''8 d''8 } >> |  % T9 S2
  << { ees''8 ees''8 d''8 d''8 } \\ { c''8 c''8 b'8 b'8 } >> |  % T10 S3
  << { c''8 f''8 ees''8 d''8 } \\ { c''8 c''8 bes'!8 bes'8 } >> |  % T11 S3
  << { ees''8 ees''8 ees''4^\fermata } \\ { bes'8 c''8 bes'4 } >> \bar "|." |  % T12 S3
}

unten = {
  << { g4 aes4 } \\ { ees4_\p d4_\markup { \italic "Solo." } } >> |  % T1 S1
  << { g4 g4 } \\ { ees4 ees4 } >> |  % T2 S1
  << { aes4 ees4 } \\ { aes,4 aes,4 } >> |  % T3 S1
  << { d4 ees4 } \\ { bes,4 ees4 } >> |  % T4 S1
  << { g4 bes4 } \\ { c4 bes,4 } >> |  % T5 S1
  << { bes4 bes4 } \\ { ees4 g4 } >> |  % T6 S2
  << { c'4 ces'4 } \\ { c'4 ces'4 } >> |  % T7 S2
  << { bes4 ~ bes4 } \\ { bes4( bes,4)_\fermata } >> |  % T8 S2
  << { bes8 bes8 bes8 bes8 } \\ { ees16[-\tweak X-offset #-2 _\f -\tweak X-offset #0.8 _\markup { \italic "Tutti" } f16] g16[ aes16] bes8 bes,8 } >> |  % T9 S2
  << { g8 g8 g8 g8 } \\ { c16[ d16] ees16[ f16] g8 g,8 } >> |  % T10 S3
  << { ees8 aes8 g8 f8 } \\ { aes,8 aes,8 bes,8 bes,8 } >> |  % T11 S3
  << { g8 aes8 g4 } \\ { ees8 ees8 ees4_\fermata } >> \bar "|." |  % T12 S3
}
