\version "2.24.0"
\language "english"
#(set-default-paper-size '(cons (* 7 in) (* 8.5 in)))
#(set-global-staff-size 16.5)

\paper {
  top-margin = 0.35\in
  bottom-margin = 0.35\in
  left-margin = 0.4\in
  right-margin = 0.4\in
  indent = 0
  ragged-last-bottom = ##f
  page-count = 1
  print-page-number = ##f
  system-system-spacing = #'((basic-distance . 10) (minimum-distance . 8) (padding . 1) (stretchability . 4))
  markup-system-spacing.basic-distance = #6
}

\header {
  title = \markup \abs-fontsize #17 "Rejoice! Rejoice, Believers"
  subtitle = \markup \abs-fontsize #9 \smallCaps "Llangloffan  7.6.7.6 D"
  poet = \markup \abs-fontsize #8 \column {
    "Laurentius Laurenti, 1700"
    "Trans. Sarah Borthwick Findlater, 1854"
    \line { "Alt." \italic "The Hymnal 1982" }
  }
  composer = \markup \abs-fontsize #8 \right-column {
    "Welsh folk melody"
    \line { "Evans'" \italic "Hymnau a Thonau," "1865" }
    \line { "As in" \italic "English Hymnal," "1906" }
  }
  tagline = ##f
}

global = { \key bf \major \numericTimeSignature \time 4/4 \partial 4 }
brk = { \bar "|" \break }

soprano = {
  \global
  d'4 | g' g' a' a' | bf'4.( a'8) g'4 g' | c'' c'' bf' bf' | a'2. \brk
  d'4 | g' g' a' a' | bf'4.( c''8) d''4 c'' | bf' g' a' fs' | g'2. \brk
  d''4 | d'' bf' a' c'' | bf'2 a'4 g' | fs' g' c'' bf' | a'2. \brk
  d'4 | g' g' a' a' | bf'4.( c''8) d''4 c'' | bf' g' a' fs' | g'2. \bar "|."
}

alto = {
  \global
  d'4 | g' d' ef' d' | bf4.( c'8) d'4 d' | c' ef' d' d' | d'2.
  d'8 c' | bf4 ef' ef' f' | f'( g') f' ef' | d' bf ef' d' | d'2.
  g'4 | f' f' ef' c' | f'2 f'4 c' | d' d' c' d' | d'2.
  d'4 | g' d' ef' d' | d'2 g'4 g' | f' ef' ef' d' | d'2.
}

tenor = {
  \global
  d4 | g g g fs | g4.( a8) bf4 bf | g g g g | fs2.
  fs4 | g bf c' c' | d'( bf) bf8 a g4 | f g c' a | bf2.
  bf8 c' | d'4 d' c' g8 a | bf2 c'4 g | a g fs g | g2( fs4)
  d4 | g g g fs | g4.( a8) bf4 ef' | d' bf c' a | bf2.
}

bass = {
  \global
  d4 | g bf, c d | g,2 g4 f | ef c g, bf, | d2.
  d4 | ef ef8 d c4 f | d( ef) bf,4 c | d ef c d | g2.
  g8 a | bf4 bf, c ef | d2 f4 ef | d8 c bf,4 a, g, | d2.
  d4 | g bf, c d | g,2 g4 c | d ef c d | g,2.
}

verseOne = \lyricmode {
  \set stanza = "1."
  Re -- joice! Re -- joice, be -- liev -- ers, And let your lights ap -- pear;
  The eve -- ning is ad -- vanc -- ing And dark -- er night is near.
  The Bride -- groom is a -- ris -- ing And soon He will draw nigh;
  Up, watch with ex -- pec -- ta -- tion, At mid -- night comes the cry.
}
verseTwo = \lyricmode {
  \set stanza = "2."
  See that your lamps are burn -- ing, Re -- plen -- ish them with oil;
  Look now for your sal -- va -- tion, The end of sin and toil.
  The mar -- riage feast is wait -- ing, The gates wide o -- pen stand;
  A -- rise, O heirs of glo -- ry, The Bride -- groom is at hand!
}
verseThree = \lyricmode {
  \set stanza = "3."
  Our hope and ex -- pec -- ta -- tion, O Je -- sus, now ap -- pear;
  A -- rise, Thou sun so longed for, A -- bove this sha -- dowed sphere!
  With hearts and hands up -- lift -- ed, We plead, O Lord, to see
  The day of earth's re -- demp -- tion, And ev -- er be with Thee!
}

\score {
  <<
    \new Staff \with { \consists "Merge_rests_engraver" } <<
      \new Voice = "sop" { \voiceOne \soprano }
      \new Voice = "alto" { \voiceTwo \alto }
    >>
    \new Lyrics \lyricsto "sop" \verseOne
    \new Lyrics \lyricsto "sop" \verseTwo
    \new Lyrics \lyricsto "sop" \verseThree
    \new Staff <<
      \clef bass
      \new Voice = "ten" { \voiceOne \tenor }
      \new Voice = "bas" { \voiceTwo \bass }
    >>
  >>
  \layout {
    \context { \Score \omit BarNumber }
    \context { \Lyrics \override LyricText.font-size = #0.6 }
  }
}
