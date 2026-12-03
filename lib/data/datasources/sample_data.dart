import '../models/knowledge.dart';

/// 本地示例知识数据。
/// 图片使用 picsum.photos 的稳定 seed，保证每次构建都能拿到同一张图。
/// 所有图片服务均可追溯到公开服务方，首期由产品方确认使用合规。
const List<Knowledge> sampleKnowledge = [
  Knowledge(
    id: 'space-invisible-architecture',
    title: 'The Invisible Architecture of the Universe',
    subtitle: 'What dark matter really does — and why we still cannot see it.',
    domain: KnowledgeDomain.space,
    coverImageUrl:
        'https://picsum.photos/seed/elsewhere-space-1/800/1000',
    heroImageUrl:
        'https://picsum.photos/seed/elsewhere-space-hero/1200/700',
    didYouKnow:
        'About 85% of all matter in the universe is dark matter. It cannot be seen directly, but it warps the fabric of space around it — and we can measure that.',
    body: [
      'When astronomers first mapped the rotation of spiral galaxies, they noticed something strange. The stars near the edges were moving far too fast for the visible material inside the galaxy to hold them together. Something else had to be there — something heavy, invisible, and distributed like a halo.',
      'That something is dark matter. We now believe it makes up roughly 85% of all matter in the universe. It does not interact with light, which is why we cannot photograph it. But it does bend spacetime, and it tugs on the galaxies we can see.',
      'The leading hypothesis is that dark matter is made of an entirely new type of elementary particle, one that the Standard Model of physics does not yet describe. Experiments deep underground are waiting for those particles to drift through and — very occasionally — nudge an atom.',
      'If we are right, dark matter is the scaffolding on which every galaxy, every cluster of galaxies, and every long filament of the cosmic web was stitched together in the first billion years after the Big Bang.',
    ],
    challenges: [
      ChallengeQuestion(
        question: 'Roughly what percentage of the universe is dark matter?',
        options: ['5%', '27%', '85%', '95%'],
        correctIndex: 2,
      ),
      ChallengeQuestion(
        question: 'How do we detect dark matter if we cannot see it?',
        options: [
          'X-ray telescopes',
          'Gravitational bending of light',
          'Radio waves',
          'Neutrino beams',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question:
            'What best describes the leading candidate for dark matter particles?',
        options: [
          'A new particle outside the Standard Model',
          'A type of dark star',
          'Anti-matter',
          'Exotic black holes',
        ],
        correctIndex: 0,
      ),
    ],
  ),
  Knowledge(
    id: 'history-library-world',
    title: 'The Library That Tried to Hold the World',
    subtitle: 'A journey into the ancient Library of Alexandria and the idea of knowing everything.',
    domain: KnowledgeDomain.history,
    coverImageUrl:
        'https://picsum.photos/seed/elsewhere-history-1/800/1000',
    heroImageUrl:
        'https://picsum.photos/seed/elsewhere-history-hero/1200/700',
    didYouKnow:
        'To make sure no scroll left unseen, the Library borrowed every ship that landed in Alexandria, copied its scrolls, and kept the originals. The crew got the copies back.',
    body: [
      'In the third century BCE, the Ptolemaic rulers of Egypt founded a library so ambitious that it is still the measure of all libraries. Its goal was simple: to gather every scroll written in the known world.',
      'We call it the Library of Alexandria. But very little of the building remains. What we do know comes from the notes, epitaphs, and fragments of writers who used it — Callimachus, Eratosthenes, Theon, Hypatia. For three centuries it was the place where Greek, Egyptian, Persian, and Jewish thought rubbed against each other.',
      'The standard story says it burned down in a single dramatic fire. The truth is messier. Parts of it were destroyed in different wars, different centuries, for different reasons. But before the last scroll went up in smoke, Alexandrian scholars had already copied, commented on, and transmitted most of what we still read from antiquity.',
      'We still live inside their idea: that a single place could hold everything worth knowing.',
    ],
    challenges: [
      ChallengeQuestion(
        question: 'Who founded the Library of Alexandria?',
        options: [
          'Julius Caesar',
          'The Ptolemaic rulers of Egypt',
          'Alexander the Great',
          'The Roman Senate',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'What did the Library do with the scrolls that arrived on ships?',
        options: [
          'Burned them for warmth',
          'Copied them and kept the originals',
          'Returned them unread',
          'Sold them to Athens',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'What best describes how the Library was destroyed?',
        options: [
          'A single great fire',
          'Multiple partial destructions over centuries',
          'An earthquake',
          'A flood of the Nile',
        ],
        correctIndex: 1,
      ),
    ],
  ),
  Knowledge(
    id: 'art-impressionism-light',
    title: 'Painting Light Before the Camera',
    subtitle: 'Impressionism, and why the 1870s stopped looking like the 1780s.',
    domain: KnowledgeDomain.art,
    coverImageUrl: 'https://picsum.photos/seed/elsewhere-art-1/800/1000',
    heroImageUrl:
        'https://picsum.photos/seed/elsewhere-art-hero/1200/700',
    didYouKnow:
        'Critics first used the word "Impressionist" as a joke — from Monet\'s painting "Impression, Sunrise" — and the artists decided they liked it.',
    body: [
      'In 1874, a group of Parisian painters held an exhibition the official academy would not host. They called it an "exhibition of the Impressionists," and for a while that was an insult. Their pictures looked unfinished. Faces were blurred. Edges were lost in the glare of sunlight.',
      'What these painters were trying to do was radical: paint the world the way the eye actually sees it in motion, outdoors, at a specific hour of the day. Not the still, posed, indoor world of classical painting.',
      'Editors of the time wrote that Monet, Renoir, and Pissarro had forgotten how to draw. But within a generation, Impressionism had redefined what a painting could be — and by extension, what a camera would eventually be allowed to do.',
      'Every time you see a snapshot taken in afternoon light, you are looking through a frame the Impressionists built.',
    ],
    challenges: [
      ChallengeQuestion(
        question: 'How did critics first receive the word "Impressionist"?',
        options: ['As praise', 'As insult / joke', 'As neutral label', 'As legal term'],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question:
            'What was radical about how Impressionists painted compared to the Academy painters?',
        options: [
          'They painted larger canvases',
          'They painted outdoors, capturing a specific moment of light',
          'They used only black and white',
          'They painted historical battles',
        ],
        correctIndex: 1,
      ),
    ],
  ),
  Knowledge(
    id: 'science-smallpox-eradication',
    title: 'The Disease the World Erased',
    subtitle: 'Smallpox, Edward Jenner, and the longest battle medicine ever won.',
    domain: KnowledgeDomain.science,
    coverImageUrl:
        'https://picsum.photos/seed/elsewhere-science-1/800/1000',
    heroImageUrl:
        'https://picsum.photos/seed/elsewhere-science-hero/1200/700',
    didYouKnow:
        'The last known natural case of smallpox occurred in Somalia in 1977. In 1980, the WHO declared the disease eradicated — the only disease in human history to have been fully eliminated.',
    body: [
      'Smallpox killed an estimated 300 million people in the 20th century alone. For most of human history, there was nothing you could do about it except hope the fever broke.',
      'Then in 1796, Edward Jenner — a rural English doctor — noticed that milkmaids who caught a mild disease called cowpox never caught smallpox. He scraped pus from a cowpox blister and injected it into an eight-year-old boy. The boy got a fever, survived, and was later exposed to smallpox. He did not get sick.',
      'Jenner called this process vaccination, from the Latin word for cow. Over the next two centuries the technique improved. By the 1960s, the World Health Organization had launched the most ambitious public health campaign in history: ring vaccination, house-to-house, in every country that still had cases.',
      'In 1980, the world stopped worrying about smallpox.',
    ],
    challenges: [
      ChallengeQuestion(
        question: 'What animal did cowpox come from?',
        options: ['Horses', 'Cows', 'Sheep', 'Pigs'],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'When was smallpox declared eradicated?',
        options: ['1960', '1977', '1980', '1995'],
        correctIndex: 2,
      ),
      ChallengeQuestion(
        question: 'Who performed the first successful vaccination experiment?',
        options: ['Louis Pasteur', 'Edward Jenner', 'Alexander Fleming', 'Marie Curie'],
        correctIndex: 1,
      ),
    ],
  ),
  Knowledge(
    id: 'nature-fungus-forest',
    title: 'The Wood Wide Web',
    subtitle: 'How fungi turned every forest into a single conversation.',
    domain: KnowledgeDomain.nature,
    coverImageUrl:
        'https://picsum.photos/seed/elsewhere-nature-1/800/1000',
    heroImageUrl:
        'https://picsum.photos/seed/elsewhere-nature-hero/1200/700',
    didYouKnow:
        'Trees can send carbon, warning signals, and even small amounts of poison to other trees through mycelial networks — and the trees on the receiving end change their behavior.',
    body: [
      'Beneath almost every forest floor there is a network of fungal threads called mycelium. Together they form something like a web — thin, branching, and often bigger than the trees above them.',
      'For a long time we thought fungi were just decomposers, quietly turning dead matter into dirt. We now know they are also the internet of the forest. Trees connect to each other through fungal partnerships, sending sugar, warnings about insect attacks, and small chemical messages across distances that would otherwise isolate them.',
      'A dying tree can pump carbon into its neighbors before it falls. A young sapling growing under the shade of a mature tree can receive sugar through the fungal link, helping it survive until it reaches the canopy.',
      'None of this is intentional in the way human speech is. But the forest — at scales too small to see — is a conversation.',
    ],
    challenges: [
      ChallengeQuestion(
        question: 'What are the branching threads of fungi called?',
        options: ['Mycelium', 'Hyphae', 'Spores', 'Lichen'],
        correctIndex: 0,
      ),
      ChallengeQuestion(
        question: 'What kind of signal can trees send through fungal networks?',
        options: [
          'Only water',
          'Only nutrients',
          'Carbon, warning signals, and chemicals',
          'Nothing — fungi are just decomposers',
        ],
        correctIndex: 2,
      ),
    ],
  ),
  Knowledge(
    id: 'literature-don-quixote',
    title: 'The Novel That Invented Reading',
    subtitle: 'Cervantes, Don Quixote, and the strange birth of the modern self.',
    domain: KnowledgeDomain.literature,
    coverImageUrl:
        'https://picsum.photos/seed/elsewhere-lit-1/800/1000',
    heroImageUrl:
        'https://picsum.photos/seed/elsewhere-lit-hero/1200/700',
    didYouKnow:
        'Don Quixote was published in two parts, ten years apart — and part two is the first example in history of a character reading part one of himself.',
    body: [
      'There were long prose fictions before Don Quixote. What made it new was the voice: unreliable, self-conscious, playful with its own status as a book.',
      'The old knight Alonso Quijano reads so many romances that he loses his mind and renames himself Don Quixote de la Mancha. He sets out to right wrongs and find glory, along with a sensible peasant named Sancho Panza. Nothing quite works the way he expects it to — and the novel keeps laughing at both of them and itself.',
      'Cervantes published part one in 1605. Ten years later a fake sequel appeared, written by an anonymous author. Cervantes responded with part two, and in it Don Quixote meets characters who have read part one. He knows he is a character in someone else\'s book.',
      'That trick is now everywhere. But Cervantes built the first stage.',
    ],
    challenges: [
      ChallengeQuestion(
        question: 'What was the real name of the man who became Don Quixote?',
        options: ['Miguel de Cervantes', 'Alonso Quijano', 'Sancho Panza', 'Rocinante'],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question:
            'What strange thing happens in Part Two that made it unique for its time?',
        options: [
          'Magic spells become real',
          'The knight discovers he is a character read by others',
          'Sancho becomes a poet',
          'Cervantes kills himself mid-book',
        ],
        correctIndex: 1,
      ),
    ],
  ),
];
