import '../models/knowledge.dart';

/// 扩展知识库：每个领域再补一篇长文（3–4 节），
/// 让 Discover 信息流有足够内容做到「本次会话不重复」。
const List<Knowledge> extraKnowledge = [
  // ── SPACE ──────────────────────────────────────────────────────────────
  Knowledge(
    id: 'space-europa-ocean',
    title: 'The Ocean Under the Ice',
    subtitle:
        'Europa may hold more liquid water than all of Earth\'s oceans — sealed beneath a frozen shell.',
    domain: KnowledgeDomain.space,
    coverImageUrl:
        'https://images.unsplash.com/photo-1419242902214-272b3f66ee7a?auto=format&fit=crop&w=800&q=80',
    heroImageUrl:
        'https://images.unsplash.com/photo-1446776811953-b23d57bd21aa?auto=format&fit=crop&w=1200&q=80',
    didYouKnow:
        'Europa\'s ice shell may be only 15–25 kilometres thick, and its hidden ocean could be 60–150 kilometres deep — roughly twice the water in Earth\'s oceans.',
    body: [
      ArticleSection(
        heading: 'A moon that should be dead',
        paragraphs: [
          'When Galileo turned his telescope toward Jupiter in 1610, he found four small lights moving around it. The smallest of them, Europa, is about the size of our Moon. At Jupiter\'s distance the Sun is twenty-five times weaker than at Earth, so a world that size ought to be a frozen, cratered rock.',
          'In 1979 the Voyager probes sent back images that did not fit that expectation. Europa\'s surface has almost no craters. Instead it is crossed by long, curved cracks and broken slabs that look like sea ice seen from above. A surface without craters is a young surface: something is constantly resurfacing it.',
          'In the 1990s the Galileo orbiter measured how Jupiter\'s magnetic field bends around the moon. The distortion could only be produced by a large body of electrically conductive fluid — in other words, salt water. The ice was a lid, not the whole story.',
        ],
      ),
      ArticleSection(
        heading: 'More water than Earth',
        paragraphs: [
          'The heat does not come from the Sun. Europa travels around Jupiter on a slightly elliptical path, so the giant planet\'s gravity squeezes and releases it on every orbit. That flexing, called tidal heating, warms the interior the way a bent paperclip warms at the bend.',
          'The result is thought to be a global ocean beneath 15 to 25 kilometres of ice, perhaps 60 to 150 kilometres deep. Because Europa is small, that ocean could contain two to three times the volume of all Earth\'s oceans combined.',
          'At the bottom of that sea, water may meet hot rock. On Earth, hydrothermal vents support entire ecosystems without sunlight, using chemical energy instead. If Europa has similar vents, it has a plausible source of energy for life.',
        ],
      ),
      ArticleSection(
        heading: 'How we would look for life',
        paragraphs: [
          'Landing is brutally hard: the shell is kilometres thick and the surface is bathed in radiation. The current plan is to fly past. NASA\'s Europa Clipper, launched in 2024, will orbit Jupiter and make dozens of close passes, measuring the ice, the ocean, and the chemistry.',
          'Water vapour has been detected above the south pole, possibly erupting from the ocean through cracks. If those plumes are real and connected to the sea, a spacecraft could sample ocean water without ever drilling.',
          'The hardest problem may be cleanliness. We do not want to carry Earth microbes into a place we are trying to study, and we do not want to mistake our own contamination for a discovery. Every mission is designed to fail safely.',
        ],
      ),
      ArticleSection(
        heading: 'What finding life would mean',
        paragraphs: [
          'Even a single microbe would be enormous. It would suggest that life begins wherever liquid water, energy, and time are present — that it is a common consequence of chemistry rather than a singular accident.',
          'And it would change the question we ask about ourselves. We would no longer be alone in the solar system; we would simply be the only ones able to write about it.',
        ],
      ),
    ],
    challenges: [
      ChallengeQuestion(
        question: 'What heats Europa\'s interior?',
        options: [
          'The Sun',
          'Tidal forces from Jupiter',
          'Radioactive decay alone',
          'Volcanic eruptions on the surface',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'How did scientists infer a subsurface ocean?',
        options: [
          'They drilled into the ice',
          'Jupiter\'s magnetic field was distorted by a conductor',
          'They photographed fish',
          'The moon reflected blue light',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'Which mission is designed to study Europa closely?',
        options: ['Voyager 1', 'Galileo', 'Europa Clipper', 'Cassini'],
        correctIndex: 2,
      ),
    ],
  ),

  // ── HISTORY ────────────────────────────────────────────────────────────
  Knowledge(
    id: 'history-silk-road',
    title: 'The Road That Was Never a Road',
    subtitle:
        'For two thousand years, goods and ideas crossed Asia without a single highway.',
    domain: KnowledgeDomain.history,
    coverImageUrl:
        'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=800&q=80',
    heroImageUrl:
        'https://images.unsplash.com/photo-1470071459604-3b5ec3a7fe05?auto=format&fit=crop&w=1200&q=80',
    didYouKnow:
        'The name "Silk Road" was coined in 1877 by the German geographer Ferdinand von Richthofen — more than a thousand years after the routes it describes had faded.',
    body: [
      ArticleSection(
        heading: 'A network, not a line',
        paragraphs: [
          'Caravans rarely travelled the whole distance from China to the Mediterranean. Goods moved in stages, passed from merchant to merchant, city to city. Silk that reached Rome had probably changed hands a dozen times, and no one along the way had seen the whole route.',
          'The paths shifted with politics, water, and war. When one mountain pass closed, traffic moved to another. There was no timetable, no central authority, and no single road on any map.',
          'What held the system together was a chain of oasis cities — Kashgar, Samarkand, Dunhuang, Palmyra — each a market, a warehouse, a repair yard, and an office of translators. These cities did not produce much themselves. They produced connection.',
        ],
      ),
      ArticleSection(
        heading: 'What actually moved',
        paragraphs: [
          'Silk travelled west, but so did paper, porcelain, glass, horses, spices, metalwork, and coins. Ideas moved more easily than goods. Buddhism went from India to China along these routes; Islam spread along them too; papermaking moved west after Chinese craftsmen were taken captive at the Battle of Talas in 751.',
          'Technologies moved with the caravans: gunpowder, the magnetic compass, printing. So did diseases. The plague that reached Europe in the 1340s travelled the same corridors as trade.',
          'The most valuable cargo was often not an object but knowledge of how to make one. A technique could be copied infinitely; a bolt of silk could be sold once.',
        ],
      ),
      ArticleSection(
        heading: 'Cities at the crossings',
        paragraphs: [
          'Samarkand grew rich on position rather than resources. In the fifteenth century its observatory, built by the astronomer-king Ulugh Beg, catalogued hundreds of stars with a precision Europe would not match for two centuries.',
          'Dunhuang, at the edge of the Gobi Desert, held the Mogao caves: a library of manuscripts walled up for a thousand years and rediscovered in 1900. The texts were written in a dozen languages, a record of a place where traders, monks, and officials met.',
          'These cities were multilingual by necessity. Long-distance trade runs on trust, and trust runs on translation, contracts, and shared rules. The infrastructure was social before it was physical.',
        ],
      ),
      ArticleSection(
        heading: 'Why the idea survives',
        paragraphs: [
          'The phrase is now used for a Chinese infrastructure initiative, but the historical road was never one project or one power. It was a pattern: connection creates value, and value attracts more connection.',
          'Today\'s supply chains repeat the pattern at greater speed. A phone assembled in one country contains components from a dozen, designed by teams on three continents. The road is gone; the logic is not.',
        ],
      ),
    ],
    challenges: [
      ChallengeQuestion(
        question: 'Who coined the term "Silk Road"?',
        options: [
          'Marco Polo',
          'A German geographer in 1877',
          'Chinese merchants',
          'Roman historians',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'What moved along the routes besides goods?',
        options: [
          'Only silk',
          'Religions, technologies, and diseases',
          'Only soldiers',
          'Nothing else',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'Why did oasis cities like Samarkand prosper?',
        options: [
          'They had gold mines',
          'Their position at crossing points',
          'They were capitals of empires',
          'They had large armies',
        ],
        correctIndex: 1,
      ),
    ],
  ),

  // ── ART ────────────────────────────────────────────────────────────────
  Knowledge(
    id: 'art-ultramarine',
    title: 'The Colour More Precious Than Gold',
    subtitle: 'Ultramarine, the Afghan stone behind Europe\'s holiest blue.',
    domain: KnowledgeDomain.art,
    coverImageUrl:
        'https://images.unsplash.com/photo-1541961017774-22349e4a1262?auto=format&fit=crop&w=800&q=80',
    heroImageUrl:
        'https://images.unsplash.com/photo-1578321272176-b7bbc0679853?auto=format&fit=crop&w=1200&q=80',
    didYouKnow:
        'Lapis lazuli came from the Sar-e-Sang mines in Afghanistan. In some Renaissance contracts, ultramarine was priced higher than gold leaf.',
    body: [
      ArticleSection(
        heading: 'Blue was late',
        paragraphs: [
          'Many ancient languages had no separate word for blue. Homer describes the sea as "wine-dark." Blue pigments were rare and unstable: azurite faded, indigo was dull, and Egyptian blue was a complicated chemical recipe that was eventually lost.',
          'In medieval Europe, blue was therefore optional in art — until theology gave it a job. The Virgin\'s robe became blue, and blue became expensive, and expense became meaning.',
        ],
      ),
      ArticleSection(
        heading: 'A stone from one mountain',
        paragraphs: [
          'Lapis lazuli is a rock, not a single mineral. To make pigment, it was ground, mixed with wax and oil, kneaded in lye for days, and dried. The finest particles floated out as ultramarine; the duller grey-blue sank and was used for cheaper work.',
          'For centuries the main source was a cluster of mines in Badakhshan, in what is now Afghanistan. The stone crossed the Silk Road, then the Mediterranean, and arrived in Venice — the pigment capital of Europe.',
          'The journey was long, the yield was low, and the best blue could cost more than the gold used to decorate the same panel. Colour was an import before it was an aesthetic choice.',
        ],
      ),
      ArticleSection(
        heading: 'Who was allowed to use it',
        paragraphs: [
          'Patrons wrote ultramarine into contracts and auditors checked the accounts. Some painters used cheap azurite underneath and ultramarine only on the visible surface, to save money without losing the effect.',
          'Michelangelo reportedly left a painting unfinished because the payment for ultramarine never arrived. The pigment was not just a material; it was a negotiating position.',
        ],
      ),
      ArticleSection(
        heading: 'Blue after chemistry',
        paragraphs: [
          'In 1706 a Berlin chemist produced Prussian blue, the first modern synthetic pigment. In 1826, synthetic ultramarine was made by heating kaolin, sulfur, and soda. The most precious colour in Europe became a factory product.',
          'The result was democratic. Blue left the church and entered clothing, advertising, and the sky of every screen. A colour that once signalled wealth now signals almost nothing at all — which may be the most radical change in its long history.',
        ],
      ),
    ],
    challenges: [
      ChallengeQuestion(
        question: 'Where did lapis lazuli mainly come from?',
        options: ['Italy', 'Afghanistan', 'Egypt', 'China'],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'Why was ultramarine so expensive?',
        options: [
          'It was made from gold',
          'It came from one distant source and had a low yield',
          'It was illegal to use',
          'It required electricity',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'What did synthetic ultramarine change?',
        options: [
          'It made blue cheap and common',
          'It made blue illegal',
          'It replaced all other colours',
          'It ended painting',
        ],
        correctIndex: 0,
      ),
    ],
  ),

  // ── SCIENCE ────────────────────────────────────────────────────────────
  Knowledge(
    id: 'science-periodic-table',
    title: 'The Table That Predicted What Didn\'t Exist',
    subtitle: 'Mendeleev\'s grid, the empty boxes, and the gamble that worked.',
    domain: KnowledgeDomain.science,
    coverImageUrl:
        'https://images.unsplash.com/photo-1532187863486-abf9dbad1b69?auto=format&fit=crop&w=800&q=80',
    heroImageUrl:
        'https://images.unsplash.com/photo-1576086213369-97a306d36557?auto=format&fit=crop&w=1200&q=80',
    didYouKnow:
        'Mendeleev arranged his 1869 table by atomic weight and deliberately left gaps for elements he believed existed but nobody had isolated.',
    body: [
      ArticleSection(
        heading: 'A card game with elements',
        paragraphs: [
          'By the 1860s, chemists knew of about sixty elements but had no system for them. Dmitri Mendeleev wrote each element on a card with its weight and properties, then laid the cards out like a solitaire puzzle, looking for a pattern.',
          'When the pattern broke, he trusted the pattern over the data. If an element landed in the wrong place, he assumed its measured weight was wrong. Several published weights were corrected this way.',
        ],
      ),
      ArticleSection(
        heading: 'The gaps were the point',
        paragraphs: [
          'He left blank spaces and predicted the properties of the missing elements: a light metal he called eka-aluminium, a dark solid he called eka-silicon. He described their densities, melting points, and how they would react.',
          'Within fifteen years, gallium and germanium were discovered, with properties close to his predictions. This was the moment the table stopped being a filing system and became a theory — a model that could be proven wrong.',
        ],
      ),
      ArticleSection(
        heading: 'A map, not a list',
        paragraphs: [
          'The modern table is ordered by atomic number rather than atomic weight, and its rows and columns correspond to the arrangement of electrons. The shape of the table is the shape of quantum mechanics.',
          'Elements in a column behave similarly because they have the same number of outer electrons. That is why sodium and potassium both react violently with water, and why the noble gases on the far right are so reluctant to react at all.',
        ],
      ),
      ArticleSection(
        heading: 'What it still cannot explain',
        paragraphs: [
          'The table predicts chemistry, not origin. It does not explain why some elements are abundant and others are vanishingly rare — that story is told by astrophysics, by the deaths of stars.',
          'And it ends where unstable elements begin. New elements are made a few atoms at a time in accelerators, and the table keeps growing at the bottom, one row at a time.',
        ],
      ),
    ],
    challenges: [
      ChallengeQuestion(
        question: 'How did Mendeleev organise his table?',
        options: [
          'By colour',
          'By atomic weight in a grid',
          'By discovery date',
          'Alphabetically',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'What did he do with the gaps?',
        options: [
          'He ignored them',
          'He predicted undiscovered elements',
          'He filled them with air',
          'He removed the rows',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'The modern table is ordered by what?',
        options: ['Atomic weight', 'Atomic number', 'Density', 'Melting point'],
        correctIndex: 1,
      ),
    ],
  ),

  // ── NATURE ─────────────────────────────────────────────────────────────
  Knowledge(
    id: 'nature-bird-navigation',
    title: 'How a Bird Finds a Place It Has Never Seen',
    subtitle: 'Magnetic fields, stars, and a map written in the brain.',
    domain: KnowledgeDomain.nature,
    coverImageUrl:
        'https://images.unsplash.com/photo-1470071459604-3b5ec3a7fe05?auto=format&fit=crop&w=800&q=80',
    heroImageUrl:
        'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?auto=format&fit=crop&w=1200&q=80',
    didYouKnow:
        'A bar-tailed godwit has been tracked flying roughly 12,000 kilometres non-stop from Alaska to New Zealand — without a map, a rest, or a guide.',
    body: [
      ArticleSection(
        heading: 'The problem of the first journey',
        paragraphs: [
          'Many birds migrate alone, at night, over open ocean, to a destination they have never visited. No one shows them the route. Some are able to do it on their first attempt.',
          'The first journey is the hardest case for learning. Either the information is inherited, or it is read from the environment in real time. Most evidence points to a mixture of both.',
        ],
      ),
      ArticleSection(
        heading: 'Three compasses',
        paragraphs: [
          'Birds appear to use at least three compasses: the Sun, the stars, and Earth\'s magnetic field. Young birds learn the rotation of the night sky around the pole star. If the sky is covered during a critical period, their star compass can be misaligned for life.',
          'The magnetic sense is the most mysterious. Some evidence points to light-sensitive proteins in the eye that could, in principle, detect magnetic fields through quantum effects — a chemical compass.',
        ],
      ),
      ArticleSection(
        heading: 'A map, not just a compass',
        paragraphs: [
          'A compass tells you which way north is. It does not tell you where you are. To reach a specific place, a bird also needs a map.',
          'Odours carried by prevailing winds may provide one. Experiments with seabirds suggest they can learn the smell of home and use it to correct their position when displaced.',
          'Some species may also use landmarks, coastlines, and the position of the Sun to refine the map as they travel.',
        ],
      ),
      ArticleSection(
        heading: 'What we still cannot explain',
        paragraphs: [
          'No single mechanism accounts for all the evidence. The leading view is a set of overlapping systems, with different species relying on different cues and switching when one is unavailable.',
          'Migration is also changing. Artificial light disorients night flyers, and shifting seasons are pulling routes out of sync with the insects and flowers birds depend on. A navigation system perfected over millions of years is being tested by a few decades of ours.',
        ],
      ),
    ],
    challenges: [
      ChallengeQuestion(
        question: 'Which cues help birds navigate?',
        options: [
          'Only sight',
          'The Sun, stars, and magnetic field',
          'Only smell',
          'Only sound',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'What does a compass alone fail to provide?',
        options: [
          'Direction',
          'Knowledge of position (a map)',
          'Altitude',
          'Speed',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'What may provide birds with a map?',
        options: [
          'Odours carried by wind',
          'Moonlight',
          'Ocean currents',
          'Gravity',
        ],
        correctIndex: 0,
      ),
    ],
  ),

  // ── LITERATURE ─────────────────────────────────────────────────────────
  Knowledge(
    id: 'literature-thousand-nights',
    title: 'The Book That Refused to End',
    subtitle: 'Scheherazade, cliffhangers, and the invention of the sequel.',
    domain: KnowledgeDomain.literature,
    coverImageUrl:
        'https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?auto=format&fit=crop&w=800&q=80',
    heroImageUrl:
        'https://images.unsplash.com/photo-1507842217343-583bb7270b66?auto=format&fit=crop&w=1200&q=80',
    didYouKnow:
        'One Thousand and One Nights has no single author. Its stories were collected across India, Persia, and the Arab world over many centuries.',
    body: [
      ArticleSection(
        heading: 'A story told to survive',
        paragraphs: [
          'The frame is simple. A king, betrayed by his wife, vows to marry a new woman each night and kill her in the morning. Scheherazade volunteers, and each night she begins a story she does not finish.',
          'The unfinished story is a survival mechanism. The king postpones the execution to hear the ending. She buys time with narrative, night after night, for a thousand and one nights.',
        ],
      ),
      ArticleSection(
        heading: 'The frame that holds everything',
        paragraphs: [
          'Inside the frame are other frames: stories inside stories, narrators who interrupt and are interrupted, characters who tell tales to save their own lives. The structure is not decoration; it is the theme.',
          'The collection absorbed whatever travelled well — Indian animal fables, Persian romances, Egyptian jokes, Baghdad court tales. New stories were added wherever the book went, and old ones were rewritten to fit new audiences.',
        ],
      ),
      ArticleSection(
        heading: 'How it reached Europe',
        paragraphs: [
          'Antoine Galland translated a manuscript into French in 1704 and added stories he heard from a Syrian storyteller, including Aladdin and Ali Baba, which have no early Arabic source.',
          'European readers treated it as a window into the East. Writers treated it as a toolbox. Poe, Dickens, Borges, and Proust all borrowed its devices: the nested story, the interrupted ending, the tale that comments on itself.',
        ],
      ),
      ArticleSection(
        heading: 'Why the unfixed text matters',
        paragraphs: [
          'Modern editions disagree about what the book even contains. There is no authoritative version, and that is not a defect; it is a record of how stories live — copied, edited, expanded, and retold.',
          'The cliffhanger, the sequel, the shared universe: all of it is in this book that was never finished.',
        ],
      ),
    ],
    challenges: [
      ChallengeQuestion(
        question: 'Who tells the stories in the frame?',
        options: ['The king', 'Scheherazade', 'Aladdin', 'Galland'],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'Why does she leave stories unfinished?',
        options: [
          'She forgets the endings',
          'To delay her execution',
          'To entertain the guards',
          'To sell more books',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'Which tales were likely added later in Europe?',
        options: [
          'Aladdin and Ali Baba',
          'The frame story',
          'Indian fables',
          'Persian romances',
        ],
        correctIndex: 0,
      ),
    ],
  ),

  // ── PHILOSOPHY ─────────────────────────────────────────────────────────
  Knowledge(
    id: 'philosophy-heap-paradox',
    title: 'When Does a Heap Stop Being a Heap?',
    subtitle: 'The sorites paradox, vague words, and the limits of logic.',
    domain: KnowledgeDomain.philosophy,
    coverImageUrl:
        'https://images.unsplash.com/photo-1499209974431-9dddcece7f88?auto=format&fit=crop&w=800&q=80',
    heroImageUrl:
        'https://images.unsplash.com/photo-1474418397713-7ede21d49118?auto=format&fit=crop&w=1200&q=80',
    didYouKnow:
        'The sorites paradox takes its name from the Greek word for heap. Its structure appears in debates about baldness, poverty lines, and when a colour becomes red.',
    body: [
      ArticleSection(
        heading: 'One grain at a time',
        paragraphs: [
          'A heap of sand is a heap. Remove one grain; it is still a heap. Repeat. Eventually you hold a single grain, which is not a heap. Where did the heap go?',
          'Each step is obviously safe, yet the sequence ends in an obvious contradiction. Logic says one of our premises must be false. Intuition says none of them is.',
        ],
      ),
      ArticleSection(
        heading: 'Why it is hard',
        paragraphs: [
          'The paradox is not really about sand. It is about vagueness: words like heap, bald, rich, and child have no sharp boundary.',
          'One response is to deny that vague words can be made precise. Another is to say there is a hidden threshold we simply cannot locate. A third says truth comes in degrees, so "is a heap" can be more or less true.',
          'Each response solves something and breaks something else. That is the mark of a real philosophical problem.',
        ],
      ),
      ArticleSection(
        heading: 'Vagueness in law and medicine',
        paragraphs: [
          'The same structure appears in real decisions. When does a person become an adult? When does a tumour become cancer? When is a company too big to fail?',
          'Setting a threshold is a practical act, not a discovery. The number is a convention that has to be defended, not read off nature. This is why legal and medical boundaries are argued over year after year.',
        ],
      ),
      ArticleSection(
        heading: 'Living with fuzzy edges',
        paragraphs: [
          'The useful lesson is humility about definitions. Precision is a tool, not a description of the world.',
          'Where precision matters — contracts, dosages, code — we build in margins, because the edges will always be contested. The paradox does not need to be solved to be useful; it needs to be remembered.',
        ],
      ),
    ],
    challenges: [
      ChallengeQuestion(
        question: 'What is the sorites paradox about?',
        options: [
          'Counting grains',
          'Vagueness and borderline cases',
          'The origin of sand',
          'Ancient Greek farming',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'What does removing one grain show?',
        options: [
          'No single step changes the category',
          'Heaps are always the same',
          'Sand is infinite',
          'Numbers cannot be counted',
        ],
        correctIndex: 0,
      ),
      ChallengeQuestion(
        question: 'What kind of act is setting a threshold?',
        options: [
          'A natural discovery',
          'A practical convention',
          'A mathematical proof',
          'An accident',
        ],
        correctIndex: 1,
      ),
    ],
  ),

  // ── PSYCHOLOGY ─────────────────────────────────────────────────────────
  Knowledge(
    id: 'psychology-time-speeds-up',
    title: 'Why Time Speeds Up as You Get Older',
    subtitle: 'Memory, novelty, and the strange elasticity of a year.',
    domain: KnowledgeDomain.psychology,
    coverImageUrl:
        'https://images.unsplash.com/photo-1507413245164-6160d8298b31?auto=format&fit=crop&w=800&q=80',
    heroImageUrl:
        'https://images.unsplash.com/photo-1493836512294-502baa1986e2?auto=format&fit=crop&w=1200&q=80',
    didYouKnow:
        'Psychologists have found that time feels faster for routine weeks than for novel ones — even within the same month.',
    body: [
      ArticleSection(
        heading: 'The proportion theory',
        paragraphs: [
          'One explanation is arithmetic. A year is one-eighth of an eight-year-old\'s life but one-fortieth of a forty-year-old\'s. The same duration is a smaller share of everything you remember.',
          'The theory is intuitive but incomplete. It predicts a smooth slowdown; what people report is more like a cliff in midlife, when routine settles in.',
        ],
      ),
      ArticleSection(
        heading: 'Memory makes time',
        paragraphs: [
          'Another explanation is memory density. A novel month leaves many distinct memories; a routine month compresses into a single blur. When you look back, time seems to have passed quickly because little was stored.',
          'This is why childhood feels long: almost everything is new. It is also why a holiday can feel slow while it happens and fast in retrospect — the interesting parts are front-loaded into memory.',
        ],
      ),
      ArticleSection(
        heading: 'The novelty diet',
        paragraphs: [
          'The practical implication is that attention and novelty stretch time. New routes, new skills, and new people create more retrieval cues, and more cues make a period easier to recall in detail.',
          'Even small changes — taking a different street, cooking something unfamiliar, reading across domains — add texture to a week that would otherwise blur.',
        ],
      ),
      ArticleSection(
        heading: 'How to slow it down',
        paragraphs: [
          'You cannot slow the clock. You can change how much of it is recorded.',
          'The paradox is that paying attention to the present often makes time feel fuller while it is happening, even if it feels faster in memory. Both experiences are real, and they answer different questions.',
        ],
      ),
    ],
    challenges: [
      ChallengeQuestion(
        question: 'What does the proportion theory claim?',
        options: [
          'Time literally speeds up',
          'Each year is a smaller fraction of your life',
          'Memory never changes',
          'Clocks run faster with age',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'What makes memories dense?',
        options: [
          'Routine',
          'Novelty and attention',
          'Sleeping more',
          'Watching television',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'Why does a routine month feel short in retrospect?',
        options: [
          'Few distinct memories were stored',
          'It had more days',
          'The clock was wrong',
          'Nothing happened at all',
        ],
        correctIndex: 0,
      ),
    ],
  ),

  // ── TECHNOLOGY ─────────────────────────────────────────────────────────
  Knowledge(
    id: 'technology-lithium-battery',
    title: 'The Battery That Made the Portable World',
    subtitle:
        'Lithium-ion, the chemistry in your pocket, and the compromises inside it.',
    domain: KnowledgeDomain.technology,
    coverImageUrl:
        'https://images.unsplash.com/photo-1518770660439-4636190af475?auto=format&fit=crop&w=800&q=80',
    heroImageUrl:
        'https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&w=1200&q=80',
    didYouKnow:
        'Lithium is the third-lightest element, and a lithium-ion cell stores roughly twice the energy per kilogram of the nickel-cadmium cells it replaced.',
    body: [
      ArticleSection(
        heading: 'Why lithium',
        paragraphs: [
          'A battery stores energy by moving ions between two electrodes. The lighter the ion and the higher the voltage it can produce, the more energy you get per kilogram.',
          'Lithium is the lightest metal and produces a high voltage. The problem was that it is also violently reactive. Early designs caught fire, and engineers spent decades learning to control it.',
        ],
      ),
      ArticleSection(
        heading: 'The shuttle problem',
        paragraphs: [
          'In the 1970s, Stanley Whittingham built a working lithium battery at Exxon, but lithium metal electrodes grew tiny filaments called dendrites that could short the cell.',
          'In 1980, John Goodenough used lithium cobalt oxide for the positive electrode, doubling the voltage. In 1985, Akira Yoshino replaced the reactive lithium metal with a safer carbon host, and the modern cell was born.',
          'The Nobel Prize in Chemistry came in 2019, four decades later. The delay is a reminder that a chemistry can work in a lab long before it becomes safe enough to carry.',
        ],
      ),
      ArticleSection(
        heading: 'What it enabled',
        paragraphs: [
          'Lithium-ion made phones, laptops, drones, and electric cars practical. It also made them possible at a size and weight people would actually carry.',
          'Energy density is the hidden constraint behind most portable technology. Every gram saved in the battery is a gram available for the screen, the camera, or the frame.',
        ],
      ),
      ArticleSection(
        heading: 'The cost we haven\'t paid yet',
        paragraphs: [
          'Lithium, cobalt, nickel, and graphite are mined, and mining has social and environmental costs. Cobalt in particular is concentrated in a few countries and has been linked to unsafe labour.',
          'Recycling is still inefficient: most cells are not recovered. The next generation of batteries — sodium-ion, solid-state — is partly an attempt to escape these constraints, and partly an attempt to store more energy in the same weight.',
        ],
      ),
    ],
    challenges: [
      ChallengeQuestion(
        question: 'Why is lithium used in batteries?',
        options: [
          'It is heavy and stable',
          'It is light and gives high voltage',
          'It is cheap and common',
          'It never reacts',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'What problem did lithium metal electrodes cause?',
        options: [
          'They froze',
          'Dendrites could short the cell',
          'They lost all charge',
          'They were too heavy',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'Who doubled the voltage using cobalt oxide?',
        options: [
          'Stanley Whittingham',
          'John Goodenough',
          'Akira Yoshino',
          'Thomas Edison',
        ],
        correctIndex: 1,
      ),
    ],
  ),

  // ── MUSIC ──────────────────────────────────────────────────────────────
  Knowledge(
    id: 'music-maqam',
    title: 'The Music That Has No Home Key',
    subtitle: 'Maqam, raga, and the scales a piano cannot play.',
    domain: KnowledgeDomain.music,
    coverImageUrl:
        'https://images.unsplash.com/photo-1465847899084-d164df4dedc6?auto=format&fit=crop&w=800&q=80',
    heroImageUrl:
        'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?auto=format&fit=crop&w=1200&q=80',
    didYouKnow:
        'Arabic maqam and Indian raga use intervals smaller than a semitone — microtones that a standard piano is built to avoid.',
    body: [
      ArticleSection(
        heading: 'Twelve notes are a choice',
        paragraphs: [
          'A piano divides the octave into twelve equal steps. That is a convention, not a law of nature. Other traditions divide it differently, and some use intervals of three-quarters of a tone.',
          'The result sounds unfamiliar to ears trained on equal temperament — not out of tune, but tuned to something else. The piano is not a neutral window onto music; it is one particular solution.',
        ],
      ),
      ArticleSection(
        heading: 'Maqam as a path',
        paragraphs: [
          'A maqam is more than a scale. It is a set of melodic habits: where phrases start, which notes are emphasized, how a piece moves and where it rests. Think of it as a route through a landscape rather than a list of notes.',
          'There are dozens of maqamat, each with a mood and a name. A performance may stay in one maqam for an hour or modulate between them, and the listener can hear the journey even without knowing the theory.',
        ],
      ),
      ArticleSection(
        heading: 'Raga as a time of day',
        paragraphs: [
          'In Hindustani and Carnatic music, a raga is similarly a melodic framework with rules, and many are associated with particular hours or seasons. A morning raga is not simply a set of notes; it is a way of hearing the morning.',
          'A raga is not a fixed song. It is a space for improvisation, bounded by character. Two performances of the same raga can last twenty minutes or two hours and share almost no material.',
        ],
      ),
      ArticleSection(
        heading: 'What the piano lost',
        paragraphs: [
          'The piano gained the ability to play in every key equally. It lost the ability to play intervals that do not exist on its keyboard.',
          'Instruments and traditions are not better or worse; they are built for different musical questions. Hearing maqam or raga is a reminder that the twelve-note grid we take for granted is one answer among many.',
        ],
      ),
    ],
    challenges: [
      ChallengeQuestion(
        question: 'What is equal temperament?',
        options: [
          'Twelve equal steps in an octave',
          'A pure 3:2 fifth',
          'A five-note scale',
          'A tuning without octaves',
        ],
        correctIndex: 0,
      ),
      ChallengeQuestion(
        question: 'What is a maqam?',
        options: [
          'A type of drum',
          'A melodic framework with rules and character',
          'A fixed song',
          'A concert hall',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'What does a piano sacrifice?',
        options: [
          'The octave',
          'Microtonal intervals',
          'All harmony',
          'Its volume',
        ],
        correctIndex: 1,
      ),
    ],
  ),

  // ── ARCHITECTURE ───────────────────────────────────────────────────────
  Knowledge(
    id: 'architecture-angkor',
    title: 'The City Built on Water',
    subtitle:
        'Angkor, hydraulic engineering, and a metropolis that vanished into forest.',
    domain: KnowledgeDomain.architecture,
    coverImageUrl:
        'https://images.unsplash.com/photo-1487958449943-2429e8be8625?auto=format&fit=crop&w=800&q=80',
    heroImageUrl:
        'https://images.unsplash.com/photo-1431576901776-e539bd916ba2?auto=format&fit=crop&w=1200&q=80',
    didYouKnow:
        'At its height in the twelfth century, Angkor may have been the largest pre-industrial city on Earth, covering roughly 1,000 square kilometres.',
    body: [
      ArticleSection(
        heading: 'A city you cannot see',
        paragraphs: [
          'Angkor is not a single temple. It is a sprawling landscape of temples, houses, roads, canals, and reservoirs. Most buildings were wood and have vanished; what remains is stone and earth.',
          'The famous towers of Angkor Wat are only the ceremonial centre. The city around them was vast and largely invisible from the ground, which is why early visitors mistook it for a temple complex in the jungle.',
        ],
      ),
      ArticleSection(
        heading: 'Water as infrastructure',
        paragraphs: [
          'The Khmer built barays — massive rectangular reservoirs — and a network of canals and moats. The system stored monsoon rain for the dry season and moved water across the plain, supporting rice agriculture and a large population.',
          'Water was also political. Reservoirs demonstrated control over the environment, and temple moats represented the cosmic ocean that surrounds the world in Hindu cosmology.',
        ],
      ),
      ArticleSection(
        heading: 'When the system failed',
        paragraphs: [
          'The water network depended on careful maintenance. Climate swings — severe droughts followed by intense monsoons — stressed canals, reservoirs, and the society that managed them.',
          'In the fifteenth century the capital shifted south. The causes are debated: war, changing trade routes, and environmental failure may all have contributed. A city built on water is only as durable as its water.',
        ],
      ),
      ArticleSection(
        heading: 'Rediscovered from above',
        paragraphs: [
          'In 2012, airborne laser scanning, or lidar, revealed a hidden grid of roads and canals beneath the forest. The jungle had erased the city from view but not from the ground.',
          'Angkor is a reminder that cities are systems, not monuments — and that infrastructure can outlive, or fail, the society that built it.',
        ],
      ),
    ],
    challenges: [
      ChallengeQuestion(
        question: 'What was central to Angkor\'s urban system?',
        options: [
          'Harbours and ships',
          'Reservoirs, canals, and moats',
          'Underground tunnels',
          'Stone highways',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'What were most Angkor buildings made of?',
        options: ['Stone', 'Wood', 'Brick', 'Glass'],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'What revealed the hidden city layout?',
        options: ['Satellites', 'Airborne lidar', 'Divers', 'Old maps'],
        correctIndex: 1,
      ),
    ],
  ),

  // ── MEDICINE ───────────────────────────────────────────────────────────
  Knowledge(
    id: 'medicine-malaria',
    title: 'The Mosquito That Shaped History',
    subtitle: 'Malaria, quinine, and the invisible war behind empires.',
    domain: KnowledgeDomain.medicine,
    coverImageUrl:
        'https://images.unsplash.com/photo-1559757148-5c350d0d3c56?auto=format&fit=crop&w=800&q=80',
    heroImageUrl:
        'https://images.unsplash.com/photo-1579684385127-1ef15d508118?auto=format&fit=crop&w=1200&q=80',
    didYouKnow:
        'Malaria has killed more people than all wars combined, and it still kills a child roughly every minute.',
    body: [
      ArticleSection(
        heading: 'The fever that stopped armies',
        paragraphs: [
          'For centuries, malaria decided campaigns. It protected parts of Africa and Asia from invasion and killed soldiers faster than combat did. The disease was so common in Rome that it was simply called Roman fever.',
          'In the nineteenth century, quinine made tropical expansion possible for European powers. The medicine did not make the climate safe; it made the climate survivable for those who could afford it.',
        ],
      ),
      ArticleSection(
        heading: 'The parasite and the vector',
        paragraphs: [
          'Malaria is caused by Plasmodium parasites, transmitted by female Anopheles mosquitoes. The parasite has a complex life cycle that moves between mosquito and human, which is why it is so hard to eliminate.',
          'In 1897, Ronald Ross showed that mosquitoes transmit the parasite. The discovery redirected public health from bad air — the word malaria means "bad air" — to vector control: draining water, screening windows, and killing insects.',
        ],
      ),
      ArticleSection(
        heading: 'Quinine and the paradox of empire',
        paragraphs: [
          'Quinine comes from the bark of the cinchona tree in the Andes. It was exported, planted in colonial plantations, and used to protect Europeans.',
          'The same medicine was rarely available to the people living in malarial regions. This pattern repeated with later drugs, and it is one reason malaria is often described as a disease of poverty as much as a disease of climate.',
        ],
      ),
      ArticleSection(
        heading: 'Eradication and its limits',
        paragraphs: [
          'In the 1950s, the World Health Organization attempted global eradication using DDT and chloroquine. It succeeded in some regions, failed in others, and resistance emerged in both mosquitoes and parasites.',
          'Today, bed nets, indoor spraying, and artemisinin-based therapy have reduced deaths sharply, but progress has stalled. Vaccines now exist and are being deployed, imperfectly. The mosquito is still shaping history.',
        ],
      ),
    ],
    challenges: [
      ChallengeQuestion(
        question: 'What transmits malaria?',
        options: [
          'Contaminated water',
          'Female Anopheles mosquitoes',
          'Airborne droplets',
          'Tick bites',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'What does the word "malaria" mean?',
        options: ['Bad air', 'Fever', 'Mosquito', 'Marsh'],
        correctIndex: 0,
      ),
      ChallengeQuestion(
        question: 'Where does quinine come from?',
        options: [
          'Cinchona bark in the Andes',
          'A fungus in Asia',
          'Synthetic chemistry only',
          'Mosquito saliva',
        ],
        correctIndex: 0,
      ),
    ],
  ),
];
