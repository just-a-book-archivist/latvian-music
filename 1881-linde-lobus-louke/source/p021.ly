% Printed page 21: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 12
% kopf T1: \key f \major \time 2/4

oben = {
  \tempo "Andante." << { g'8^.-\tweak X-offset #-2 ^\f -\tweak X-offset #0.8 ^\markup { \italic "Tutti." } a'8^. bes'8^.^\< c''8^. } \\ { g'8 a'8 bes'8 c''8 } >> |  % T1 S1
  << { d''8^. d''8^. d''8^. \after 16 \! d''8^. } \\ { d''8 d''8 d''8 d''8 } >> |  % T2 S1
  << { f''8^\ff f''8 e''8 e''8 } \\ { d''8 d''8 d''8 cis''8 } >> |  % T3 S1
  << { d''8^\markup { \italic "rit." } d''8^\> cis''4\!^\fermata } \\ { a'8 gis'8 a'4 } >> |  % T4 S2
  << { e''8[^\markup { \italic "Solo" } a'8] e''8[ a'8] } \\ { cis''8[ a'8] cis''8[ a'8] } >> |  % T5 S2
  << { d''8[ e''8] f''8[ d''8] } \\ { a'4 a'4 } >> |  % T6 S2
  << { ees''8-\tweak X-offset #-2 ^\f -\tweak X-offset #0.8 ^\markup { \italic "Tutti" } ees''8 d''8 d''8 } \\ { bes'8 bes'8 a'8 gis'8 } >> |  % T7 S3
  << { d''8-\tweak X-offset #-4 ^\markup { \italic "rit." } ^\> cis''8 \after 8 \! d''4^\fermata } \\ { a'8 a'8 a'4 } >> \bar "|." |  % T8 S3
}

unten = {
  << { g8 a8 bes8 c'8 } \\ { g8_.-\tweak X-offset #-2 _\f -\tweak X-offset #0.8 _\markup { \italic "Tutti." } a8_. bes8_._\< c'8_. } >> |  % T1 S1
  << { d'8 c'8 bes8 bes8 } \\ { d'8_. c'8_. bes8_. \after 16 \! g8_. } >> |  % T2 S1
  << { a8 a8 a8 g8 } \\ { a8_\ff a8 a8 a,8 } >> |  % T3 S1
  << { f8 f8 e4 } \\ { a,8_\markup { \italic "rit." } a,8_\> a,4\!_\fermata } >> |  % T4 S2
  << { e8[ g8] e8[ g8] } \\ { a,4_\markup { \italic "Solo" } a,4 } >> |  % T5 S2
  << { f8[ g8] a4 } \\ { f8[ e8] d8[ f8] } >> |  % T6 S2
  << { g8 g8 f8 f8 } \\ { g8-\tweak X-offset #-2 _\f -\tweak X-offset #0.8 _\markup { \italic "Tutti" } g,8 a,8 a,8 } >> |  % T7 S3
  << { e8 e16[ g16] fis4 } \\ { a,8-\tweak X-offset #-4 _\markup { \italic "rit." } _\> a,8 \after 8 \! d4_\fermata } >> \bar "|." |  % T8 S3
}
