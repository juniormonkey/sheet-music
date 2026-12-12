\version "2.24.0"
#(set-global-staff-size 20)

\paper {
  page-count = 1
  top-margin = 10\mm
  bottom-margin = 10\mm
  left-margin = 12\mm
  right-margin = 12\mm
  system-system-spacing.basic-distance = 12
  system-system-spacing.padding = 3
}

\header {
  title = "Il est né, le divin Enfant (Chanté Nwèl Zouk)"
  subtitle = "French & English Lyrics + Simple Zouk Body Percussion & Shaker"
  tagline = ##f
}

global = {
  \time 4/4
  \tempo 4 = 120
}

refrainMelody = \fixed c' {
  % System 1 (Bars 1-2): aligned with Zouk percussion staves below
  c4^\markup { \bold "Refrain — Crowd" } f4 f4 a8 f8 |
  c4 f4 f2 | \break

  % Systems 2-3: vocal staff only
  f4^\markup { \bold "Leader (or All)" } f8 g8 a4 bes8 a8 |
  g4 f4 g4 g4 |

  c4^\markup { \bold "Crowd" } f4 f4 a8 f8 |
  c4 f4 f2 |

  f4^\markup { \bold "Leader (or All)" } g4 a4 bes8 a8 |
  g4 c'4 f2^\markup { \italic "Fin" } \bar "||" \break
}

verseMelody = \fixed c' {
  % Systems 4-5 (4 bars per line so 6 lyric rows only appear twice)
  \slurDotted
  a4^\markup { \bold "Couplets — Leader" } bes4 c'4 bes8( a8) |
  bes4 d'4 c'2 |
  a4 bes4 c'4 d'8( c'8) |
  bes4 a4 a4 g4 |

  a4 bes4 c'4 bes8( a8) |
  bes4 d'4 c'2 |
  a4 bes4 c'4 d'8( c'8) |
  bes4 a4 g2_\markup { \italic "D.C. au Refrain" } \bar "|."
}

refrainLyrics = \lyricmode {
  Il est né, le di -- vin En -- fant,
  Jou -- ez haut -- bois, ré -- son -- nez mu -- set -- tes!
  Il est né, le di -- vin En -- fant,
  Chan -- tons tous son a -- vè -- ne -- ment!
}

refrainLyricsEn = \lyricmode {
  He is born, the di -- vine Christ Child,
  Play the o -- boe and bag -- pipes mer -- ri -- ly!
  He is born, the di -- vine Christ Child,
  Sing we all of the Sav -- ior's birth!
}

verseOne = \lyricmode {
  De -- puis plus de qua -- tre mille ans
  Nous le pro -- met -- taient les pro -- phè -- tes,
  De -- puis plus de qua -- tre mille ans
  Nous at -- ten -- dions cet heu -- reux temps.
}

verseOneEn = \lyricmode {
  Through long a -- ges of the past,
  Pro -- phets have fore -- told His com -- ing;
  Through long a -- ges of the past,
  Now the time has come at last.
}

verseTwo = \lyricmode {
  Ah! Qu'il est beau, qu'il est char -- mant!
  Ah! Que ses grâ -- ces sont par -- fai -- tes!
  Ah! Qu'il est beau, qu'il est char -- mant!
  Qu'il est doux ce di -- vin en -- fant.
}

verseTwoEn = \lyricmode {
  Oh, how love -- ly, oh, how pure
  Is this per -- fect child of hea -- ven;
  Oh, how love -- ly, oh, how pure,
  Gra -- cious gift of God to man.
}

verseThree = \lyricmode {
  O Jé -- sus, ô Roi Tout -- Puis -- sant!
  Tout pe -- tit en -- fant que vous ê -- tes,
  O Jé -- sus, ô Roi Tout -- Puis -- sant!
  Ré -- gnez sur nous en -- tiè -- re -- ment.
}

verseThreeEn = \lyricmode {
  Je -- sus, Lord of all the world,
  Com -- ing as a child a -- mong us,
  Je -- sus, Lord of all the world,
  Grant to us Thy heav'n -- ly peace.
}

% Zouk percussion shown on System 1 (Bars 1-2) only; continues simile throughout
shakerZouk = {
  \global
  \override NoteHead.style = #'cross
  c8 c8-> c8 c8-> c8 c8-> c8 c8-> |
  c8 c8-> c8 c8-> c8 c8-> c8 c8->_\markup { \italic "sim." } |
}

clapZouk = {
  \global
  % Half-speed 3-3-2 across 4/4: Beat 1, &-of-2, Beat 4
  c4.-> c4.-> c4-> |
  c4.-> c4.-> c4->_\markup { \italic "sim." } |
}

stompZouk = {
  \global
  % Kick on 1 & 3 + lighter &-of-4 pickup into Beat 1
  c2-> c4-> r8 c8 |
  c2-> c4-> r8 c8_\markup { \italic "perc. simile" } |
}

\score {
  <<
    \new Staff = "voix" \with {
      instrumentName = "Voix"
    } <<
      \global
      \key f \major
      \new Voice = "refrain" { \refrainMelody }
      \new Voice = "verse" { s1*8 \verseMelody }
    >>
    \new Lyrics \lyricsto "refrain" { \refrainLyrics }
    \new Lyrics \with {
      \override LyricText.font-shape = #'italic
    } \lyricsto "refrain" { \refrainLyricsEn }

    \new Lyrics \with { ignoreMelismata = ##t } \lyricsto "verse" { \set stanza = "1." \verseOne }
    \new Lyrics \with {
      \override LyricText.font-shape = #'italic
    } \lyricsto "verse" { \set stanza = "1." \verseOneEn }

    \new Lyrics \with { ignoreMelismata = ##t } \lyricsto "verse" { \set stanza = "2." \verseTwo }
    \new Lyrics \with {
      \override LyricText.font-shape = #'italic
    } \lyricsto "verse" { \set stanza = "2." \verseTwoEn }

    \new Lyrics \with { ignoreMelismata = ##t } \lyricsto "verse" { \set stanza = "3." \verseThree }
    \new Lyrics \with {
      \override LyricText.font-shape = #'italic
    } \lyricsto "verse" { \set stanza = "3." \verseThreeEn }

    \new StaffGroup <<
      \new RhythmicStaff \with {
        instrumentName = "Shaker"
      } {
        \shakerZouk
      }

      \new RhythmicStaff \with {
        instrumentName = "Clap (3-3-2)"
      } {
        \clapZouk
      }

      \new RhythmicStaff \with {
        instrumentName = "Stomp"
      } {
        \stompZouk
      }
    >>
  >>

  \layout {
    indent = 2.2\cm
    short-indent = 0\cm
    \context {
      \Lyrics
      \override VerticalAxisGroup.nonstaff-nonstaff-spacing.padding = 0.4
      \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = 0.6
    }
    \context {
      \RhythmicStaff
      \RemoveEmptyStaves
      \override VerticalAxisGroup.staff-staff-spacing.basic-distance = 5
      \override VerticalAxisGroup.staff-staff-spacing.minimum-distance = 4
    }
  }

  \midi { }
}