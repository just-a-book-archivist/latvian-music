% Printed page 45: upper staff (oben: 1st and 2nd tenor), lower staff (unten: 1st and 2nd bass);
% on pp. 38 and 39 a solo voice above them (solo). One measure per line, `% T<n> S<system>` = measure
% and system on the page; checked measure by measure against the print. `% kopf T<n>:` = key and time
% from that measure, `% lied T<n>:` = number of the song that begins there.
% The songs in ../songs/ are assembled from these files.
\version "2.24.0"
% kopf T1: \key c \major \time 3/4

oben = {
  << { f''8.-\tweak X-offset #-3 ^\ff f''16 f''4. d''8 } \\ { d''8. d''16 d''4. d''8 } >> |  % T1 S1
  << { e''8. e''16 e''4( d''8) c''8 } \\ { c''8. c''16 c''4~ c''8 c''8 } >> |  % T2 S1
  << { b'8. d''16 g''4. b'8 } \\ { b'8. b'16 b'4. g'8 } >> |  % T3 S2
  %{dauer 5/8%} << { d''8.[ c''16] c''4 } \\ { g'4 g'4 } >> r8 \bar "|." |  % T4 S2
}

unten = {
  << { b8.-\tweak X-offset #-3 ^\ff b16 b4. b8 } \\ { g8. g16 g4. g8 } >> |  % T1 S1
  << { g8. g16 g4( f8) e8 } \\ { c8. c16 c4. c8 } >> |  % T2 S1
  << { g8. g16 g4. \once \override NoteColumn.force-hshift = #0 f8 } \\ { g,8. g,16 g4. \once \override NoteColumn.force-hshift = #0.9 g8 } >> |  % T3 S2
  %{dauer 5/8%} << { f8.[ e16] e4 } \\ { c4 c4 } >> r8 \bar "|." |  % T4 S2
}
