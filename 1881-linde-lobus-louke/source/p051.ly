% Printed page 51: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% kopf T1: \key c \major \time 3/4
% lied T6: 33
% kopf T6: \key c \major \time 4/4

oben = {
  << { e''8. d''16 c''2^\fermata } \\ { c''8. b'16 c''2 } >> |  % T1 S1
  << { g''2^\f g''4 } \\ { e''2 d''8[ c''8] } >> |  % T2 S1
  << { g''2 g''4 } \\ { b'2 b'4 } >> |  % T3 S1
  << { g''2. } \\ { c''2( f''4) } >> |  % T4 S1
  << { g''2.^\fermata } \\ { e''2. } >> \bar "|." |  % T5 S1
  \partial 4. << { g'8 a'8 b'8 } \\ { g'8 a'8 b'8 } >> |  % T6 S2
  << { c''4 g'4 d''4 g'4 } \\ { c''4 g'4 b'4 g'4 } >> |  % T7 S2
  << { e''2 } \\ { c''2 } >> r8 << { d''8 c''8 b'8 } \\ { b'8 a'8 g'8 } >> |  % T8 S2
  << { a'8[( f''8 e''8)] d''8 g''4 b'4 } \\ { a'8[( d''8 c''8)] c''8 c''4 g'4 } >> |  % T9 S3
  %{dauer 5/8%} << { c''2 } \\ { g'2 } >> r8 \bar "|." |  % T10 S3
}

unten = {
  << { g8. f16 e2 } \\ { g8. g,16 c2_\fermata } >> |  % T1 S1
  << { c'2 b8[ a8] } \\ { c'2-\tweak X-offset #-2.5 _\f b8[ a8] } >> |  % T2 S1
  << { g2 g4 } \\ { g2 f4 } >> |  % T3 S1
  << { g2( b4) } \\ { e2( <d g>4) } >> |  % T4 S1
  << { c'2. } \\ { <c g>2._\fermata } >> \bar "|." |  % T5 S1
  \partial 4. << { g8 a8 b8 } \\ { g8 a8 b8 } >> |  % T6 S2
  << { c'4 g4 g4 g4 } \\ { c'4 g4 g4 g4 } >> |  % T7 S2
  << { g2 } \\ { c2 } >> r8 << { g8 a8 e8 } \\ { g8 a8 e8 } >> |  % T8 S2
  << { f4( g8) a8 d'4 f4 } \\ { f8[( d8 e8)] f8 g4 g,4 } >> |  % T9 S3
  %{dauer 5/8%} << { e2 } \\ { c2 } >> r8 \bar "|." |  % T10 S3
}
