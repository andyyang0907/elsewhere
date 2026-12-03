import '../models/knowledge.dart';
import 'sample_data_extra.dart';

/// 本地示例知识数据。
/// 图片使用 Unsplash 固定图片 ID（可按 URL 溯源），并由 fit 参数裁剪到需要尺寸。
/// 核心 12 篇覆盖 12 个领域，扩展库再补 12 篇长文。
const List<Knowledge> _coreKnowledge = [
  Knowledge(
    id: 'space-invisible-architecture',
    title: 'The Invisible Architecture of the Universe',
    subtitle: 'What dark matter really does — and why we still cannot see it.',
    domain: KnowledgeDomain.space,
    coverImageUrl: 'https://images.unsplash.com/photo-1462331940025-496dfbfc7564?auto=format&fit=crop&w=800&q=80',
    heroImageUrl: 'https://images.unsplash.com/photo-1446776811953-b23d57bd21aa?auto=format&fit=crop&w=1200&q=80',
    didYouKnow:
        'About 85% of all matter in the universe is dark matter. It cannot be seen directly, but it warps the fabric of space around it — and we can measure that.',
    body: [
      ArticleSection(
        heading: 'A galaxy that should fly apart',
        paragraphs: [
          'In the 1930s, the Swiss astronomer Fritz Zwicky was measuring how fast galaxies move inside a distant cluster. The numbers did not add up. The visible mass of the cluster was far too small to hold its galaxies together at those speeds. They should have escaped long ago. Zwicky proposed that some unseen mass was doing the gravitational work, and he called it dunkle Materie — dark matter.',
          'Forty years later, Vera Rubin found the same problem much closer to home. She measured the rotation of spiral galaxies, including our neighbour Andromeda, and expected the outer stars to slow down the way planets slow down as they move away from the Sun. Instead, the outer stars were moving just as fast as the inner ones. The galaxies were rotating as if they were embedded in a giant, invisible sphere of mass.',
          'That is the shape of the evidence: not a photograph, but a set of motions that only make sense if there is more matter than we can see. The visible universe is the bright foam on an ocean we have not yet learned to measure.',
        ],
      ),
      ArticleSection(
        heading: 'What dark matter is — and is not',
        paragraphs: [
          'Dark matter is not simply "stuff that is dark." It does not absorb, reflect, or emit light in any way we have detected. It passes through ordinary matter almost without noticing it, which is why billions of particles are drifting through your body right now and you feel nothing.',
          'We know what it is not. It is not dust, because dust would block starlight. It is not dead stars or rogue planets, because we would see them gravitationally lensing background stars, and there are not nearly enough. It is not antimatter, which would produce a detectable glow when it met ordinary matter.',
          'The leading idea is that dark matter is a new kind of particle, one that interacts with ordinary matter only through gravity and possibly one other very weak force. It would have been produced in the first fractions of a second after the Big Bang, and it would have shaped the cosmic web long before the first stars ignited.',
        ],
      ),
      ArticleSection(
        heading: 'How we might finally see it',
        paragraphs: [
          'Because dark matter bends light, astronomers can map it without seeing it. When a distant galaxy is behind a cluster of dark matter, its image is stretched into arcs and rings. By measuring that distortion, we can reconstruct where the invisible mass sits. These maps show dark matter forming a scaffolding of filaments between galaxies — the skeleton of the universe.',
          'On Earth, physicists are trying a different approach. Deep underground, in tanks of liquid xenon and germanium crystals, experiments wait for the rare moment when a dark matter particle bumps into an atomic nucleus. The detectors are shielded by kilometres of rock to block ordinary radiation. So far, no confirmed signal.',
          'That silence is not failure. It is a narrowing of the possibilities. Each experiment rules out a range of masses and interaction strengths, and the search moves on. The universe has been hiding this material for thirteen billion years; a few more years of careful listening is a reasonable price.',
        ],
      ),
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
    subtitle:
        'A journey into the ancient Library of Alexandria and the idea of knowing everything.',
    domain: KnowledgeDomain.history,
    coverImageUrl: 'https://images.unsplash.com/photo-1507842217343-583bb7270b66?auto=format&fit=crop&w=800&q=80',
    heroImageUrl: 'https://images.unsplash.com/photo-1521587760476-6c12a4b040da?auto=format&fit=crop&w=1200&q=80',
    didYouKnow:
        'To make sure no scroll left unseen, the Library borrowed every ship that landed in Alexandria, copied its scrolls, and kept the originals. The crew got the copies back.',
    body: [
      ArticleSection(
        heading: 'A city built on papyrus',
        paragraphs: [
          'When Alexander the Great died in 323 BCE, his general Ptolemy took Egypt and made Alexandria his capital. The city was new, wealthy, and deliberately international. Its harbour sat at the edge of the Mediterranean, and its rulers wanted it to become the intellectual centre of the Greek world — a place where scholars from Athens, Babylon, and Jerusalem could be paid to think.',
          'The instrument of that ambition was the Mouseion, a research institution attached to the royal palace, and the library that grew around it. It was not a quiet reading room. It was a factory for knowledge: scholars were fed and housed, given instruments, and expected to produce editions, commentaries, measurements, and maps.',
          'The library\'s collection policy was famously aggressive. Ptolemy III is said to have borrowed the official texts of Greek tragedies from Athens, paid an enormous deposit, and then simply kept the originals. Ships arriving in Alexandria were searched for scrolls, which were copied on the spot. The copies went back to the owners; the originals stayed.',
        ],
      ),
      ArticleSection(
        heading: 'The dream of universal knowledge',
        paragraphs: [
          'What made the library extraordinary was not its size — estimates range wildly, from tens of thousands to hundreds of thousands of scrolls — but its ambition. Callimachus compiled a catalogue of the whole collection, the Pinakes, organised by author and genre. It was, in effect, the first library science.',
          'Eratosthenes, the library\'s chief librarian, measured the circumference of the Earth using shadows in two cities and got within a few percent of the modern value. Aristarchus proposed that the Sun, not the Earth, was at the centre of the cosmos, seventeen centuries before Copernicus. Herophilus and Erasistratus dissected human bodies and mapped the nervous system.',
          'This is the part that is easy to forget: the library was not only a storehouse. It was a machine for producing new knowledge, and for a few centuries it worked better than anything before it.',
        ],
      ),
      ArticleSection(
        heading: 'How it really ended',
        paragraphs: [
          'The popular story is a single catastrophic fire. In fact, the library declined over centuries, in pieces. Julius Caesar\'s troops set fire to ships in the harbour in 48 BCE, and part of the collection may have burned. Later, budget cuts and the loss of royal patronage weakened the institution. Roman rule moved the centre of gravity to other cities.',
          'By the fourth century CE, the Mouseion had shrunk to a shadow of itself. What survived was not a building but a habit: the practice of copying, commenting, and arguing about texts. Much of what we still read from antiquity reached us through later scribes who worked in Alexandria and its successors.',
          'The final irony is that the library\'s greatest project succeeded. The idea that knowledge should be collected, organised, and made available did not die with the building. It migrated into monasteries, universities, and eventually public libraries — including the one on your phone.',
        ],
      ),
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
        question:
            'What did the Library do with the scrolls that arrived on ships?',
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
    coverImageUrl: 'https://images.unsplash.com/photo-1541961017774-22349e4a1262?auto=format&fit=crop&w=800&q=80',
    heroImageUrl: 'https://images.unsplash.com/photo-1578321272176-b7bbc0679853?auto=format&fit=crop&w=1200&q=80',
    didYouKnow:
        'Critics first used the word "Impressionist" as a joke — from Monet\'s painting "Impression, Sunrise" — and the artists decided they liked it.',
    body: [
      ArticleSection(
        heading: 'The salon and the rebels',
        paragraphs: [
          'In 1874, a group of Parisian painters held an exhibition in a photographer\'s studio because the official Salon would not accept them. The show included Monet\'s "Impression, Sunrise," a hazy harbour scene that a critic mocked as unfinished. He called the group Impressionists, intending it as an insult. They adopted it.',
          'What the Salon wanted was history painting: grand scenes, polished surfaces, moral messages, and figures arranged like actors on a stage. What the Impressionists offered was something smaller and stranger — a moment, a glance, a specific quality of light on a specific afternoon.',
          'This was not merely a change in taste. It was a change in what a painting was for. If the camera could capture a likeness, then painting could stop competing with photography and do something else: record the act of seeing itself.',
        ],
      ),
      ArticleSection(
        heading: 'Painting the hour, not the object',
        paragraphs: [
          'The Impressionists painted outdoors, in front of the motif, rather than composing in a studio. They used portable tubes of paint, newly available, which let them work quickly. They painted in broken strokes, placing colours side by side and letting the eye mix them. Up close, a haystack is a cloud of coloured marks; from a few steps back, it becomes a haystack in morning light.',
          'Monet returned to the same subjects again and again — haystacks, poplars, the façade of Rouen Cathedral — at different hours and seasons. The subject was not the thing; the subject was the light falling on the thing. This is why a series of thirty paintings of the same building can feel like thirty different works.',
          'Renoir focused on people, especially the way sunlight filtered through leaves onto skin and fabric. Pissarro and Sisley painted roads, rivers, and villages with a quiet attention to weather. Degas, working mostly indoors, studied movement — dancers stretching, horses at the start — with the eye of someone who had looked at photographs.',
        ],
      ),
      ArticleSection(
        heading: 'Why it still matters',
        paragraphs: [
          'Impressionism is now so familiar that it can seem harmless. But its central move is still radical: it insists that perception is subjective, embodied, and momentary. A painting does not show you the world; it shows you someone seeing the world.',
          'That idea shaped everything that followed. Post-Impressionism pushed colour and form further. Cubism broke the single viewpoint. Abstract painting gave up the subject entirely. And photography, freed from the duty to document, began to explore its own syntax.',
          'The next time you take a photograph because the light looks good, you are using a visual vocabulary that these painters helped invent.',
        ],
      ),
    ],
    challenges: [
      ChallengeQuestion(
        question: 'How did critics first receive the word "Impressionist"?',
        options: [
          'As praise',
          'As insult / joke',
          'As neutral label',
          'As legal term',
        ],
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
    subtitle:
        'Smallpox, Edward Jenner, and the longest battle medicine ever won.',
    domain: KnowledgeDomain.science,
    coverImageUrl: 'https://images.unsplash.com/photo-1576086213369-97a306d36557?auto=format&fit=crop&w=800&q=80',
    heroImageUrl: 'https://images.unsplash.com/photo-1532187863486-abf9dbad1b69?auto=format&fit=crop&w=1200&q=80',
    didYouKnow:
        'The last known natural case of smallpox occurred in Somalia in 1977. In 1980, the WHO declared the disease eradicated — the only disease in human history to have been fully eliminated.',
    body: [
      ArticleSection(
        heading: 'A killer older than cities',
        paragraphs: [
          'Smallpox is caused by variola, a virus that has probably infected humans for thousands of years. Egyptian mummies from the eighteenth dynasty show the characteristic pustules. The disease killed an estimated three hundred million people in the twentieth century alone, more than all the wars of that century combined.',
          'There are two main forms. Variola major kills roughly thirty percent of uninfected victims, sometimes more. Variola minor kills about one percent. Survivors are often scarred and sometimes blinded. There is no treatment that reliably changes the outcome once the illness begins.',
          'For most of history, the only defence was to survive it. In parts of Asia and Africa, people practised variolation: deliberately infecting a healthy person with material from a mild case, hoping to produce a mild illness and lifelong immunity. It worked often enough to be worth the risk, but it could also start outbreaks.',
        ],
      ),
      ArticleSection(
        heading: 'The milkmaid\'s secret',
        paragraphs: [
          'In 1796, Edward Jenner, a country doctor in Gloucestershire, tested a folk observation: milkmaids who caught cowpox — a mild disease caught from cattle — did not catch smallpox. Jenner took material from a cowpox blister on a milkmaid\'s hand and inoculated an eight-year-old boy named James Phipps. The boy developed a mild fever and recovered.',
          'Two months later, Jenner exposed the boy to smallpox. He did not become ill. Jenner repeated the experiment and published his findings in 1798. He called the technique vaccination, from vacca, the Latin word for cow.',
          'The idea was not entirely new — variolation already existed — but Jenner\'s method was safer and could be transmitted from person to person. Within a century, vaccination had spread across Europe and the Americas. It was the first vaccine, and it established a principle that would eventually save hundreds of millions of lives.',
        ],
      ),
      ArticleSection(
        heading: 'The last case',
        paragraphs: [
          'Eradication was not inevitable. Smallpox survived in poorer regions where vaccination was incomplete, and the virus could always cross a border. In 1967, the World Health Organization launched an intensified campaign with a simple strategy: ring vaccination. When a case was found, health workers vaccinated everyone in the surrounding area, creating a firewall of immunity around each outbreak.',
          'The campaign required extraordinary logistics: motorcycles, cold chains, paper records, and thousands of local workers who knew their villages. It also required trust, which was often harder to build than the vaccine itself. In some places, teams had to negotiate with religious authorities and address fears that vaccination was a foreign plot.',
          'The last naturally occurring case was in Merska, Somalia, in 1977. In 1980, the World Health Assembly declared smallpox eradicated. The virus now exists officially in only two high-security laboratories. It is the only human disease to have been completely eliminated.',
        ],
      ),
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
        question:
            'Who performed the first successful vaccination experiment?',
        options: [
          'Louis Pasteur',
          'Edward Jenner',
          'Alexander Fleming',
          'Marie Curie',
        ],
        correctIndex: 1,
      ),
    ],
  ),
  Knowledge(
    id: 'nature-fungus-forest',
    title: 'The Wood Wide Web',
    subtitle: 'How fungi turned every forest into a single conversation.',
    domain: KnowledgeDomain.nature,
    coverImageUrl: 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?auto=format&fit=crop&w=800&q=80',
    heroImageUrl: 'https://images.unsplash.com/photo-1511497584788-876760111969?auto=format&fit=crop&w=1200&q=80',
    didYouKnow:
        'Trees can send carbon, warning signals, and even small amounts of poison to other trees through mycelial networks — and the trees on the receiving end change their behavior.',
    body: [
      ArticleSection(
        heading: 'The forest beneath the forest',
        paragraphs: [
          'If you dig into the soil of an old forest, you find a dense mat of white threads. These are hyphae, the branching filaments of fungi. Bound together, they form mycelium, a network that can extend for kilometres and live for centuries. The largest known organism on Earth is a single honey fungus in Oregon, spread across nearly ten square kilometres.',
          'Most trees are connected to this network. Their roots form partnerships with fungi called mycorrhizae: the fungus supplies water and minerals, especially phosphorus and nitrogen, while the tree supplies sugars made by photosynthesis. The arrangement is ancient — it probably helped plants colonise land in the first place.',
          'A single tree can be linked to dozens of fungal partners, and those partners can link to other trees. The result is not a simple pipeline but a marketplace, with goods moving in many directions at once.',
        ],
      ),
      ArticleSection(
        heading: 'A market in the soil',
        paragraphs: [
          'Experiments using labelled carbon have shown that sugars can move from one tree to another through shared fungal networks. In one well-known study, Douglas firs and paper birches exchanged carbon depending on the season: the birch, which leafs out earlier, sent sugar to the fir in spring; the fir, which keeps its needles through winter, returned the favour later in the year.',
          'Trees also appear to send warning signals. When a tree is attacked by insects, it can release volatile chemicals that warn neighbours, which then ramp up their own defences. Some of these signals may travel through the fungal network as well as through the air, though the evidence is still debated.',
          'The most striking examples involve "mother trees," large older individuals that remain connected to younger saplings. These older trees can channel carbon to their offspring, helping them survive in the shade of the canopy. When a mother tree is dying, it may release its stored resources into the network over a period of years.',
        ],
      ),
      ArticleSection(
        heading: 'What trees actually exchange',
        paragraphs: [
          'It is tempting to romanticise this as a kind of forest internet, with trees sending messages and looking after each other. The reality is more complicated. Fungi are not neutral cables; they have their own interests, and they may take a substantial share of the carbon passing through them. Some plants even cheat, stealing nutrients without paying.',
          'The exchange is also uneven. Not every tree is connected to every other tree, and not every signal is beneficial. A dying tree may leak its carbon to neighbours simply because its membranes are failing, not because it is being generous.',
          'Still, the core finding is solid: a forest is not a collection of independent trees. It is a community mediated by fungi, in which resources and information move in ways we are only beginning to understand. The next time you stand under a canopy, remember that most of the forest is under your feet.',
        ],
      ),
    ],
    challenges: [
      ChallengeQuestion(
        question: 'What are the branching threads of fungi called?',
        options: ['Mycelium', 'Hyphae', 'Spores', 'Lichen'],
        correctIndex: 0,
      ),
      ChallengeQuestion(
        question:
            'What kind of signal can trees send through fungal networks?',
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
    subtitle:
        'Cervantes, Don Quixote, and the strange birth of the modern self.',
    domain: KnowledgeDomain.literature,
    coverImageUrl: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/f9/Embossed_leather_binding_on_12th_century_manuscript_LCCN2006681054.jpg/1280px-Embossed_leather_binding_on_12th_century_manuscript_LCCN2006681054.jpg',
    heroImageUrl: 'https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?auto=format&fit=crop&w=1200&q=80',
    didYouKnow:
        'Don Quixote was published in two parts, ten years apart — and part two is the first example in history of a character reading part one of himself.',
    body: [
      ArticleSection(
        heading: 'A book about books',
        paragraphs: [
          'Don Quixote begins with a man reading. Alonso Quijano, a minor gentleman in La Mancha, spends his days and nights with chivalric romances until his brain dries out and he decides to become a knight himself. He polishes his grandfather\'s armour, names his horse Rocinante, and recruits a farmer, Sancho Panza, as his squire with the promise of an island to govern.',
          'The joke is not just that Quixote is mad. It is that he has read too much and believes what he has read. He sees windmills as giants, inns as castles, and ordinary strangers as enchanters. The novel is, among other things, a satire of the books that came before it — a book that eats other books.',
          'Cervantes published part one in 1605. It was an immediate success, and it made him famous in a way that his earlier plays and pastoral romances had not. But he did not immediately write a sequel. For a decade, the characters lived only in the imagination of readers — and in the hands of an imitator.',
        ],
      ),
      ArticleSection(
        heading: 'The first reader inside the story',
        paragraphs: [
          'In 1614, a writer using the pseudonym Avellaneda published a fake sequel. It was not very good, and it insulted Cervantes. Cervantes responded with his own part two, published in 1615, and in it he did something no novelist had done before: his characters know they are famous.',
          'When Quixote and Sancho travel through Spain in part two, strangers recognise them from the book. They have read part one. They ask Quixote about the windmills. At one point, Quixote visits a printing shop and sees his own story being printed. The boundary between fiction and the world of the reader collapses.',
          'This is why Don Quixote is often called the first modern novel. It is not just a story about a knight; it is a story about what happens when a story enters the world and changes the people who read it — including the people inside it.',
        ],
      ),
      ArticleSection(
        heading: 'Why it still feels modern',
        paragraphs: [
          'Cervantes is playful in a way that still feels contemporary. He interrupts the narrative to argue with his own characters. He claims the manuscript was translated from Arabic by a historian named Cide Hamete Benengeli, then questions that historian\'s reliability. He includes a scene where characters discuss whether the first part of the novel is accurate.',
          'The novel also has a strange emotional depth. Quixote is ridiculous, but he is also generous, brave, and genuinely committed to a code of honour that the world around him has abandoned. Sancho begins as a comic sidekick and becomes something like a friend. By the end, the two of them are among the most fully realised characters in European literature.',
          'Every unreliable narrator, every metafictional joke, every character who seems to know they are in a book — all of it starts here. Cervantes built the stage, and we have been performing on it ever since.',
        ],
      ),
    ],
    challenges: [
      ChallengeQuestion(
        question: 'What was the real name of the man who became Don Quixote?',
        options: [
          'Miguel de Cervantes',
          'Alonso Quijano',
          'Sancho Panza',
          'Rocinante',
        ],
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
  Knowledge(
    id: 'philosophy-stoicism',
    title: 'The Philosophy Built for Bad Days',
    subtitle: 'Stoicism, Marcus Aurelius, and the discipline of paying attention.',
    domain: KnowledgeDomain.philosophy,
    coverImageUrl:
        'https://images.unsplash.com/photo-1499209974431-9dddcece7f88?auto=format&fit=crop&w=800&q=80',
    heroImageUrl:
        'https://images.unsplash.com/photo-1474418397713-7ede21d49118?auto=format&fit=crop&w=1200&q=80',
    didYouKnow:
        'Marcus Aurelius wrote his "Meditations" as private notes to himself — never intended for publication. It is one of the most personal books ever written by a head of state.',
    body: [
      ArticleSection(
        heading: 'A school for hard days',
        paragraphs: [
          'Stoicism began in Athens around 300 BCE, founded by Zeno of Citium, a merchant who lost his cargo in a shipwreck and turned to philosophy. Its central claim was not that life is easy, but that our suffering comes less from events than from the judgments we make about them.',
          'The Stoics divided the world into two categories: what is up to us and what is not. Our opinions, intentions, and responses are up to us. Other people, the weather, the economy, and our own bodies mostly are not. Most human misery, they argued, comes from treating the second category as if it belonged to the first.',
          'This is not passivity. The Stoic still acts, often with more energy than anyone else, because they are not wasting effort on things they cannot change. The serenity is a byproduct of accurate attention, not resignation.',
        ],
      ),
      ArticleSection(
        heading: 'What you actually control',
        paragraphs: [
          'Marcus Aurelius ruled Rome during plague, war, and betrayal. His private notebook, now called the Meditations, is full of reminders to himself: that fame is short, that anger is a kind of self-harm, that the obstacle in front of you can become the path. He wrote the same lessons over and over because he kept forgetting them.',
          'Modern Stoicism has become a productivity trend, but the original practice is closer to training. You rehearse adversity before it arrives. You notice the gap between an event and your reaction. You ask what virtue would look like in this specific moment.',
          'The promise is modest and durable: not a life without pain, but a life less ruled by fear of it.',
        ],
      ),
      ArticleSection(
        heading: 'The dichotomy in practice',
        paragraphs: [
          'Epictetus, a former slave, taught that an insult only wounds if you accept the judgment behind it. The practice is to separate the event from the story you tell about it — not to suppress emotion, but to examine it before acting.',
          'Modern research on cognitive reappraisal echoes this: changing how you interpret a situation changes its emotional force. The Stoics arrived at the technique through philosophy rather than experiments, but the mechanism looks familiar.',
        ],
      ),
    ],
    challenges: [
      ChallengeQuestion(
        question: 'According to Stoicism, what is the main source of suffering?',
        options: [
          'External events',
          'Our judgments about events',
          'Bad luck',
          'Other people',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'What did Marcus Aurelius intend the Meditations to be?',
        options: [
          'A public manifesto',
          'Private notes to himself',
          'A history of Rome',
          'A legal code',
        ],
        correctIndex: 1,
      ),
    ],
  ),
  Knowledge(
    id: 'psychology-reconstructive-memory',
    title: 'The Memory You Rewrite Every Time',
    subtitle: 'Why remembering is closer to telling a story than replaying a tape.',
    domain: KnowledgeDomain.psychology,
    coverImageUrl:
        'https://images.unsplash.com/photo-1507413245164-6160d8298b31?auto=format&fit=crop&w=800&q=80',
    heroImageUrl:
        'https://images.unsplash.com/photo-1493836512294-502baa1986e2?auto=format&fit=crop&w=1200&q=80',
    didYouKnow:
        'In experiments by Elizabeth Loftus, simply changing one word in a question — "smashed" versus "hit" — shifted people\'s estimates of a car\'s speed, and later their memory of broken glass that was never there.',
    body: [
      ArticleSection(
        heading: 'Not a recording',
        paragraphs: [
          'We feel as if memory works like a video archive: an event happens, gets stored, and is played back later. Decades of research tell a different story. Every time you recall something, your brain reconstructs it from fragments, expectations, and context — and then re-saves that reconstruction.',
          'This is efficient. It lets us generalize, imagine the future, and update old knowledge. But it also means memories are editable. Details can be added, merged, or quietly replaced by suggestions from other people, from photographs, or even from the way a question is phrased.',
          'The reconstructed version can feel just as vivid as the original. Confidence is not a reliable signal. People can be entirely certain of a memory that is demonstrably false.',
        ],
      ),
      ArticleSection(
        heading: 'The cost of confidence',
        paragraphs: [
          'Eyewitness testimony is the classic case. Studies of wrongful convictions have found that mistaken eyewitness identification contributed to a large share of cases later overturned by DNA evidence. The witness was not lying. They were reconstructing, under stress, with suggestive cues.',
          'In the lab, researchers can implant memories of events that never happened — being lost in a mall as a child, taking a hot air balloon ride — by combining plausible details with social pressure. Many participants later recall the event with sensory detail and emotional weight.',
          'The lesson is not that memory is useless. It is that memory is a skill for surviving the present, not a court record of the past. Treating it as evidence requires humility, corroboration, and an awareness of how easily the story can be rewritten.',
        ],
      ),
      ArticleSection(
        heading: 'The stories we tell',
        paragraphs: [
          'Because memory is reconstructed, the story you tell about your past becomes part of the process. Repeating a version makes it more fluent, and fluency feels like truth.',
          'Therapists and courts both have to work with this. A confident memory is not the same as an accurate one, and a vivid one is not the same as a complete one.',
        ],
      ),
    ],
    challenges: [
      ChallengeQuestion(
        question: 'How does memory work, according to modern research?',
        options: [
          'It plays back stored recordings',
          'It reconstructs memories each time',
          'It stores exact images',
          'It only stores facts',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'What did Loftus\'s wording experiments change?',
        options: [
          'The Family, not individual words',
          'Speed estimates and later memories',
          'The time of day',
          'The number of cars',
        ],
        correctIndex: 1,
      ),
    ],
  ),
  Knowledge(
    id: 'technology-arpanet',
    title: 'The Network Designed to Survive',
    subtitle: 'How a Cold War experiment became the shape of the internet.',
    domain: KnowledgeDomain.technology,
    coverImageUrl:
        'https://images.unsplash.com/photo-1518770660439-4636190af475?auto=format&fit=crop&w=800&q=80',
    heroImageUrl:
        'https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&w=1200&q=80',
    didYouKnow:
        'The first message sent over ARPANET, in 1969, was supposed to be "LOGIN". The system crashed after "LO".',
    body: [
      ArticleSection(
        heading: 'A cold war idea',
        paragraphs: [
          'In the late 1960s, the U.S. military wanted a communications system that could keep working after a nuclear strike. The RAND Corporation proposed a network with no central hub: messages would be broken into packets, each packet could take any available route, and the network would reassemble them at the destination.',
          'This was a radical idea. Telephone networks at the time were circuit-switched: a call reserved a continuous path for its entire duration. If that path failed, the call dropped. Packet switching made the network decentralized by design — no single point of failure, no central authority controlling every conversation.',
          'The first four nodes of ARPANET went online in 1969: UCLA, Stanford, UC Santa Barbara, and the University of Utah. The system was built for research, not war, but the architecture carried its origin story: resilience through distribution.',
        ],
      ),
      ArticleSection(
        heading: 'Why it scaled',
        paragraphs: [
          'What made the internet grow was not just the technology but the decision to keep it open. In the 1980s, ARPANET adopted TCP/IP, a set of rules that let different networks interconnect without sharing a single design. Anyone could build a network, and as long as they spoke the protocol, they could join.',
          'The World Wide Web, created by Tim Berners-Lee at CERN in 1989, added a layer of linked documents on top. It was deliberately released royalty-free. That choice — not any technical superiority — is why the web became the face of the internet rather than one of many competing systems.',
          'The result is a network that no one owns and everyone depends on. It is remarkably resilient and remarkably difficult to govern, for exactly the same reason: the design that made it survive also made it hard to control.',
        ],
      ),
      ArticleSection(
        heading: 'The network we chose',
        paragraphs: [
          'The internet\'s shape was not inevitable. It reflects a set of choices: open protocols, best-effort delivery, and no central owner. Other, more controlled networks existed and lost.',
          'Those choices produced both freedom and fragility. Spam, surveillance, and misinformation travel on the same open rails as everything else, which is the price of a system anyone can join.',
        ],
      ),
    ],
    challenges: [
      ChallengeQuestion(
        question: 'What does packet switching mean?',
        options: [
          'Calls reserve a single path',
          'Messages are split and routed independently',
          'Data is stored centrally',
          'Only two computers can connect',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'Why did the web spread so widely?',
        options: [
          'It was patented and sold',
          'It was released royalty-free and open',
          'It required special hardware',
          'It only worked on ARPANET',
        ],
        correctIndex: 1,
      ),
    ],
  ),
  Knowledge(
    id: 'music-octave',
    title: 'Why an Octave Sounds Like Home',
    subtitle: 'The physics of harmony, and the compromise every piano makes.',
    domain: KnowledgeDomain.music,
    coverImageUrl:
        'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?auto=format&fit=crop&w=800&q=80',
    heroImageUrl:
        'https://images.unsplash.com/photo-1465847899084-d164df4dedc6?auto=format&fit=crop&w=1200&q=80',
    didYouKnow:
        'A piano cannot be perfectly in tune in every key. Equal temperament deliberately detunes every interval by a tiny amount so that no key sounds worse than another.',
    body: [
      ArticleSection(
        heading: 'The physics of consonance',
        paragraphs: [
          'When you double a frequency, you get an octave. A string vibrating at 220 Hz and another at 440 Hz sound almost like the same note — one higher, one lower, but sharing an identity. This is true in every musical culture we know of, and it is rooted in physics: the two waveforms line up twice as often as they mismatch.',
          'Other simple ratios produce other consonant intervals. A perfect fifth is a 3:2 ratio; a perfect fourth is 4:3. These ratios appear in the harmonic series, the stack of overtones produced by any single vibrating object. Harmony, in this sense, is not a cultural invention — it is a consequence of how sound waves combine.',
          'But the ratios do not all fit together. Stack twelve perfect fifths and you do not land exactly on seven octaves; you overshoot by a small amount known as the Pythagorean comma. The arithmetic refuses to close.',
        ],
      ),
      ArticleSection(
        heading: 'A compromise we all hear',
        paragraphs: [
          'For centuries, musicians tuned keyboards to favor certain keys, accepting that remote keys sounded sour. Then, in the Baroque era, equal temperament spread: divide the octave into twelve equal semitones, each ratio the twelfth root of two. Every key becomes usable, and every interval is slightly impure.',
          'The compromise is tiny — a few cents per interval — and most listeners cannot hear it in isolation. But it changes the character of harmony. The pure, beating-free fifth of just intonation is replaced by a fifth that shimmers very slightly. We have built an entire musical language on that shimmer.',
          'When a piano sounds "right" to you, you are hearing a mathematical negotiation — one that prioritizes flexibility over purity, and made modern harmony possible.',
        ],
      ),
      ArticleSection(
        heading: 'Why we still tune this way',
        paragraphs: [
          'Equal temperament won because it made modulation easy. A composer could move to any key without retuning, and the piano could become a universal instrument.',
          'Some ensembles still choose purity over flexibility: string quartets adjust intonation by ear, and early-music groups return to older temperaments. The compromise is a choice, not a law.',
        ],
      ),
    ],
    challenges: [
      ChallengeQuestion(
        question: 'What ratio defines an octave?',
        options: ['3:2', '2:1', '4:3', '5:4'],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'What does equal temperament sacrifice?',
        options: [
          'The octave',
          'Perfect purity of intervals in exchange for usable keys',
          'The piano keyboard',
          'Rhythm',
        ],
        correctIndex: 1,
      ),
    ],
  ),
  Knowledge(
    id: 'architecture-gothic',
    title: 'Stone That Wanted to Be Light',
    subtitle: 'How flying buttresses turned walls into windows.',
    domain: KnowledgeDomain.architecture,
    coverImageUrl:
        'https://images.unsplash.com/photo-1487958449943-2429e8be8625?auto=format&fit=crop&w=800&q=80',
    heroImageUrl:
        'https://thumb.wikimedia.org/wikipedia/commons/thumb/b/b8/Chartres_RosetteNord_121_DSC08241.jpg/1280px-Chartres_RosetteNord_121_DSC08241.jpg',
    didYouKnow:
        'Chartres Cathedral has over 170 stained-glass windows covering roughly 2,600 square metres — made possible by an engineering trick that moved the weight of the roof outside the walls.',
    body: [
      ArticleSection(
        heading: 'Building with light',
        paragraphs: [
          'Romanesque churches had thick walls, small windows, and heavy stone vaults. The walls carried the weight of the roof, so cutting large openings weakened the structure. Gothic builders in twelfth-century France asked a different question: what if the weight did not have to travel through the wall at all?',
          'Their answer was the pointed arch, the ribbed vault, and the flying buttress. The pointed arch directs force more steeply downward; the ribbed vault concentrates loads onto a few stone ribs; the flying buttress carries the outward thrust of the vault over the side aisles to external piers.',
          'With the load path moved outside, the wall itself could become a frame. Builders filled it with stained glass. The result was not just brighter interiors but a new theology of space: stone dissolved into coloured light.',
        ],
      ),
      ArticleSection(
        heading: 'The engineering behind the miracle',
        paragraphs: [
          'Gothic cathedrals were built without structural calculus, using rules of thumb passed between workshops. Mistakes were common and sometimes catastrophic: Beauvais Cathedral\'s vault collapsed in 1284, and its tower later fell. The style was an empirical experiment conducted at enormous scale.',
          'The flying buttress is often described as a medieval invention, but its logic is modern: separate the structural system from the enclosure. Steel frames and glass curtain walls in the twentieth century repeat the same move — let the skeleton carry the load, let the skin do something else.',
          'Stand inside Chartres or Sainte-Chapelle and the effect is still overwhelming: not darkness and shelter, but a structure that seems to have given up its mass in order to hold light.',
        ],
      ),
      ArticleSection(
        heading: 'Light as theology',
        paragraphs: [
          'Medieval thinkers described God as light. Stained glass was not decoration but argument: coloured light entering a dark space was a physical image of the divine reaching the world.',
          'The builders could not calculate stress, but they could read failure. Every standing cathedral is a record of experiments that worked, and of the ones that did not.',
        ],
      ),
    ],
    challenges: [
      ChallengeQuestion(
        question: 'What did the flying buttress do?',
        options: [
          'Supported the roof from inside',
          'Carried vault thrust outward to piers',
          'Decorated the façade',
          'Held the stained glass',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'What modern idea does the Gothic structure anticipate?',
        options: [
          'Separating structure from enclosure',
          'Using only wood',
          'Building underground',
          'Avoiding glass',
        ],
        correctIndex: 0,
      ),
    ],
  ),
  Knowledge(
    id: 'medicine-anesthesia',
    title: 'The Century Without Pain',
    subtitle: 'The 1846 demonstration that changed what surgery could be.',
    domain: KnowledgeDomain.medicine,
    coverImageUrl:
        'https://images.unsplash.com/photo-1579684385127-1ef15d508118?auto=format&fit=crop&w=800&q=80',
    heroImageUrl:
        'https://images.unsplash.com/photo-1559757148-5c350d0d3c56?auto=format&fit=crop&w=1200&q=80',
    didYouKnow:
        'Before anesthesia, surgeons prided themselves on speed. Robert Liston reportedly amputated a leg in under three minutes — and once accidentally killed three people, including himself, in one operation.',
    body: [
      ArticleSection(
        heading: 'Surgery before anesthesia',
        paragraphs: [
          'For most of history, surgery was a last resort measured in seconds. Patients were held down, given alcohol or opium, and operated on as fast as possible. The pain was so severe that many died of shock; others survived the operation only to die of infection. Speed was a form of mercy.',
          'Nitrous oxide and ether were known in the early nineteenth century, mostly as recreational or chemical curiosities. Dentists began experimenting with them in the 1840s. The idea that a patient could be rendered unconscious and pain-free during surgery was not yet accepted by the medical establishment.',
          'On 16 October 1846, William Morton demonstrated ether anesthesia at Massachusetts General Hospital. A patient had a tumor removed from his jaw without crying out. The audience, initially skeptical, left convinced. Within months, the technique spread across Europe and America.',
        ],
      ),
      ArticleSection(
        heading: 'What anesthesia made possible',
        paragraphs: [
          'The immediate change was humane: surgery no longer required restraining a conscious person. The deeper change was technical. Once pain was removed, surgeons could take time, explore anatomy, close wounds carefully, and attempt operations that had been impossible because the patient could not remain still.',
          'Anesthesia also created new risks. Unconscious patients could not protect their airway, and early agents were flammable and imprecise. Modern anesthesiology grew out of the need to manage those risks — monitoring breathing, circulation, and depth of unconsciousness as a specialty in its own right.',
          'There is a strange asymmetry in how we remember this. The discovery is famous; the daily practice of keeping someone safely unconscious for hours is almost invisible. Yet every modern operation depends on it.',
        ],
      ),
      ArticleSection(
        heading: 'The invisible specialty',
        paragraphs: [
          'Modern anesthesia is a continuous act of balancing: too little awareness is inhumane, too much is dangerous. An anesthesiologist watches breathing, blood pressure, and brain activity in real time.',
          'The discovery is remembered as a single day in 1846. The safety is the result of a century and a half of systems, training, and monitoring.',
        ],
      ),
    ],
    challenges: [
      ChallengeQuestion(
        question: 'Why did early surgeons value speed?',
        options: [
          'To save money',
          'Because patients were conscious and in pain',
          'Because tools were dull',
          'Because hospitals were small',
        ],
        correctIndex: 1,
      ),
      ChallengeQuestion(
        question: 'What did the 1846 ether demonstration prove?',
        options: [
          'Surgery could be painless',
          'Infection was harmless',
          'Blood loss was avoidable',
          'Opium was unnecessary',
        ],
        correctIndex: 0,
      ),
    ],
  ),
];

/// 完整知识库：核心 12 篇 + 扩展 12 篇，共 24 篇。
final List<Knowledge> sampleKnowledge = List<Knowledge>.unmodifiable([
  ..._coreKnowledge,
  ...extraKnowledge,
]);
