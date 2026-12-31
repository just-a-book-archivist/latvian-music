% Printed page 34: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 21
% kopf T1: \key d \major \time 2/4

oben = {
  \tempo "Rõemſaste." << { d''8^.^\f a'8^. d''8^. fis''8^. } \\ { d''8 a'8 d''8 d''8 } >> |  % T1 S1
  << { e''8 a'8 a'8 d''8 } \\ { cis''8 a'8 a'8 a'8 } >> |  % T2 S1
  << { b'8 b'8 b'8 d''8 } \\ { g'8 g'8 g'8 b'8 } >> |  % T3 S2
  << { a'8 b'8 a'4 } \\ { fis'8 g'8 fis'4 } >> |  % T4 S2
  << { g'8 a'8 g'8^\< a'8\! } \\ { g'8_\p a'8 g'8 a'8 } >> |  % T5 S2
  << { fis'8^\< \after 16. ^\f a'8 d''8[ fis''8]^\fermata } \\ { fis'8 a'8 b'8[ d''8] } >> |  % T6 S3
  << { e''8-\tweak X-offset #-2.5 ^\ff \after 16 ^\markup { \italic "rit." } e''8 a''8 fis''8 } \\ { d''8 cis''8 d''8 d''8 } >> |  % T7 S3
  << { \after 16 ^\> e''8 \after 16 \! e''8 d''4 } \\ { d''8 cis''8 a'4 } >> \bar "|." |  % T8 S3
}

unten = {
  << { d8 a,8 d8 a8 } \\ { d8_._\f a,8_. d8_. d8_. } >> |  % T1 S1
  << { a8 a8 a8 fis8 } \\ { a,8 a16[ g16] fis8 d8 } >> |  % T2 S1
  << { g8 g8 d8 d8 } \\ { g8 d8 b,8 g,8 } >> |  % T3 S2
  << { d8 d8 d4 } \\ { d8 d8 d4 } >> |  % T4 S2
  << { e8 e8 e8^\< e8\! } \\ { e8_\p a,8 e8 a,8 } >> |  % T5 S2
  << { d8 e8 fis8[ a8] } \\ { d8_\< \after 16. _\f cis8 b,8[ a,8]_\fermata } >> |  % T6 S3
  << { b8 a16[ g!16] fis8 a8 } \\ { gis,8-\tweak X-offset #-2.5 _\ff \after 16 _\markup { \italic "rit." } a,8 fis8 d8 } >> |  % T7 S3
  << { b8 a16[ g16] fis4 } \\ { g,8_\> a,8\! d4 } >> \bar "|." |  % T8 S3
}
