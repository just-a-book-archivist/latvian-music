% Printed page 44: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% lied T1: 28
% kopf T1: \key c \major \time 3/4

oben = {
  \tempo "Parajaste." \partial 8 << { g'8-\tweak X-offset #-3 ^\mf } \\ { g'8 } >> |  % T1 S1
  << { c''8. d''16 e''4( d''8) c''8 } \\ { c''8. b'16 c''4. c''8 } >> |  % T2 S1
  << { b'8. d''16 d''4 } \\ { b'8. b'16 b'4 } >> r8 << { g'8 } \\ { g'8 } >> |  % T3 S1
  << { c''8. e''16 g''4. f''8 } \\ { g'8. c''16 d''4. b'8 } >> |  % T4 S2
  << { f''8[ e''8] e''4 } \\ { d''8[ c''8] c''4 } >> r8 << { c''8-\tweak X-offset #-2 ^\f } \\ { c''8 } >> |  % T5 S2
  << { f''8. f''16 f''4. d''8 } \\ { c''8. c''16 d''4. d''8 } >> |  % T6 S2
  << { e''8. e''16 e''4( d''8) c''8 } \\ { b'8. b'16 c''4( b'8) a'8 } >> |  % T7 S3
  << { b'8. d''16 g''4. b'8 } \\ { g'8. b'16 b'4. g'8 } >> |  % T8 S3
  << { d''8[ c''8] c''4 } \\ { g'4 g'4 } >> r8 << { c''8 } \\ { c''8 } >> |  % T9 S3
}

unten = {
  \partial 8 << { g8 } \\ { g8-\tweak X-offset #-3 _\mf } >> |  % T1 S1
  << { g8. g16 g4( f8) e8 } \\ { e8. d16 c4. c8 } >> |  % T2 S1
  << { d8. g16 g4 } \\ { g,8. g,16 g,4 } >> r8 << { g8 } \\ { f8 } >> |  % T3 S1
  << { g8. g16 g4. g8 } \\ { e8. c16 b,4. g,8 } >> |  % T4 S2
  << { g4 g4 } \\ { c4 c4 } >> r8 << { c'8 } \\ { c'8-\tweak X-offset #-2 _\f } >> |  % T5 S2
  << { a8. a16 a4. a8 } \\ { f8. f16 d4. f8 } >> |  % T6 S2
  << { gis8. gis16 a8[ g!8 fis8] fis8 } \\ { e8. e16 a4( d8) d8 } >> |  % T7 S3
  << { g8. g16 g4. d8 } \\ { g8. g16 g,4. g,8 } >> |  % T8 S3
  << { f8[ e8] e4 } \\ { c4 c4 } >> r8 << { c'8 } \\ { c'8 } >> |  % T9 S3
}
