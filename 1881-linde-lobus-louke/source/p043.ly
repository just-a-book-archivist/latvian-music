% Printed page 43: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% kopf T1: \key c \major \time 4/4

oben = {
  << { e''4.-\tweak X-offset #-2 ^\f d''8 c''4 b'4 } \\ { e''4. d''8 c''4 b'4 } >> |  % T1 S1
  << { a'4 gis'4 a'4 } \\ { a'4 gis'4 a'4 } >> r4 |  % T2 S1
  << { c''4^.-\tweak X-offset #-3 ^\mf b'8[^. d''8] c''4^. c''4^. } \\ { a'4 gis'4 a'4 c''4 } >> |  % T3 S1
  << { f''4 f''4 e''4 } \\ { c''4 b'4 c''4 } >> r4 |  % T4 S2
  << { c''4 e''4 f''4 f''4 } \\ { c''4 c''4 c''4 c''4 } >> |  % T5 S2
  << { e''4 d''4 c''4 } \\ { c''4 b'4 c''4 } >> r4 \bar "|." |  % T6 S2
}

unten = {
  << { e4. d8 c4 b,4 } \\ { e4.-\tweak X-offset #-2 _\f d8 c4 b,4 } >> |  % T1 S1
  << { a,4 gis,4 a,4 } \\ { a,4 gis,4 a,4 } >> r4 |  % T2 S1
  << { f4 f4 f4 g!4 } \\ { f4_.-\tweak X-offset #-3 _\mf f4_. f4_. e4_. } >> |  % T3 S1
  << { a4 g4 g4 } \\ { d4 d4 c4 } >> r4 |  % T4 S2
  << { c'4 bes4 a4 aes4 } \\ { c'4 bes4 a4 aes4 } >> |  % T5 S2
  << { g4 g8[ f8] e4 } \\ { g4 g,4 c4 } >> r4 \bar "|." |  % T6 S2
}
