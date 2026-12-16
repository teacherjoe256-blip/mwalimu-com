-- Primary curriculum for Mwalimu AI: official NCDC topic lists for P1 (thematic) and P4-P7 (subjects),
-- parsed from the NCDC syllabus books listed in source_url. P2 and P3 books are not published online by NCDC.
begin;

alter table public.ai_curriculum_topics drop constraint if exists ai_curriculum_topics_class_check;
alter table public.ai_curriculum_topics add constraint ai_curriculum_topics_class_check
  check (class = any (array['P1','P2','P3','P4','P5','P6','P7','S1','S2','S3','S4','S5','S6']));
alter table public.ai_curriculum_topics drop constraint if exists ai_curriculum_topics_level_check;
alter table public.ai_curriculum_topics add constraint ai_curriculum_topics_level_check
  check (level = any (array['primary','lower_secondary','a_level']));

delete from public.ai_curriculum_topics where level = 'primary';

insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P7$mw$, 1, 1, $mw$1$mw$, $mw$School Holidays$mw$, null, $mw$Holiday Plans; Holiday Activities$mw$, 30, null, $mw$Topic 1: School Holidays  30 Periods
Background
During school holidays children meet different people whom they
interact with at varying levels. They also carry out various activities. This
topic will equip learners with language skills and values to enable them
interact effectively with others.
Learning Outcome
The learner uses appropriate language and skills developed to
communicate effectively in different situations.
Life skills and Indicators
• Effective communication
– Fluency  — Confidence
– Accuracy  — Logical presentation of ideas
• Creative thinking
– Logical reasoning  — Initiating new ideas
• Critical thinking
– Responding to questions appropriately
– Giving reasons for actions taken
– Making the best use of the information one has
– Analysing statements
• Interpersonal relationships
– Forgiving others  — Interacting with others
• Friendship formation
–  Sharing  — Playing with others
–  Working in groups
Values
• Responsibility  •  Cooperation
• Sharing  •  Care
• Respect  •  Love
Sub-topic 1A: Holiday Plans
Competences  Content  Suggested Activities
The learner:  Vocabulary  • Using vocabulary
• describes  holidays, travel, plan,  and structures
plans made for  break off, prepare for,  appropriately
holidays.  • Asking and answering
pick, remedial classes,
• uses appropriate  questions
language to  end vacation, relatives,  • Listening to and
describe plans  pen pals, up-country,  answering questions
made for  town, urban, rural,  on given texts
holidays.  commence, board,  • Reading stories and
• narrates stories  articles on holiday
related to holiday  birthdays, programme
plans
plans.  Language Structures  • Spelling words
• reads texts related  • … going to … (near  correctly
to holiday plans.  future)  • Writing and reciting
• writes texts  – I am going to visit my  poems on holiday
related to holiday  parents next holidays.  plans
plans.  • The use of question  • Acting dialogues
tags:  • Writing holiday plans
– You will go to the  • Completing puzzles
village next week,  and riddles
won’t you?  • Writing and telling
• Formation of reported  stories on holiday
speech  plans
Grammar
• Participle tense
• Reported speech
• Formation of
adjectives
• Active voice
• Question tags
Guidance to the Teacher
• Use the learners’ experiences when teaching vocabulary and
language structure for this topic.
• Encourage learners to write appropriate holiday plans that suit
their family setting.
Suggested Competences for Assessment
• The learner:
• describes activities carried out during the holidays using
appropriate language.
• reads texts.
• writes texts related to holidays.
Sub-Topic 1B: Holiday Activities
Competences  Content  Suggested Activities
The learner:  Vocabulary  • Spelling words
• describes  study, farm, tour,  correctly
activities that  camp, visit, begin,  • Using vocabulary
take place  concert, show, cook,  and structures
during the  revise, house work,  appropriately
trip, tour, enjoy, nice,
holidays.  • Asking and
interesting, exciting,
• uses appropriate  report, vacation,  answering questions
language  chores, routine, bash,  • Listening to and
to describe  fare  answering questions
activities and  Language Structures  on given texts
actions.  • Participle tense  • Reading stories and
• narrates stories  • If 3 conditional  articles on holiday
fluently and  If I had seen him  activities
intelligently.  in the holiday, he  • Writing and reciting
• reads texts  would have given  poems on holiday
related to  me money.  activities
holiday  Grammar  • Acting dialogues
activities.  • Participle tense  • Writing guided
• writes texts  • Active voice  composition
related to  • Formation of  • Completing puzzles
holiday  adjectives  and riddles
activities.  • Writing and telling
stories on holiday
activities
Guidance to the Teacher
• Use the learners’ experiences when teaching vocabulary and
language structure for this topic.
• Encourage learners to write appropriate holiday plans that suit
their family setting.
Suggested Competences for Assessment
The learner:
• describes activities carried out during the holidays using
appropriate language.
• reads texts.
• writes texts related to holidays.$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P7$mw$, 1, 2, $mw$2$mw$, $mw$Letter Writing$mw$, null, $mw$Informal Letters; Formal Letters$mw$, 28, null, $mw$Topic 2: Letter Writing  28 Periods
Background
Letter writing is an important functional use of language. A learner in P7
is expected to communicate through writing like when applying for jobs,
making friendship and giving information. This topic will equip learners
with the skills of writing informal and formal letters. It will build on what
was covered under Topic 4, Letter Writing in Primary Five. It will also
enable learners to differentiate between formal and informal letters.
Learning Outcome
The learner writes informal and formal letters using the appropriate
format.
Life Skills and Indicators
• Effective communication
– Logical presentation of ideas
– Accuracy
– Articulation
• Creative thinking
– Logical reasoning
– Initiative
– Finding different ways of doing things
• Critical thinking
– Selecting and evaluating information
– Making best use of the information one has
– Analysing statements
– Taking decisions
• Self-esteem
–  Talking about self
–  Friendliness
Values
• Appreciation
• Respect
Sub-Topic 2A: Informal Letters
Competences  Content  Suggested Activities
The learner:  Vocabulary
• identifies  address, first name, personal  • Using
components of an  letter, informal letter, stamp,  vocabulary
informal letter.  envelope, occasion, party,  and structures
• tells when informal  affectionately, sincerely,  appropriately
letters are written.  relatives, friends, classmates,  • Answering
• reads given  informal introduction, body,  comprehension
informal letters.  date, reply, purpose, reason,  questions about
• interprets given  inform, ask, thank  informal letters
informal letters.  Language Structures  • Writing informal
• … is likely to …  letters
– Anna is likely to write to  • Acting dialogues
me.  on writing
– I am likely to forget your  informal letters
address.  • Writing and
• … hardly …  reciting poems
– There is hardly anyone  on informal
who has bothered to reply.  letter writing
Grammar  • Completing
• Present continuous tense  informal letters
• Adjectives
Guidance to the Teacher
• You should use real examples of informal letters.
• Let learners share their experiences about writing informal
letters
• Caution learners against writing vulgar informal letters.
• It is suggested that you use the following methods: discussion,
practice, gallery walk and display.
Suggested Competences for Assessment
The learner:
• reads informal letters.
• writes informal letters correctly.
• answers comprehension questions about informal letters.
Sub-Topic 2B: Formal Letters
Competences  Content  Suggested Activities
The learner:  Vocabulary  • Using vocabulary
• identifies  surname, maiden name,  and structures
components of  address, introduction,  appropriately
a formal letter.  conclusion, edit, salutation,  • Answering
• identifies the  formal, faithfully, sincerely,  comprehension
difference  sign, signature, reply,  questions about formal
between a  advertisement, application,  letters
formal and an  vacancy, post, pp (person  • Writing letters applying
informal letter.  present), draft, for, c.c.  for imagined posts
• tells when  (carbon copy), referee, Re  • Writing requests,
formal letters  (reference), Sir, Madam,  apologies and regrets
are written.  Mr, Mrs, Ms, Hon, Dr, Rev,  • Reading and
• writes formal  Miss, sister, professor, post  responding to job
letters.  office, E. mail, internet,  adverts
• interprets  date, sign, dear, formal,  • Filling official forms
given formal  sign in, sign out  • Acting dialogues on
letters.  Language Structures  letter writing
• Barely …  • Writing and reciting
Barely 30% of the people  poems on letter writing
applied for the position  • Completing formal
advertised.  letters
• … barely …
The letter was barely
legible.
Grammar
• Abbreviations; like e.g.
pp, cc, Re: Dr
• Formation of adverbs
Guidance to the Teacher
• You should use real examples of official forms, application
letters for jobs and occupations.
• You need to talk about all common abbreviations. This can be
done by asking learners to mention abbreviations and acronyms
they have come across.
National Curriculum Development Centre
• It is suggested that you use the following methods; discussion,
demonstration, illustration, research, group work, individual
practice, gallery walks and displays.
Suggested Competences for Assessment
The learner:
• writes formal letters correctly.
• fills in forms correctly.
• reads formal letters.
• answers comprehension questions about formal letters.$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P7$mw$, 1, 3, $mw$3$mw$, $mw$Examinations$mw$, null, $mw$Preparation for Examinations; Sitting Examinations$mw$, 26, null, $mw$Topic 3: Examinations  26 Periods
Background
At Primary Seven, learners are preparing for the first national examinations
where they will be required to respond to specific instructions. This topic
is intended to equip learners with the language and skills used during
examinations.
Learning Outcome
The learner uses vocabulary appropriately related to examinations.
Life Skills and Indicators
• Effective communication
– Fluency
– Audibility
– Confidence
– Accuracy
– Logical flow of ideas
• Problem-solving
– Making choices
– Evaluating facts
– Taking decisions
• Critical thinking
–  Responding to questions
–  Selecting and evaluating information
–  Analysing information
–  Giving reasons for action taken
–  Making the best use of information
Values
• Responsibility
• Appreciation
• Endurance
Sub-Topic 3A: Preparation for Examinations
Competences  Content  Suggested Activities
The learner:  Vocabulary  • Using vocabulary
• uses language  timetable, instructions,  and structures
appropriate to  signature, index  appropriately
preparations for  number, candidate,  • Asking and answering
examinations.  candidates’ name, school  questions related
• reads texts  name, time allowed,  to preparation for
related to  examiner, examination  examinations
preparation for  room, answer sheet,  • Reading and
examinations.  examination centre,  interpreting timetables,
• writes texts  briefing, questions,  examination cards and
related to  registration, revision  result sheets
preparation for  Language Structures  • Writing compositions
examinations.  • … or else …  on preparation for
• follows oral  You must revise your  examinations
and written  notes or else you will fail  • role-playing on
instructions on  the examinations.  preparation for
preparation for  • … look forward to …  examinations
examinations.  We look forward  • Completing word
to sitting our final  puzzles
examinations.
Grammar
Adverbs e.g. quite, rather
Guidance to the Teacher
• You should use learners’ experiences when teaching vocabulary
and structures for this topic.
• The suggested methods include: debates, quizzes, question and
answer, role-playing, dramatisation.
• Caution learners to have enough time for rest and sleep as they
prepare for examinations.
Suggested Competences for Assessment
The learner:
• responds to oral instructions appropriately.
• answers comprehension questions correctly.
• writes various texts on preparation for examinations.
Sub-Topic 3B: Sitting Examinations
Competences  Content  Suggested Activities
The learner:  Vocabulary  • Using vocabulary
• uses language  pass mark, quality, timetable,  and structures
appropriate  invigilator, supervisor,  appropriately
to sitting  instructions, ink, answers,  • Asking and
examinations.  marking, results, grades,  answering questions
• follows oral  aggregate, accurate, percent,  related to sitting
and written  candidate, cheat, malpractice,  examinations
instructions.  score, duration, examination,  • Writing
• reads and  leakage, work, pass,  compositions on
interprets texts  disqualify, fail, pass slip,  sitting examinations
related to sitting  success, certificate, division  • Conducting debates
examinations.  Language Structures  and quizzes on
• writes texts  • Whereas …  examination
related to sitting  Whereas many candidates  • role-playing
examinations.  passed, Okello failed.  on conducting
• … could …  examinations
Cheating could lead to  • Completing word
closure of the examination  puzzles
centre.
• … in spite of …
Aboke came for the
examination in spite of her
being sick.
• In spite …
In spite of her being
sick, Aboke came for the
examination.
• Despite …
Despite the fact that Zziwa
was late, she completed
her examination on time.
Grammar
Possessives e.g. their, my,
her, his
National Curriculum Development Centre
Guidance to the Teacher
• You should use learners’ experiences when teaching vocabulary
and structures for this topic.
• The suggested methods include: debates, quizzes, question and
answer, role-playing, dramatisation.
Suggested Competences for Assessment
The learner:
• responds to oral instructions appropriately.
• answers comprehension questions correctly.
• writes various texts on sitting examinations.
Term II$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P7$mw$, 2, 4, $mw$4$mw$, $mw$Electronic Media$mw$, null, $mw$Radio / Television; Other Electronic Media$mw$, 27, null, $mw$Topic 4: Electronic Media  27 Periods
Background
With the advancement of modern technology, learners need to be
equipped with language related to electronic media. This topic will enable
learners appreciate the electronic media in order to be able to use it easily
for accessing information. Electronic media includes the radio, television
and The Internet. The topic builds on what was covered in Primary Five
Topic 2: Print Media.
Learning Outcome
The learner uses knowledge and appropriate language to access and use
information on electronic media.
Life Skills and Indicators
• Coping with emotions
– Recognising emotions
– Identifying other people’s emotions
– Being sensitive about other people’s feelings
– Recognising causes for different emotions
– Making critical decisions for different emotions
• Creative thinking
– Logical reasoning  — Initiating new ideas
– Finding different ways of doing things
• Critical thinking
– Responding to questions appropriately
– Analysing statements
– Making the best use of the information available
– Selecting and evaluating information
• Effective communication
–  Logical flow of ideas  —  Articulation
–  Confidence
Values
• Sharing  •  Appreciation
• Independence
Sub-Topic 4A: Radio / Television
Competences  Content  Suggested Activities
The learner:  Vocabulary  • Using vocabulary
• uses vocabulary  programme, music,  and structures
related to radio/  announcements, knob,  appropriately
television.  volume, channel, speaker,  • Listening to and
• reads and interprets  aerial, guide, presenter,  interpreting texts on
information about  studio, advert, news,  radio/television
radio/television.  entertainment, broadcast,  • Summarising
• writes information  gospel, pop, talk show,  information about
about radio/  line-up, forecast, tune,  radio/television
television.  station  • role-playing and
Language Structures  dramatising about
• If + present simple +  radio/television
shall/will + infinitive  • Reading and
If you tune in to many  interpreting radio/
stations at 5.00pm,  television items like
you will be listening to  announcements,
soccer news.  adverts and news
• … and so …  • Writing and acting
Joan is a good presenter  dialogues on radio/
and so is Amina.  television
• I like ….  • Conducting talk
I like listening to gospel  shows
music.  • Writing news
• I don’t like …  articles, adverts and
I don’t like the new  announcements
programme.
Grammar
• If 1 conditional
• If 2 conditional
National Curriculum Development Centre
Guidance to the Teacher
• It is suggested that you use structures like “…prefer….” when
teaching vocabulary.
• You should endeavour to use real objects like radio in the
classroom situation.
• It is suggested that you use learners’ daily experiences about
radio/television.
• Revise tenses before teaching If 1 and If 2.
Suggested Competences for Assessment
The learner:
• shares experiences about radio/television.
• answers questions about radio/television.
• listens to various radio/television presenters.
Sub-Topic 4B: Other Electronic Media
Competences  Content  Suggested Activities
The learner:  Vocabulary  • Using vocabulary
• uses vocabulary  eject, on, off, aerial,  and structures
related to other  guide, studio, advert,  appropriately
electronic media.  entertainment, CD, player,  • Listening to and
• uses other  tape, recorder, disc, DVD,  interpreting
electronic media to  The Internet, video, tune,  texts about other
access information.  press, record, station,  electronic media
• reads and interprets  connect, extension cable,  • Summarising
information about  volume, compact, CD-ROM  information from
other electronic  Language Structures  other electronic
media.  • If + past simple +  media
• writes information  would/could verb  • role-playing
about other  – If I had a lot of money,  other media
electronic media.  I would record all the  presentations
gospel music on one  • Reading and
DVD.  interpreting other
– If I had a CD player, I  media items
would buy many CDs.  • Writing and acting
• … needn’t …  dialogues about
– You needn’t have  other electronic
switched off the DVD  media
because I was watching  • Writing guided
a nice film.  compositions
– She needn’t have bought
an empty CD because it
has no music.
• … and so …
– A CD should be kept
well and so should a
DVD.
Grammar
Reported speech
Guidance to the Teacher
• When teaching vocabulary, you should encourage learners to
come up with different types of recorders that they know, for
example, tape recorder, video recorder and camcorder.
• It is suggested that you use some known structures like ‘ ….
prefer …’ when teaching this vocabulary.
National Curriculum Development Centre
• It is suggested that you use the following methods: discussion,
observation, demonstration, field trips, research plenary
presentation and talk shows.
• You should endeavour to use real objects, where applicable,
and encourage learners to use their experiences.
Suggested Competences for Assessment
The learner:
• identifies a variety of other electronic media.
• names the different other electronic media.
• listens to and interprets various media items.
• recognises uses of various parts on a given electronic medium.$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P7$mw$, 2, 5, $mw$5$mw$, $mw$Rights, Responsibilities and Freedom$mw$, null, $mw$Animal Needs and Freedoms$mw$, 41, null, $mw$Topic 5: Rights, Responsibilities
and Freedom  41 Periods
Background
Child abuse is rampant in our communities. It is important that a learner is
aware of his/her rights and responsibilities in order to live harmoniously
with others. This topic is intended to equip the learner with language
related to the rights and responsibilities of children. It builds on what was
covered in Primary Two under Child Protection. It is important at this
level to emphasise rights and responsibilities. Animal freedom has also
been introduced so as to enable the learners make a comparison between
their rights and those of the animals. It is expected that through this topic,
learners will develop the awareness for the need to protect animals since
animals also have freedoms (rights) like children.
Learning Outcome
The learner uses the language related to rights and responsibilities
appropriately.
Life Skills and Indicators
• Effective communication
– Fluency  —  Confidence
– Articulation  —  Use of non-verbal
• Decision-making
– Acceptance  — Refusal
– Making choices  — Asking questions
– Telling consequences of their decisions
• Assertiveness
– Being open
– Listening and valuing what others say
– Expressing one’s point of view
– Volunteering
– Standing up for one’s rights
• Self-esteem
National Curriculum Development Centre
– Expressing likes and dislikes
– Self-appreciation
– Talking about self
• Problem-solving
– Taking a decision
– Evaluating facts
• Self-awareness
– Self-identification
– Caring for self
– Knowing one’s position and responsibility
• Friendship formation
–  Caring for others
–  Playing well with others
–  Using polite language
Values
• Appreciation
• Cooperation
• Sharing
• Responsibility
• Endurance
• Patience
• Trustworthiness
• Honesty
• Privacy
• Independence
• Sympathy
• Empathy
Sub-Topic 5A Children’s Rights and Responsibilities
Suggested
Competences  Content
Activities
The learner:  Vocabulary  • Using
• uses language  forced, freedom, rights, food,  vocabulary
related to  shelter, education, care,  and structures
rights and  clothing, medication, life, help,  appropriately
responsibilities.  properly, work, protection,  • Distinguishing
• identifies  attend, homework, obedient,  between
rights and  respect, refuse, report, peace,  rights and
responsibilities.  grow, clean, tidy, responsible,  responsibilities
• talks about  abuse, mistreatment, early  • Talking about
rights and  marriage, convict, imprison,  rights and
responsibilities.  innocent, sugar-daddy, sugar-  responsibilities
• reads and  mummy, dropout, labour,  • Answering
interprets  abortion, bad touches, chores  questions about
information  Language Structures  texts related
on rights and  to rights and
• … more interested in … than
responsibilities.  responsibilities
…
• writes texts  • Writing and
Girls are more interested in
related to  reciting poems
cooking than playing.
rights and  on rights and
• . … ought to …
responsibilities.  responsibilities
All children ought to go to
• Acting
school.
dialogues
• … in order to …
• Role-playing
You should always move in
rights and
groups in order to avoid child
responsibilities
abuse.
• Conducting
• … either … or …
debates on
• You either provide food
rights and
to your children or you risk
responsibilities
going to prison.
• Completing
• … is likely to …
word puzzles
• Making wrong friends is
likely to affect your studies.
Grammar
• Relative pronouns
• Future continuous
National Curriculum Development Centre
Guidance to the Teacher
• You should develop class norms from verbs presented as
vocabulary.
• Get adequate information on child rights and responsibilities
from community-based organisations.
• Let learners share experiences on their rights and responsibilities.
• It is suggested that you use the following methods: storytelling,
dramatisation, role-playing, talk shows, debates, discussion,
speeches and group presentations.
Suggested Competences for Assessment
The learner:
• identifies children’s rights and responsibilities.
• reads various texts on children’s rights and responsibilities.
• writes texts on children’s rights and responsibilities.
Sub-Topic 5B:  Animal Needs and Freedoms
Suggested
Competences  Content
Activities
The learner:  Vocabulary  • Using vocabulary
• uses languages  capture, poach, protect,  and structures
related to animal  captivity, freedom,  appropriately
freedom.  needs, reproduction,  • Role-playing animal
• identifies animal  responsibilities,  needs and freedom
freedoms and  insemination, discomfort,  • Reading passages
needs.  injury, secure, thirst,  and articles on
• talks about  hunger, hindrance,  animal needs and
animal needs and  natural, distress, frighten,  freedom
freedoms.  poacher, sanctuary  • Answering
• reads and interprets  Language Structures  questions about
information on  texts on animal
animal needs and  • Much as …  needs and freedom
freedoms.  Much as a cow is an  • Writing and reciting
• writes information  animal, it also needs  poems on animal
related to animal  protection.  needs and freedom
needs and  • … need not have …  • Acting dialogues
freedoms.  Obbo need not have  and plays on animal
tied his goat on the  needs and freedom
motorcycle carrier.  • Conducting debates
• Whereas …  about animal needs
Whereas people want  and freedom
their rights, they do  • Completing
not respect animal  abbreviations and
freedoms.  acronyms on animal
Grammar  welfare
• Formation of nouns
from verbs
• Abbreviations and
acronyms related to
animal welfare
• Past perfect tense
National Curriculum Development Centre
Guidance to the Teacher
• Teach this sub-topic in relation to what was taught in P6 Topic
4D under Keeping Animals.
• Teach abbreviations and acronyms related to animal welfare,
for example,
–WSPA  World Society for the Protection of Animals
–USPA  Uganda Society for the Protection of Animals
–UWEC  Uganda Wildlife Education Centre
–UWA  Uganda Wildlife Authority
–WCU  Wildlife Clubs of Uganda
–ABS  Animal Behaviour Society
–ADI  Animal Defenders International
–AVAR  Association of Veterinarians for Animal
Rights
– ASAB  Association for the Study of Animal Behaviour
– CAPS  Captive Animals Protection Society
• Get adequate information on animal welfare from veterinarians
around.
• Guide learners to share experiences on instances where animal
freedoms have been abused.
• You are advised to help learners develop a spirit of providing
for animal needs.
Suggested Competences for Assessment
The learner:
• pronounces vocabulary appropriately.
• constructs sentences using vocabulary on animal needs and
freedoms.
• reads various texts on animal needs and freedom.
• writes texts on animal needs and freedom.
Term III$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P7$mw$, 3, 6, $mw$6$mw$, $mw$Environmental Protection$mw$, null, $mw$Importance of Environmental Protection; Ways of Protecting the Environment$mw$, null, null, $mw$Topic 6: Environmental Protection
25 Periods
Background
In this era where environmental degradation is rampant the learners
need to be informed of the need to protect the environment. This topic is
intended to provide learners with the language related to the protection
of the environment while equipping them with knowledge and the skills
so as to appreciate and protect it. It builds on what was covered in P1, P2,
P3 Thematic Curriculum and P5 Integrated Science in the theme “Our
Environment”.
Learning Outcome
The learner uses the appropriate language and appreciates and protects
the environment.
Life Skills and Indicators
• Decision-making
– Acceptance  — Refusal
– Making a choice  — Asking questions
– Giving instructions
– Telling consequences of their decisions
• Problem-solving
– Identifying different strategies
• Creative thinking
– Logical reasoning  —  Initiating new ideas
– Innovativeness  —  Finding different ways of doing
things
• Effective communication
–  Articulation  —  Logical flow of ideas
–  Audibility
Values
• Appreciation  •  Care
• Love  •  Responsibility
Sub-Topic 6A: Importance of Environmental Protection
Suggested
Competences  Content
Activities
The learner: -  Vocabulary  • Using vocabulary
• identifies activities that  pollution, garbage,  and structures
affect the environment.  refuse, erosion, drought,  appropriately
• explains the  floods, storms, source,  • Talking about
importance of  raw materials, habitat,  the importance
protecting the  flora, fauna, manure,  of environmental
environment.  drainage, conserve,  protection
• reads and interprets  conservation, smoking,  • Acting dialogues
information on  burning, over grazing  on environmental
the importance  Language Structures  protection
of environmental  • We must … to …  • Reading, writing
protection.  We must protect our  and reciting
• writes texts related  environment to have  poems correctly
to environmental  rain.  • Reading texts
protection.  • … so …  and answering
Our well was polluted  questions on
so we did not have  importance of
clean water.  environmental
• Since …  protection
Since the forests have  • Completing word
been cut, we shall  puzzles and other
have no rain!  spelling exercises
• … since …  correctly
We shall have no rain  • Conducting
since the forests have  debates
been cut.  and quizzes
Grammar  appropriately
Abstract nouns  • Writing and
singing songs on
environmental
protection.
National Curriculum Development Centre
Guidance to the Teacher
• It is important that in the process of teaching, you use learners’
experiences on the importance of environmental protection.
• The suggested methods include; field visits, projects, discussion,
debates, dramatisation, storytelling, quizzes and debating.
• Encourage learners to display messages about the importance
of environmental protection.
Suggested Competences for Assessment
The learner:
• makes oral statements with appropriate stress and intonation.
• lists practices that hinder environmental protection.
• reads texts about the importance of environmental protection.
• writes articles aimed at environmental protection.
Sub-Topic 6B: Ways of Protecting the Environment
Competences  Content  Suggested Activities
The learner:  Vocabulary  • Using vocabulary and
• identifies  refuse, erosion, terraces,  structures appropriately
activities that  crop rotation, mulching,  • Talking about measures
conserve the  dumping, pollute,  that can be used to
environment.  conserve, erode, reserve,  protect the environment
• talks about  degrade, dustbin,  • Acting dialogues
measures of  dispose, incinerator,  on environmental
protecting the  waste basket  protection
environment  Language Structures  • Reading, writing and
• explains the  • If we don’t …  reciting poems correctly
importance of  If we don’t build  • Writing guided
protecting the  terraces, the soil will  compositions correctly
environment.  erode.  • Reading texts and
• reads information  • If …  answering questions on
on environmental  If we had not cut  ways of protecting the
protection.  down all the trees  environment.
• writes texts  we would have had  • Completing word
related to  more rain.  puzzles and other
environmental  • … as well as …  spelling exercises
protection.  Bush burning as  correctly
well as over grazing  • Writing articles
cause environmental  and messages on
degradation.  environmental
• … had to …  protection
We had to build  • Conducting debates and
terraces in order to  quizzes appropriately
protect our soil.  • Writing and singing
songs on ways
Grammar  of protecting the
Abstract nouns (e.g.  environment
beauty, conservation,
protection, pollution)
• If 1
• If 3
National Curriculum Development Centre
Guidance to the Teacher
• It is important that in the process of teaching, you use learners’
experiences on environmental protection.
• The suggested methods include field visits, projects, discussion,
debates, dramatisation, storytelling, quizzes and debating.
• Encourage learners to carry out activities like displaying
messages on ways of protecting the environment.
Suggested Competences for Assessment
The learner:
• makes oral statements with appropriate stress and intonation.
• lists practices that protect the environment.
• reads texts about ways of protecting the environment.
• writes articles aimed at protecting the environment.$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P7$mw$, 3, 7, $mw$7$mw$, $mw$Ceremonies$mw$, null, $mw$Marriage; Funeral$mw$, 47, null, $mw$Topic 7: Ceremonies  47 Periods
Background
Culture is an element of social identity, so the learners need to appreciate
their varied cultures. This topic which is divided into two sub-topics will
enable the learner develop and use appropriate language related to some
cultural ceremonies. It builds on what was covered in P5 under the topic:
Culture.
Learning Outcome
The learner appreciates and uses appropriate language related to different
ceremonies.
Life Skills and Indicators
• Effective communication
– Fluency  —  Confidence
– Articulation  —  Logical reasoning
• Interpersonal relationships
– Interacting freely with others
– Forgiving others
• Self-awareness
– Self-identification  —  Talking about one’s culture
– Caring for oneself  —  Self evaluation
• Coping with emotions
– Identifying other people’s emotions
– Being sensitive about other people’s feeling
– Making critical decisions for different emotions
– Recognising causes for different emotions
• Assertiveness
–  Being open  —  Giving reasons for action
–  Listening and valuing others
Values
• Respect  •  Appreciation
Sub-topic 7A: Marriage
Suggested
Competences  Content
Activities
The learner:  Vocabulary  • Using vocabulary
• describes a  marriage, religious  and structures
given ceremony.  marriage, cultural marriage,  appropriately
• listens and  state marriage, baptism,  • Listening to and
responds to  confirmation, introduction,  telling stories
given extracts.  wedding, engagement,  about different
• uses language  function, couple, spouse,  ceremonies
appropriate  bride, bridegroom, maid,  • Spelling words
to specific  matron, best-man, fiancé, ring,  correctly
ceremonies.  bouquet, certificate, saloon,  • Reading texts
• writes plays  bridal gown, bridesmaids,  on different
on different  marry, bridal, refreshments,  ceremonies
cultural settings.  bride price, dowry  • Writing and
acting plays on
Language Structures  different marriage
• Use of relative pronouns  ceremonies
The woman who was the  • Writing stories
bride is my aunt.  on real and
• Neither … nor …  imaginary marriage
Neither my aunt nor my  ceremonies
uncle attended the burial.  • Writing and acting
• Both … and …  conversations on
Both the President and the  different marriage
Prime Minister attended  ceremonies
the wedding.  • Writing and singing
• … prefer …  songs on marriage
Most couples prefer having  ceremonies
a religious marriage to a  • Writing a guided
state one.  composition
Grammar  on marriage
• Formation of adjectives  ceremonies
• Relative pronouns (who,
where, and which)
• Past perfect tense
• Future perfect tense
Guidance to the Teacher
• Let learners share experiences on different marriage
ceremonies.
• It is suggested that you use the following methods:
dramatisation, demonstration, question and answer, group
discussion, storytelling, recitation and field trips.
Suggested Competences for Assessment
The learner:
–  narrates the order of various marriage events.
–  reads texts related to different marriage ceremonies.
–  writes texts related to different marriage ceremonies.
Sub Topic 7B: Funeral
Competences  Content  Suggested Activities
The learner:  Vocabulary  • Using vocabulary
• describes a burial  burial, funeral rites,  and structures
ceremony.  widow, widower,  appropriately
• listens and responds  orphan, mourner, a  • Listening to and
to given extracts.  will, condolences, pay  telling stories about
• uses language  respect, coffin, back  funerals
appropriate to  cloth, funeral services,  • Spelling words
funerals.  mourn, shroud, state  correctly
• writes a play on a  funeral, heir, heiress,  • Reading texts on
funeral ceremony.  ancestral grounds,  funeral ceremonies
cremate, grave  • Writing and acting
plays on funerals
Language Structures  • Writing and acting
• Despite the fact that  conversations
…  • Writing guided
Despite the fact  compositions about
that Abdul was  funerals
a rich man, he
was buried in two
shrouds.
• Emphatic pronoun
He was asked
to read a few
condolence
messages.
• … often…
I often dream about
dead relatives.
Grammar
The use of:
• Emphatic pronouns
• Adjectives of
number (few)
Guidance to the Teacher
• Share experiences with learners on funerals.
• Take caution when handling this topic as many of the learners
could remember their sad experiences and hence interrupt the
lesson flow.
• You may use real objects where applicable.
Suggested Competences for Assessment
The learner:
• talks about different funeral ceremonies using appropriate
words and gestures.
• reads texts related to different funeral ceremonies.
• writes texts related to different funeral ceremonies.$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P7$mw$, 1, 1, $mw$1$mw$, $mw$Muscular – Skeletal System$mw$, null, null, null, null, $mw$Topic 1: Muscular – Skeletal System
24 Periods
Background
Learners already have some basic knowledge about major organs and
other systems of the body. This topic describes different bones and
muscles and how they work to aid movement. The skeleton provides
a structure upon which flesh is attached and gives shape to the body.
This topic is an overflow from P4 Term II. It is developed from learners’
knowledge of the parts of the body.
Learning Outcomes
The learner:
–  develops appreciation for the human body as a system of
muscles and bones.
–  develops knowledge and skills for maintaining the body as
a system.
Life Skills
• Problem-solving  •  Critical thinking
• Creative thinking  •  Self-awareness
• Empathy
Values
• Taking decisions
• Making right choices
• Appreciation
• Concern
• Care
• Acceptance
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner:  The learner:
• identifies  • names the  Muscular – skeletal  • Making
different bones  different  system:  observations
and muscles  bones and  • Structure of  on real or
of the human  muscles of  human skeleton  models
body.  the human • Names of  of human
• identifies  body.  different bones  bones
different joints • reads  • Joints:  • Naming
found in the  words,  – Movable joints  different
human body.  sentences  (hinge, ball and  bones and
• discusses  and stories  socket, pivot and  muscles of
functions of  about  gliding joints)  the human
the muscular  muscles  – Immovable  body
skeletal  and joints  joints (skull)  • Matching
system.  of the  • Muscles:  different
• states diseases  body.  – Voluntary  bones with
and disorders  • recites a  muscles  body parts
of bones,  poem on  – Involuntary  and movable
muscles and  diseases  muscles  joints of the
the system.  and  • Functions of the  human body
• explains ways  disorders  system  • Drawing and
of preventing  of muscles • Diseases and  labelling the
skeletal and  and bones.  disorders of  structure
muscular  • writes  bones, muscles  of a human
diseases.  guided  and the skeletal  skeleton
• demonstrates  notes on  system  • Modelling
correct body  the system. • Prevention of  the human
postures .  • draws and  the diseases and  skeleton
• describes good  labels the  disorders of  • Reading
health habits  structure of  bones, muscles  stories about
for the system.  the skeletal  and the system  muscles and
• draws and  system and • Importance of  joints of the
labels the  voluntary  correct posture  body
skeleton and  muscles.  • Health habits  • Describing
voluntary  that help to keep  bone-related
muscles.  the system in a  diseases and
healthy working  disorders
condition
National Curriculum Development Centre
Guidance to the Teacher
• Emphasise activities and practices that can keep the body
systems in a healthy working condition.
• Guide learners to relate the names of body structures to the
parts of their own body which they learnt in P2 and P4 classes.
• Guide learners to discuss the uses of the different parts of the
body.
• Let learners name the bones which help the different parts of
their body to move.
Suggested Competences for Assessment
The learner:
• names different bones and muscles of the human body.
• explains functions of the muscular skeletal system.
• models the human skeleton.
• uses observation to describe different bones of the human body.
Theme: Matter and Energy$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P7$mw$, 1, 2, $mw$2$mw$, $mw$Electricity and Magnetism$mw$, null, null, null, null, $mw$Topic 2: Electricity and Magnetism
24 Periods
Background
Electricity and magnetism are essential aspects of science and technology.
There are many electric equipments around us which should be used to
provide interactions with common materials. Electricity is a key source
of energy for industries, home and the modern world of work. This topic
has been retained in P7 Term I. This topic is only tackled in this class. It
requires a diligent approach.
Learning Outcomes
The learner:
–  appreciates the importance of electricity and magnetism in
the modern world of work.
–  develops the necessary scientific knowledge, principles and
skills to solve problems related to electricity and magnetism.
Life Skills
• Problem-solving
• Critical thinking
• Creative thinking
• Decision-making
• Effective communication
Values
• Logic
• Taking decisions
• Making right choices
• Confidence
• Responsibility
National Curriculum Development Centre
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner:  The learner:
• identifies  • names  Electricity:  • Assembling
sources and  different  • What it is  an electric
types of  parts of  – Electricity as a  circuit and
electricity.  an electric  form of energy  electric bell
• experiments  circuit  – Types of  • Naming
with static  • reads  electricity  the parts of
electricity.  words and  (current, static)  an electric
• draws and  sentences on  • Sources of  circuit
labels the  electricity  electricity  • Generating
parts of  and  – The dry cell  static
electric  magnetism.  • Conductors and  electricity
circuit.  • writes  insulators  • Making
• discusses the  words,  • Electric circuits  temporary
importance  sentences  (fuse, switch,  magnets
of electricity  and short  bulb)  • Drawing
in solving  stories about  • Short circuits,  and
day-to-day  electricity  causes and how to  labelling
problems.  and  avoid them  electric
• discusses  magnetism  • Importance of  circuits
the dangers  in the  electricity in  and ways
and safety  modern  solving everyday  of making
precautions  world of  problems  temporary
in handling  work.  • Safety precautions  magnet
electricity  in handling
and electrical  electricity
appliances.  and electrical
appliances
Subject  Language  Suggested
Content
Competences  Competences  Activities
• identifies  • draws and  Magnetism  • Drawing
natural and  labels the  • Magnets:  and locating
artificial  electric bell  – Magnetic  an electric
magnets.  and ways  materials  bell
• demonstrates  of making  – Properties of  • Generating
ways of  temporary  magnets  electricity
making  magnets.  • Types of magnets:  using a
temporary  – Natural magnets  dynamo
magnets.  (Lodestone and  • Reading
• discusses  Magnetite)  and writing
electricity  – Permanent  words,
and  magnets  sentences
magnetism in  • Making  and short
the modern  temporary  stories about
world of  magnets  electricity
work.  • Electro magnets:  and
• discusses  – Electric bell  magnetism
the process  • Electricity and  in the
involved in  magnetism in the  modern
generation  modern world of  world of
of electricity  work  work
using a  • Generating
dynamo.  electricity using a
dynamo
Guidance to the Teacher
• Emphasise the importance of a magnet in the modern world of
work with heavy use of electronics.
• Prepare learners and guide them to handle electricity and
electric appliances safely.
• Use the commonly available materials to help your learners do
experiments on static electricity, electric circuits and to examine
parts of an electric bulb, bell and switch.
• Demonstrate to your learners how electricity can be used
to make magnets and how magnets can be used to produce
electricity.
National Curriculum Development Centre
• Lead learners to design and construct simple electrical devices
such as electric bells and a model of a traffic light system.
• Help learners to appreciate the role of electricity as a form of
energy.
Suggested Competences for Assessment
The learner:
• names the parts of an electric circuit.
• connects a simple electric circuit.
• takes safety precautions on dangers of electricity.
• makes magnets using different methods.
• explains the importance of electricity in solving everyday
problems.
• draws and labels ways of making temporary magnets.
Theme: The Environment$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P7$mw$, 1, 3, $mw$3$mw$, $mw$Energy Resources in the Environment$mw$, null, null, 12, null, $mw$Topic 3: Energy Resources in the
Environment  12 Periods
Background
There are many energy resources in the environment. Your learners
have had experiences and lessons on various aspects of the environment.
Links within the different aspects should be used to develop knowledge
of energy resources and how people can utilise them. In this topic, you
need to guide the learners to identify energy resources and their sources.
This topic should be approached practically and this involves use of such
energy brought out as examples.
Let learners carry out simple practical work like using steam to drive a
propeller, producing biogas from animal waste and plant residues and
making solar equipment. You can organise trips to different places where
energy is being generated and used. Even the school kitchen uses energy
for cooking. This topic has been retained in P7 Term I.
Learning Outcomes
The learner:
–  develops awareness of different energy resources existing
in the environment and their use.
–  develops a sense of respect for the environment as a resource
base.
Life Skills
• Critical thinking  •  Decision-making
• Creative thinking  •  Effective communication
Values
• Logic  •  Confidence
• Taking right decisions  •  Making right choices
• Appreciation
• Care
National Curriculum Development Centre
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner:  The learner:  • Energy resources
• names  • writes short  and their sources  • Naming
different  descriptions  – The sun as a  different
energy  on energy  major source of  energy
resources and  resources  energy in the  resources and
their sources.  and sources.  environment  their sources
• discusses the  • reads  (solar energy)  • Experimenting
importance  words and  – Energy resources  on steam and
of different  sentences  from water  propeller
energy  about energy  (hydro, steam  • Drawing bio
resources  resources  engines and tidal  gas digester
to people  and their  energy)  • Writing a story
and the  sources.  – Energy resources  about coal and
environment.  • writes a  from fossil  petroleum
• carries out  story about  fuels (coal and  • Producing
simple  coal and  petroleum)  biogas from
experiments  petroleum.  – Energy resources  animal waste
using energy  • Draws  from plants (bio  and plant
from wind or  and labels  fuel, wood fuel,  residues
steam.  a biogas  food and biogas  (project)
• describes how  digester.  from plant  • Making solar
to make a:  • writes steps/  residues)  equipment
– biogas  procedures  – Energy resources  (project)
digester  of making  from animals:
– solar  a biogas  (animal energy
equipment  digester  and biogas from
• initiates  • writing steps  animal wastes)
activities  for setting  – Energy resources
which cause  up solar  from wind (wind
safe and  equipment.  energy)
sustainable  – Importance of
way of using  energy resources
energy.
Guidance to the Teacher
• Clearly differentiate between resources and sources.
• It is important to lead the learners through simple projects where
applicable. The project work may include a resource availability
survey and writing on the resources which are found in the
school surrounding. It may also include working with Art and
Technology to produce articles by utilising resources like solar
energy and water.
Suggested Competences for Assessment
The learner:
• names different energy resources and their sources.
• discusses the importance of different energy resources to people
and the environment.
• describes the contribution of wind to available energy resources.
• sets up an experiment to demonstrate the use of wind, steam
and solar sources of energy.
Term II
Theme: Matter Energy$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P7$mw$, 2, 4, $mw$4$mw$, $mw$Simple Machines and Friction$mw$, null, null, null, null, $mw$Topic 4: Simple Machines and Friction
24 Periods
Background
Machines are very important in our day-to-day life. Examples of simple
machines include tools we use at home, in carpentry workshops, repair
garages and in other activities. Sometimes learners use tools without
knowing they are the simple machines referred to in this topic. Guide
learners to acquire knowledge on how simple machines operate. Where
possible, organise out of class visits for pupils to sites where machines are
in use. This topic was formerly in P7 Term III. The existing textbooks will
therefore be useful in teaching this topic.
Learning Outcomes
The learner:
–  appreciates the importance of machines in everyday life
situations.
–  develops the capacity to simplify work by using knowledge and
principles to make and use simple machines.
Life Skills
• Decision-making
• Critical thinking
• Effective communication
• Problem-solving
Values
• Fluency
• Appreciation
• Responsibility
• Care
• Taking decisions
• Making right choices
National Curriculum Development Centre
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner:  The learner:  Friction:  • Carrying out
• states the  • listens to  – What it is  experiments
meaning of  stories  – Friction as a  on things that
friction.  about the  useful force  usually wear
• investigates  effects of  – How to  out due to
effects of friction  friction on  increase  friction
on matter.  matter.  friction  • Setting
• states the  • describes  – Friction as a  experiments
importance of  the different  nuisance force  which
friction.  ways  – How friction  illustrate ways
• states the effects  friction can  can be reduced  of increasing
of friction on  be increased  • Simple  and reducing
matter.  or reduced.  machines  friction
• describes simple • reads  – What they are  • Experimenting
machines.  words,  – The principle  with different
• observes how  sentences  of moments  simple
different simple  and stories  – Mechanical  machines to
machines work.  about  advantage of  illustrate how
• describes  frictional  machines  they work
different classes  force and  • Levers  • Calculating
of levers.  how simple  – What they are  Mechanical
• models simple  machines  – Parts of a lever  Advantage of
machines using  operate.  – Classes of  machines
local materials.  • writes  levers  • Identifying
• carries out  words,  • The inclined  different
experiments  sentences  plane (slope/  classes of
with different  and stories  ramp)  levers
simple  about  • Wedges  • Calculating
machines.  simple  (double and  simple
• describes the  machines.  inclined planes)  problems on
effect of force on • draws  • Screws  moment (with
a lever.  and labels  – Nature of  one force on
• demonstrate  diagrams to  screws  either side of
how an inclined  show parts  – Uses of screws  the pivot)
plane works.  of a lever,  • Drawing
• carries out  ramps,  and labelling
practical uses of  wedges,  simple
wedges.  screws,  machines
wheels and
axles.
Subject  Language  Suggested
Content
Competences  Competences  Activities
• calculates  • Pulleys  • Writing
mechanical  – Single fixed  words,
advantage (MA)  – Single movable  sentences
of machines.  – One fixed and  and stories
• describes what  one movable  about simple
screws are and  pulley  machines
how they work.  working  • Making and
• experiments  together  mounting
with different  • Wheels and  simple pulleys
types of pulleys.  axles  • Modelling
– Examples  simple
– How they  machines
work  using local
materials
Guidance to the Teacher
• Ensure that you have the necessary materials, simple tools and
equipment to enable you and your class carry out experiments
on simple machines. During the experiments, ensure the safety
of for your learners.
• Encourage learners to have hands-on activities in all class
experiments involving simple machines.
• Work with your learners on a project which demonstrates the
working of a given simple machine.
• Guide learners to investigate the different types of simple
machines such as levers, inclined screws, wheels and axles and
pulleys.
• Encourage them to make simple machines from local materials.
National Curriculum Development Centre
Suggested Competences for Assessment
The learner:
• sets experiments, observes and reports on the working of
different simple machines.
• carries out experiments to illustrate how friction can be reduced
or increased.
• describes the different ways friction can be increased or reduced.
• groups the levers under their different classes.
• draws and labels different simple machines.
Theme: Human Body$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P7$mw$, 2, 5, $mw$5$mw$, $mw$Excretory System$mw$, null, null, 18, null, $mw$Topic 5: Excretory System  18 Periods
Background
Learners already have some basic knowledge about external parts of
the human body as well as the major organs and the circulatory systems
of the body. The excretory system involves a number of organs like the
kidney, skin and lungs which have specialised structures. When the
different body systems work, some materials are used up and the body
produces waste materials. The waste materials need to be removed from
the body. The waste materials need to be removed from the tissues in the
body through the excretory system. The removal of wastes from the body
is facilitated by our good health habits. This topic has been retained in P7
Term II of the previous syllabus.
Learning Outcomes
The learner:
–  appreciates the importance of the excretory system to people.
–  acquires the necessary scientific knowledge, principles and skills
for maintaining the efficiency of the system.
Life Skills
• Critical thinking  •  Self-awareness
• Problem-solving  •  Decision-making
• Empathy
Values
• Responsibility  •  Logic
• Taking decisions  •  Concern
• Care  •  Acceptance
• Sympathy
National Curriculum Development Centre
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner:  The learner:
• describes  • names the  • Excretion:  • Naming the
excretion.  excretory  – What it is  excretory
• names  organs in the  • Excretory organs  organs
different  human body.  • The human skin  • Describing the
excretory  • acts a  – Diseases and  functions of
organs in the  dialogue  disorders of the  each excretory
human body.  on how  human skin  organ
• describes the  the system  – Structure,  • Acting a
functions of  works.  function and  dialogue on
the excretory  • reads words,  care  how the system
organs in  sentences and  • The urinary  works
human beings.  stories about  system (kidneys,  • Drawing and
• names  the excretory  ureter and  labelling the
diseases and  system.  urinary bladder)  excretory
disorders of  • draws and  – Structures,  organs
the excretory  labels the  functions and  • Modelling
organs in the  excretory  care  structures of
human body.  organs.  – Diseases and  the urinary
• practices  • writes brief  disorders of the  system
correct ways  notes on  kidney and the  • Naming
of keeping  excretory  urinary system  diseases and
the excretory  organs and  • The lungs as  disorders of
system  how the  excretory organs  the excretory
healthy.  excretory  – Structure,  system
• makes  system  function and  • Discussing
comparisons  works.  care  ways of
between the  – Diseases and  keeping the
excretory  disorders of the  excretory
system and  lungs  system healthy
other natural  • Good health
environment  habits for proper
or man-made  functioning of
systems.  the system
Guidance to the Teacher
• Guide learners through what they learnt in earlier classes about
parts of the body. Guide them to relate this topic to other topics
such as respiratory and circulatory systems which they learnt
in P6. The diseases related to the organs of the excretory system
should be adequately covered.
Resource persons should be invited to talk to learners about how
to care for different organs and some of the diseases which affect
them.
• Help the learners to appreciate the practices that keep the
excretory systems healthy.
• Work with your learners to model some of the excretory organs.
• Help learners to relate the excretory system to diseases
particularly the Sexually Transmitted Infections (STIs) and
communicable diseases.
Suggested Competences for Assessment
The learner:
• names the different organs of the excretory system.
• describes the functions of the different organs of the excretory
system.
• draws and labels the different organs of the excretory system.
• makes models of the kidneys, skin and urinary organs.
Theme: Matter and Energy$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P7$mw$, 2, 6, $mw$6$mw$, $mw$Light Energy$mw$, null, null, 18, null, $mw$Topic 6: Light Energy  18 Periods
Background
Learners were introduced to different forms of energy in P5 Term I. They
have also learnt about energy resources, the environment, magnetism
and simple machines, all of which are related to this topic. Light is a
natural energy which comes from the sun. It enables us to see things;
enables plants to manufacture food and natural life to continue. When
light interacts with other things in nature, some natural phenomena, like
a rainbow, are seen. At this stage, you should consider a human eye as an
optical organ. This topic was in P7 Term II and it has been retained.
Learning Outcomes
The learner:
–  appreciates the importance of light as a form of energy in nature.
–  develops the necessary scientific knowledge, principles and
skills to solve problems related to light in real-life situations.
Life Skills
• Critical thinking
• Effective communication
• Decision-making
• Problem-solving
• Empathy
Values
• Logic
• Fluency
• Taking decisions
• Making right choices
• Responsibility
• Sympathy
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner:  The learner:  • Light  • Naming
• names  • names  – What it is  sources of light
sources of  sources of  • Light as a form of  • Investigating
light.  light.  energy:  how light
• experiments  • reads  – Natural and artificial  travels
to investigate  words,  sources of light  • Observing
how light  sentences  • How light travels:  images formed
travels.  and stories  – Rays of beams of  by plane
• uses  about light,  light  mirrors and
experiment  optical  • Importance of light in  in pin hole
results to  instruments  the environment  camera
describe  and the eye.  • Effects of different  • Calculating
the effects  • draws  materials on light:  simple
of different  and labels  – Transparent  problems on
materials on  optical  – Translucent  reflection
light.  instruments,  – Opaque  • Making
• investigates  the human  • Shadows:  models of pin
the behaviour  eye and its  – Eclipses (solar and  hole and lens
of light when  defects.  lunar)  cameras and
it interacts  • acts a  – Pin hole camera  the eye
with different  dialogue on  • Reflection:  • Acting a
surfaces and  the rainbow.  – What it is  dialogue on
objects.  • writes  – Laws of reflection  the rainbow
• describes  a brief  – Types of reflection  •
how different  description  – Characteristics of
shadows  on the  images formed by
are formed  interaction  plane mirrors
(eclipses and  between  – Periscope
images).  light and  • Pin-hole camera:
• states the  different  – Characteristics of
laws of  sources.  images formed with
reflection.  pin-hole camera
• calculates
simple
problems on
reflection.
National Curriculum Development Centre
Subject  Language  Suggested
Content
Competences  Competences  Activities
• describes  • Refraction  • Drawing
images  – What it is  and labelling
formed  – Principle of  optical
by plane  refraction  instruments,
mirrors.  – Effects of refraction  the human eye
• explains how  – Refraction through  and its defects
rainbows are  glass, prism,  • Reading
formed.  spectrum  words,
• carries out  – Roygbiv  sentences and
experiments  – Dispersion of light  stories about
to investigate  • The rainbow  light, optical
the effects  – Refraction through  instruments
of lenses on  a rectangular glass  and the eye
beams of  prism  • Investigating
light.   Lenses  formation of a
• Names  – Types  spectrum
parts of lens  – Effects of lenses on  • Investigating
camera  beams of light  formation of
• describes the  – The magnifying  shadows
working of  glass  • Investigating
the human  – The lens camera  effects of lenses
eye as an  – Parts of the camera  on beams of
optical organ.  and their functions  light
• describes  – Characteristics of  • Comparing the
the different  images formed by  human eye and
human  the lens camera  the lens camera
eye defects  • The human eye  • Making a
and their  – Structure  model of a
corrections.  – Parts and functions  periscope
• practices the  – Characteristics of
correct care  images formed by
of the human  the eye
eye.  – Comparison of the
• makes  eye and the lens
models of  camera
a pin-hole  – Eye defects and their
camera,  correction
periscope,   Diseases and
lens camera  disorders of the
and the eye.  human eye:
– care for the human
eye
Guidance to the Teacher
• Guide learners to understand that light is a very essential
natural form of energy. We need it in our day-to-day life.
• This topic has two major parts namely light and organs of
the body which respond to it. Guide learners systematically
through the different behaviour of light when it interacts with
different materials, and different instruments which make use
of light energy. Bring out eye structures and how they relate to
light energy in the functioning of the eye.
• Make a clear difference between reflection and refraction.
• Emphasise principles related to light when it interacts with
different objects and surfaces.
• Make frequent references to life situations on the application of
light.
• Work with your learners to construct and produce simple
equipment which functions with light energy.
• Build on what they learnt in order to introduce light as a form
of energy.
• Bring out the relationships between angles of incidence and
reflection.
• Guide learners to understand the principle of reflection and
refraction.
• Let the learners construct pinhole cameras, periscopes and
model lens cameras.
Suggested Competences for Assessment
The learner:
• carries out experiments involving light.
• names sources of light.
• describes effects of light on different materials.
• draws and labels the structure of the human eye.
• makes models of the eye indicating different structures.
• explains clearly natural phenomena involving light energy.
Term III
Theme: The Environment$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P7$mw$, 3, 7, $mw$7$mw$, $mw$Interdependence of things in the Environment$mw$, null, null, 24, null, $mw$Topic 7: Interdependence of things in the
Environment  24 Periods
Background
Animals, plants and other things in the environment need each other
for survival. Energy which is important in life needs to flow from one
thing of nature to another. Some living things feed on others while some
offer support to others. Living things benefit from one another. This topic
discusses the ways things in the environment benefit from each other.
This topic was an overflow from P4 Term I and was merged with Agro-
Forestry from P7 Term II.
Learning Outcomes
The learner:
– develops an understanding of the interdependence of things in
the environment.
– appreciates the co-existence of things in the environment.
Life Skills
• Critical thinking
• Effective communication
• Self-awareness
• Decision-making
• Problem-solving
• Empathy
Values
• Care  •  Responsibility
• Concern  •  Fluency
• Sharing  •  Appreciation
National Curriculum Development Centre
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner:  The learner:
• names the  • names  • Components of  • Naming
components  components  the environment  components of
of the  of the  (plants, animals,  the environment
environment.  environment.  water bodies,  • Describing
• describes  • reads words,  air, soils)  how the
how the  sentences and  • Interdependence  components of
components of  stories about  of plants and  the environment
the environment  components  animals  benefit from
benefit from  of the  – Animals  each other
each other.  environment.  depend on  • Discussing the
• describes ways  • acts a  plants  importance of
of caring for  dialogue  – Animals  agro-forestry
animals.  about the  depend on  • Describing
• discusses the  components  other animals  how to start
importance of  of the  – Plants depend  and manage a
agro-forestry.  environment  on animals  school or home
• starts and  and on agro-  – Plants depend  woodlot project
manages a  forestry.  on other plants  • Practising
school/home  • Interdependence  different
woodlot project.  of living things  correct ways of
and non-living  harvesting trees
things:  in agro-forestry
– Animals
depend on non-
living things
(air, water, soil)
– Plants depend
on non-living
things (air,
water, soil)
– Non-living
things benefit
from living
things
Subject  Language  Suggested
Content
Competences  Competences  Activities
• practices correct  • writes words,  • Agro-forestry:  • Acting a
record keeping.  sentences and  – What agro-  dialogue
• initiates  stories about  forestry is  about the
experiments  components  – Growing crops  components of
to illustrate  of the  and trees  the environment
interdependence  environment  together  and on agro-
of the different  and agro  – Rearing animals  forestry
things in the  forestry.  and growing  • Writing words,
environment.  crops on the  sentences and
same farm  stories about
– Rearing and  components of
caring for  the environment
animals,  and agro-
growing crops  forestry
and trees on the  • Carrying out
same farm  experiments on
– Importance of  interdependence
agro forestry  in the
– Care for trees in  environment
agro-forestry
– Proper
harvesting
of trees in
agro-forestry
(pollarding,
coppicing and
lopping)
• Starting and
managing a
school/home
woodlot project
• Record keeping
National Curriculum Development Centre
Guidance to the Teacher
• Encourage learners to explore the environment so as to enrich
the content with suitable relevant examples.
• Encourage learners to carry out school/home based projects.
• Initiate and maintain a tree and crop growing project in which
learners can participate. Help learners to go through the
planning process.
• Guide learners through a variety of games, songs and visits to
learning sites to learn about interdependence in nature.
• Guide learners to name different components of the environment
and explain how these components depend on each other.
• Help the learner to appreciate the existence of other things so
that he/she becomes responsible to protect the environment.
• Give guidelines which will help learners to appreciate the
importance of growing trees, crops and rearing animals on the
same piece of land.
• Develop skills of protecting and conserving the environment.
Suggest Competences for Assessment
The learner:
• names the components of the environment.
• suggests ways by which animals benefit from plants.
• discusses the importance of agro-forestry.
• writes brief notes on interrelatedness among the components of
environment.
• explains the energy flow among living things.
Theme: The Community, Population and
Family Life$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P7$mw$, 3, 8, $mw$8$mw$, $mw$Population and Health$mw$, null, null, 24, null, $mw$Topic 8: Population and Health  24 Periods
Background
Learners have been introduced to Primary Health Care, its principles,
elements and activities in previous classes. They have also learnt about
the elements of population and health in Primary Six. This topic is
basically on social problems people in a community may face. Although
the information in textbooks is useful, lessons must be drawn from
examples existing in a given community.
In this topic, involve learners in community health activities which will
enable them use the knowledge they have so far gained. This topic has
content which was an overflow from P5 Terms II and III and has been
merged with the content which was in P7 Term I.
Learning Outcomes
The learner:
–  acquires skills and practices to prevent diseases in the community.
–  develops knowledge and skills for collecting, recording,
organising and interpreting information on population and
health.
Life Skills
• Critical thinking  •  Decision-making
• Problem-solving  •  Self-awareness
• Effective communication  •  Creative thinking
Values
• Care  •  Responsibility
• Concern  •  Appreciation
• Acceptance  •  Taking decisions
National Curriculum Development Centre
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner:  The learner:
• names types  • names  • Community  • Naming types
of common  common  health  of common
sicknesses in  sicknesses in  and social  sicknesses in
a home and  a home and  problems:  a home and
community.  their causes.  – Types of  community
• describes causes  • reads words,  common  • Describing
of common  sentences  sicknesses in  causes of
sicknesses in  and stories  a home and  common
a home and  on how  their causes  sicknesses in
community.  to control  – Controlling  a home and
• states examples  sicknesses in  common  community
of anti-social  a home and  sicknesses in  • Demonstrating
behaviour  community.  a home and  activities to
and sexual  • recites a  community  address health
deviations.  poem on  – Community  concerns among
• discusses  ways of  health  young people
dangers of anti-  avoiding  and social  • Collecting
social behaviour  sexual  problems  information/
and sexual  deviations.  among young  data on human
deviations.  • role plays  people:  population
• describes ways of  doing  • Anti-social  and health on
avoiding sexual  activities  behaviour  homes and the
deviations.  to address  • Sexual  community
• lists activities to  health  deviations
address health  concerns  (bestiality,
concerns.  and data  homosexuality,
• demonstrates  collection.  masturbation,
some of the  • writes  oral sex
activities to  information  lesbianism,
address health  / data  incest)
concerns.  on health  • Ways of
• collects  and social  avoiding
information /  problems in  sexual
data on human  a home and  deviations
population and  community.  • Activities to
health in a home  address health
and community.  concerns
Subject  Language  Suggested
Content
Competences  Competences  Activities
• carries out  – Health
demography  surveys
(simple surveys)  – Health
on housing  education
information  • Collecting
information/
data on human
population
– Demography
on; housing
information,
available
health services
– Avoiding
health
and social
problems
• Activities of
health clubs
Guidance to the Teacher
• Emphasise ways of avoiding sexual deviation and activities
that address health concerns.
• Ensure that learners do not get exposed to what is beyond their
age.
• You will need to work with your learners on population survey,
population problem identification and planning course of
action.
• Encourage learners to carry out projects which include gathering,
organising, interpreting and sharing data about population and
health concerns in the community.
• Help learners to evaluate activities of health clubs as they
conclude their primary school cycle.
National Curriculum Development Centre
Suggested Competences for Assessment
The learner:
• names types of sicknesses in a home and community.
• lists forms of anti-social behaviour and sexual deviations.
• collects information and data on human population and health
in homes and the community.
• carries out population surveys and identifies community health
problems.
• plans and carries out population-related health activities.
• prepares a simple report on a survey on health activities.
Word List
These words are considered important vocabulary in the P7 Integrated
Science Syllabus. Ensure that your learners understand, can spell and use
them in correct sentences.
Term I
Topic 1: Muscular –  Topic 2: Electricity  Topic 3: Energy
Skeletal System  and Magnetism  Resources in the
Environment
• Skeleton  • Electricity  • Resource
• Hinge joint  • Fuse  • Hydro
• Ball and socket  • Circuit  • Tidal
• Pivot joint  • Switch  • Fossil
• Gliding joint  • Insulator  • Coal
• Voluntary muscle  • Magnet  • Petroleum
• Involuntary muscle  • Dynamo  • Bio gas
• Posture  • Electro-magnet  • Bio fuel
• Device  • Wood fuel
Topic 4: Simple  Topic 5: Excretory  Topic 6: Light Energy
Machines and Friction  System
• Beams
• Friction  • Translucent
• Excretion
• Force  • Opaque
• Ureter
• Nuisance  • Shadows
• Urinary system
• Moments  • Eclipse
• Wastes
• Mechanical  • Solar
advantage  • Lunar
• Wedges  • Optical
• Inclined  • Periscope
• Plane  • Spectrum
• Screws  • Prism
• Axles
Topic 7:  Topic 8: Population
Interdependence  and Health
of Things in the
Environment  • Community
• Demography
• Dependence
• Survey
• Agro-forestry
• Data
• Pollarding
• Sex deviations
• Lopping
• Anti social
• Coppicing
behaviours
• Welfare
• Rearing
• Interdependence
• Caring  94$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P7$mw$, 1, 1, $mw$1$mw$, $mw$Set Concepts$mw$, null, null, 14, null, $mw$Topic 1: Set Concepts  14 Periods
Background
This is a continuation of work on sets studied in the previous classes.
Teachers should not give the learners the formula for calculating the
number of subsets in a set. Instead they should help the learners to derive
the formula on their own. Finite and infinite sets are introduced and
these concepts should be explained to the learner properly. Concerning
Venn diagrams, concentration should be on use of representation and
interpretation of two events.
Learning Outcome
The learner demonstrates the knowledge of sets to solve problems in real
life situations.
Life Skills
• Critical thinking
• Creative thinking
• Effective communication
• Problem-solving
Values
• Patience
• Responsibility
• Cooperation
Suggested Methods
• Guided discovery
• Discussion
• Demonstration
Suggested Instructional Materials
Manipulatives from learners’ immediate environment, e.g. ropes, cups,
balls and books
National Curriculum Development Centre
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner:  The learner:  • Finite and  • Revising
• identifies finite  • reads new  infinite sets  different types
and infinite sets.  words on sets.  • Subsets  of sets
• forms subsets  • describes set  • Venn  • Identifying
from finite sets.  concepts.  diagram (2  finite and
• derives the  • explains  events)  infinite sets
formula for  different types  • Probability  • Forming
finding the  of sets.  proper and
number of  • explains  improper
subsets.  information  subsets from a
• applies the  on Venn  given set
formula to  diagrams.  • Developing
find number of  • reads  the formula
subsets.  sentences  for the
• determines  related to Venn  number of
the number of  diagrams and  subsets
subsets.  probability.  • Applying the
• represents  • tells the  formula for
information on  probability of  number of
Venn diagrams.  simple events.  subsets
• solves problems  • Solving real
involving Venn  life problems
diagrams.  involving
• works out  Venn
probability of  diagrams
events using  • Working out
Venn diagrams.  probability of
simple events
Guidance to the Teacher
• Use application of work covered on sets in previous classes at
the beginning of the topic to further learners’ understanding of
sets.
• Relate the application of Venn diagrams to real life situations.
(Remember to display information on Venn diagrams up to two
events).
• Give learners ample time to describe the relationship between
sets using Venn diagrams.
• Have learners work in cooperative learning groups to solve
problems involving sets.
• Emphasise the process of deriving the formula of finding subsets
including proper sets.
Suggested Competences for Assessment
The learner:
• describes finite and infinite sets.
• forms subsets, improper and proper subsets from given finite
sets.
• finds the number of subsets using the derived formula.
• solves real life problems involving Venn diagrams.
• works out probability of events.
Theme 2: Numeracy$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P7$mw$, 1, 2, $mw$2$mw$, $mw$Whole Numbers$mw$, null, null, 20, null, $mw$Topic 2: Whole Numbers  20 Periods
Background
This topic links various areas of Mathematics and relates them to real
world applications. It will be very important to use various manipulatives
in this topic in order to provide learners with a clear visual representation
of number concepts. Learners should be helped to read, count and write
numbers up to eight digits correctly.
Learning Outcome
The learner manipulates and converts whole numbers.
Life Skills
• Problem-solving
• Effective communication
• Creative thinking
Values
• Endurance
• Appreciation
Suggested Methods
• Guided discovery
• Discussion
• Explanation
Suggested Instructional Materials
• Counters
• Flash cards
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner:  The learner:  • Numbers up  • Reading,
• counts numbers • reads  to 99,999,999  counting and
up to 99,999,999.  numbers in  • Roman  writing in
• writes numbers  words up to  numerals up  figures and
in words up to  99,999,999.  to MM  words numbers
99,999,999.  • Bases  up to 99,999,999
• counts Roman  • reads  • Writing Roman
numerals up to  numerals  numerals up to
MM.  correctly.  MM
• converts Roman  • Converting
numerals to  • reads  Roman
Hindu Arabic  answers  numerals to
numbers and  after adding,  Hindu-Arabic
vice versa.  subtracting  numbers and
• converts  and  vice versa
numbers from  multiplying  • Converting
other bases to  in binary  numbers from
base ten and vice  system.  other bases to
versa.  base 10 and
• adds, subtracts  vice versa
and multiplies  • Adding,
in binary system  subtracting and
up to 5 digits.  multiplying in
binary system
up to 5 digits
Guidance to the Teacher
• Revise the covered multiplication tables.
• The content of this topic builds on material that is familiar to
the learner.
• Give learners ample time to revise work covered in the previous
classes on Roman numerals and bases.
• Let learners practice reading and writing whole numbers up to
99,999,999 correctly.
• Emphasise correct spellings when writing numbers in words.
National Curriculum Development Centre
Suggested Competences for Assessment
The learner:
• reads and writes Roman numerals.
• converts Roman numerals to Hindu-Arabic numerals and vice
versa.
• reads, counts and writes numbers in words.
• adds, subtracts and multiplies in binary system.
• converts from one base to base ten and vice versa.$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P7$mw$, 1, 3, $mw$3$mw$, $mw$Operations on Whole Numbers$mw$, null, null, null, null, $mw$Topic 3: Operations on Whole Numbers
25 Periods
Background
It is very important that learners see Mathematics they perform, as part
of their daily life. Providing opportunities to apply basic concepts and
operations in daily activities will reinforce learners’ skills and motivate
them to progress in Mathematics. In this topic, mathematical operations
are carried out on the whole numbers. Use various problem-solving
strategies to help learners respond to the thinking and logical reasoning
skills so as to develop their sense of numbers.
Learning outcome
The learner applies the basic concepts and operations achieved to solve
real life problems.
Life Skills
• Problem-solving
• Effective communication
• Creative thinking
Values
• Responsibility
• Cooperation
• Appreciation
Suggested Methods
• Demonstration
• Discussion
• Explanation
• Discovery
Suggested Instructional Materials
• Sticks
• Flash cards
• Bottles
• Stones
National Curriculum Development Centre
Subject  Language  Suggested
Content
Competences  Competences  Activities
Thee learner:  The learner:  • The four basic  • Working out
• applies  • describes  operations  operations
the basic  commutative,  • Expanded  on numbers
operations  associative and  form using  integrating
integrated  distributive  indices  them with
with  properties.  • Standard form  commutative,
commutative,  • reads numbers  (Scientific  associative and
associative  in expanded  notation)  distributive
and  form.  • Prime  properties
distributive  • reads numbers  factorisation  • Expanding
properties.  in standard  .  numbers not
• writes  form.  exceeding 8
numbers in  • explains what  digits
expanded  prime factors  • Writing
form and vice  are.  numbers in
versa.  • reads prime  standard form
• writes  factor  not exceeding 8
numbers in  • explains  digits
standard  what prime  • Writing the
form.  factorisation is.  prime factors of
• prime  • explains the  whole numbers
factorises  relationship  not exceeding 5
whole  between  digits
numbers.  square roots  • Finding square
• writes prime  and square  roots of square
factors  numbers.  numbers
of whole  by prime
numbers.  factorisation
• finds the  • Solving
square roots  problems
of square  involving
numbers.  application of
• solves  square roots
problems
involving
application of
square roots.
Guidance to the Teacher
• Guide learners to discover the difference between expanded
form and standard form.
• Give learners ample time to practice writing numbers in both
expanded and standard forms.
• Use various manipulatives to help learners get a wider
understanding of operations on whole numbers.
• Guide learners to find square roots of perfect numbers and
stress the correct use of the radical symbol.
• Encourage learners to solve problems involving the application
of operations on whole numbers in relation to real life situations.
• Encourage a lot of cooperative learning and learners to check
the reasonableness of their answers.
Suggested Competences for Assessment
The learner:
• works out operations on numbers integrated with commutative,
associative and distributive properties.
• writes numbers in standard form.
• writes the prime factorisation of numbers.
• finds square roots of numbers.
• solves problems involving application of square roots.$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P7$mw$, 1, 4, $mw$4$mw$, $mw$Patterns and Sequences$mw$, null, null, null, null, $mw$Topic 4: Patterns and Sequences
11 Periods
Background
Patterns in nature guide us in looking for an underlying rule or cause. A
sequence or pattern gives a clue. Number patterns are all about prediction.
Recognising number patterns is also an important problem-solving skill.
When you look systematically at specific examples, you can use that
pattern to generalise what you see as a broader solution to a problem.
The concepts of multiples and factors should be revised. This will not
only help learners to understand tests of divisibility but also develop in
them a wider understanding of patterns and sequences.
Let learners experience with a variety of patterns and sequences. This in
turn will help them to know how one leads to the other.
Learning Outcome
The learner relates and applies simple computational skills in real life
situations.
Life Skills
• Critical thinking  •  Problem-solving
• Creative thinking  •  Effective communication
Values
• Responsibility
• Appreciation
• Cooperation
Suggested Methods
• Discovery
• Discussion
• Think- pair- share
Suggested Instructional Materials
• Cuttings from old sandals  •  Boxes
• Papers  •  Flash cards
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner:  • Tests of  • Determining
• finds out  • explains  divisibility  divisibility
whether a  divisibility tests  • Numbers  tests of
number is  • defines the  • Number  numbers
divisible by  following;  patterns and  divisible by 6,
another using  – composite  sequences  8, 9, 10 and 11
divisibility  numbers  • Defining
tests.  – square numbers  and giving
• gives examples  – cubic numbers  examples of:
of the following  – triangular  composite,
numbers;  numbers  triangular,
– composite  – prime numbers  square, cubic,
– square  – odd numbers  prime, odd
– cubic  – even numbers  and even
– triangular  numbers
– prime  • reads patterns  • Forming
– odd, and  and sequences  patterns and
– even  of numbers.  sequences
• forms:  using:
– patterns and  composite,
sequences of  triangular,
numbers using  square, cubic,
composite,  prime, odd
square, cubic,  and even
triangular,  numbers
prime, odd
and even.
Guidance to the Teacher
• Revise with learners work on patterns and sequences that was
covered from P3 to P6.
• Give learners mental Mathematics and ample time to explore
patterns and sequences using games, puzzles, quizzes and
brain teasers.
National Curriculum Development Centre
• Have learners develop some of their own patterns through
cooperative learning groups.
• Motivate learners by occasionally giving them patterns and
sequences integrating with geometric shapes.
Suggested Competences for Assessment
The learner:
• determines numbers divisible by 6, 8, 9, 10 and 11.
• forms patterns and sequences of composite, square, cubic,
triangular, prime, odd and even numbers.
Term II$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P7$mw$, 2, 5, $mw$5$mw$, $mw$Fractions$mw$, null, null, 16, null, $mw$Topic 5: Fractions  16 Periods
Background
This is not a new topic as it was already introduced right from P1.
However, at this level, learners will be given an opportunity to explore the
relationship between fractions and decimals. The use of various materials
will be very useful in teaching and learning fraction concepts in relation
to real world applications.
Learning Outcome
The learner applies fractions and decimals in daily life experiences.
Life Skills
• Problem-solving
• Effective communication
• Critical thinking
• Logical thinking
Values
• Responsibility
• Cooperation
• Appreciation
• Togetherness
Suggested Methods
• Cooperative groups
• Class discussion
• Demonstration
Suggested Instructional Materials
• Abacus
• Papers
• Colour
• Containers
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner:   Fractions  • Solving
• works out  • describes  • Decimals  problems
problems  repeating and  • Proportions  involving
involving  non-repeating  and  application of
application of  decimals.  percentages  fractions
fractions.  • explains what  • Writing
• writes  rounding off  repeating and
repeating and  is.  non-repeating
non repeating  • reads the  decimals
decimals.  rounded off  • Rounding off
• rounds off  numbers.  decimals up
decimals up  • describes  to hundred
to hundred  proportion  thousandth
thousandths.  and  • Writing
• writes fractions  percentage.  fractions as
as decimals  decimals and
and decimals as  decimals as
fractions.  fractions
• works out  • Solving
problems on  problems
proportion and  involving the
percentage in  application of
daily life.  proportions and
percentages in
real life
Guidance to the Teacher
• Emphasise the difference between terminating decimals and
repeating decimals.
• Show learners the importance of fractions in the real world.
• Provide motivation to learners by having them make a list of
everyday activities that involve using fractions.
• Encourage learners to recognise decimal numbers through
practical activities.
• Guide learners to solve problems involving the application of
fractions in relation to real life situations.
National Curriculum Development Centre
Suggested Competences for Assessment
The learner:
• writes fractions as decimals and decimals as fractions.
• solves problems involving proportions and percentages.
• finds the relationship between fractions, proportion, decimals
and percentages.
• rounds off decimals to the required place value.$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P7$mw$, 2, 6, $mw$6$mw$, $mw$Integers$mw$, null, null, 10, null, $mw$Topic 6: Integers  10 Periods
Background
An integer is a whole number (not fraction) that can be positive, negative
or zero. In this topic, learners will master the concept of integers which
will help them to determine a location within a group.
Learning Outcome
The learner recognises, manipulates and applies the knowledge of
integers in real life.
Life Skills
• Problem-solving
• Effective communication
• Critical thinking
Values
• Responsibility
• Cooperation
• Appreciation
• Interpersonal relationship
Suggested Methods
• Discovery
• Cooperative learning groups
• Think- pair- share
Suggested Instructional Materials
• Mathematical ruler
• Learners
• Circular shapes
• Floor
• Ladder
• Trees
• Clock faces
National Curriculum Development Centre
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner:  • Integers  • Solving word
• solves problems  • describes  • Clock  problems
involving the  integers.  arithmetic  involving
application of  • describes real  (modular  application of
integers.  life situations  finite  integers
• carries out basic  where integers  system)
operations  are applied.  • Carrying
(addition,  • describes the  out basic
subtraction,  forward and  operations
multiplication)  backward  of clock
of clock  movement  arithmetic and
arithmetic and  during  solving related
solves related  operations  problems
problems.  on clock  • Solving word
• solves word  arithmetic.  problems
problems  involving clock
involving clock  arithmetic
arithmetic.
Guidance to the Teacher
• Review P6 work on integers.
• Let learners research (project work) various areas such as
marketing, sales, banking and science for ways in which positive
and negative integers are used.
• Guide learners to solve problems involving the application of
integers in real life situations.
• Use number lines as models and discuss thoroughly the steps
followed when carrying out basic operations of clock arithmetic
and solve related problems.
Suggested Competences for Assessment
The learner:
• solves word problems involving integers.
• carries out basic operations of clock arithmetic and solves
related problems.
Theme 3: Interpretation of Graphs and Data$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P7$mw$, 2, 7, $mw$7$mw$, $mw$Data Handling$mw$, null, null, 19, null, $mw$Topic 7: Data Handling  19 Periods
Background
Some problems require the learners to make conclusions based on the
relationships in the facts of the problem. One of the ways to do this is
through organising and displaying facts using graphs. The ability to
interpret data presented in tables and graphs is a common requirement
in our daily life. Data interpretation and construction are central practices
in Mathematics which require a learner to read a graph in order to obtain
information. Therefore, it is important to emphasise accuracy in collection,
presentation, recording and interpretation of data.
Learning Outcome
The learner collects, organises, records, presents and interprets simple
mathematical data in various forms.
Life Skills:
• Problem-solving
• Effective communication
• Critical thinking
Values
• Cooperation
• Appreciation
Suggested Methods
• Demonstration
• Discussion
• Explanation
Suggested Instructional Materials
• Mathematical sets
• Manila cards
• Learners
National Curriculum Development Centre
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner:  • Pie charts  • Working out
• works out  • explains  and travel  problems using
problems using  what steps  graphs  pie charts
pie charts.  are followed  • Graphs of  • Presenting, and
• presents and  when  ordered  interpreting
interprets  presenting  pairs of  information on
information on  data on  coordinates  travel graphs.
travel graphs  graphs.  • Measures  • Plotting graphs
• presents and  • reads  of central  of ordered pairs
interprets  information  tendency  of coordinates
information on  on graphs.  and range  and interpreting
coordinate grid.  • discusses  • Probability  information
• solves problems  ways of  • Calculating
involving the  finding  problems
application of  mean,  involving the
mean, median,  median,  application of
mode and  mode,  mean, median,
range.  range and  mode and range
• calculates  probability  • Calculating
probabilities of  of numbers.  probabilities of
numbers.  numbers
Guidance to the Teacher
• Review work covered in P6 on graphs.
• Guide the learner to understand the problem, make a plan,
work out and finally get an accurate answer through making
this topic a fun and involving them as much as possible.
• Emphasise orderliness.
• Discuss displayed graphs with learners in cooperative learning
groups.
• Stress scale interpretation.
• Help learners identify the relationship between mean, median,
mode and range.
• Let learners state the probability of numbers through practical
work.
Suggested Competences for Assessment
The learner:
• plots graphs of ordered pairs of integers.
• reads, presents and interprets information on graphs.
• calculates probabilities of simple events.
• calculates mean, median, mode and range.
Theme 5: Geometry$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P7$mw$, 2, 8, $mw$8$mw$, $mw$Geometric Construction$mw$, null, null, null, null, $mw$Topic 8: Geometric Construction
18 Periods
Background
Geometry is all about shapes and their properties which enable the learner
to make predictions about the physical world.
Everything has a shape and the study of geometric shapes is a very
important part of Mathematics which enables learners to appreciate the
basic ideas involved in other fields such as construction of buildings,
bridges, dams and designs of other familiar articles.
It is therefore very important that learners get involved in practical work
so as to explore the different aspects of geometry. Let them identify
different geometric shapes and their properties.
Learning Outcome
The learner recognises and constructs lines, angles and geometric figures.
Life Skills
• Creative thinking
• Problem-solving
• Logical reasoning
Values
• Cooperation
• Appreciation
• Self-reliance
Suggested Methods
• Demonstration
• Discovery
• Discussion
• Explanation
Suggested Instructional Materials
• Mathematical instruments  •  Papers
• Boxes  •  Books
• Classroom  •  Tables
• Sea compass
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner:  • Parallel  • Constructing and
• constructs parallel  • explains:  and skew  drawing parallel
lines and draws  – parallel,  lines  and skew lines
skew lines.  bisecting and  • Line  • Bisecting lines
• identifies:  skew lines.  segments  and various
– vertically opposite  – opposite and  and angles  types of angles
angles.  co-interior.  • Simple  • Constructing
– co-interior,  – alternate  polygons  simple triangles,
corresponding and  angles.  • Regular  quadrilaterals,
alternate angles.  • describes line  polygons  pentagons
• identifies line  segment and  • Bearing  and hexagons
segment and  angles.  and scale  using a pair of
angles.  • States  drawing  compasses and a
• constructs and  properties  ruler
bisects angles.  of regular  • Stating the
• constructs simple  polygons.  properties of
polygons.  • describes  regular polygons
• states properties of  bearing and  • Working out
regular polygons  direction.  angle sum of
and solids.  interior and
• applies the  exterior angles of
formulae for  regular polygons
exterior and  • Constructing
interior angle sum  and showing
of polygons.  the bearing
• draws bearing and  of different
scale.  locations
National Curriculum Development Centre
Guidance to the Teacher
• Use models to illustrate different solids.
• Give various geometric terms using many physical examples
which are familiar to learners.
• Encourage cooperative learning to help learners get a wider
understanding of the concepts of geometry.
• Introduce learners to some of the less complicated types of
constructions.
• Encourage learners to use standard geometric instruments and
correct language.
Suggested Competences for Assessment
The learner:
• draws lines and line segments, parallel and intersecting lines.
• Constructs various angles, polygons and circles.
• finds interior and exterior angle sums of polygons.
Theme 11: Measurements$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P7$mw$, 2, 9, $mw$9$mw$, $mw$Time$mw$, null, null, 7, null, $mw$Topic 9: Time  7 Periods
Background
Measurements are one of the ways that help us describe the world and
everything in it. It describes length, volume, weight, temperature and
other properties. People use measurement in whatever they do. Without
it the world would be a mess. It is through time that learners will be
able to distinguish between words like arrival, departure and others.
Therefore, finding duration must be emphasised especially when it
involves conversion of minutes to hours or vice versa. Measurement and
symmetry arise frequently in Art and Technology and many patterns
have geometrical basis. Environmental Education and Social Studies
use measurements of many kinds and the study of maps introduce the
concepts of direction, scale and ratio. A great deal of measurements
feature in the cooking course, including cost calculations in the study of
Home Economics.
Learning Outcome
The learner appreciates and applies the knowledge of time in real life
situations.
Life Skills
• Effective communication  •  Decision-making
• Problem-solving  •  Critical thinking
Values
• Cooperation  •  Appreciation
• Self-reliance  •  Independence
Suggested Methods
• Demonstration  •  Think- pair- share
• Group discussion
National Curriculum Development Centre
Suggested Instructional Materials
• Clock
• Card boards
• Cut outs
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner:  • 12 and 24-  • Reading time
• reads and tells  • reads time on  hour clocks.  on the 12 and
time on 12 and  the 12 and 24  • Time-tables  24 hour clocks
24 - hour clocks.  hour clock.  (travel,  • Converting
• converts time  • reads  class and  time from
from 12-hour  timetables and  work  12-hour to 24-
clock to 24-hour  durations.  timetable).  hour and vice
clock or vice  • explains time-  versa
versa.  tables.  • Reading
• solves problems  • describes how  timetables
involving time  to convert time  • Finding
in 12 and 24-  from 12-hour to  duration
hour clock.  24-hour clock  • Solving
• reads timetables  and vice versa.  problems
and finds  involving time
durations.
Guidance to the Teacher
• Make this topic practical.
• Use various clock faces to help learners read and write time
correctly in both 12 and 24 hour clocks.
• Have learners identify the tricky points (midday and midnight)
of time in the 24-hour clock in cooperative learning groups.
• Display charts showing different timetables and encourage
learners to thoroughly discuss questions related to duration.
• Encourage learners to solve problems involving the application
of time in real life.
• Emphasise the correct way of reading and writing time.
Suggested Competences for Assessment
The learner:
• reads and tells time on 12 and 24-hour clocks.
• reads timetables and finds durations.
• converts time from 12-hour to 24-hour and vice versa.
• solves problems involving time.
Term III$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P7$mw$, 3, 10, $mw$10$mw$, $mw$Length, Mass and Capacity$mw$, null, null, null, null, $mw$Topic 10: Length, Mass and Capacity
18 Periods
Background
This topic will help learners to describe the world they are living in
using the ideas of length, mass and capacity to manipulate the world and
manage it. Since it is not a new topic, it will be easier and interesting to
learners especially when it is done practically.
Learning Outcome
The learner appreciates and recognises the application of length, mass
and capacity in our daily life experiences.
Life Skills
• Effective communication
• Decision-making
• Problem-solving
• Critical thinking
Values
• Responsibility
• Cooperation
• Appreciation
Suggested Methods
• Demonstration
• Discovery
• Discussion
Suggested Instructional Materials
• Water bottle
• Boxes
• Bottle tops
National Curriculum Development Centre
Subject  Language
Content  Suggested Activities
Competences  Competences
The learner:  The learner:  • Length  • Calculating:
• calculates  • describes  • Perimeter  – length
length,  length, mass  • Area  – perimeter and
perimeter  and capacity.  • Volume  area of triangles
and area of  • distinguishes  • Capacity  and quadraterals
figures using  between  – area and
standard  volume and  circumference of a
measures.  capacity.  circle
• calculates  • Finding the
volume of  difference between
solid figures.  volume and
• calculates  capacity
capacity  • Calculating the
in real life  volume and
situations.  Capacity of
cylinders, cuboids
and cubes
Guidance to the Teacher
• Bring out a clear difference between volume and capacity.
–Remember volume, whether liquid, solid, or gas is the
amount of space that it occupies.
– Capacity is the ability of something to hold, receive or
absorb a substance.
• Encourage learners to use correct units for this topic.
• Give practical examples and involve learners as much as
possible.
• Encourage learners to identify examples that bring out relevancy
in relation to real life.
Suggested Competences for Assessment
The learner:
• calculates length and area of various objects.
• solves problems involving volume and capacity in real life
situations.
Theme 6: Algebra$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P7$mw$, 3, 11, $mw$11$mw$, $mw$Algebra$mw$, null, null, 20, null, $mw$Topic 11: Algebra  20 Periods
Background
At this level, the learners can solve equations and inequalities involving
unknown letters. Two operations can be introduced in one expression.
They should be given many real life situation examples where algebra is
applied. Allow them to solve algebraic problems on their own.
Learning Outcome
The learner forms and solves algebraic problems.
Life Skills
• Critical thinking
• Problem-solving
• Creative thinking
• Effective communication
Values
• Appreciation
• Responsibility
Suggested Methods
• Discussion
• Discovery
National Curriculum Development Centre
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner:  • Algebraic  • Simplifying
• simplifies  • explains  expressions  algebraic
expressions  steps taken in  • Substitution  expressions
involving the  solving simple  • Equations  and finding
unknown.  equations.  • Inequalities  unknowns
• substitutes  • reads  and solution  • Solving
values for the  statements  sets  equations
unknown.  showing  • Algebra in real  • Solving
• solves  inequalities.  life situations  inequalities
inequalities  • distinguishes  and finding
and finds  between  solution sets
solution sets.  solution and  • Solving
• solves  usual sets  problems
problems  involving
involving the  application of
application of  algebra
algebra.
Guidance to the Teacher
• Review P6 work on algebra.
• Help learners identify the relationship between an algebraic
statement and an equation.
• Set word problems from experiences more familiar to the
learners and let them write down algebraic expressions.
Suggested Competences for Assessment
The learner:
• simplifies algebraic expressions.
• solves equations.
• solves inequalities and writes solution sets.
Word List
Term I
• Universal, sets, subsets, finite, infinite, probability, Venn
diagrams
• Whole numbers, Roman Numerals, binary base, conversion
• Expanded form, standard form, prime factorization, squares,
square roots, commutative, associative composite, square, cube,
triangular, prime, odd, even, patterns, sequences
Term II
• Decimals, proportion, percentage, rounding off, hundred
thousandths, terminating decimals, non-terminating
• Integers, clock arithmetic, clockwise, anti-clockwise, positive,
and negative
• Data, information, graphs, scale, pie charts, bar graph, line
graph, pictograph, axes, mean, median, mode, range average,
probability, parallel, intersecting, skew lines, vertically opposite,
co-interior, corresponding, alternate angles, line segment,
construction, polygons, solids, scale drawing, quadrilaterals,
properties, parallelograms, bearing, compass bearing, models
Term III
• Departure, arrival, a.m., p.m., conversion, duration, time-tables,
time, hours, minutes
• Length, mass, capacity, volume, cubic units, area, square units,
perimeter, circumference, radius, diameter, pi (п)
• Unknown, substitution, inequalities, solution sets$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P7$mw$, 1, 1, $mw$1$mw$, $mw$Enriched in the Spirit$mw$, null, null, 7, null, $mw$Topic 1: Enriched in the Spirit  7 Periods
Background
God’s Holy Spirit in us, as Christians, is our greatest gift. When we receive
the gift of the Holy Spirit we receive the gift and the giver, because the
gift is the giver.
At the time of creation, man was created in God’s image. The image of
God in man is the Spirit. The Spirit is expected to help man fulfil his God-
given responsibility of being accountable for his entire creation including
animals. This topic will expose the learner to discover the richness of the
Spirit and how it helped bridge the gap between God and the people of
the New Testament. It will also help the learner to discover that the Spirit
that helped Jesus in his work is the very Spirit that guides us today.
This topic aims at equipping the learner with knowledge about creation
and the position of human beings in creation. It also shows the learner
man’s failure to live up to God’s standards and how God’s plan bridged
the gap.
Life Skills
• Critical thinking
– analysing statements
– making the best use of information
• Decision-making
– telling consequences of their decisions
• Self-awareness
– knowing one’s position and responsibility
• Creative thinking
– logical reasoning
Values
• Respect  • Trust
• Obedience  • Concern
• Care  • Appreciation
Learning Outcome
• The learner appreciates and explains how God has always cared
for his people even when they betray him.
Subject  Language  Content  Suggested
Competences  Competences  activities
The learner:  The learner:  • Nature and  • Reading verses
• describes  • reads,  role of human  from the bible
the nature of  pronounces,  beings  • Discussing
human beings  writes and uses  • The five animal  how to care
as part of  the following  freedoms  for and protect
God’s creation.  words  • Respect, care  animals and
• explains the  correctly:  and protection  plants
five freedoms  – creation  of all life  • Discussing
for animals.  – plan  including  how human
• describes  – promise  animals and  beings fail
his/her  – Holy Spirit  plants  to live up
responsibility  – gifts  • How human  to God’s
towards  – care  beings failed  standards
animals and  – bridge  to live to God’s  • Discussing the
plants.  – gap  standards.  role of human
• explains the  – shelter  • How God  beings
role of human  – health care  bridged the  • Explaining
beings as  – kindness  gap with  how God
part of God’s  • writes correct  people  bridged the
creation.  grammatical  • Teachings  gap
• explains how  sentences.  about God’s  • Discussing the
human beings  plan, (Genesis  works of the
failed to live  12:1-3, Exodus  Holy Spirit
up to God’s  24:3, 19:5-6)  • Talking about
standards.  • God’s plan for  lessons learnt
• describes  salvation  • Writing lessons
God’s plan of  • Jesus’ life  learnt
salvation in the  as a perfect  • Singing
Old Testament  example  spiritual songs
• explains  (Romans 5:6-  • Memorising
how God  10, Hebrews  bible verses
bridged the  9:15, Mathew  • Saying prayers
gap between  21:23-27, Mark
himself and  14:32-41)
human beings.
National Curriculum Development Centre
• relates Jesus’  • Jesus’ care for
life to other  others
people’s lives  • Jesus’ promise
in general.  of the Holy
• mentions and  Spirit (John
explains the  14: 25 – 26,
work of the  Acts 2:1-13,
Holy Spirit  Luke 4:1,4,
in the church  Ephesians 1:13)
today.  • The works of
• explains how  the Holy Spirit
the Holy
Spirit guides
and helps the
church today.
Guidance to the Teacher
• Introduce the topic by asking the learners to narrate the creation
story up to the fall of man.
• Ask them to form groups and discuss the role of human beings
in creation.
• Guide learners to respect/value all life. Stress the need to
protect animals by providing them with shelter, health care and
kindness.
• Guide them to discover the original plan of God for people.
• Discuss with them how human beings failed to live according
to God’s plan.
• Help them realise how God bridged the gap with man through
reading different biblical texts both in the Old and New
Testaments.
• Ask them to sing a song that reflects Jesus’ general life. Encourage
them to further narrate simple stories about the life of Jesus.
• Guide them to identify the life aspects of Jesus that need to be
taken on by human beings.
• Ask them to write poems about the attributes of Jesus.
• Ask the learners to tell the story of the coming of the Holy Spirit
on the day of Pentecost.
• Guide them through the gifts of the Holy Spirit by reading the
Bible.
• Guide them to memorise some of the verses from the Bible.
• Discuss with the learners the lessons learnt.
Suggested Competences for Assessment
The learner:
• describes the nature and role of human beings in creation.
• discusses how human beings failed to live up to God’s
expectations.
• explains how human beings fail to live up to God’s expectations
today.
• explains God’s plan to save man.
• narrates Jesus’ life and mission in the world.
• explains the work of the Holy Spirit in the church today.
• explains the five freedoms of animals.
• describes the responsibility of man towards animals.
• explains how he/she can follow Jesus’ example.$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P7$mw$, 1, 2, $mw$2$mw$, $mw$Ancestors, Ourselves and the Spirit$mw$, null, null, 7, null, $mw$Topic 2: Ancestors, Ourselves and
the Spirit  7 Periods
Background
This topic enables the learner to explore the relationship between
Christian and African traditional beliefs. Although some of the African
beliefs and practices are bad, many of them are good. Our ancestors in
African traditions act as our guide in African traditional beliefs and the
Spirit in the New Testament. They bring out the values that are cherished
by Christianity and the African traditions such as reconciliation. The
learner will further discover the differences between Christianity and the
African traditional beliefs.
A comparative study of death and here-after in the Bible and in the African
tradition is dealt with and this will enable the learner to appreciate African
values which helped people in their interactions with one another and
with the Supreme Being.
Life Skills
• Effective communication
–  logical flow of ideas
• Self-awareness
–  talking about one’s culture
–  self-identification
–  knowing one’s position and responsibility
• Decision-making
–  asking questions
–  making choices
• Non-violent conflict resolution
–  resolving issues without fighting
–  negotiating
–  accepting defeat
Values
• Appreciation
• Respect
• Sharing
• Patience
• Endurance
• Love
Learning Outcome
The learner identifies and appreciates the common aspects in Christian
and African traditional beliefs.
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner:  The learner  • Christian  • Carrying
• compares  reads,  and African  out research
African  pronounces,  traditional beliefs  on African
traditional  writes, spells  – Similarities  traditional
and Christian  and uses the  and differences  and Christian
beliefs.  following words  between  beliefs
• identifies the  correctly:  Christian and  • Discussing the
similarities  – Christian  traditional beliefs  similarities
and  – tradition  (1 Thessalonians  and differences
differences  – beliefs  5:21-22)  between
between  – reconciliation  • Reconciliation  Christian
African  – death  – Definition and  and African
traditional  importance of  traditional
and Christian  reconciliation  beliefs
beliefs.  (Leviticus. 6:1-7,  • Discussing the
• explains the  1 Samuel 12:1-17,  importance of
meaning and  Matthew 5: 23-  reconciliation
importance of  24)  • Writing
reconciliation.  – African  creatively
• describes the  traditional ways  on seeking
traditional  of securing  reconciliation
ways of  reconciliation  • Dramatising
securing  ways of
reconciliation.  reconciliation
• Singing songs
related to
reconciliation
National Curriculum Development Centre
Subject  Language  Suggested
Content
Competences  Competences  Activities
• describes the  – Christian ways  • Telling stories
Christian  of reconciling  related to
ways of  with God (2  Christian
reconciliation  Corinthians 5:  and African
with God  18-19, Hebrews  traditional
and with one  10:9-10, Romans  concepts
another.  12:1)  • Sharing
• relates the  – Ways of  experiences
traditional  reconciling with  on ways of
and Christian  one another  reconciling
concept of life  • Life after death  with one
after death.  – The concept of  another
life after death  • Talking about
– Traditional  Christian
teaching about  and African
life after death  traditional
– Biblical teaching  beliefs about
about life  life after death
after death  • Sharing lessons
(1Corinthians  about life after
15:20,  death
Genesis 3: 19,  • Saying
1Thessalonians 4:  religious
14-17, John 11:25-  prayers
27, Matthew 10:  • Reconciling
28)  with one
another
Guidance to the Teacher
• Since African tradition is a new concept to the learners, the
topic can be introduced using a story illustrating some African
traditional beliefs and practices.
•  Guide the learners towards discovering the meaning of the
word tradition from the story told.
• Identify general beliefs and practices with the learners which
cut across Christian and African traditional beliefs.
• Brainstorm on the meaning of reconciliation.
• Guide the learners to read biblical verses about reconciliation
from the Old and New Testament.
• Identify different sources of knowledge about African traditional
reconciliation.
• Ask learners to share their experiences about death.
• Discuss with them the concept of death.
• Guide them to discover what is meant by life after death. Ask
them to write what they think happens after death.
• Read with them biblical texts reflecting the life after death.
• Tell them the traditional concepts of life after death.
• Guide them to make a comparison so that they can identify the
similarities and differences about life after death.
• Share lessons learnt about Christianity and positive traditional
beliefs.
• Encourage them to reconcile with others.
Suggested Competences for Assessment
The learner:
• outlines the differences and similarities between Christian and
African traditional beliefs.
• describes the importance of reconciliation.
• explains ways of securing reconciliation (traditional and/or
Christian).
• explains the concept of life after death.
• writes text on reconciliation and prayers expressing gratitude
to God.
• reconciles with one another.$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P7$mw$, 1, 3, $mw$3$mw$, $mw$Enriched by other Nations and Religions$mw$, null, null, 7, null, $mw$Topic 3: Enriched by other Nations
and Religions  7 Periods
Background
Christianity has many virtues that are similar to other religions such as
engaging in rituals, ethical beliefs, practices, celebrations, worship and
prayer. However, the perception is different. This topic explores learner’s
knowledge about the different religions which exist in the world including
Judaism, Islam and Christianity which have been major influential
religions in the forming of culture.
It will enable learners find out the benefits gained from people of other
countries through international organisations, culture, trade, development
and relief. Hence, they will appreciate, respect and live in harmony with
people of other religions.
Life Skills
• Critical thinking
–  selecting and evaluating information
• Decision-making
–  making choices
• Effective communication
–  confidence
–  accuracy
–  articulation
• Interpersonal relationship
–  interacting freely with others
–  forgiving others
• Friendship formation
–  sharing
–  working in groups
–  use of polite language
Values
• Respect  •  Appreciation
• Concern  •  Cooperation
• Love  •  Care
• Togetherness
Learning Outcome
The learner appreciates the interdependence and co-operation between
people of different nations and religions.
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner:  • World  • Researching
• explains  • reads,  religions  about the
some major  pronounces,  – Historical  different world
religions of  spells and  background  religions
the world.  uses the  – Symbols,  • Drawing
• describes  following  signs and  posters of major
symbols,  words  basic beliefs  organisations
signs and  correctly:  • Respecting  • Drawing
basic beliefs  – nations  and relating  key religious
of some major – organisations  with people  symbols
religions of  – culture  of other  • Identifying
the world.  – relief  religions  international
• identifies  – development  organisations
international  – trade  • International  • Talking about
organisations  – Judaism  organisations  the benefits from
that bring  – Bahai  such as  international
together  ICRC, United  organisations
different  Nations,
nations.  Red Cross,
World Food
Program
(WFP) and
their benefits
(Micah 4: 3-4)
National Curriculum Development Centre
• explains how  – symbols  • Ways through • Brainstorming
international  – Hinduism  which nations  about how
organisations  – Buddhism  benefit from  nations benefit
bring people  – animal  other people’s  from each
together.  welfare  culture,  other’s culture
• prays for  – partnership  trade and  • Saying prayers
international  – rescue  development  for international
organisations  initiative  organisations
which offer  • writes  which support
support to the  related text  the communities
communities.  appropriately  • Dramatising
• explains the  togetherness
benefit got  • Writing
from people  creatively
of other
countries.
Guidance to the Teacher
• Guide learners to identify world religions.
• Identify the similarities and differences in each religion. Focus
on the practices of the religions.
• Help them discover that all people in the world have a strong
belief in their own religions.
• Guide learners to discover international organisations that serve
other people in the community such as United Nations (UN)
organisations, Red Cross and World Society for the Protection
of Animals (WSPA).
• Help them discover how we benefit from other people’s culture
and religion.
• Discuss different major religions of the world and show the
main symbols and beliefs in each of the religions.
• Help them to develop an attitude of respect for other people’s
culture and religion.
Suggested Competences for Assessment
The learner:
• mentions some major religions in the world.
• explains the basic beliefs of the world religions.
• lists the international organisations that give assistance to
people in the communities.
• outlines the work of some international organisations.
• identifies symbols of each of the world religions.
• identifies lessons learnt.
Term II$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P7$mw$, 2, 4, $mw$4$mw$, $mw$Serving others in the Spirit$mw$, null, null, null, null, $mw$Topic 4: Serving others in the Spirit
6 Periods
Background
Service is a duty that is very important in society. With everything that we
have, we are called to be good custodians, to take care of ourselves and
others as the spirit guides us. Jesus is an example of a servant and the topic
brings this out strongly. Service involves being selfless and serving other
people first. It aims at encouraging the learner to get involved in projects
implemented in the community in order to emulate Jesus’ example of
offering selfless service especially to those in need.
Life Skills
• Friendship formation
–  sharing
–  working in groups
• Creative thinking
–  initiating new ideas
–  innovativeness
• Empathy
–  supporting
–  caring for others
–  guiding others
Values
• Caring
• Concern
• Love
• Hard working
Learning Outcome
The learner explores ways of serving others which are carried out in
Uganda and appreciates the importance of caring for and serving others.
National Curriculum Development Centre
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner:  The learner:  • Service for  • Reading bible
• defines  • reads,  others  text on service
service.  pronounces,  – Bible teaching  • Group
• explains the  spells and  on service.  discussion
bible teaching  uses the  (Matthew 25:33-  on services
on service.  following  40, Luke 16:  offered in the
• identifies  words  19-25, Luke 12:  community
different  correctly:  32-34, Acts 6:1-  • Brainstorming
incidences  – service  3, John 13:8)  on relief
where  – needy  – Local examples  organisations
people have  – relief  on care for  in the
demonstrated  – organisation  others  community
care for others  – selflessness  • Relief  • Writing
in the locality.  – project  organisations  poems about
• explains  • writes text  and institutions  service
services  related  – Examples  • Praying
offered to  to service  of relief  • Talking about
needy groups  correctly.  organisations  how they can
by relief  and institutions.  serve others
organisations  Red Cross,  • Carrying out
and  World Food  project work
institutions.  Program (WFP)  on service
• identifies  • The call to serve
ways in  – Examples of
which people  selfless service
respond to the  – Responding to
call to serve.  the call to serve
• explains how  – Project work
he/she can  such as
serve others.  protecting the
• relates service  environment
in the bible to
daily life.
• serves others.
Guidance for the Teacher
• Introduce the lesson by guiding the learners to identify different
incidences in which people have demonstrated care for others.
• Help them to develop an attitude towards caring for others.
• Ask the learners to mention some of the organisations and
institutions that care for different people.
• Explain to them what selfless service means.
• Encourage them to always respond to the call to serve.
Suggested Competences for Assessment
The learner:
• explains bible teachings on service.
• discusses services offered by relief organisation in his/ her
area/community.
• mentions some relief organisations that provide service in the
community.
• identifies ways of serving others.
• carries out a project of offering service.
• serves others.$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P7$mw$, 2, 5, $mw$5$mw$, $mw$Living in the Spirit of Love$mw$, null, null, null, null, $mw$Topic 5: Living in the Spirit of Love
9 Periods
Background
God created every human being in His image, which means that we are
created to love. We are created to need love and we are created to give
love. The Holy Spirit is the Spirit of Love. When we walk in obedience to
the Holy Spirit, we experience inner love, joy and peace. As individuals,
we are expected to have personal qualities that will enable us to
demonstrate to the outside world true unity of love. Love is one of the
Christian virtues and a gift of the Holy Spirit. It is the manifested presence
of the glory of God. When you experience true love you are experiencing
God’s glorious presence. One of the areas where true love is witnessed is
through the body of marriage which is discussed in this topic. Marriage
is an important institution which was instituted by God at the time of
creation. In marriage we learn to love and accept others. This topic will
equip the learner with knowledge about marriage, its purpose and the
biblical teaching about it. The learner will be exposed to the qualities one
desires from a marriage partner.
This topic will further expose the learner to good friendship, self control,
sexually transmitted diseases and how to avoid them. This is vital because
the learner is an adolescent and needs guidance to live as a God-fearing
person and good citizen.
Life Skills
• Friendship formation
–  sharing
• Decision-making
–  making choices
• Coping with emotions
–  identifying other people’s emotions
–  recognising emotions
–  making critical decisions for different emotions
• Assertiveness
–  being open
• Self-esteem
–  expressing one’s likes and dislikes
• Peer resistance
–  standing up for one’s values and beliefs
–  standing by one’s principles
–  defending one’s decision
• Problem-solving
–  taking a decision
–  making choices
• Critical thinking
–  giving reasons for action taken
Values
• Love
• Faithfulness
• Abstinence
Learning Outcome
The learner appreciates the purpose of marriage and develops skills of
friendship formation and control of emotions and instincts.
National Curriculum Development Centre
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner  • The spirit of love  • Discussing
• explains the  reads,  (Romans 5:5,  about the
meaning of  pronounces,  Galatians 5:22-25,  concept of
marriage.  spells and uses  1 John 4:12-19)  marriage
• identifies types  the following  • Marriage  • Carrying
of marriage.  words correctly:
– Meaning of  out research
• identifies  – marriage
marriage as a  on types of
reasons for  – love
social institution  marriages
marriage.  – relationship
– Purpose of  • Debating on
• identifies  – friendship
marriage  qualities of a
biblical  – bestiality
– Types of marriage  good partner
teachings  – sexually
– Biblical teaching  in marriage
and laws on  transmitted
and laws on  • Discussing
marriage.  diseases
marriage  about ways
• describes  – sexual
(Genesis: 2: 18 –  of preventing
the qualities  deviation
25, Leviticus 18:1-  sexually
of a good  – consent
18, Matthew 19: 3  transmitted
husband/wife.  – defence
– 6, 1Corinthians  diseases and
• explains the  7:1 – 16)  HIV and AIDs
meaning  • Marriage partners  • Sharing
of love and  – Qualities of a  experiences
relationships.  good husband  on how to
• mentions ways  – Qualities of a  behave well in
one can control  good wife  relation to the
him/herself in  • Love and  opposite sex
relation to the  relationships  • Brainstorming
spirit of love  – Meaning of love  on the
• identifies  (1 Corinthians 13:  meaning
sexual  4-7)  of love and
deviations  – Meaning of  relationship
and its effect  relationships  • Discussing
according to  (Ephesians 6: 1 –  sexual
the Bible.  4, Colossians 3:18  deviations and
• explains the  -21)  its dangers
effects of HIV
and AIDs.
Subject  Language  Content  Suggested
Competences  Competences  Activities
• explains ways  • The importance of  • Discussing
of controlling  good friendship  how people
and  and self-control  deviate from
preventing  • Sexual deviations  normal sexual
sexually  and their dangers  practices
transmitted  – Homosexuality
diseases.  – Incest
• practices good  – Fornication
behaviour.  – Adultery
– Prostitution
– Bestiality
• Control and
prevention
against sexually
transmitted
diseases biblically
Guidance to the Teacher
• Explain to the learners the meaning of marriage as a social
institution and its purpose.
• Ask the learners to mention the qualities of a good husband/
wife.
• Guide the learners to discuss the importance of good friendship
and self-control.
• Guide learners to talk about sexually transmitted diseases and
their causes.
• Explain to the learners how to prevent sexually transmitted
diseases.
• Lead learners to discuss sexual deviations and its implications.
• Put emphasis on the development of the relevant life skills. For
example, one way to avoid sexual immorality is to resist the
negative influence of peers. Alternatively, adolescents should
find better ways of solving problems than succumbing to sugar
daddies/ mummies.
• Relate what you teach to biblical teachings on relationships and
marriage.
National Curriculum Development Centre
Suggested Competences for Assessment
The learner:
• identifies reasons why people marry.
• describes the qualities of a good husband or wife.
• explains the biblical teaching on love and relationships.
• discusses the importance of good friendship and self-control.
• explains how to avoid sexually transmitted diseases.
• identifies examples of sexual deviations and its dangers.
• practises good behaviour.$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P7$mw$, 2, 6, $mw$6$mw$, $mw$The Spirit Makes us Free$mw$, null, null, null, null, $mw$Topic 6: The Spirit Makes us Free
6 Periods
Background
Freedom is the inner state of all who are fulfilling the potential of their
own created nature by worshipping and serving God. Freedom is not
about doing wrong, but about doing right; not to break the moral law,
but to keep it; not to forget God, but to turn to Him every moment, in
every endeavour and relationship; not to abuse and exploit others, but
to lay down one’s life for them and even for the life of animals with the
guidance of the Holy Spirit. God established the relationship between
man and animals. He gave people the authority over all that was created.
This means that people are to assume the control and protection of all that
God created.
This topic brings out the aspects of authority and freedom which are
necessary in each one’s life but they must be well understood if they are
to help people to develop. It emphasises the fact that the two should not
be misused. It also introduces the learners to the concept of human rights
and laws and how to respect others’ rights.
The topic will expose the learner to the concept of the electoral process
which should be free and fair and the people who are eligible for voting.
The learner will be helped to understand that voting is their right and
they should respect it.
Life Skills
• Friendship formation
– use of polite language
• Effective communication
– articulation
– confidence
– non verbal communication
• Empathy
–  supporting others
National Curriculum Development Centre
• Coping with stress
– being patient
– forgiving others
– accepting advice
• Non-violent conflict resolution
– resolving issues without fighting
– using appropriate language
– accepting defeat
• Coping with emotions
– not letting your emotions affect your decisions
– making critical decisions for different emotions
• Negotiation
–  temper control
–  using persuasive language
–  apologising
Values
• Caring
• Concern
• Love
• Cooperation
• Faithfulness
• Tolerance
Learning Outcome
The learner develops awareness of the rights and responsibilities of
individuals and appreciates the need for free and fair elections.
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner:  • Freedom and  • Asking and
• explains the • reads,  authority  answering
meaning  pronounces,  – Definition of freedom  questions
of freedom  spells and uses  and authority  about
and  the following  – Types of authority  freedom and
authority.  words  • Biblical teaching  authority
• identifies  correctly:  on freedom and  • Debating on
the types of  – freedom  authority (Mark 10:  freedom and
authority.  – authority  42 – 45, Matthew 22:  authority
• describes  – human rights  15-22, Romans 13:1-7,  • Reading
how people  – free  Jeremiah 10:23)  bible
misuse  – fair  – Proper use of freedom  verses on
freedom  – voting  and authority (John  freedom and
and  – rights  13:5)  authority
authority.  – leadership  – Animal rights  • Praying
• explains  • writes text  (Proverbs 12:10, Jonah  • Sharing
the biblical  on freedom  4:11)  experiences
teachings  and authority  – Ways of misusing  on elections
on freedom  appropriately.  freedom and  • Role-playing
and  authority  elections
authority.  • Human rights  • Sharing
• describes  – People’s rights and  lessons
a free  responsibilities  learnt about
and fair  – National laws which  the process
electoral  protect people’s  of free and
process.  rights.  fair elections
• explains  – The right to vote/to  • Discussing
how he/  be voted for  how to use
she can use  – An eligible voter  freedom and
freedom  – Characteristics of free  authority
and  and fair elections
authority  – Respecting peoples’
well.  rights.
National Curriculum Development Centre
Guidance to the Teacher
–  Guide learners to describe the concept of authority and
freedom.
–  Give examples of people with authority.
–  With examples, explain how people misuse their authority
and freedom.
–  Quote and explain the biblical teaching on authority and
freedom.
–  Explain the proper use of authority and freedom.
–  Describe the concept of human rights and freedoms of
animals.
–  Guide learners to mention the characteristics of free and fair
elections.
Suggested Competences for Assessment
The learner:
• explains the meaning of authority and freedom.
• describes how people misuse authority and freedom.
• explains the biblical teaching on authority and freedom.
• identifies national laws which protect people’s rights.
• outlines the characteristics of free and fair elections.
• states the five rights of animals.
• explains freedom and authority appropriately.
• participates in elections freely and fairly.$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P7$mw$, 2, 7, $mw$7$mw$, $mw$The Spirit Helps us to use His Gifts$mw$, null, null, 6, null, $mw$Topic 7: The Spirit Helps us to
use His Gifts  6 Periods
Background
The gifts are given to us so that we can accomplish the will of God. Jesus
promised that the Holy Spirit would live and abide in us forever. The
evidence that the promise is true is seen in the fruits the Holy Spirit bears
in our lives. The fruits are permanent traits that help us to share the very
nature of God. These are love, joy, peace and mercy.
This topic guides the learner on how the Holy Spirit works in
human beings and helps them appreciate individual talents as
well as understand why and how human beings should use their
talents responsibly. Our talents are gifts from God which we have
to use wisely. Talents are our best abilities that we have nurtured
through practice, personality, genetics, education and interest.
We are called to use our talents to serve others. God blesses each one of us
with gifts which are placed within us as individuals. Each one of us has a
unique gift which we have to nurture.
Life Skills
• Creative thinking
– initiating new ideas
– innovativeness
– finding different ways of doing things
• Effective communication
– verbal and non-verbal communication
• Self-awareness
– talking about one’s potential, feelings and emotions
– knowing one’s position and responsibility
• Self-esteem
–  expressing likes and dislikes
–  self-appreciation
–  talking about self
National Curriculum Development Centre
Values
• Cooperation
• Concern
• Appreciation
Learning Outcome
The learner appreciates and understands the importance of gifts, talents
and fruits of the Holy Spirit and uses them responsibly.
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner reads,  • Talents such as  • Talking about
• identifies  writes, pronounces  – Leadership  the gifts and
their talents  and uses the  – Business  fruits of the
and those  following words  – Academic  Holy Spirit
of different  correctly:  – Farming  • Dramatising
people.  – talents  – Preaching  how people
• describes how  – conscience  – Teaching  use the gifts
to use talents  – potential  – Sports  and fruits
• identifies the  – Entertainment  of the Holy
gifts and fruits  • Using our  Spirit
of the Holy  talents  • Memorising
Spirit.  • Creativity in  bible verses
• explains  use of talents  on gifts and
biblical  (Proverbs 11:  fruits of the
teachings on  24-25)  Holy Spirit
the gifts and  • Meaning of  • Praying
fruits of the  conscience  • Role-playing
Holy Spirit.  • The Holy  using the
• explains how  Spirit and the  talents
the Holy Spirit  conscience
guides us  (John 16: 6-15,
through our  1Corinthians 12:
conscience.  1-11)
• uses own  • The gifts and
talents  fruits of the
responsibly.  Holy Spirit
Guidance to the Teacher
• Using learner’s experiences, explain the meaning of talents.
• Guide them to explore and mention some of their talents and
those of their friends.
• Discuss how they use those talents and how they benefit the
community.
• Explain the meaning of conscience and its use.
• Describe the role of the Holy Spirit in guiding our conscience –
make use of bible texts.
• Discuss with learners the importance of the gifts and fruits of
the Holy Spirit.
• Guide the learners on how they can use the gifts and fruits of
the Holy Spirit and their talents.
Suggested Competences for Assessment
The learner:
• explores his/her talents.
• explains the best ways of using talents.
• identifies the gifts and fruits of the Holy Spirit.
• explains how to use the gifts and fruits of the Holy Spirit in
daily life.
• uses own talents responsibly.
Term III$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P7$mw$, 3, 8, $mw$8$mw$, $mw$Strengthened by the Spirit we Accept the Events of Life$mw$, null, null, null, null, $mw$Topic 8: Strengthened by the Spirit we
Accept the Events of Life
6 Periods
Background
In our daily life, we need knowledge and strength to handle different
events in life. The Holy Spirit gives us the Spirit of strength and when
we consistently work in the Spirit, we bear fruits. This topic brings to
the learners the ideas of success, failure, fear and courage. It guides the
learners on what brings about success and failure. The learners will be
equipped with skills of coping with emotions.
Life Skills
• Critical thinking
– giving reasons for action taken
– selecting and evaluating information
• Decision-making
– making choices
– telling consequences of decisions made
• Self esteem
– Self-appreciation
– talking about self
– expressing likes and dislikes
• Coping with emotions
– identifying other people’s emotions
– temper control
– apologising
• Coping with stress
–  being patient
–  accepting advice
–  talking about personal problems
–  Narrating past experiences
National Curriculum Development Centre
Values
• Confidence
• Responsibility
• Commitment
• Cooperation
• Patience
Learning Outcome
The learner develops skills to make necessary emotional adjustments to
cope with failure and fear as well as celebrate success.
Subject  Language  Content  Suggested
competences  Competences  activities
The learner  The learner  • Success and
• explains the  reads, writes,  failure  • Sharing
meaning of  spells,  – Define success  success
success and  pronounces  and failure.  stories
failure.  and uses the  (Job 1: 1-22,  • Memorising
• describes  following words  Joshua 7: 1-6, 8:1-  key verses
the causes of  related to the  23)  from the bible
success and  topic correctly:  – Causes of success  on success
failure.  – success  and failure  and failure
• explains how  – failure  – How God helps  • Writing
God helps  – cope  people to cope  stories on
people to  – fear  with positive  failure and
cope with  – courage  and negative  success
positive and  – emotions  experiences  • Discussing
negative  – pollutants  (Luke 4: 1-13,  about fear
experiences.  – natural  Matthew 14:23-  and how to
• explains the  habitat  31, Romans 12:3-  overcome it
causes and  – cruelty  13)  • Discussing
value of fear.  • Fear  about causes
• explains how  – The causes of  of fear in
Jesus was  fear in human  animals
strengthened  beings  • Setting
by the Holy  – The causes of  personal
Spirit.  fear in animals  goals
• manages own  – The value of fear  individually
emotions  – Bible teaching  • Saying
• describes  on fear and  prayers
causes of fear  courage (Gen. 15:  related to
in animals.  1, Joshua 1:5-9,  success
Isaiah 41: 10, 13,  • Sharing
Jeremiah: 1: 6 -8,  experiences
1 Peter 5:7, Mark  on how
14: 32-36)  to control
• Emotions  emotions
– Recognizing our  • Role-playing
emotions  success, fear
– Managing our  and courage
emotions
– God’s help in
managing our
emotions (Gen.
45, John 16: 33)
National Curriculum Development Centre
Guidance to the Teacher
• Guide the learners to tell what they understand by success and
failure.
• Guide learners to share experiences of failures and successes.
• Discuss the causes and effects of success and failure.
• Guide learners to role-play success, fear and courage.
• Guide the learners to read key verses about success and failure
and how God helps people to cope.
• Discuss with the learners possible causes and benefits of fear.
• Explain to the learners how they can recognise emotions.
• Guide the learners to read Genesis 45 and mention the emotions
felt by Joseph and his brothers.
• Discuss with the learners how to manage emotions.
• Explain God’s help in managing emotions and relate them to
real life.
• Disscuss with the learners causes of fear in animals.
Suggested Competences for Assessment
The learner:
• explains the meaning of success and failures.
• discusses causes of success and failure among people.
• explains how God helps people to cope with positive and
negative experiences.
• discusses the causes of fear in animals.
• identifies biblical teachings on courage and overcoming fear.
• explains bible teachings of coping with emotions and relates
them to real life experiences.
• manages own emotions.$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P7$mw$, 3, 9, $mw$9$mw$, $mw$Praying in the Spirit$mw$, null, null, 7, null, $mw$Topic 9: Praying in the Spirit  7 Periods
Background
The Holy Spirit is our unity with God, our source of communication
from God, and the guarantee that we are His children. Communication
is an important aspect of human life. It is the way through which people
exchange both verbal and non-verbal messages for purposes of creating
human fellowship. Prayer is the way through which people communicate
with God. Praying in the Spirit is an experience that comes from having
a relationship with God’s Holy Spirit. Jesus encouraged us to pray and
worship God in the Spirit. This topic brings to the learners knowledge
and skills of effectively communicating to God, hence enable them create
a good relationship with God.
Life Skills
• Effective communication
– confidence  —  articulation
• Critical thinking
– taking decision
• Self-awareness
– talking about one’s religion
– making choices  —  self-evaluation
• Friendship formation
– sharing
• Empathy
–  guiding others
–  working together
–  respecting other people’s opinions
Values
• Honesty
• Respect
• Appreciation
• Love
National Curriculum Development Centre
Learning Outcome
The learner develops communication skills with fellow human beings
and with God through fellowship and prayer.
Subject  Language  Content  Suggested
Competence  Competence  Activities
The learner:  The learner  • Meaning of  • Defining
• explains the  reads,  communication  communication
meaning and  • Importance of  • Explaining the
pronounces,
importance of  communication  importance of
communication.  writes and uses  • Ways of  communication
• describes  the following  communicating  with God.
ways of  key words  with God through  • Bible readings
communicating  correctly:  prayer  about prayer
to God through  • Importance of  • Sharing
prayer.  – praise  prayer  experiences
• mentions  – thanksgiving  • Prayers as  about
incidents of  – confession  a means of  communication
prayer in the  – intercession  knowing God  • Reciting
Old Testament,  – petition  better (Luke11:1-  different types
• explains  – dedication  13, John 20: 24-29)  of prayer
different types  • Types of prayer  as a way of
of prayer.  • Prayer in the Old  communicating
• mentions  Testament  to God
lessons learnt  • Incidents of  • Writing
from Jesus’  prayer (Exodus  a prayer
teaching on  15: 1- 8, 2 Samuel  communicating
prayer.  12: 13)  to God
• says prayers.  • Examples of  • Explaining
• explains why  prayer (Psalm 6:1-  Jesus’ teaching
he/she prays.  2; Psalm 51:1-8,1  on prayer
Kings 3:4-15)  • Saying prayers
• Jesus’ teaching  for different
and example of  purposes
prayer
• Lessons from
Jesus’ prayer life
(Mathew 14:23,
Mark 1:35)
• Practical
application of
prayer
Guidance to the Teacher
• Help the learners to understand the meaning of communication
and its importance.
• Guide the learners to mention ways they can communicate with
God.
• Ask the learners to give examples of different types of prayer.
• Explain to learners Jesus’ teaching and examples of prayer “our
Lord’s Prayer”.
• Ask learners to tell what they learn from Jesus’ prayer life.
• Ask learners to say a prayer.
• Ask learners to tell different incidents where prayer is applicable.
• Let learners write own prayers and identify the key message of
the prayer.
Suggested Competences for Assessment
The learner:
• explains the meaning and importance of communication.
• identifies ways of communicating to God through prayer.
• identifies incidences of prayer in the Old Testament.
• explains Jesus’ teaching and prayerful life.
• writes prayers for different circumstances.
• says prayers as communication to God and identifies the key
message of the prayer.$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P7$mw$, 3, 10, $mw$10$mw$, $mw$Growing in the Spirit$mw$, null, null, null, null, $mw$Topic 10: Growing in the Spirit
7 Periods
Background
In Topic 9 we looked at prayer as a way of communicating with God.
Prayer was frequently found in the gatherings of the early church guided
by the Holy Spirit. This topic brings out the prayer life of the people in the
Early Church. It also explains the place of the Holy Spirit in prayer and
the doctrine of sacrament and their importance to the church. It further
helps the learner relate the doctrine of sacrament to the modern Christian
life.
Life Skills
• Effective communication
– accuracy
• Creative thinking
– logical reasoning
• Decision-making
–  asking questions
Values
• Patience
• Love
• Care
Learning Outcome
The learner explores the prayer life of the church through the ages and
develops an understanding of the sacraments and their importance.
Topic Competence  Language  Content  Suggested
Competence  Activities
The learner:  The learner  • Prayer in the church  • Explaining
• describes the need  reads, writes,  – Prayer in the early  the need
for prayer as a  pronounces  church (Acts 2: 42-  for prayer
church and as  and uses the  47, 3: 6-8, 23: 1-3)  • Discussing
individuals.  following  – Prayer in church  the
• explains the meaning  history  meaning
words
and importance of  – Meaning of creeds  and
correctly:
sacraments to the  (Acts 3:1 – 10)  importance
– prayer
church.  • Sacraments in the  of
– creed
• identifies the  life of a Christian  sacraments
– sacraments
sacraments for  (Matthew 28: 19, 1  in the
– Holy Spirit
the different  Corinthians 14:23-26)  church
denominations  – Meaning of  • Talking
• explains the  sacraments  about the
interdenominational  – The number of  role of the
differences.  sacraments for  Holy Spirit
• discusses the role  the different  in prayer
of the Holy Spirit in  denominations  today
prayer as a church  – Importance of
and as individuals.  sacraments
• describes how he/  – The
she can participate in  interdenominational
church activities.  differences such as
Church of Uganda,
Roman Catholic and
Pentecostals
• Holy Spirit and
prayer
– Bible teaching about
the Holy Spirit and
prayer
– Positive attitude
towards prayer
• The Holy Spirit in
the church today
- New Pentecost
(Romans 12: 6)
– Participation in
church worship
National Curriculum Development Centre
Guidance to the Teacher
• Explain the meaning of prayer and its importance in church and
to individuals.
• Describe how prayer was conducted in the early church.
• Guide learners to recite the Apostles’ Creed.
• Guide them to identify the sacraments and their importance in
the church and in our lives today.
• Using the scriptures, explain the role of the Holy Spirit in
church, prayer and in our lives today.
• Help them develop a positive attitude towards prayer and
participation in church activities.
Suggested Competences for Assessment
The learner:
• explains the need for prayer as a church and as individuals.
• explains the meaning and importance of sacraments in the
church and in our lives today.
• states the role of the Holy Spirit in prayer and church.
• participates in prayer, worship and church activities.
• recites the Apostles’ creed.
• says a prayer.
Word List
Term I
• Creation, plan, promise, Holy Spirit, gifts, care, bridge, gap,
shelter, health care, kindness
• Christian, tradition, beliefs, reconciliation, death, life after
death, nations, organisations, culture, relief, development,
trade, partnership, rescue initiative
• Judaism, Bahia, symbols, Hinduism
• Buddhism, animal welfare, partnership, rescue, initiative,
needy, relief
Term II
• Service, needy, relief, organisation, selfishness, project,
marriage, love, relationship, friendship
• Bestiality, sexually transmitted, sexual deviation, consent,
defence
• Freedom, authority, human rights, free, fair, voting, rights,
leadership, talents, conscience, potential
Term III
• Success, failure, cope, fear, courage, emotions, pollutants,
natural habitat, cruelty
• Praise, thanksgiving, confession,  intercession,  petition,
medication, prayer, creed
• Sacraments, Holy Spirit, denomination, interdenominational$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P7$mw$, 1, 1, $mw$1$mw$, $mw$Qur’anic Extracts Regarding the Day of Judgment$mw$, null, null, 4, null, $mw$Topic 1: Qur’anic Extracts Regarding the
Day of Judgment  4 Periods
Background
The Qur’an describes the Day of Judgement as a day on which righteous
people will be rewarded and wrong doers will be punished. Belief in the
Day of Judgement is an article of faith. A number of events will take place.
There will be many signs for the Day of Judgement as told by Allah in the
Quran and Prophet Muhammad. These will include giving out to people
books containing records of their deeds, weighing people’s deeds on the
scale (Mizan) and fixing a narrow bridge (Siratwa).
Life Skills
• Effective communication
– articulation
– accuracy
– confidence
• Critical thinking
– analysing statements
– selecting and evaluating information
• Decision-making
–  telling consequences of decisions made
Values
• Appreciation
• Respect
• Endurance
• Preparation for the Day of Judgment
• Being righteous
Learning Outcome
The learner appreciates the extent to which belief in the Day of the
Judgement can affect our behaviour.
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner reads,  • Selected verses  • Reciting
• recites selected  writes, pronounces  regarding  selected verses
verses regarding  and uses the  the Day of  individually
the Day of  following words  Judgement  • Reading and
Judgement.  related to the topic  • Interpretation  interpreting the
• interprets the  correctly:
of the selected  selected verses
selected verses.  – Siratwa
verses  • Explaining the
• applies the  – Judgment
• Relationship  relationship
message in the  – Mizan
between the  between the
verses to his/her  (weighing scale)
selected verses  selected verses
daily life.  and daily life.  • Identifying
• identifies the  • Events of  events of
events of the Day  the Day of  the Day of
of Judgment.  Judgement: (6:  Judgement
• explains the  51, 7: 187  • Explaining the
significance of  • 33: 63, 56: 11-  significance of
those events.  56)  the events
• Significance  • Discussing
of the events  the message
of the Day of  and lessons
Judgement  learnt from
the selected
verses through
brainstorming
Guidance to the Teacher
• Help learners revise the previous Surah in the P6 Syllabus.
• Explain the meaning of Surah to the learners.
• Invite a mullah to recite the Surah correctly if need be.
• Help learners to relate the message in the Surah to their daily
life.
• Help learners with special needs by using the best methodology
suitable to them.
National Curriculum Development Centre
• Guide learners to discover the meaning of key words in the
Surah. These are other relevant verses 56: 27-40, 3: 185, 18: 47-49
• Guide the learners in the discussion of the events of the Day
of Judgement: trumpet, giving out records, Mizan, Siratwa,
intercession, fate of righteous and wrong doers.
Suggested Competences for Assessment
The learner
• recites selected verses.
• gives the meaning of selected verses.
• explains the relevance of the Surah to daily life.
Theme 2: Tawhiid (Faith)$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P7$mw$, 1, 2, $mw$2$mw$, $mw$Hypocrites$mw$, null, null, 4, null, $mw$Topic 2: Hypocrites  4 Periods
Background
The word hypocrisy is defined as an act or a practice of feigning to be
what one is not, or to feel what one does not feel; especially, the false
assumption of goodness. Therefore, a hypocrite is a pretender and
dissembler to virtue or piety.
There are some faults prevalent in society that a person may acquire,
nurture and establish within himself which affect his personal behaviour.
The fault of hypocrisy is one of them. For instance, the Arab non-believers
whose leader was Abdulah bin Ubayy bin Salul pretended to be Muslim
believers, yet they were not. Fortunately, the Prophet knew them and
received revelation from Allah about their conspiracies. Allah hates those
people who acquire this fault, and he therefore warns them that their
punishment is indeed hell. This topic will enable the learner reflect on
his/ her daily life, as it reflects our behaviour, our manners, our faith in
Allah, and his teachings.
When Prophet Muhammad (PBUH) migrated to Medina, the Yathribites
were divided into three categories.
a) Arab Muslim believers
b) Arab non-believers
c) Jews
Life Skills and Indicators
• Assertiveness
– being open
– giving reasons for action taken
• Effective communication
–  confidence
–  logical thinking
National Curriculum Development Centre
• Self-esteem
–  expressing likes and dislikes
–  self-appreciation
Values
• Righteousness
• Honesty
• Uprightness
Learning Outcome
The learner acquires knowledge and appreciates hypocrites and their
threats to the Muslim community in Yathrib and relates it to daily life.
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner defines  • Definition of  • Describing
• defines the  and uses the  Munafiqun  hypocrite
Munafiqun.  following words  • Characteristics  • Discussing who
• explains the  related to the topic  of Munafiqun  a hypocrite is
characteristics  correctly:  • Description  • Discussing
of Munafiqun.  – Yathrib  of the  the dangers
• describes the  – Munafiqun  characteristics  and threats of
characteristics  – hypocrites  of the  hypocrites
of the  – affectation  hypocrites of  • Identifying
hypocrites of  Yathrib  ways of
Yathrib.  • Dangers and  avoiding
• explains the  threats of  hypocrites
threats of the  hypocrites  • Sharing
hypocrites.  • Ways of  experiences
• identifies ways  avoiding  about
of avoiding  hypocrites in  hypocrites
hypocrites in  society today
society today.  • Relevance of
• relates the  the topic to
topic to the  daily life.
daily life.
Guidance to the Teacher
• Introduce this topic by telling a story from your experience
about hypocrites. Give learners a chance to tell theirs.
• Guide learners to identify instances in which the conduct of
hypocrites was harmful to Muslim interests in Medina.
• Explain the way the hypocrites were tolerated by the Muslim
community in Medina.
• Share experiences on the presence of people with wicked hearts
and those who adopt double standards in every community
including Ugandan communities.
• Guide learners to explain how hypocrites affect our daily life
today.
Note
Hypocrites are the source of disharmony and instability in society. For
example, they rig elections, con people and practice corruption.
Suggested Competences for Assessment
The learner:
• explains Munafiqun (hypocrites).
• states the characteristics of Munafiqun.
• explains the dangers of Munafiqun to society.
• identifies dangers of hypocrites.
• states ways of avoiding hypocrites.
• avoids hypocrites.
Theme 3: Fiqh (Practice)$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P7$mw$, 1, 3, $mw$3$mw$, $mw$Rites of Hajj$mw$, null, null, 4, null, $mw$Topic 3: Rites of Hajj  4 Periods
Background
Hajj is a pilgrimage to Mecca. It is the fifth pillar of Islam and is performed
by only those who can afford the expenses. In some Muslim countries,
a person who has performed Hajj assumes a title of Al-Haj or Hajat. In
other Muslim countries, the title is not important although they perform
Hajj. The rituals (rites) of Hajj are prescribed by the Qur’an and Hadith.
Hajj is important socially, politically, and economically.
Life Skills and Indicators
• Self-esteem
– self-appreciation
• Self-awareness
– self-identification
– talking about self
• Assertiveness
–  standing up for one’s rights
–  being open
Values
• Socialisation
• Uprightness
• Determination
Learning Outcome
The learner appreciates the benefits of performing Hijj and practices
virtues that enhance togetherness.
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner  • Definition of  • Defining Hijj
• talks about Hijj  defines and uses  Hijj  • Sharing
and its rituals  the following  • Importance  experiences
• explains the  words related to  of Hijj  about any Al-
importance of  the topic correctly:  • Relevance of  Haj they have
Hijj  – Umra  Hijj to daily  met
• relates Hijj to  – Sa’y  life  • Discussing the
daily life  – Tawaf  • How Hijj  benefits of Hijj
• describes the  – Arafa  can change  • Asking and
rites of Hijj  – Mina  one’s life  answering
• demonstrates  – Jamarat  • Religious  questions
how Hijj is  – pilgrimage  symbols  on how the
performed  – rites  located in  performance of
• explains how  Mecca and  Hijj can change
Hijj can change  Medina  one’s behaviour
ones behaviour  • Reciting a
• identifies  poem on Hijj
religious  • role-playing
symbols  how Hijj is
located in  performed
Mecca and  • Identifying
Madina  religious
symbols
Guidance to the Teacher
• Introduce the topic by asking questions on Hijj.
• Use existing textbooks to discuss “the rites of Hijj and Umra”.
• Help learners identify the relevance of Hijj to daily life.
–For instance, the titles Al-Haj and Hajat bring pride and
respect to the owners in society and make them join the
ranks of the elders.
– Hijj increases one’s exposure to other cultures and interaction
with people from all over the world.
• Help learners identify the key words and use them to write
complete sentences.
National Curriculum Development Centre
• Mention the religious symbols located in Mecca and Medina
such as Jabal Rahma, cave of Hira, Masjid al Gamamah, Masjid
al Qiblatain, Masjid Quba Bagie.
• Guide learners to demonstrate the performance of Hijj.
• Help learners recite a poem on the important sites in Mecca.
• Use a guided discussion to identify the relevance of Hijj to a
Muslim.
Suggested Competences for Assessment
The learner:
• defines Hijj.
• identifies the rituals of Hijj.
• mentions the importance of Hijj.
• explains the relevance of Hijj to daily life.
Theme 4: Hadith (Prophetic Traditions)$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P7$mw$, 1, 4, $mw$4$mw$, $mw$Upholding Good Health$mw$, null, null, 5, null, $mw$Topic 4: Upholding Good Health  5 Periods
Background
Visiting the sick is one of the obligations of a Muslim, according to Hadith.
This has been a tradition among Muslims since the time of the Prophet,
for such a visit brings comfort to the sick and hastens his/her recovery.
The topic will enable learners appreciate the importance of visiting the
sick which involves a number of things including:
i)  taking food and drinks to them
ii)  giving them medicine
iii) giving the assistance they may need
There are many types of diseases as there are categories of sick people.
The most serious diseases today in Uganda are HIV/AIDS, STDS and
malaria.
The topic will further help learners identify Islamic prescribed medicine
to supplement that sold in pharmacies and drug shops for the sick. The
Islamic medicines include:
a)  Honey
b)  Habbat Sauda
c)  Zam Zam
d)  Dates
Life Skills and Indicators
• Peer resistance
–  standing up for one’s values and belief
–  standing by one’s principle
National Curriculum Development Centre
• Empathy
– supporting others
– caring for others
– guiding others
– comforting others
• Coping with emotions
–  making critical decisions
–  being sensitive to other people’s feelings
Values
• Care
• Respect
• Privacy
• Cooperation
• Protecting one’s health
• Attending to the sick
• Avoiding early sex
• Avoiding HIV and STDs
Learning Outcome
The learner appreciates and practices Islamic teachings regarding
medicine and treatment of the sick.
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner  • One Hadith  • Reciting
• recites one  uses the  regarding  relevant
Hadith  following  visiting the sick  Hadiths
regarding  words related  • One Hadith  • Interpreting
visiting the sick.  to the topic  regarding  the Hadiths
• recites one  correctly:
medicine and  • Identifying
– honey
Hadith  treatment  problems and
regarding  – dates
• Interpretation of  consequences
– Habbat
medicine.  the Hadiths  of early sex
• interprets the  – Sauda
• Relevance of the  and pregnancy
Hadiths recited.  Hadith to daily  • Discussing
• relates the  life.  causes of HIV
Hadiths to daily  • Problems and  and STDs
life.  consequences  and ways of
• identifies  of early sex and  avoiding them
problems and  pregnancy  • Discussing
consequences of  • Categories of  types of
pre-marital sex  diseases:  Muslim
and pregnancy.  – HIV/AIDS  medicines
• mentions  – STI/STDs
categories of  – Examples of
diseases such as:  STDs
– STI/STDS  – Causes of HIV
– HIV/AIDS.  and STDs
• gives examples  • Ways of avoiding
of STDS.  HIV/STDs
• explains causes  • Religious
of HIV and  implications
STDS.  • Muslim medicine
• identifies
the medicine
prescribed by
Islam
Guidance to the Teacher
• Guide learners to perform a play about visiting and caring for
the sick. Let them tell you experiences when they fell sick and
were visited.
• You should endeavour to make the required resources available.
National Curriculum Development Centre
• Introduce the Hadith written on the chart; “The prophet said
a Muslim owes another Muslim six things … he mentioned
visiting him/her when he is sick”.
• Introduce another Hadith on medicine “Zam Zam cures the
sickness for which it is taken”.
• Introduce the Hadith The Prophet said, “For every diseases
there is a cure”.
• Allow learners to repeat the Hadiths after you, several times.
• Introduce the key words to the learners.
• Ask learners to use the key words in sentences.
• Ask learners to brainstorm on serious diseases and let them
mention their remedies. The Prophet said for every disease God
provides medicine. This implies that even for HIV/AIDS, there
is a cure which is yet to be discovered.
• Brainstorm with learners on what can be done for the sick.
Suggested Competences for Assessment
The learner:
• recites one Hadith concerning visiting the sick.
• recites one Hadith concerning medicine and treatment.
• explains problems and consequences of early sex and pregnancy.
• explains the causes and effects of HIV and STDs.
• identifies ways of avoiding HIV and STDs.
• explains how he/she can help sick people in the community.
• helps the sick.
Theme 5: History of Islam$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P7$mw$, 1, 5, $mw$5$mw$, $mw$Asian Muslim Communities in Uganda$mw$, null, null, 4, null, $mw$Topic 5: Asian Muslim Communities in
Uganda  4 Periods
Background
Among the workers who constructed the Uganda Railway was the Asian
Muslim community. The Asian Muslim communities especially the
Ismail community have great contributions to the development of the
Muslim community in Uganda through construction of mosques and
schools under East Africa Muslim Welfare Society (EAMWS). This topic
enables the learner to appreciate the contribution made by Asian Muslim
communities.
Life Skills
• Critical thinking
– analysing statements
– responding to questions
• Creative thinking
–  logical reasoning
Values
• Peaceful co-existence
• Commitment
• Tolerance
• Co-operation
• Appreciation
Learning Outcome
The learner appreciates the value of living together and adopts methods
for co-operation with members of different cultural backgrounds.
National Curriculum Development Centre
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner:  • The Asian  • Brainstorming
• identifies  • uses the  communities  on the Asian
the Asian  following  which made a  communities
communities  words  contribution in  which made a
which made a  related to  Uganda (Ismaili  contribution in
contribution  names of  and Bohra)  Uganda
in Uganda.  the Asian  • Contributions
• explains the  community  of the Asian  • Discussing the
contribution  correctly.  Muslim  contributions
of these  – Sunni  communities  of Asian
communities  – Shia  to the  communities
to the  – Ismaili  development  in the spread
development  – Aga Khan  of Islam in  of Islam in
of Islam in  – Bohra  Uganda  Uganda
Uganda.  • African  • Sharing lessons
Traditional  learnt
Religion
Guidance to the Teacher
• Introduce the topic by sharing expericences of contributions to
spread Islam in Uganda.
• Guide learners to describe Asian communities in Uganda.
• Guide learners to discuss the significant contributions rendered
by the Ismaili and Bohra communities to the development of
the Muslim community in Uganda.
Suggested Competences for Assessment
The learner:
• describes the Asian Muslim communities in Uganda.
• states the contributions of these communities to the development
of Islam in Uganda.
• shares the lessons learnt from the Muslim communities in
Uganda.
Term II
Theme 1: Reading from the Qur’an$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P7$mw$, 2, 6, $mw$6$mw$, $mw$Qur’anic Extracts Regarding Hijj$mw$, null, null, null, null, $mw$Topic 6: Qur’anic Extracts Regarding Hijj
5 Periods
Background:
The Qur’an orders Muslims to observe Hijj for those who can afford
the expenses. Verses 196-200 of Surat Baqara give clear instructions and
guidance to the Al-Hajj on performance of Hijj. They give guidance on;
sacrifice, expiation, inability to complete Hijj because of sickness or being
denied access to places of rituals.
In the pre-Islamic Hijj, the nobles stayed in a special place at Arafat and
did not mix with ordinary people. Verse 199 orders Muslims to ignore this
custom and join a gathering at Arafat. This topic will help the learners to
understand Qur’anic extracts regarding Hijj and the importance of Arafat.
Life Skills
• Effective communication
– logical thinking
– articulation
• Interpersonal relationships
–
knowing how to behave with different people under
different circumstances
• Empathy
–  supporting others
–  guiding others
–  using appropriate language
Values
• Equality among people
• Non-discrimination
• Respect for holy places
• Appreciation
Learning Outcome
The learner appreciates the forbidden practices in Hijj, and the solutions
to problems that may cause failure to perform some rites of Hijj.
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner  • The forbidden  • Reciting and
• identifies the  reads, writes,  practices in  memorising
forbidden  pronounces  Hijj.  Qur’anic
practices in Hijj.  and uses the  • Importance  extracts
• explains the  following words  of the Arafat  individually
importance  related to the  Assembly  • Interpreting
of the Arafat  topic:  • Recitation  the verses
Assembly  of Qur’anic  • Brainstorming
• recites Qur’anic  – Arafat  extracts  on the message
extracts  – sacrifice  regarding Hijj  and lessons
regarding Hijj  – expiation  • Interpretation  learnt from
• interprets  of the selected  Qur’anic
Qur’anic  extracts  extracts
selected extracts.  • The relevance  • Discussing the
• relates message  of the extracts  relevance of
in these extracts  to daily life  the extracts to
to his/her daily  daily life
life.
Guidance to the Teacher
• Compare the school assembly to pilgrim’s assembly at Arafat,
and help learners see similarities and differences between the
two.
• Discuss with learners what the school has recommended for
those who do not fulfil school obligations. Use this discussion
to discover what the Qur’an has legislated for those who fail to
perform some rites of Hijj.
• Explain to learners the present arrangement of choosing special
seats for school management at school functions and the way
this contrasts with Arafat.
• Guide learners to identify the key words and use them to
construct full sentences.
National Curriculum Development Centre
• Guide learners to dramatise the activities that take place at
Arafat.
• Lead the learners to recite the Qur’anic extracts regarding Hijj.
Where necessary invite a mullah or school sheikh to assist recite
the extracts correctly.
• Explain to the learners the meaning of the given extracts.
• Lead the learners into a discussion to identify the relevance of
the Qur’anic extracts to daily life.
Suggested Competences for Assessment
The learner:
• recites Qur’anic extracts regarding Hijj.
• tells the meaning of the extracts.
• explains and relates the relevant extracts to daily life.
Theme 2: Tawhiid (Faith)$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P7$mw$, 2, 7, $mw$7$mw$, $mw$Islam and other Religions$mw$, null, null, null, null, $mw$Topic 7: Islam and other Religions
5 Periods
Background
Islam has many virtues that are similar to those of other religions. One
would say that the majority of the principles, concepts, and objectives are
the same for all religions such as worship, supernatural being, humanity
and sacrifice. However, the perception of these principles is different.
This topic will enable the learner to identify and appreciate other religions,
their differences and similarities with his or her own.
Life Skills
• Friendship formation
– sharing
– using polite language
• Interpersonal relationships
– knowing how to behave with other people
• Self-awareness
Values
• Peaceful co-existence
• Tolerance
• Appreciation
Learning Outcome
The learner appreciates the similarities and differences between Islam
and other religions and learns skills of harmonious living.
National Curriculum Development Centre
Subject  Language  Content  Suggested
competences  Competences  Activities
The learner:  The learner uses  • Concept of God  • Discussion
• explains the  the following  according to  about the
concept of  words related  Islam  concept of
God according  to the topic  – Similarities  God according
to Islam.  correctly:  and differences  to Islam
• explains  between Islam  • Identifying
similarities  – Qur’an  and other  the similarities
between Islam  – Bible  religions in  and
and other  – Vidas  Uganda such as  differences
religions in  – Bahaullah  Baha’ism  between Islam
Uganda.  (founder of  – Christianity  and other
• explains the  Bahai faith)  • African  religions
differences  – revelation  traditional  • Sharing
between Islam  – sin  religion, and  experiences
and other  – destiny of  Hinduism in  about the
religions in  the soul  relation to:  concept
relation to:-  – life after  – concept of God  of God,
– nature of God  death  – concept of  revelation,
– prophethood  – traditional  revelation  prophethood,
– destiny of the  – prophethood  and life after
soul  – life after death  death.
– concept of  – sin  • Visiting
sin.  different
• appreciates  places of
other  worship
religions.
• interacts
freely with
people
of other
religions.
Guidance to the Teacher
• Introduce the lesson by asking learners to narrate their
experiences with people of different faiths.
• Invite resource people from different religions to tell learners
about the virtues of their religions.
• Do not go into details of explaining similarities and differences
between religions. Confine yourself to positions of each religion
on:
(i)  nature of God
(ii) prophethood
(iii) destiny of the soul
(iv) concept of sin
• Guide learners to identify the keywords in the topic and use
them to construct meaningful sentences.
• Brainstorm with learners on each of the following: concept of
God, revelation, prophethood and life after death as perceived
by the various members of other faiths.
• Guide learners to write a story on how to develop and sustain a
good relationship.
• Summarise the lesson by asking learners to identify the shared
values between the various faiths.
Suggested Competences for Assessment
The learner:
• states the similarities and differences between Islam and other
religions.
• explains the different concepts regarding God, revelation and
prophethood.
• talks about sin and life after death.
• explains the consequences of sin.
• appreciates other religions.
• interacts freely with people of other religions.
Theme 3: Hadith (Prophetic Traditions)$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P7$mw$, 2, 8, $mw$8$mw$, $mw$Importance of Hijj$mw$, null, null, 6, null, $mw$Topic 8: Importance of Hijj  6 Periods
Background
Hijj is the fifth pillar of Islam. A person who performs pilgrimage is forgiven
of all his/her sins. In Theme Three, the learners learnt how to perform
Hijj. Topic 3 talks about the rites of Hijj and Topic 6 supplements these
rites with extracts from the Qur’an verses (196-200). This topic introduces
the learner to the importance of Hijj. There are benefits obtained from
one’s journey to Mecca and Medina according to verse 28 Surat al Hijj.
Life Skills
• Creative thinking
– logical reasoning
• Self-awareness
– self identification
– making choices
• Decision-making
–  asking questions
Values
• Appreciation
• Networking
• Communication
Learning Outcome
The learner gains knowledge and appreciates the importance of Hijj and
demonstrates a willingness to perform Hijj.
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner  • The two   Memorising the
• recites two  reads, writes  Hadiths on the  Hadith
Hadiths  and uses the  importance of  • Explaining the
concerning  following  Hijj.  meaning of the
the  words correctly:  • Meaning of the  Hadith
importance of  – valid  two Hadiths  • Asking and
Hijj.  – reward  • Application of  answering
• interprets  – Janah  the Hadith in  questions about
the two  – obscene  daily life  the message of
mentioned  – vulgar  the Hadith
Hadiths.  – innocent  • Explaining the
• relates the  importance of
message  Hijj
contained in
the Hadith to
daily life.
Guidance to the Teacher
• Make use of the two Hadiths given at the end of this topic.
• Help learners identify the new words in the topic and use them
in meaningful sentences.
• Through guided discussion, lead learners to discover the
meaning of the Hadith.
• Engage learners in a discussion to discover the relevance of the
Hadith to daily life.
• Guide learners to write a story on the importance of the Hadith.
Suggested Competences for Assessment
The learner:
• narrates two Hadiths regarding the importance of Hijj.
• explains the meaning of the two given Hadiths.
• demonstrates readiness to perform Hijj.
NB: Invite a resource person to help with the recitation of the two Hadiths
where necessary.
National Curriculum Development Centre
Hadith 1
“Man Hajja Hatha Al-Bayita wa Lam Yaf-sug
Raja-a ka yawumi waladatimu ummhu”
Meaning of Hadith 1
“Whoever performs Hijj and does not indulge in obscene acts or use
vulgar language, is forgiven all his/her sins; and becomes as innocent as
a baby”.
Hadith 2
“Al-Hajj Al Mabruul Layisa La hu jaza Illal Al-Jannah”
Meaning of Hadith 2
“A valid Hijj is rewarded by paradise”. Refer to Qur’anic extracts.
Theme 4: Fiqh (Practice)$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P7$mw$, 2, 9, $mw$9$mw$, $mw$Hijj and Umra$mw$, null, null, 5, null, $mw$Topic 9: Hijj and Umra  5 Periods
Background
The prophet said “Learn from me the rites of your Hijj. The prophet
performed one Hijj and nine Umras. Today, both Hijj and Umra are
performed the way the prophet performed them. The learner has already
studied extracts from the Qur’an regarding Hijj and is familiar with the
rites of Hijj. He/she is yet to discover the way Hijj and Umra can be
combined together. There are three types of Hijj performed in this way:
(i)  Ifrad (singular)
(ii) Qiran (combined)
(iii) Tamattu (performance of Umra before Hijj)
Life Skills
• Effective communication
– fluency
– articulation
• Interpersonal relationship
–  interacting freely with others
–  knowing how to behave with different people
Values
–  Solidarity
–  Togetherness
–  Appreciation
Learning Outcome
The learner appreciates the importance of Hijj and Umra as an occasion for
showing solidarity and demonstrates skills for living with other people.
National Curriculum Development Centre
Subject  Language  Content  Suggested Activities
Competences  Competences
The learner:  The learner  • A Hadith  • Narrating
• recites one  uses the  regarding  a Hadith
Hadith  following  performance  concerning Hijj
regarding  words related  of Hajj and  and Umra
performance  to the topic  Umra  • Discussing the
of Hijj and  correctly:  • Differences  similarities
Umra.  between Hijj  between Hijj and
• states the  – rites  and Umra  Umra
difference  – Ifrad  • Types of Hijj  • Identifying
between Hijj  – Qiran  • How Hijj and  the difference
and Umra.  – Tamattu  Umra are  between Hijj and
• explains the  combined  Umra
three types of  • Discussing the
Hijj.  three types of Hijj
• explains  i.e. Ifrad, Qiran,
how Hijj and  Tamattu
Umra can be  • Explains how Hijj
combined.  and Umra can be
combined
Guidance to the Teacher
• Revise the previous topics about Hijj.
• Display a chart to show learners places where both Hijj and
Umra are performed.
• Guide the learners to discover the types of Hijj.
• Divide your class into groups and give each group one of the
following tasks:
– Demonstrate how Qiran is performed.
– Demonstrate how Ifrad is performed.
– Demonstrate how Tamattu is performed
• Allow learners with disabilities to participate in this activity.
• Guide learners to use the key words in the topic in complete
sentences.
• Lead learners to recite Hadith regarding performance of Hijj
and Umra.
Suggested Competences for Assessment
The learner:
• recites a Hadith regarding the performance of Hijj and Umra.
• explains the different types of Hijj.
• states the differences between Hijj and Umra.
• explains how Hijj and Umra can be combined.
Suggested Hadith
“Hajj is Arafat”
• Refer to previous Hadiths on Hijj
Theme 5: History of Islam$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P7$mw$, 2, 10, $mw$10$mw$, $mw$Important Muslim Personalities in Uganda$mw$, null, null, 6, null, $mw$Topic 10: Important Muslim Personalities
in Uganda  6 Periods
Background
There are a number of prominent promoters of Islam whose study
inspires others to emulate their examples. This topic will help learners
to appreciate the indigenous people who promoted Islam in Uganda
although it was a foreign religion introduced by Arab traders. In this
topic, the learner will further be introduced to some of the important
Muslim personalities in Uganda.
Life Skills
• Assertiveness
– listening and valuing what others say
– expressing one’s point of view
• Critical thinking
– taking a decision
– responding to questions
• Non-violent conflict resolution
–  resolving issues without fighting
–  negotiating
–  using appropriate language
–  assisting others to come to an understanding
–  coping with stress
–  accepting defeat
• Peer resistance
– standing up for one’s values and beliefs
– defending one’s decisions
– standing by one’s principles
• Negotiation
Values
• Dedication to a cause  •  Consistency
• Develop a philosophy of life  •  Tolerance
Learning Outcome
The learner appreciates the contributions made by important personalities
to the promotion of Islam in Uganda, and emulates them.
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner uses  • Important  • Giving
• identifies the  the following  Muslim  biographies
important  words correctly:  personalities in  of important
Muslim  Uganda  religious
personalities  – personality  • Biographies of  Muslim
in Uganda.  – contribution  the following  personalities in
• gives the  important  his/her locality
biographies  personalities in  • Discussing the
of the  Islam:  qualities of
following  – Badru  an important
important  Kakungulu  Muslim
personalities  – Anas Kinyiri  personality
in Islam:  – Juma Munuulo  • Identifying the
– Badru  – Zaid Mugenyi  characteristics
Kakungulu  Asooka  of the
– Anas Kinyiri  – Mbogo  personalities as
– Juma  • Their  they study their
Munuulo  contribution to  biographies
– Zaid  Islam  • Sharing
Mugenyi  experiences
Asooka  on how the
– Mbogo  study about
• explains their  important
contribution  personalities
to Islam.  helps to
improve one’s
life
• Writing essays
on these
personalities
• Sharing what
he/she will
do to support
Islam
National Curriculum Development Centre
Guidance to the Teacher
• Every community has had some people who contributed to its
development. Help individual learners to identify names of
people who donated land and helped in the development of
his/her school. Compare their deeds with those of the Muslim
personalities.
• As you plan for your activities, consider learners with special
needs.
• Introduce the key words in the topic and let learners use these
words in meaningful sentences.
• Help learners to identify characteristics of an important person.
• Lead learners to talk about important personalities. This may
help them improve their lives.
• Give learners an assignment to write about important
personalities.
• Encourage learners to say what they will do to support Islam.
Suggested Competences for Assessment
The learner:
• identifies important personalities in Islam in Uganda.
• states the biographies of important Muslim personalities in
Uganda.
• explains their contributions to the development of Islam in
Uganda.
• explains the lessons learnt from the Muslim personalities.
Term III
Theme 1: Reading from the Qur’an$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P7$mw$, 3, 11, $mw$11$mw$, $mw$Qur’anic Teaching on Women$mw$, null, null, 4, null, $mw$Topic 11: Qur’anic Teaching
on Women  4 Periods
Background
The Qur’an refers to the way women of the pre-Islamic Arabia were
treated. It redressed the malpractices and attitude of the pre-Islamic
society towards women in Arabia. A whole chapter was devoted to the
discussion of women issues. This chapter, the fourth in the Qur’an is
called Al-Nisae (Women). This is intended to affirm the value that Islam
attaches to women as important members of the society. However, modern
politicians have exploited women under the guise of helping them to
improve their conditions. This topic will enable the learner appreciate the
status and rights of women in Islam.
Life Skills
• Empathy
– supporting others
– using appropriate language
• Self-awareness
– knowing one’s position and responsibility
– self-identification
• Self-esteem
–  self-awareness
–  talking about self
Values
• Respect
• Love
• Concern
• Appreciation
Learning Outcome
The learner understands and appreciates the status of women and
demonstrates readiness to practice rights granted to women.
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner  • The status  • Talking about
• explains the  reads, writes,  and rights  the status
status and rights  pronounces  of women in  and rights
of women in  and uses the  Islam  of women in
Islam.  following words  • The status  Islam
correctly:
• explains the  and rights  • Discussing
– Nisae
status and  of women  the status
– Talaq
rights of women  according to  and rights
– Nikah
according to  God  of women as
– Mahr
God.  • Qur’anic  granted by
– Idda
• recites Qur’anic  extracts from  God, not by
– status
extracts from  Surat Nisae  fellow human
– rights
Surat Nisae  related to  beings
– discrimination
related to  women  • Reciting and
women.  • Interpretation  memorising
• interprets  of the verses  the verses
selected verses  from Surat  individually
from Surat  Nisae  • Reciting
Nisae.  • Relationship  selected
• relates the  between the  verses with
verses to his/  selected verses  the assistance
her daily life.  and daily life  of a mullah or
• Relevance of  school sheikh
the selected  • Interpreting
verses to daily  the verses
life.  • Sharing
experiences
on lessons
learnt from
the verses
• Discussing the
relevance of
the verses to
the daily life
National Curriculum Development Centre
Guidance to the Teacher
• Introduce the lesson by referring to the previous Qur’anic
extracts in Term II.
• Devise teaching methods so as to take care of learners with
disabilities.
• Make use of a resource person, where applicable, to interpret
some verses.
• Introduce the key words and make sure the learners are able to
use them in their own sentences.
• Use a rote method to ensure proper memorisation of the verses.
• Use guided discussion and demonstration to illustrate the
meaning of the verses.
• Help learners relate what they learn to real life.
Suggested Competences for Assessment
The learner:
• recites extracts from Surat Nisae related to women.
• explains the status and rights of women as granted by God, not
by fellow human beings.
• interprets the verses.
• relates what is learnt to real life experiences.
Theme 2: Tawhiid (Faith)$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P7$mw$, 3, 12, $mw$12$mw$, $mw$Obedience and Social Security$mw$, null, null, 4, null, $mw$Topic 12: Obedience and
Social Security  4 Periods
Background
The Qur’an calls upon Muslims to obey Allah and their leaders (ULUL-
Amr). The word “obedience” implies that there is somebody to be obeyed.
This person has authority over others as a parent, a community leader,
an Imam, or a head of an institution. However, apart from obedience to
God which is absolute, obedience to other creatures should be within the
confines of Sharia.
Life Skills
• Non- violent conflict resolution
– resolving issues without fighting
– using appropriate language
• Negotiation
– apologising
– requesting
– responding appropriately
• Critical thinking
• Decision-making
• Assertiveness
Values
• Obedience to Allah
• Obedience to authority
• Social security
• Respect
Learning Outcome
The learner appreciates the importance of obedience in promoting
security in society.
National Curriculum Development Centre
Subject  Language  Content  Suggested Activities
Competences  Competences
The learner:  The learner  • Concept of  • Explaining
• explains the  reads and  obedience  the concept of
concept of  writes the  • Who should be  obedience
obedience.  following  obeyed:  • Identifying who
• identifies  words related  – God  should be obeyed
to the topic
who should  – parents  • Sharing
in complete
be obeyed:  – authority  experiences about
sentences:
– God  obeying school
– Twa-ah
– parents  – leader  • How obedience  authorities
– leaders  – security  promotes  • Identifying
• practices  – obedience.  security in the  advantages of
obedience so  home and in  obedience at
as to promote  society  different levels
security in  • Consequences  • Discussing the
a home and  of disobedience  reasons for
society at  obedience to
large.  parents
• explains the  • Discussing the
consequences  consequences of
of  failure to obey
disobedience.  God, parents and
authority
• Role-playing
obedience at
different levels
• Writing creatively
about obedience
Guidance to Teacher
• Introduce the lesson by doing a revision of the topic: “Islam and
other Religions”.
• Use various teaching methods to cater for learners with
disabilities.
• Introduce the key words and explain them.
• Explain the concept of obedience and how it leads to social
security.
• Guide learners to identify the consequences of disobedience.
Suggested Competences for Assessment
The learner:
• explains the concept of obedience.
• identifies who should be obeyed.
• explains the way obedience promotes security in the home and
in society.
• narrates consequences of disobedience.
• practices obedience in the society.
Theme 3: Fiqh (Practice)$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P7$mw$, 3, 13, $mw$13$mw$, $mw$Rites of Umra$mw$, null, null, 4, null, $mw$Topic 13: Rites of Umra  4 Periods
Background
There are a number of historical sites in Mecca and Medina which gain
their importance from being associated with Prophet Muhammad’s
mission. Any visit to these sites in months other than that of Thul – Hijj is
called Umra. Therefore, Umra is a lesser Hijj, and can be performed any
time in the year. This topic will enable learners appreciate the rites and
importance of Umra.
Life Skills
• Assertiveness
– giving reasons for actions taken
– standing up for ones rights
• Effective communication
– articulation
– logical reasoning
• Interpersonal relationships
–  knowing how to behave with different people
–  forgiving others
Values
• Appreciation of cultural heritage
• Respect for holy places
• Togetherness
Learning Outcome
The learner appreciates the sanctity of holy sites and demonstrates
readiness to perform the rites of Umra.
Subject  Language  Content  Suggested Activities
Competences  Competences
The learner:  The learner uses  • The historical  • Identifying holy
• mentions the  the following  sites in Mecca  sites in Mecca
historical sites  words related  and Medina  and Medina
in Mecca and  to the topic  • The rites of  • Brainstorming
Medina.  correctly:  Umra  the importance
• mentions the  – Umra  • The  of Islamic sites
rites of Umra.  – Masjid  importance of  in Mecca and
• explains the  Qiblatayn  Umra  Medina
importance of  – Masjid Quba  • Discussing the
Umra.  – Cave of Hira  importance of
• demonstrates  Umra
how Umra is  • Demonstrating
performed.  how to perform
Umra
Guidance to the Teacher
• Use the learner’s previous knowledge about Hijj to introduce
the topic about the rites of Umra.
• Explain the key words in the topic.
• Guide learners to identify historical sites.
• Lead learners to identify the importance of Umra.
• Ask learners to write about the importance of Umra.
• Guide the learners to share lessons learnt about Umra.
Suggested Competences for Assessment
The learner:
• mentions the historical sites in Mecca and Medina.
• explains the rites of Umra.
• states the importance of Umra.
Theme 4: Hadith (Prophetic Traditions)$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P7$mw$, 3, 14, $mw$14$mw$, $mw$Marriage and the Status of Women$mw$, null, null, 4, null, $mw$Topic 14: Marriage and the Status
of Women  4 Periods
Background
The prophet urged young men who can afford to meet expenses of
marriage to marry and those who cannot marry to practice fasting in
order to curb their sexual urge. In another Hadith, the prophet explained
the factors that determine one’s choice of a wife namely, beauty, family
background, wealth and religiousness. The prophet said “the best
amongst you people is the most co-operative to his wife”. The topic will
help learners to appreciate the importance of marriage.
Life Skills
• Self-awareness
– self-evaluation
– making choice
• Self-esteem
– expressing likes and dislikes
– self-appreciation
– talking about self
• Assertiveness
–  standing up for one’s rights
–  being open
Values
• Respect
• Appreciation
• Privacy
Learning Outcome
The learner appreciates the message contained in the Hadith regarding
marriage, the status of women and promotion of gender-related issues.
Subject  Language  Content  Suggested Activities
Competences  Competences
The learner:  The learner  • One Hadith  • Narrating a
• narrates  uses the  regarding  Hadith regarding
one Hadith  following  marriage  marriage and
regarding  words related  • Status of  interpreting it
marriage in  to the topic  woman in  • Reading and
Islam  correctly:  Islam  interpreting
• narrates  – rights  • Importance of  the Hadith
one Hadith  – status  marriage in  concerning status
regarding  – afford  Islam  of women
status of  – expenses  • One Hadith  • Discussing the
women in  regarding  importance of
Islam.  status of  marriage
• describes  women in  • Discussing the
the status of  Islam  roles played by
women in  • Status of  women in society.
Islam.  women in  • Role-playing the
• explains the  Uganda  roles of women
importance of  • Writings about
marriage in  the status of
Islam.  women in
• explains the  different cultures
status of  • Brainstorming
women in  on the qualities
Uganda.  of a good wife in
Islam
• Sharing
experiences on the
status of women
in Uganda
Guidance to the Teacher
• Although there are Hadiths cited in the background on this
topic, you are free to cite other relevant Hadiths, provided you
keep the load light.
• Be mindful of the level of maturity of the learners. They may
easily understand “equal rights” but not “equality between the
members of opposite sex” or worse still equality between people
of different social positions such as a teacher and a learner.
National Curriculum Development Centre
• There are four basic qualities people look for in women they
want to marry namely, beauty, wealth, family background and
religiousness (piety). Religiousness is the most important of all.
• Lead a discussion on how the society treats women.
Suggested Competences for Assessment
The learner:
• recites a Hadith regarding marriage.
• outlines the status of women in Islam.
• identifies the status of women in Uganda.
• recites a Hadith regarding the status of women in Islam.
• explains the importance of marriage.
• gives the qualities of a good wife.
Hadith concerning marriage
1.  The Prophet said: A woman is married because of four
qualities: her beauty, family background, wealth and
religiousness. If you get a religious one you are blessed.
2.  The Prophet said: “People are equal like the teeth of a comb”.
Note
Islam emphasises “equal rights” rather than equality between sexes.
Equality cannot be imagined among people of different natures and
biological structures.
Theme 5: History of Islam$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P7$mw$, 3, 15, $mw$15$mw$, $mw$Muslim Organisations in Uganda$mw$, null, null, 4, null, $mw$Topic 15: Muslim Organisations
in Uganda  4 Periods
Background
This topic introduces the learner to the Muslim organisations in Uganda.
At this level, the learner is introduced to only two organisations. These
are the Uganda Muslim Supreme Council (UMSC) and Uganda Muslim
Education Association (UMEA). Uganda Muslim Supreme Council was
created in 1971 and since that time it has made a number of achievements
while the Uganda Muslim Education Association was created to promote
Muslim education. Previously, most Muslims got modern education from
Christian-founded schools. The topic will enable the learner to appreciate
the contributions made by the two organisations.
Life Skills
• Friendship formation
– use of polite language
• Interpersonal relationships
– knowing how to behave with different people
– forgiving others
– respecting others’ opinions
– reacting appropriately
• Non violent conflict resolution
–  resolving issues without fighting
–  negotiating
–  accepting defeat
Values
• Ability to judge
• Appreciation
Learning Outcome
The learner appreciates achievements of Muslim organisations in Uganda.
National Curriculum Development Centre
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner uses  • Muslim  • Discussing
• describes  the following  organisations:  the activities
activities of  words related  the activities  of UMSC and
UMSC.  to the topic  and challenges  UMEA
• describes  correctly:  of:  • Sharing
activities of  – supreme  – Uganda  experiences
UMEA.  – council  Muslim  about ways
• explains the  – association  Supreme  UMSC and
causes of the  – wrangle  Council  UMEA have
wrangles at  – unity  – Uganda  helped people
UMSC.  – reconciliation  Muslim  (Muslim
• identifies  – faction/sect  Education  communities)
effects of  Association  • Sharing
wrangles.  • Causes and  experiences
• gives  effects of  about the
ways of  wrangles  wrangles
promoting  • Ways of  at UMSC
unity.  promoting  and ways of
unity  avoiding them
• Discussing
ways of
promoting
unity
• Writing text
about the two
organisations
Guidance to Teacher
• Guide learners to identify Muslim organisations in Uganda
which have supported Islam and education
• There have been leadership wrangles at UMSC from time to
time. Ask the learners to discuss those wrangles.
• UMEA is one of the least known Muslim organisations. Ask
learners to write what they know about this organisation.
• Ask learners to tell you if Muslim organisations have
programmes for people with SNE.
Suggested Competences for Assessment
The learner:
• identifies the activities of UMSC.
• identifies the activities of UMEA.
• expresses ways in which UMSC and UMEA help the community.
• explains the challenges of UMSC and UMEA.
• states how to avoid wrangles.
Word List
Term 1
Siratwa, judgement, Mizan (weighing scale), Yathrib, munafiqun,
hypocrites, affectation, Umra, Sa’y, Tawaf., Arafat, Mina, Jamarat, Honey,
Dates, Habbat Sauda, HIV/STDs, Sunni, Shia, Ismaili, Aga Khan, Bohra
Term II
Arafat, sacrifice, expiation, Qur’an, Bible, Vidas, Bahaullah, revelation,
sin, destiny of the soul, life after death, valid reward, janah, obscene, vulgar,
innocent, rites, Ifrad, Qiran, Tamattu, personality, contribution
Term III
Nisae, Talaq, Nikah, Mahr, Idda, Twa-ah, authority, security, Umra,
Masjid Qiblatayn, Masjid Quba, Cave of Hira, rights, status, afford,
expenses, Uganda Muslim Supreme Council, Uganda Muslim Education
Association$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P7$mw$, 1, 1, $mw$1$mw$, $mw$Location of Africa on the Map of the World$mw$, null, null, 8, null, $mw$Topic 1: Location of Africa on the Map of
the World  8 Periods
Background
In P6, the learner studied about the location of East Africa. In P7, the learner
will cover the location of Africa on the map of the world. The learner is
expected to know the continent, countries, location and size of Africa.
The learner is also expected to know his/her continent in relationship to
the entire world. The learner will use the compass direction/rose, major
lines of latitudes and longitudes to locate Africa. He/she will also locate
the positions of other continents and oceans on the map of the world
and their relationship to Africa. The continents are Asia, Africa, North
America, South America, Antarctica, Europe and Australia. The oceans
are Pacific, Atlantic, Indian and Arctic. The seas are the Mediterranean
and Red Sea.
Learning Outcomes
The learner:
• appreciates Africa as a continent and its position on the world
map.
• demonstrates the usage of lines of latitudes and longitudes to
locate Africa and its member countries.
Life Skills
• Creative thinking
• Effective communication
SST Skills
• Recording
• Observation
Values
• Cooperation
• Appreciation
• Love
• Sharing
National Curriculum Development Centre
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner  • Location and  • Locating
• locates the  correctly uses  position of Africa  Africa on the
position of  the following  using major lines  world map
Africa on the  words related to  of latitudes and  • Drawing the
world map  the topic:  longitudes  map of the
using lines of  – latitude  • World continents  world
latitudes and  – longitude  in order of their  • Identifying
longitudes.  – position  sizes:  major lines of
• identifies the  The learner  – Asia  latitudes and
continents of  correctly reads,  – Africa  longitudes
the world and  spells and  – North America  that pass
their sizes.  writes words  – South America  through
and sentences  – Antarctic  Africa
using words  – Europe  • Naming
related to the  – Australia  continents of
regions that  • Oceans: Atlantic,  the world
make up Africa,  Pacific, Arctic and  • Naming
countries found  Indian oceans  oceans, and
• names the
in each region  • Seas:  seas that
water bodies
and their capital  Mediterranean  surround
that surround
cities.  and Red sea  Africa
Africa.
• The regions are  • Stating the
• identifies
West Africa, East  directions
the regions
Africa, Northern  of other
that make up
Africa, Central  continents,
Africa.
Africa, Southern  oceans and
• lists the
Africa and the  seas from
countries in
Horn of Africa  Africa
each region.
• Countries in each  • Locating
• lists the
region  countries of
capital cities
• Capital cities  Africa using
of respective
of different  latitudes
countries.
countries in  and lines of
• Lists islands
Africa  longitudes,
which are part
• Islands which are  following
of Africa.
part of Africa  region per
region
Subject  Language  Content  Suggested
Competences  Competences  Activities
• Listing the
countries in
each region
of Africa and
their capital
cities
• Listing
islands which
are part of
Africa
Guidance to the Teacher
• Use the globe to guide learners to find the continents of the
world.
• Let the learners locate Africa and their own country.
• Guide the learners to draw a difference between lines of latitude
and lines of longitude.
• Organise learners in a group to compare and contrast lines of
latitudes and lines of longitudes. Let them draw a diagram
showing lines of latitude and lines of longitude.
• Guide learners to identify the equator and prime meridian on a
world map.
• Explain how lines of latitude and lines of longitude are used to
identify locations on maps.
Suggested Competences for Assessment
The learner:
• draws the map of Africa showing the regions, lines of latitudes
and lines of longitudes.
• names the countries and their capital cities.
• names Islands which are part of Africa.
• identifies compass directions of different oceans, seas and other
continents from Africa.$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P7$mw$, 1, 2, $mw$2$mw$, $mw$Physical Features of Africa$mw$, null, null, null, null, $mw$Topic 2: Physical Features of Africa
12 Periods
Background
Physical features are the land forms that exist on earth and give it its shape.
Some physical features are relief features while others are drainage. The
physical features include mountains, highlands, plateau, lowlands, rift
valleys, lakes, rivers, depressions, islands and coastal plains.
Relief features include mountains, highlands, plateau, low lands, rift
valleys and coastal plains. Drainage features include lakes, rivers, seas
and oceans. Some physical features are located along coastal regions.
They form international boundaries while others are found in the interior
of the continent.
These features are natural resources because they make up the physical
environment which people depend on to earn a living
Learning Outcome
The learner explores and appreciates the value of one’s immediate and
distant environment for better and harmonious living.
Life Skills
• Effective communication
• Critical thinking
SST Skills
• Recording
• Observation
• Drawing
• Modelling
•  Analysing differences in formation
Values
•  Caring
•  Appreciation
•  Love
•  Respect
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner:  The learner  • Names and  • Identifying
• names and  correctly uses the  location of  major
locates  following words  physical features  physical
the major  related to the  in Africa  features on
physical  topic:  • Mountains and  the map of
features  – depression  highlands  Africa
of Africa  – coastal plain  – The Atlas  • Locating
beyond East  – island  – The Drakensberg  major
Africa.  – drainage  – The Cameroon  physical
– delta  highlands  features on
– The Jos plateau  the map of
– The Ahaggar  Africa
– The Tibesti  • Locating
– The Ethiopian  the physical
highlands  features
of Africa
 Rivers  region by
– River Congo  region
– The Nile  • Drawing
– The Niger  the map
– Zambezi  of Africa,
– Orange  showing
– Limpopo  major
– Blue Nile  physical
– The Volta  features
 Lakes
-  Lake Chad
and Lake
Ngami
• discusses the  The learner  • Formation of  • Drawing
formation  reads, spells and  major physical  diagrams
of major  writes words and  features of Africa  illustrating
physical  sentences related  • The coastal plains  the
features in the  to formation of  in the West,  formation
other regions  major physical  North and South  of major
of Africa.  features.  physical
• identifies the  features in
coastal plains.  the regions
of Africa
National Curriculum Development Centre
Guidance to the Teacher
• Guide learners to identify the different land forms of Africa.
• Organise field visits for learners to survey, observe, collect
data, record and discuss the land forms available in their local
environment.
• Use the map of Africa to guide learners in locating the land
forms in Africa.
• Guide learners to describe folded, fault-block and volcanic
mountains.
• Talk about how the land around them was formed.
• The learner is expected to name and locate major physical features
in Africa. The learner should revise how physical features were
formed and relate these physical features to the ones found in
East Africa. The learner should be guided to understand how
different physical features influence people’s ways of life and
other living things and how people affect physical features.
• You are advised to handle each physical feature separately and
in details. Teach physical features outside East Africa only but
region by region. To teach this topic effectively, you are advised
to use various textbooks, atlases, wall maps and ground maps.
• Guide learners to model different physical features using local
materials such as stones, banana fibres, papyrus, wood, sand,
clay and water. You are advised to use field trips, discussions
and questions. Plan and design a questionnaire for the learners
to use while on the trip.
• Ensure that learners answer oral and written questions and that
they draw and label the major physical features. They should
model various examples of physical features and display their
work.
Suggested Competences for Assessment
The learner:
• names the mountains in other regions of Africa formed by
folding, faulting and volcanicity.
• identifies the oceans and seas into which the major rivers of
Africa flow.
• lists the different mountains and highlands of the different
regions in Africa starting with the highest.
• mentions the countries where the major physical features are
located.$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P7$mw$, 1, 3, $mw$3$mw$, $mw$Climate of Africa$mw$, null, null, 22, null, $mw$Topic 3: Climate of Africa  22 Periods
Background
In P5, the learner covered the climate of Uganda. This year, the learner is
expected to cover climate of Africa. The learner should be able to identify
different climatic zones of Africa. In P7, the learner will be introduced
to other types of climate zones in Africa such as the Mediterranean,
temperate and desert. Human activities have caused the climate of some
parts of Africa to change. There are several factors that influence climate.
They include water bodies, altitudes, vegetation, winds, human activities
and latitudes. The elements of weather such as wind, rainfall, sunshine,
temperature and humidity contribute to the type of climate of an area.
Learning Outcome
The learner appreciates the importance of climate and how it determines
and supports humans, animals and plant life.
Life Skills
• Critical thinking
• Effective communication
• Problem-solving
SST Skills
• Observing
• Drawing
• Inquiring
Values
• Appreciation
• Sharing
• Cooperation
• Caring
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner:  The learner  • Climatic  • Drawing the
• identifies  correctly uses  regions/zones  map of Africa
the climatic  the following  in other parts of  showing
regions of  words related  Africa  climatic
Africa and their  to the topic:  – Mediterranean  regions
characteristics.  – climate  – Temperate  • Drawing
– weather  – Desert (hot &  graphs, charts
– altitude  dry)  and tables
– humidity  – Tropical  showing
– temperature  – Equatorial  different
The learner  – Mountane  climatic
reads, spells  • Factors that  conditions
• identifies factors and writes  influence the  • Explaining the
that influence  sentences  climate of  characteristics
the climate of  related to  Africa:  of each type
Africa.  factors that  – Nearness to  of different
influence the  water bodies:  climatic
climate of  – Winds:  regions of
Africa.  – Land mass  Africa
– Altitude/relief  • Drawing the
– Human  map of Africa,
activities  showing the
– Vegetation  locations of
different types
of climate
• Explaining
how each
factor
influences
the climate
of different
regions of
Africa
• Drawing the
map of Africa
showing the
movement of
ocean currents
and winds.
National Curriculum Development Centre
Subject  Language  Suggested
Content
Competences  Competences  Activities
• Explaining the
causes of the
low and high
pressure belts
in different
parts of Africa
• Comparing
factors that
influence the
climate of East
Africa and
that of other
regions
• Discussing
how elements
of weather
help one to
know the types
of climate in
Africa
• explains  The learner  • Influences  • Identifying
how climate  correctly  of climate  the different
influences  reads, spells  on human  activities
human  and writes  activities:  done in those
activities.  sentences  – Hot areas like  climatic
• describe how  related to  the deserts:  regions
human activities  how climate  irrigation,  • Mentioning
affect climate.  influences  mining,  the human
human  nomadism and  activities that
activities and  tourism  influence
how human  – Mediterranean  climate
activities also  and temperate  positively and
influence  climates;  negatively
climate.  trading,
industry,
farming and
tourism
Subject  Language  Suggested
Content
Competences  Competences  Activities
– Equatorial  • Writing
and tropical:  compositions
lumbering,  on the causes
agriculture,  of climate
hunting,  change in
tourism,  Africa today
mining,  • Identifying
trading,  problems faced
transport  by people
and livestock  in different
farming  climatic
– Mountane:  regions of
farming,  Africa and
tourism,  suggesting
lumbering,  solutions to the
mining  problems
• Influence
of human
activities on
climate
Guidance to the Teacher
• Ask learners to use their experience and explain why climate
differs from place to place.
• Guide them to describe the different climate types.
• Use the map of Africa to show the different climate types of
Africa.
• Discuss with them the factors that determine the climate of an
area.
• Guide learners to draw the map of Africa showing climatic
regions.
• Discuss with them how climate influences human activities in
their area.
• Let them explain how human activities influence the climate of
an area.
National Curriculum Development Centre
• When dealing with this topic, teach the climate of Africa in
general. You are advised to use graphs, tables and charts. Also
use textbooks, atlases and wall maps.
• The following are suggested methods and techniques that you
can use: discussion, question and answer, resource persons and
the integrated approach.
Suggested Competences for Assessment
The learner:
• names the hot deserts of Africa.
• identifies the seasons experienced in the Mediterranean climate
in Africa.
• states the problems experienced in hot deserts in Africa.
• names the countries experiencing different types of climate in
Africa.$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P7$mw$, 1, 4, $mw$4$mw$, $mw$Vegetation of Africa$mw$, null, null, 18, null, $mw$Topic 4: Vegetation of Africa  18 Periods
Background
The learner was introduced to different types of vegetation in Uganda
in Primary Five. In this topic, the learner is expected to learn about the
vegetation of different regions of Africa. He/she will learn about the
types of vegetation, nature and what has caused that vegetation to exist.
The learner will also learn about how the different types of vegetation
benefit people, animals and other living things, and how to care for the
vegetation.
Learning Outcome
The learner appreciates the value of the vegetation and practises how to
care for it for a better and harmonious living.
Life Skills
• Effective communication
• Critical thinking
• Problem-solving
Skills
• Drawing
• Observation
Values
• Caring
• Appreciation
• Love
National Curriculum Development Centre
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner  • Location and  • Naming
• locates and  correctly uses  names of the  types of
names the  the following  vegetation of  vegetation in
types of  words related  Africa:  some parts of
vegetation in  to the topic:  – Equatorial forests  Africa
Africa.  – natural  – Mangrove forests  • Locating
– planted  – Mountane  different
– nature  vegetation  types of
– velds  – Temperate  vegetation on
–  grasslands of  the map of
South Africa  Africa
(Velds)  • Visiting
– Savannah  nearby types
vegetation  of vegetation
– Mediterranean  and
vegetation in  observing its
South Africa,  appearance
Tunisia, Algeria,  • Writing
Morocco and  about the
Libya.  nature of
vegetation
visited
Subject  Language  Content  Suggested
Competences  Competences  Activities
• describes  The learner  • Factors that  • Describing
factors  correctly uses  influence  factors
influencing  the following  vegetation  influencing
vegetation  words related  distribution:  vegetation
distribution in  to the topic:  – Climate  distribution
Africa.  – game park  – Types of soil  • Discussing
• explains the  – tourism  – Human activities  why each
importance  – game  – Relief/altitude  factor is
of vegetation  reserve  • Importance of  responsible
to people and  – relief  vegetation  for the
animals.  – game ranger  • Reasons why  vegetation
• explains why  – habitat  animals live  type
animals live  – game  in different  • Identifying
in different  warden  vegetation zones  the
vegetation  • Importance of  importance
zones.  game parks  of game
• explains the  • Caring for wild  parks to
importance of  animals  people and
game parks.  – Protection  animals
• explains ways  – Feeding  • Explaining
of caring for  – Treatment  the problems
wild animals.  – Love  faced by
• identifies the  – Preserving their  game parks
animals found  habitat  • Describing
in different  – Provision of  how to care
vegetation  security: game  for wild and
zones.  wardens, game  domestic
rangers.  animals
• Animals found  • Role-playing
in different  the work
vegetation zones  of game
– Animals in  rangers,
Equatorial forests  game
– Animals in  wardens and
Savannah  herdsmen
– Animals in  • Identifying
Temperate  animals
grasslands  that graze
in different
vegetation
areas
National Curriculum Development Centre
Subject  Language  Content  Suggested
Competences  Competences  Activities
• relates  The learner  • Population  • Identifying
population  correctly uses  distribution  vegetation
distribution to  the following  in relation to  with a sparse
vegetation.  words related  vegetation:  or dense
• explains the  to the topic:  – Equatorial  population
reasons for  – population  – Desert  • Explaining
the difference  distribution  – Savannah  reasons
in population  – dense  – Mediterranean  why some
distribution  population  – Mountane  vegetation
in different  – sparse  • Reasons for  regions in
vegetation  population  differences in  Africa have
zones.  population  more people
• outlines the  distribution  than others
effects of  in different  • Discussing
population on  vegetation zones  the effects
vegetation.  • Effects of  of a big
population on  and small
vegetation:  population
– Big population  on vegetation
– Small population
Guidance to the Teacher
• Organise field visits for the learners to observe, survey, collect
data, record and discuss the plants/vegetation available in their
local environment.
• Let them discuss the characteristics of different types of
vegetation.
• Guide learners to describe the different adaptations that allow
plants to survive on land.
• Discuss with learners about the specific conditions that favour
certain plants such as cacti, hardwood trees, (rosewood, ebony),
planted trees (eucalyptus, pine, cypress).
• Discuss with the learners about the relationship between
population and vegetation distribution in Africa.
• Guide the learner to list activities carried out in each type of
vegetation and the problems caused by vegetation to people
and other living things.
• This topic has a lot of content in the existing textbooks, atlases,
wall maps, newspapers, internet, newsletters and journals. You
are encouraged to make use of these materials.
• Use the following methods to teach this topic: field trips,
question and answer, class discussions, composition writing
and report making.
• Guide learners to research about Africa’s vegetation and draw
maps locating different types of vegetation in Africa.
• You are also advised to construct good structured questions for
learners to answer in their books.
Suggested Competences for Assessment
The learner;
• draws the map of Africa and locates the different types of
vegetation.
• describes factors that influence vegetation distribution in Africa.
• explains how each factor influences the vegetation.
• explains the importance of vegetation.
• lists the various types of birds and animals in his/her area.
• identifies animals found in different vegetation zones.
• explains why animals live in different vegetation zones.
• writes down the importance of caring for animals and birds.
Term II$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P7$mw$, 2, 5, $mw$5$mw$, $mw$The People of Africa, the Ethnic Groups and Settlement Patterns$mw$, null, null, null, null, $mw$Topic 5: The People of Africa, the Ethnic
Groups and Settlement Patterns
12 Periods
Background
In Primary Six, the learner was introduced to different groups of people
in East Africa. The learner learnt about their movements and where they
eventually settled. In this topic, the learner will be introduced to different
ethnic groups in Africa, their ethnicity, migrations and settlement patterns.
Learners will also learn the reasons for their migrations, problems they
met, economic activities and their social set up. Today in Africa as a result
of migration of people from other continents and intermarriages, new
groups of people have emerged.
As a result of different factors, which include geographical locations,
language, culture, ancestry, sense of belonging, religion, values and
nationality, people are grouped according to ethnic settings distinguishing
them from people of the same society.
Learning Outcome
The learner demonstrates and promotes positive values and social
practises in the society, and shows respect for his/her own and other
cultures.
Life Skills
• Creative thinking
• Friendship formation
SST Skills
• Inquiry
• Observation
• Classifying
• Drawing
Values
• Cooperation
• Love
National Curriculum Development Centre
• Respect
• Appreciation
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner  • Origin of  • Tracing the
• describes  correctly uses  different ethnic  origin of
the origin  the following  groups  different
of different  words related  • Movements of  ethnic groups
ethnic groups  to the topic:  different ethnic  into Africa
in Africa.  – origin  groups into  • Discussing the
• describes the  – settlement  Africa  movements
movement  – migration  • Settlement  of the ethnic
of different  – ethnic  patterns of ethnic  groups
ethnic groups.  groups  • Discussing
• identifies  • Tribes belonging  the settlement
settlement  to different ethnic  patterns of
patterns of  groups  ethnic groups
different  – Berbers  • Matching
ethnic groups.  – Negroes –  different
• identifies  created Bantu  tribes with
tribes that  – Cushites – Arabs  their ethnic
belong to  – Caucasians  groups
different  (Hamites and
ethnic groups.  Semites)
• identifies  The learner  • Reasons for  • Brainstorming
reasons why  correctly uses  the migration,  reasons for
different  the following  movements and  migration,
ethnic groups  words related  settlements of  movement
moved from  to the topic:  ethnic groups in  and
their origins.  – conflict  Africa, such as:  settlement of
– war  – Internal conflicts  ethnic groups
– population  – Wars
increase  – Population
increase
– Lack of enough
land and water
– Harsh climate
– Expansionism
Subject  Language  Content  Suggested
Competences  Competences  Activities
• discusses  The learner  • Problems met  • Explaining
problems  correctly uses  by ethnic groups  and
people met  the following  during their  discussing
during their  words related  movement and  problems
movements  to the topic:  settlement in  met by ethnic
and  – indigenous  Africa, such as;  groups
settlements.  – resistance  – Resistance from  during their
– terrain  indigenous  movement
people they  and
found on the  settlement in
way and in  Africa
the places they
settled
– Difficulty in
movements
– Wild animals
and diseases
– Difficult terrain
– Food and water
shortage
– Harsh climate
• explains  The learner  • Effects of  • Explaining
the effects  reads, spells,  migrations  the effects of
of ethnic  and writes  – Population  migrations
migrations.  words and  increase
sentences  – Cultures
related to  changed
effects of ethnic
migrations
Guidance to the Teacher
• Use the learner’s experience to identify their cultural heritage
according to clans within the tribal groups.
• Ensure that the concept of unity in diversity and appreciation of
cultural norms of Uganda are emphasised.
• Brainstorming, storytelling and guided discovery are very
important methods that can be used.
National Curriculum Development Centre
• Discuss with them about the current rural-urban, rural-rural and
urban-rural migration. Draw a comparison with the migrations
that occurred in the ancient days.
• Guide the learners to locate the migration routes and settlement
patterns of peoples of Africa.
• Discuss with learners about the influence of relief features on
the settlement patterns.
• Give them a simple task of research work to find out how
different tribal groups came to settle in areas where they exist
today in Uganda.
Suggested Competences for Assessment
The learner:
• names the ethnic groups that settled in Africa.
• gives reasons why different ethnic groups living in Africa today
migrated from their cradle land.
• draws a map of Africa showing the settlement of different
ethnic groups.
• identifies tribes that belong to different ethnic groups.
• discusses problems people met during their movement and
settlement.
• explains the effects of migrations.$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P7$mw$, 2, 6, $mw$6$mw$, $mw$Foreign Influence in Africa$mw$, null, null, null, null, $mw$Topic 6: Foreign Influence in Africa
18 Periods
Background
This topic is about the coming of foreigners into Africa. In Primary Five,
the learner covered little about foreign influence in Uganda. In this topic
the learner is expected to learn about the coming of foreigners to the
rest of Africa with special emphasis on East Africa. This topic looks at
where they came from, why they came and how they came. Learners will
also be introduced to the different groups of foreigners such as traders,
explorers, missionaries, colonialists and settlers in some African countries
like Kenya, South Africa and Zimbabwe.
In the process of teaching this topic, bring out the problems faced by
foreigners, their impact and the contributions they made on the African
continent.
Learning Outcomes
The learner:
• appreciates the importance of interdependence of nations and
continents.
• demonstrates the use of maps, reading skills, interpretations
and analysis to collect information.
Life Skills
• Effective communication
• Creative thinking
SST Skills
• Observation
• Interpretation
• Reading
• Writing
National Curriculum Development Centre
Values
• Tolerance
• Cooperation
• Respect
• Love
• Appreciation
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner:  The learner  • Foreign groups in  • Listing foreign
• mentions the  correctly uses  Africa  groups that
foreign groups  the following  – Arab traders in East  came to Africa
that came to  words related to  Africa and North  • Drawing
Africa.  the topic:  Africa  maps showing
– explorer  – Persian/Indian  routes
– foreign  Traders in East Africa  explorers used
– trader  – European explorers  to enter Africa
– The Portuguese and
the need for the sea
route to India
– Explorers in the
rest of Africa like
Dr Livingstone,
Bartholomew Diaz,
Mungo Park, the
Landers, the role of
Prince Henry the
Navigator
• outlines the  • reads, spells  • Reasons for the  • Discussing
reasons for  and writes  coming of European  the formation
the coming  words related  explorers into Africa  of trading
of European  to colonial  • Problems faced by  companies
explorers into  rule:  explorers in Africa  • Giving
Africa.  – scramble  • Effects of European  reasons why
• discusses  – partition  explorers  different
problems faced  • European traders in  groups of
by explorers.  Africa  Europeans
• discusses effects  – the Triangular /  came to Africa
of European  Trans-Atlantic trade  • Discussing
explorers.  problems
faced by
explorers
Subject  Language  Suggested
Content
Competences  Competences  Activities
• identifies  • Reasons for the  • Discussing
European traders  coming of traders into  reasons why
who came to  Africa  European
Africa.  • Effects of European  colonialists
• outlines reasons  traders  came to Africa
why traders  • European  • Stating what
came to Africa.  missionaries in Africa  the causes of
• Identifies  • European Colonialists  the scramble
the effects  in Africa  and partition
of European  – The scramble and  for Africa
traders.  partition of Africa  were
• mentions  – Establishment of  • Describing the
European  colonial rule in Africa  establishment
missionaries who  Case Study  of colonial
came to Africa.  • European settlers in  rule in Africa
• explains why  South Africa  • Discussing
European  • The causes of the  the way
colonialists came  Great Trek  Africa was
to Africa.  • Effects of the Great  partitioned
• explains the  Trek  • Explaining the
causes of the  causes of the
Great Trek in  Great Trek
South Africa.  • Discussing the
• discusses the  effects of the
effects of the  Great Trek
Great Trek in
South Africa.
• describe the  The learner  • Effects of foreign  • Discussing
effects of foreign  correctly uses  influence  the effects
influence on the  the following  – Political effects:  of foreign
people of Africa.  words related to  ◦ Africans lost their  influence on
• discusses the  the topic:  independence  the people of
methods the  - economic  – Economic effects:  Africa
colonialists used  – social  ◦ exploitation of  • Discussing
to establish their  – political  Africa’s raw  the methods
rule.  – infrastructure  materials  used by the
• discusses the  – distorted  ◦ development of  colonialists to
method used to  – exploitation  infrastructure e.g.  establish this
acquire colonies  – administer  roads, railways,  rule
in Africa.  towns
National Curriculum Development Centre
Subject  Language  Suggested
Content
Competences  Competences  Activities
• describes  ◦ new crops  • Discussing
reactions of  introduced  methods used
Africa towards  – Social effects  to acquire
colonial rule.  ◦ African culture was  colonies
distorted  • Describing
◦ intermarriages  methods used
◦ Christianity  by colonialists
and Islam were  to administer
introduced  their colonies
◦ foreign languages  • Describing
were introduced:  ways in which
French, English,  Africans
Portuguese,  related
Spanish, German  towards
◦ New languages  colonial rule
such as Kiswahili
developed
◦ Formal schooling
began
• Methods used
by colonialists to
administer the
colonial rule
• Methods of acquiring
colonies in Africa
• Ways in which
Africans reacted
towards colonial rule
Guidance to the Teacher
• Make a quick review of what learners learnt about the foreigners in
P5, their contributions and challenges.
• Organise learners in small groups to discuss the effects of foreign
influence on the people of Uganda and East Africa.
• Guide learners to identify the different groups of foreigners who
came to Africa.
• Discuss with learners the reasons why the foreigners came to Africa.
• Let them identify their countries of origin.
• Guide learners to write a composition about the effects of foreign
influence on the people of Africa.
• You are expected to teach foreign influence in Tanzania, Rwanda,
Burundi, Kenya and the rest of Africa. Guide learners to relate the
impact of the industrial revolution in Europe to the coming of the
European foreigners to Africa.
• Use maps, atlases and the globe to teach. Relate this topic with the
current social, political and economic set up in Africa.
• Group learners to discuss and present their points to the rest of the
class.
• Organise quizzes and debates on topics related to foreign influence.
• Formulate structured questions for learners to answer either orally
or written.
Suggested Competences for Assessment
The learner:
• gives reasons why foreigners came to Africa.
• mentions groups of foreigners who came into Africa.
• names European countries that colonised Africa.
• draws the map of Africa showing sphere of influence.
• discusses problems faced by explorers.
• identifies the effects of European explorers.
• explains the causes of the Great Trek.
• discusses the effects of the Great Trek.
• discuses methods used by colonialists to acquire colonies.
• describes the methods used by colonialists to administer colonies.$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P7$mw$, 2, 7, $mw$7$mw$, $mw$Nationalism and the Road to Independence of Africa$mw$, null, null, null, null, $mw$Topic 7: Nationalism and the Road to
Independence of Africa
20 Periods
Background
In the previous topic, the learner was introduced to how foreigners came
to Africa, reasons for their coming, how they introduced colonial rule
and how the people reacted to colonial rule. They also learnt about how
the people of Uganda, Tanzania, Rwanda and Burundi and Kenya got
independence. In this topic, bring out the meaning of the terms “Pan-
Africanism” and “nationalism”.
Pan-Africanism is a feeling of uniting and promoting political, economic
and social interests of Africa. Nationalism is a deep love and pride for
one’s country. These movements spearheaded the struggle for Africa’s
independence.
Learning Outcomes
The learner demonstrates knowledge and appreciates the rights of an
individual, society and collective responsibility in bringing social justice,
and political order.
Life Skills
• Effective communication
• Self-awareness
• Self-esteem
• Assertiveness
SST Skills
• Reading
• Writing
• Analysing
Values
• Cooperation
• Love
• Respect
• Appreciation
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner  • Meaning of pan-  • Discussing the
• discusses pan-  correctly uses the  Africanism, pan  meaning of
Africanism and  following words  – Africanists,  pan-Africanist,
nationalism.  related to the  nationalism,  nationalist,
• explains the  topic:  nationalists,  patriotism and
work of pan-  – nationalism  patriotism  nationalism.
Africanisists  – pan-  • The work of pan-  • Debating the
and nationalists.  Africanism  Africanists and  work of pan-
• identifies  – patriotism  nationalists  Africanists and
countries  – independence  • African countries that  why nationalists
that were not  – freedom  were not colonised:  succeeded
colonised in  – detention  Ethiopia and Liberia  in their
Africa.  • Reasons for  movements
• discusses  maintaining their  • Discussing
the reasons  independence  problems pan-
why Ethiopia  Africanists and
and Liberia  nationalists met
maintained  in their struggle
their
• Discussing
independence.
reasons why
Ethiopia and
Liberia were not
colonised
• discusses  The learner   Reasons for  • Stating reasons
reasons why  correctly uses the  independence such  why Africans
Africans  following words  as to:  wanted
wanted  related to the  – control of national  independence
independence.  topic:  resources
– discrimination  – revive African  • Drawing a
– resources  culture/  map of Africa
– oppression  independence  showing African
– equality  – stop exploitation by  independent
– dignity  former colonial rulers  countries and
– freedom  – regain land from  their former
European settlers  colonial masters
National Curriculum Development Centre
Subject  Language  Content  Suggested
Competences  Competences  Activities
– stop oppression
– desire for social
freedom and their
rights
– regain African
dignity and self-
respect
– ensure human
equality
– end racial
discrimination
• identifies key  The learner  • Leading  • Mentioning key
personalities  correctly uses the  personalities who  personalities
who fought  following words  fought for Africa’s  who fought
for Africa’s  related to the  independence:  for Africa’s
independence.  topic:  – Marcus Garvey –  independence
• identifies  – pan-Africanist  Jamaica  • Explaining the
the leading  – nationalist  – William Du Bois –  methods they
nationalists  – ideology  America  used to attain
who fought for  – law  – Booker T.  independence
independence.  – imprisonment  Washington –
• discusses  – trade union  America
the methods  – Henry Sylvester
used to gain  Williams – Trinidad
independence.  – J.E.K. Aggrey –  • Listing leading
• identifies the  Ghana  nationalists
problems  – Leopold Senghor –  in Africa who
encountered  Senegal  fought for
on the road to  – Kwame Nkrumah -  independence in
independence.  Ghana  their countries
– Edward Blyden –
Liberia
• Leading nationalists
who fought for
independence of their
countries examples
– Kwame Nkrumah -
Ghana
– N’Amdi Azikiwe –
Nigeria
– Hastings Kamuzu
Banda –Malawi
– Nelson Mandela -
South Africa
Subject  Language  Content  Suggested
Competences  Competences  Activities
– Patrice Lumumba –
Zaire (Democratic
Republic of Congo)
– Abdul Nasser –
Egypt
– Samora Machel –
Mozambique
– Haile Selassie -
Ethiopia
 Methods use by pan-
Africanists in their
struggle
- Meetings/
conferences
- Media
• Discussing
the methods
used to gain
independence
 Methods used by the • Discussing
nationalists in their  the problems
struggle:  faced by pan-
– Formation of trade  Africanists and
unions  nationalists
– Formation of political during their
parties  struggle for
– Formation of  independence
nationalistic
associations
– Armed struggle
 Problems pan-
Africanists faced:
– Lack of unity among
the Africans leaders
– Lack of enough funds
– Differences in
political ideologies
National Curriculum Development Centre
Subject  Language  Content  Suggested
Competences  Competences  Activities
 Problems nationalists
faced
- Death  • Explaining
- Imprisonment  the problems
- Harsh rules/laws  encountered in
- Loss of property  the struggle for
- Intimidation  independence
- Oppression
- Detention
Subject  Language  Content  Suggested
Competences  Competences  Activities
• discusses the  The learner  • Advantages of a  • Discussing the
advantages and  correctly uses the  multiparty system  advantages
disadvantages  following words  such as:  of multiparty
of multiparty  related to the  – there is room to  systems
and single party  topic:  choose better leaders
systems of  – there is respect of
government.  – political party  fundamental human
– multiparty  rights
– single party  – there is respect for
– human rights  hierarchy
– delegation  – there is delegation of
– hierarchy  power
– leadership  – checks and controls
– corruption  • Discussing the
leadership  disadvantages
– injustice  – government organs
– petition  of multiparty
are positively  system of
– rigging  developed
– dictatorship  governance
• Disadvantages of a  • Discussing how
– election  multiparty system
– accountability  democracy is
such as:  practiced in
– cause confusion,  their school
quarrels and conflicts  • Discussing the
– favouritism and  advantages of
corruption is  a single party
increased  system
– political parties
divide people
Subject  Language  Content  Suggested
Competences  Competences  Activities
– injustice is increased • Discussing the
– decisions and  disadvantages
programmes take  of a single party
long to be worked on  system
– more election
petitions are raised
• Advantages of a
single party system
such as,
– leadership is
respected
– there is less conflict
– there is less rigging
and few petitions
– cheaper to conduct
elections
– easy to take decisions
 Disadvantages of a
single party system
such as,
– encourages
dictatorship
– decisions take long to
be implemented
– there is less
accountability
– new ideas are not
accepted
Guidance to t$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P7$mw$, 2, 8, $mw$8$mw$, $mw$Post Independence Africa$mw$, null, null, null, null, $mw$Topic 8: Post Independence Africa
10 Periods
Background
In the previous topic, the learners covered the terms nationalism, patriotism
and pan-Africanism as movements which spearheaded the struggle for
independence in Africa. In this topic, the learner will be introduced to the
events that took place immediately after African countries gained their
independence.
The events progressed in the period referred to as post-independence,
which means the period after independence. The learner will learn
about the Organisation of African Unity (OAU); African Union (AU);
and the formation of economic groupings of Africa which include:
Common Market for Eastern and Southern Africa (COMESA), Economic
Community of West African States (ECOWAS), Southern African
Development Community (SADC), Inter-governmental Authority for
Development (IGAD) and East African Community (EAC). The learners
will also be introduced to the advantages and disadvantages of forming
economic groupings.
Learning Outcome
The learner appreciates the values of independence, what happened after
independence and the importance of cooperation among states.
Life Skills
• Effective communication
• Friendship formation
• Non-violent conflict resolution
• Problem-solving
SST Skills
• Inquiry
• Reading
• Writing
National Curriculum Development Centre
Values
• Cooperation
• Love
• Respect
• Appreciation
Subject  Language  Content  Suggested
Competences  Competences  Activities.
The learner:  The learner  • Formation of  • Discussing
• explains why  correctly uses the  OAU:  why the OAU
OAU was  following words  – When it was  was formed
formed.  related to the  formed  • Explaining
topic:  – Why it was  the objectives
– unity  formed  of OAU and
– founder  – Founder  stating how it
– objective  members  functioned
– Objectives of  • Drawing the
OAU  map of Africa
– Functions of  and shading
OAU  founder
member
countries
• states  The learner  • Achievements of  • Discussing the
achievements  correctly uses the  OAU:  achievements
of OAU.  following words  – Ended  and failures of
• discusses the  related to the  colonialism in  OAU
failures of  topic:  Africa
OAU.  – failure  – Solved some
• explains  – challenge  border conflicts  • Discussing the
why AU was  – apartheid  e.g. in Morocco  formation of
formed  – policy  and Algeria  AU
• describes the  – dependence  – Ended Apartheid
organs of AU.  – funds  Policy in South
• discusses  Africa
challenges of  – Gave birth to
AU.  Africa Union
• suggests
the possible
solutions to
challenges of
AU.
Subject  Language  Content  Suggested
Competences  Competences  Activities.
– Failures of OAU
such as it failed  • Describing the
to stop civil  organs of AU
wars in some  • Discussing the
countries in  challenges of
Africa such as  AU
Sudan  • Suggesting
• Formation of AU  the possible
and its objectives  solutions to the
• Organs of AU  challenges of
• Challenges of  AU
AU:
– Limited funds to
operate all affairs
of AU
– Constant civil
wars
– Different
political
ideologies
– Dependence
on developed
countries
• Possible solutions
• states the  The learner  • Regional  • Identifying
functions  correctly uses the  economic  reasons why
of regional  following words  groupings:  regional
economic  related to the  – COMESA  economic
groupings in  topic:  (Common  groupings
Africa.  – market  Market for East  were formed
• discusses  – community  and Southern  • Discussing
advantages  – development  Africa)  advantages
and  – cooperation  and
disadvantages  disadvantages
of economic  of cooperation
cooperation.
National Curriculum Development Centre
Subject  Language  Content  Suggested
Competences  Competences  Activities.
• suggests ways  – ECOWAS  • Suggesting
of solving  (Economic  ways of solving
problems  Community of  problems of
affecting  West African  economic
economic  States) and  groupings
groupings.  ECOMOG
(Economic
Community
Monitoring
Group)
– East African
Community
(EAC)
– SADC
(Southern Africa
Development
Community)
– IGAD (Inter-
governmental
Authority and
Development)
• Advantages and
disadvantages
of economic
cooperation
• Ways of solving
problems faced
by economic
groupings
Guidance to the Teacher
• Discuss with the learners why Africans formed OAU.
• Explain the process through which OAU came into existence
and its aims.
• Guide learners to identify the economic groupings of Africa.
• Discuss with learners the reasons for formation of economic
groupings, their achievements and challenges.
• This topic has a lot of details in existing textbooks. Use maps,
charts newspapers, magazines and radios as sources of
information to teach this topic effectively. Read extensively to
get enough content.
• You are advised to teach this topic using the following methods
and techniques; question and answer, group discussions,
explanations, brainstorming and guided discovery.
Suggested Competences for Assessment
The learner:
• discusses why OAU was formed.
• draws the map of Africa showing OAU founder member
countries.
• states the achievements of OAU.
• discusses the challenges and failures of OAU.
• explains why the formation of AU was necessary.
• describes the organs of the AU.
• states the challenges of AU.
• suggests possible solutions to the challenges of the AU.
• names the different economic groupings in Africa.
• discusses advantages  and  disadvantages  of  economic
cooperation.
Term III$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P7$mw$, 3, 9, $mw$9$mw$, $mw$Economic Developments in Africa$mw$, null, null, 30, null, $mw$Topic 9: Economic Developments in
Africa  30 Periods
Background
In the previous topic, the learner was introduced to the period of post
independent Africa and what happened during the years that followed
independence.
The learner learnt about the formation of OAU, which led to the
formation of economic groupings that are trying to promote the economic
development of Africa and subsequently the African Union which also
aims at developing Africa.
This topic covers economic developments in Africa, the natural resources
and their importance to economic development. These natural resources
include people, land, minerals, water, animals, vegetation, climate and
relief. The learner will be introduced to how these resources are used,
problems faced when utilising the resources and how they influence
development. Some African countries have been identified as case
studies. These include Nigeria, Uganda, Libya, Sudan, South Africa and
Democratic Republic of Congo. Each of these countries contributes to
the economic development of Africa. The case study countries represent
different regions of Africa.
Learning Outcome
The learner identifies and examines natural resources and their
importance in the economic development of Africa.
Life Skills
• Effective communication
• Creative thinking
• Critical thinking
National Curriculum Development Centre
SST Skills
• Drawing
• Observation
• Inquiry
• Reading
• Investigating
Values
• Appreciation
• Cooperation
• Care
• Respect
• Love
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner:  The learner  • Major economic  • Discussing
• identifies major  correctly uses the  resources:  major economic
economic  – Land and soils  resources of
following words
resources of  – Minerals  Africa
Africa and  related to the topic:  – Animals  • Drawing
explains how  – resource  – People  various maps
each contributes  – natural  – Vegetation  of Africa to
to economic  resources  – Climate  show where
development.  – Water  the economic
• discusses the  • Problems faced in  resources are
problems faced  the utilisation of  found
in the utilisation  resources  • Explaining
of resources.  • Care for our  how people
• identifies ways  resources  use natural
of caring for our  resources
natural resources.  within their
environment to
develop
• Discussing
ways of caring
for our natural
resources
• Explaining
problems faced
in the utilisation
of resources
• identifies major  The learner correctly  • Major economic  • Identifying
economic  uses the following  development  major economic
developments  words related to the  in Africa (case  activities in case
in Africa (case  topic:  studies)  study countries
studies).  – drilling  a) Nigeria:  • Comparing
– nomadism  – Climate  economic
– irrigation  – Oil drilling  activities carried
– industrialisation  – Farming  out in case
– tourism  – Nomadism  study countries
– lumbering  – Hydro-electric  with Uganda
power project:  • Comparing
Kainji dam  Uganda’s
– Trade and  climate with
transport  that of the case
study countries
National Curriculum Development Centre
Subject  Language  Suggested
Content
Competences  Competences  Activities
• Libya:  • Comparing oil
– Climate  mining in Libya
– Oil mining  with that of
– Irrigation farming  Nigeria
– Industrialisation  • Discussing
– Tourism  the influence
of climate
on economic
activities in
the case study
countries
• Sudan:
– Climate
– Gezira Irrigation
Scheme
– Hydro-electric
power project
– The Nile Valley
• South Africa:
– Mining
– Farming
– Trade
– Tourism
– Industrialisation
• Democratic
Republic of
Congo:
– Climate
– Mining
– Lumbering
– Farming
• Uganda
– Climate
– Farming
– Mining
– Tourism
– Irrigation
schemes
– Pastoralism
Subject  Language  Suggested
Content
Competences  Competences  Activities
 identifies  The learner correctly  • Social challenges  • Writing
challenges  uses the following  such as:  problems
affecting  words related to the  – Illiteracy  affecting
economic  topic:  – Poverty  economic
developments  – poverty  – Ignorance  developments
in Africa  – ignorance  – Diseases  in Africa
and possible  – mortality  – High infant
solutions.  – teenage  maternal and
– contraceptive  mortality rate
– technology  – High fertility rate
– Teenage
pregnancies and
early marriages
– Low  • Discussing how
contraceptive use  communication
– Famine  is important in
• Economic  the economic
challenges:  development of
– Poor  Africa
transport and
communication  • Describing how
– No money/funds  electricity is
– Low level of  produced and
technology/ skills  its importance
– High dependency  to the
ratio  development of
– Unemployment  Africa
– Corruption
– Economic collapse
– Brain drain
• Political  • Discussing
challenges:  the political
– Wars, coups,  challenges faced
conflicts and  in Africa
violation of  • Mentioning
human rights  common
– Political  challenges in
instability  their lives and
– High numbers of  suggesting
refugees  solutions to
– Poor governance  them
National Curriculum Development Centre
Subject  Language  Suggested
Content
Competences  Competences  Activities
• discusses the  – Foreign  • Discussing
possible solutions  domination  the possible
to problems that  – Riots  solutions that
affect economic  • Possible solutions  affect economic
development in  development of
Africa.  Africa
Guidance to the Teacher
• Guide learners to describe the major economic resources in
Africa.
• Discuss with learners the problems faced in resource utilisation.
Use local examples from Uganda first before talking about
others elsewhere.
• Organise learners to demonstrate or role-play how corruption
is practised.
• Organise field visits, surveys and data collection about
developmental projects in the neighbourhood.
• Guide learners to compare economic developments in Uganda
with other case study countries.
• Guide learners to write compositions and reports about the
challenges affecting the economic development of Africa.
• Use the immediate environment within the learner’s reach such
as family and the community to enable him/her to understand
the concept of economy better.
• You are advised to use the following materials to teach this
topic effectively: various textbooks, maps, atlases, wall charts,
diagrams, newspapers and magazines.
• Collect products of different natural resources from the
environment.
• Organise trips to the local environment.
• You are also advised to use resource persons.
• Encourage learners to participate in environmental maintenance.
Encourage learners to write compositions and organise debates
and quizzes about the topic. Using prompting questions is also
important.
Suggested Competences for Assessment
The learner:
• writes posters on how to improve the economy of Africa.
• organises peaceful demonstrations on corruption, poor
leadership and civil wars.
• visits the local environment to see development projects and
writes a report.
• plans any economic developmental project in the school.$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P7$mw$, 3, 10, $mw$10$mw$, $mw$Major World Organisations$mw$, null, null, null, null, $mw$Topic 10: Major World Organisations
10 Periods
Background
In the previous topic, the learner covered economic development in
Africa. In this topic, the learner will be introduced to the international
community and gain knowledge and information on how the world
interrelates. He/she will also learn about the United Nations (UN), its
agencies and the Commonwealth of Nations, how they function and the
challenges they face. In the process of teaching this topic, bring out the
relationship between the United Nations and the two world wars.
Learning Outcomes
The learner:
• appreciates the interdependence of nations and how the United
Nations and its agencies are helping to solve challenges in
Africa and the rest of the world.
• appreciates the role-played by the Commonwealth of Nations.
Life Skills
• Effective communication
• Friendship formation
• Non-violent conflict resolution
SST Skills
•  Recording
•  Reading
•  Writing
•  Interpretation
Values
• Cooperation
• Appreciation
• Love
• Sympathy
• Sharing
Subject  Language  Content  Suggested
Competences  Competences  Activities
The learner:  The learner  • Formation of the  • Explaining
• explains how  correctly uses  United Nations  briefly how
the two world  the following  – Origin  the two world
wars led to the  words related  – Objectives  wars led to the
formation of the  to the topic:  – Functions  formation of
United Nations  – technical  • Membership of the UN  the UN
and how it  assistance  • Organs of the UN  • Explaining
works.  – agency  • Importance of the  why the United
• describes the  – nation  United Nations:  Nations was
membership of  – coup  – Cooperation  formed
the UN.  – human  – Unity  • Describing the
• identifies the  rights  – Technical assistance  membership of
organs of the  – dignity  – Trade  the UN
UN.  – slavery  – Provide loans, grants  • Identifying the
• identifies the  – slave trade  and donations  organs of the
importance  – violate  • Agencies of the UN  UN
of the United  – nationality  -  UNESCO, UNICEF,  • Discussing the
Nations.  ILO, UNDP, WHO,  importance of
• identifies the  UNHCR, IMF,  the UN
agencies of the  UNFPA, IBRD,
UNAIDS
UN and their
functions.
• outlines the  • Human rights in the  • Discussing the
human rights  UN charter  UN agencies
stated in the UN  The Universal  and their
charter.  Declaration of Human  functions
• identifies ways  Rights were adopted  • Outlining the
in which human  on 10 December 1948.  human rights
rights are  The human rights  stated in the
violated.  include:  UN charter
• discusses ways  – No one shall be  • Identifying
in which human  subjected to torture or  ways in which
rights should be  to cruel, inhuman or  human rights
respected.  degrading treatment or  are violated
punishment  • Discussing
– All human beings are  ways in which
born free and equal in  human rights
dignity and rights  should be
– Everyone is entitled  respected
to all the rights and
freedoms
National Curriculum Development Centre
Subject  Language  Content  Suggested
Competences  Competences  Activities
– Everyone has a right
to life, liberty and
security of person
– No one shall be held in
slavery and slave trade
is prohibited in all
their forms
– Everyone has a right to
nationality
• Ways in which human
rights are violated
• Ways of respecting
human rights
• explains  The learner  • The Commonwealth of  • Identifying
the role-  correctly uses  Nations  Commonwealth
played by the  the following  – Membership  member
Commonwealth  words related  – Functions  countries in
as a case study  to the topic:  Africa and
in strengthening  – membership  the rest of the
some African  – instability  • Functions of the  world
countries and  Commonwealth of  • Mentioning
other member  Nations  the various
functions of the
states in the
Commonwealth
world.
of Nations to
• discusses the  • Comparison of the
member states
functions of the  activities of the UN  • Comparing the
Commonwealth  and Commonwealth of  activities of the
of Nations.  Nations  UN and the
• compares the  Commonwealth
activities of  of Nations
the UN and
Commonwealth
of Nations.
• identifies the  • Challenges of the UN  • Discussing
challenges of  – Insecurity/political  the challenges
the UN and the  instability  faced by the
Commonwealth.  – Limited funding  UN and the
– World dictators  Commonwealth
– Conflicts among
member states
Guidance to the Teacher
• Explain how both world wars contributed to the formation of
the UN.
• Discuss with the learners the circumstances that led to the
formation of the UN.
• Let learners identify some of the UN agencies and their functions.
• Organise demonstrations on how UNICEF assists children in
Uganda.
• Guide the learners to compare the activities of the UN and the
Commonwealth of Nations.
• Discuss with the learners the challenges faced by the UN and
the Commonwealth of Nations.
Suggested Competences for Assessment
The learner:
• explains why the UN and the Commonwealth of Nations were
formed.
• describes the membership of the UN.
• identifies the organs of the UN.
• states the roles played by the UN and its agencies in helping the
people of Africa and the rest of the world.
• outlines the human rights stated in the UN charter.
• identifies ways in which human rights are violated.
• discusses ways in which human rights should be respected.
• discusses different ways in which the Commonwealth of
Nations assists member states.
• compares the activities of the UN and the Commonwealth of
Nations.
• identifies the challenges faced by the UN and the Commonwealth.
National Curriculum Development Centre
Word List
Term I
continent  climate  population distribution
latitude  influence  effect
longitude  tourism  surround
location  lumbering  physical features
delta  nomadism
estuary  Veld
Term II
ethnic  reaction  discrimination
settlement  pan-Africanism  dignity
resistance  nationalism  detention
indigenous  patriotism  multiparty
Zenj  nationalist  single party
explorer  freed  election
political  exploitation  petition
social  independence  injustice
economic  resource  human rights
foreign  corruption  settlement pattern
colonialism  scramble  migration
culture
Term III
dependence  ignorance
ideology  technology
apartheid  coup
common market  donation
challenge  loans
economy  grants
unemployment  instability
mortality  membership
fertility rate  technology
contraceptive  riots
teenage  governance
poverty  brain drain$mw$, $mw$NCDC Primary Seven Curriculum, Set One (English, Integrated Science, Mathematics, RE, Social Studies)$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/07/PRIMARY-SEVEN-SET-ONE.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Thematic Curriculum$mw$, $mw$P1$mw$, 1, 1, $mw$Theme 1$mw$, $mw$Our School$mw$, $mw$Our School$mw$, null, null, $mw$The learner is able to know, communicate with, and relate to other people harmoniously; show creativity by producing and manipulating learning and play materials available in his/her immediate environment.$mw$, $mw$Learning areas in each theme: Mathematics, Literacy (local language), English (non-medium), Creative Performing Arts, Life Skills and Values, Religious Education, PE.
Theme 1: Our School
Expected Learning Outcome: The learner is able to know, communicate with, and relate to other people harmoniously; show creativity by producing and manipulating learning
and play materials available in his/her immediate environment.
SUB-THEME /  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING  LIFE SKILLS AND VALUES4
CONTENT  COMPETENCES  COMPETENCES  ARTS3
1.1 PEOPLE IN OUR   Sorting  LISTENING AND SPEAKING  VOCABULARY   Singing / signing    Effective communication
SCHOOL (Titles   Comparing   Naming   Greetings: „Good morning‟  songs related to the    Creative thinking
and Names) :   Matching   Identifying   Naming people by title, i.e.  people in the school    Problem-solving
 Counting 1-5 using   Describing, e.g. pictures of people  Sir, teacher, Mr., Madam,   Singing and dancing    Critical thinking
  Titles, e.g.:  objects, e.g. stones,   Listening to stories  (as used in the school)    Decision-making
-  Sir  pictures   Reciting rhymes about school   Reciting rhymes    Modelling    Self-esteem
-  Madam   Giving and responding to commands   Referring to people by    Drawing    Mobility, orientation and
-  teacher   Role-playing: welcoming, greeting and bidding  name and sex e.g. Wambi,  rehabilitation (SNE)
-  nurse  farewell in different situations  boy, girl
-  Mrs    Respect
-  Miss  PRE-READING  USING STRUCTURES    Identity
-  Mr.   Reciting rhymes   „What‟s your name?‟    Cooperation
 Comparing pictures   „My name is …‟    Appreciation
  Names, e.g.:   „I am a …(girl/boy)‟
 Drawing    Friendliness
-  Masika   „What is his/her name?‟
 Recognising name tags
-  Silvia   „His/her name is …‟
-  Wambi   Matching
 „He / She is …‟
-  Daudi
PRE-WRITING
 Drawing
 Scribbling
 Tracing
 Matching
 Completing missing parts
 Making patterns
1.2 THINGS IN OUR    Sorting, e.g. objects  LISTENING AND SPEAKING  VOCABULARY    Singing simple songs    Friendship formation
SCHOOL e.g.:  by shape, size and   Naming, e.g. objects and pictures   Naming things in the  about things in our    Mobility orientation and
- buildings  colour.   Identifying  school e.g.: chair, duster,  school  rehabilitation (SNE)
- classroom objects    Counting 1-5   Describing, e.g. objects and pictures  table, desk, bench,    Reciting simple    Interpersonal relationships
- play objects   Role-playing  chalkboard, window, door,  rhymes    Sharing
- sign-post  book, pencil
3 In the following tables, Creative Arts competences are listed separately from Performing Arts, separated by a line space
4 In the following tables, Life Skills are listed separately from Values, separated by a line space
SUB-THEME /  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING  LIFE SKILLS AND VALUES4
CONTENT  COMPETENCES  COMPETENCES  ARTS3
- gate   Singing simple    Responsibility
- flag  PRE-READING  USING STRUCTURES  traditional songs    Care
 Matching picture to picture   „What‟s this?‟
 Matching picture to objects correctly   „This is a …‟    Modelling objects
 „What‟s that?‟    Drawing
PRE-WRITING   „It‟s a … „    Making play items
 Drawing   „Show me a …‟  from locally available
 Scribbling  materials
 Colouring
 Pasting
 Modelling
 Making patterns
1.3 ACTIVITIES IN    Sorting into sets  LISTENING AND SPEAKING  VOCABULARY    Singing National    Self-awareness
OUR SCHOOL,    Counting 1– 5   Naming, e.g. activities performed at school   Naming activities in our  Anthem    Decision-making
e.g.:    Matching   Describing  school e.g. sweep, garden,    Telling / signing    Friendship formation
- sweeping    Sequencing   Talking about activities in our school  read, write, play, pray,  stories    Non-violent conflict
- gardening    Adding 1 more e.g.   Asking and answering questions  clean, learn.    Role-playing  resolution
- reading  -  Ø+Ø   Role-playing: calls and commands e.g. go,    Acting short plays    Self-esteem
- writing  -  ØØ + Ø  come, take, stop.  STRUCTURES    Singing lullabies    Coping with stress
- playing    Playing number   Saying tongue twisters   „What are you doing?‟    Effective communication
- praying  games   „I am …‟    Drawing    Assertiveness
- cleaning  PRE-READING   „We are …‟    Tracing    Mobility orientation and
- caring   „What is she/he doing?‟
 Reciting rhymes    Colouring  rehabilitation (SNE)
- teaching   „She/he is …‟
 Comparing    Folding and tearing
- learning
 Matching  papers    Patience
  Co-operation
PRE-WRITING    Unity
 Tracing    Endurance
 Making patterns    Sharing
 Drawing
 Tearing and pasting
 Colouring / shading
Assessment Guidelines for Theme 1
Learning Area Competences that can be Assessed
Mathematics    Sort objects or pictures of people by shape and size
  Count to 5
  Match picture to picture with the same number of items up to 5
  Add „1 more‟ e.g. Ø + Ø, ØØ + Ø
Literacy    Listen to others attentively
  Tell his/her news appropriately
  Tell his/her names logically
  Trace and shade with some accuracy
  Sit in a proper posture when writing
  Hold a pencil appropriately when writing
  Use appropriate language in welcoming, greeting and bidding farewell
Creative Performing    Draw shapes and colour them
Arts    Model at least one meaningful item
  Sing the first two lines of the National Anthem
  Play at least one percussion instrument
  Sing a song and move to the rhythm
English    Greet one another
  Name 5 items in the classroom and pronounce them correctly
  Respond to 5 commands appropriately
  Introduce oneself and others$mw$, $mw$NCDC Primary One Thematic Curriculum$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P1-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Thematic Curriculum$mw$, $mw$P1$mw$, 1, 2, $mw$Theme 2$mw$, $mw$Our Home$mw$, $mw$Our Home$mw$, null, null, $mw$The learner is able to know and relate to people, identify things in the home, appreciate and participate in home activities.$mw$, $mw$Learning areas in each theme: Mathematics, Literacy (local language), English (non-medium), Creative Performing Arts, Life Skills and Values, Religious Education, PE.
Theme 2: Our Home
Expected Learning Outcome: The learner is able to know and relate to people, identify things in the home, appreciate and participate in home activities.
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES  ARTS
2.1 PEOPLE IN OUR HOME   Forming sets  LISTENING AND SPEAKING  VOCABULARY   Singing / signing    Self-awareness
(Nuclear Family):   Comparing, e.g. bigger   Listening to stories about people   Naming people in our   Listening    Self-esteem
- father  than, smaller than, wider  at home  home e.g.   Acting    Decision-making
- mother  than.   Naming  - mother   Making simple    Interpersonal relationships
- children   Counting things 1-10   Grouping  - father  percussion instruments,    Mobility orientation and
 Playing number games   Talking about  - baby  e.g. shakers, clappers  rehabilitation (SNE)
 Adding orally up to 5   Telling / re-telling / signing  - sister
using concrete objects  stories  - brother    Modelling    Identity
 Measuring height using   Reciting rhymes and prayers  - girl    Making colours using    Respect
non-standard units  - boy  locally available    Togetherness
 Recognising and writing  PRE-READING AND READING  - woman  materials    Loyalty
number symbols 1-5   Recognising, e.g. shapes,  - man    Drawing / brailing
objects  - child    Tearing and pasting
 Matching    Colouring
USING STRUCTURES
 Sequencing pictures according    Shading
to size   „This is my …‟
  Threading
 Joining puzzles   „Show me a …‟
 „This is a …‟
PRE-WRITING AND WRITING /   „Point to the …‟
BRAILLING   „I am pointing to the …‟
 Writing patterns
 Scribbling
 Joining dots using lines
 Tracing different shapes
 Shading
 Drawing and copying
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES  ARTS
2.2   Sorting different objects  LISTENING AND SPEAKING  VOCABULARY   Singing / signing    Creative thinking
ROLES/ RESPONSIBILITIES  according to kind   Identifying   Naming roles and   Listening    Critical thinking
OF DIFFERENT   Forming sets   Saying riddles  responsibilities of    Assertiveness
FAMILY MEMBERS e.g.   Counting 1-10   Naming different activities, e.g.  different family members    Decorating    Effective communication
- cooking   Playing number games  cooking, cleaning, milking,  e.g.    Modelling using local    Friendship formation
- cleaning   Matching number  washing  - cook  available materials    Interpersonal relationships
- milking  symbols to pictures 1-5   Telling / re-telling / signing  - clean    Drawing    Coping with emotions
- washing   Filling in missing  stories  - wash    Colouring    Self esteem
- pounding  numbers up to 5 e.g. 1,   Reciting rhymes, tongue twisters  - dig    Painting    Mobility orientation and
- grinding  2, , 4, 5   Imitating family roles.  - teach    Tearing and pasting  rehabilitation (SNE)
- digging   Adding orally up to 5   Role playing greetings at  - milk
- peeling  using concrete objects  different times e.g. morning,  - sweep
- slashing    Responsibility
 Measuring time:  afternoon, evening.    Co-operation
- sweeping  USING STRUCTURES
morning, afternoon,    Endurance
- mopping  PRE-READING AND READING   „What are you doing?‟
evening, night    Unity
- breast-feeding   „I am …ing‟
 Telling time of the day   Describing    Acceptance
using natural indicators   Recognising pictures   „What is she/he doing?‟
 „She/He is …ing‟    Appreciation
e.g. sun, trees, shadows   Matching    Respect
 Measuring shadows   Fitting jigsaws    Patience
according to length   Drawing straight lines
relating to time of the
day  PRE-WRITING AND WRITING
 Scribbling
 Shading
 Writing patterns
 Colouring / painting
 Drawing and copying
2.3 THINGS FOUND IN OUR    Sorting, e.g. common  LISTENING AND SPEAKING  VOCABULARY    Singing / signing    Interpersonal relationships
HOME AND THEIR USES e.g.  objects in the home   Saying proverbs / tongue   Naming things found in    Role-playing    Negotiation
- objects found in our home    Drawing shapes: circle,  twisters  our home and their uses    Movement    Decision-making
- rooms in the house  square   Imitating animal and bird  e.g. cow, goat, hen,    Listening    Self-awareness
- animals    Writing number symbols  sounds, e.g. cat, cow  duck, banana plant,    Critical thinking
- birds  1-5   Naming different things found in  mango tree, bird, egg,    Making play things using    Creative thinking
- plants    Matching number  our home and their uses  milk, bed, spoon, fork,  local available materials    Problem solving
symbols 1-5 to pictures   Talking about things found in a  plate, cup, red, blue etc.    Drawing    Self-esteem
or objects  home.    Painting    Mobility orientation and
  Adding objects within   Reciting rhymes and prayers    Cutting and pasting  rehabilitation (SNE)
the range of 5   Telling / re-telling / signing  USING STRUCTURES
  Recognising that 2 + 3 =  stories about things in our home   „Show me a …‟
  Sharing
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES  ARTS
3 + 2, practically using   „This is a …‟    Responsibility
concrete objects e.g. 2  PRE-READING AND READING   „What is this/that?‟    Care
pencils put together with   Recognising, e.g. missing parts   „This/that is a …‟    Honesty
3 pencils is the same as  in pictures and shapes    Friendship
3 pencils put together   Matching    Patience
with 2 pencils (orally)   Sequencing different objects by    Cooperation
size    Unity
 Fitting jigsaws puzzles.
 Reading simple words related to
animals in the home.
PRE-WRITING AND WRITING
 Tracing
 Scribbling
 Drawing
 Shading
 Copying
 Writing patterns
Assessment Guidelines for Theme 2
Learning Area Competences that can be Assessed
Mathematics    Count 1-10
  Write and match number symbols 1-5 with pictures / objects
  Sort objects by shape
  Measure height using non-standard units
  Add up to 5 using concrete materials / adding objects within the range 5
  Tell different times of day
Literacy    Naming things found in the home and their uses.
  Describe shapes and objects
  Tell a simple story
  Trace with accuracy
  Draw 2 animals and copy their names
  Copy a simple pattern accurately
  State at least 2 riddles / proverbs correctly
Creative Performing    Draw and colour
Arts    Model one item
  Sing a song correctly
English    Identify 4 close members of the family by their names and titles
  Name 6 things in the home
  Introduce self by n$mw$, $mw$NCDC Primary One Thematic Curriculum$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P1-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Thematic Curriculum$mw$, $mw$P1$mw$, 1, 3, $mw$Theme 3$mw$, $mw$Our Community$mw$, $mw$Our Community$mw$, null, null, null, $mw$Learning areas in each theme: Mathematics, Literacy (local language), English (non-medium), Creative Performing Arts, Life Skills and Values, Religious Education, PE.
Theme 3: Our Community
Expected Learning Outcomes: The learner is able to know, communicate and relate with other people harmoniously, and identify important places in the community.
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES  ARTS
3.1 PEOPLE IN OUR   Sorting  LISTENING AND SPEAKING  VOCABULARY   Imitating    Effective communication
COMMUNITY, e.g.:   Sequencing   Naming people by title, name  Naming people in our   Reciting    Self-awareness
- doctor   Matching  and gender  community e.g. boy, girl, man,   Role-playing    Creative thinking
- teacher   Forming different sets   Identifying  woman, doctor, nurse,   Singing / signing    Interpersonal relationships
- nurse   Counting (1-20)   Listening to folk tales  teacher, shopkeeper   Movement    Problem-solving
- shopkeeper   Writing number symbols   Telling / re-telling / signing   Drawing    Friendship formation
- carpenter  1-9  stories  USING STRUCTURES   Colouring    Critical thinking
- driver   Reciting rhymes   „Show me …‟
 Filling in missing   Shading    Mobility, orientation and
- policeman  numbers, e.g. 3, 4, 5, □,   Describing people according to   „This/that is a …‟   Modelling  rehabilitation (SNE)
- barber  7, 8  size, height, behaviour, position,   „Who is he / she …?‟
- religious leaders   Sorting
title and occupation.   „He / She is …    Acceptance
- LC leaders   Describing pictures of people    „Point to …‟    Togetherness
  „I am pointing to …‟    Respect
PRE-READING AND READING   Playing situational games    Cooperation
 Matching pictures  related to roles    Unity
 Reading pictures    Friendliness
 Recognising and reacting to    Identity
appropriate imperatives (4    Sympathy
commands e.g. come in, stand    Responsibility
up)
 Identifying 3 vowel letters within
context of known words
PRE-WRITING AND WRITING
 Joining dots to form pictures
 Modelling letters
 Tracing
 Copying simple words
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES  ARTS
Activities in   Forming sets  LISTENING AND SPEAKING  VOCABULARY (VERBS)   Singing / signing    Effective communication
our   Counting (11-20)   Naming at least 10 activities   Naming activities in our   Reciting    Self-awareness
community,   Matching   Identifying  community e.g. fish,   Role-playing.    Decision-making
e.g.:   Measuring capacity of   Saying tongue-twisters  plant, harvest, sell, dry,   Telling / re-telling / signing    Friendship formation
-  fishing  containers   Telling / signing stories  weed  stories.    Leadership skills
-  keeping cattle   Adding numbers orally   Fitting jigsaw puzzles   Making movements    Interpersonal relationships
-  farming  with sum less than 20   Naming different tools used in  STRUCTURES    Creative thinking
-  trading   Telling time: days of the  different activities e.g. fishing   „What are you doing?‟    Drawing and colouring    Self-esteem
-  building  week  net.   „I am ….‟    Shading    Critical thinking
-  washing   „We are …‟
 Recognising the symbols    Cutting and pasting    Mobility, orientation and
-  mining  „+‟ and „=‟  PRE-READING AND READING   „What is he/she doing?‟
-  Cultural activities like  rehabilitation (SNE)
 Adding numbers whose   Matching    „He/she is …‟
(circumcision, marriage)
sum is less than 10   Telling days of the week    Friendliness
 Reading and reacting to    Endurance
appropriate imperatives (4 more    Unity
commands e.g. go out, sit    Happiness
down)    Joy
  Cultural identity
PRE-WRITING AND WRITING
 Scribbling
 Tracing
 Copying
 Writing patterns and letters
 Identifying more vowel letters
within context of known words
3.3 IMPORTANT PLACES IN    Sorting  LISTENING AND SPEAKING  VOCABULARY    Singing / signing    Effective communication
OUR COMMUNITY, e.g.:    Matching   Listening to jingles  Naming important places in    Miming    Interpersonal relationships
- school    Sequencing   Identifying  our community e.g. post    Dancing creatively    Friendship formation
- hospital    Identifying empty sets   Telling / re-telling / signing  office, hospital, church,    Reciting rhymes    Non-violent conflict resolution
- post office  and the symbol for „zero‟  stories  mosque, bank, police station,    Mobility, orientation and
- radio station    Counting 1-20   Naming different important  market, shop, home, clinic,    Modelling  rehabilitation (SNE)
- market    Writing number symbols  places in our community  well    Drawing    Decision-making
- places of worship  (0-9)   Role-playing situations using    Colouring    Critical thinking
- bank    polite expression in informal  STRUCTURES
Adding numbers whose    Shading    Creative thinking
- police station  sum is less than 5 using  settings e.g. market, shop,   „Show me a …(hospital)‟
- Recreation Centre  a number line  hospital   „This/that is a …‟    Care
  Describing places   Talking about important places   „What is this/that?    Appreciation
according to distance  e.g. what is done here and the   „This/that is …‟    Share
using pictographs  appearance   „What can you see?‟    Loyalty
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES  ARTS
  Reciting rhymes   „I/We can see a …‟    Responsibility
  Saying tongue-twisters    „Point to the …‟    Identity
 „I am pointing to the …‟    Respect
PRE-READING AND READING   „Can you see a …?‟    Cooperation
 Reading pictures   „Yes, I/We can ...‟
 Fitting jigsaws   „No, I /We can‟t …‟
 Matching pictures to words
 Reading days of the week
 Recognising 4 more words
 Recognising simple verbs in
present tense
PRE-WRITING AND WRITING
 Drawing
 Colouring
 Writing patterns and letters
 Copying simple words
 Tracing
Assessment Guidelines for Theme 3
Learning Area  Competences that can be Assessed
Mathematics    Sort by size and colour
  Count 1-20
  Match and write number symbols 0 - 9
  Add orally using concrete materials to sum less than 20
  Comparing capacity of containers using liquids
  Draw circles
  Interpreting the pictographs
Literacy    Recite rhymes
  Retell short stories with confidence
  Assemble jigsaws of 2-3 pieces
  Tell differences of pictures / objects by shape or colour
  Recognise up to 10 words related to family and community
  Copy a simple pattern accurately
  Recite tongue twisters accurately
  Telling days of the week
Creative Performing    Draw and colour
Arts    Sing songs correctly
  Trace accurately
  Move according to $mw$, $mw$NCDC Primary One Thematic Curriculum$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P1-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Thematic Curriculum$mw$, $mw$P1$mw$, 1, 4, $mw$Theme 4$mw$, $mw$The Human Body and Health$mw$, $mw$The Human Body and Health$mw$, null, null, $mw$The learner is able to identify, protect know and care for his/her body for health.$mw$, $mw$Learning areas in each theme: Mathematics, Literacy (local language), English (non-medium), Creative Performing Arts, Life Skills and Values, Religious Education, PE.
Theme 4: The Human Body and Health
Expected Learning Outcome: The learner is able to identify, protect know and care for his/her body for health.
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES  ARTS
4.1 External parts of the   Counting (1-40)  LISTENING AND SPEAKING  VOCABULARY   Singing / signing songs    Self-awareness
body and their uses   Measuring length, using   Naming parts of the body   Naming parts of the body  related to parts of the    Self-esteem
 Parts, e.g.:  non-standard measures,   Describing parts of the body  e.g. head, hand,  body    Effective communication
-  eyes  e.g. the foot, hand spun.  and their uses (e.g. skin; to feel;  shoulders, knees, toes,   Role-playing    Interpersonal relationships
-  ears   Reading and writing  eyes – to see)  foot, body, back, chest,   Dancing    Friendship formation
-  nose  number symbols 0-20   Comparing: bigger, smaller,  hair, mouth, teeth.    Creative thinking
-  lips   Forming sets using  longer, shorter    Modelling    Critical thinking
-  hands  pictures of parts of body   Reciting rhymes  USING STRUCTURES    Finger printing    Mobility orientation and
-  legs   Comparing sets by   Telling stories about parts of the   „Show me your …‟  rehabilitation (SNE)
number of objects  body   „This is my …‟
  Uses, e.g.:   Adding numbers less   Answering questions   „These are my …‟    Appreciation
-  see  than 10 using a number   „How many … have you?‟    Care
-  walk  line  PRE-READING AND READING   „I have…‟    Respect
-  touch   Reading pictures / signing   „How many … does
-  hear    Privacy
 Fitting jig-saws  he/she?‟    Confidentiality
-  taste   Matching   „He/She has …‟
-  smell    Acceptance
 Reading 4 words    Identity
 Identifying first two consonants
in given words.
PRE-WRITING AND WRITING
 Drawing and labelling parts of
body
 Writing letters
 Writing patterns
 Identifying missing parts of
pictures
 Copying simple words
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES  ARTS
4.2 PERSONAL HYGIENE   Matching  LISTENING AND SPEAKING  VOCABULARY   Singing / signing    Creative thinking
 Counting (1–40)   Identifying and naming   Naming things used for   Reciting rhymes    Critical thinking
  Ways of caring for   Measuring using non-  materials for cleaning body  cleaning our body e.g.   Saying jingles    Self-awareness
body parts e.g.  standard measures, e.g.  parts  soap, water, towel, fingers,    Self-esteem
-  Bathing  foot.   Describing pictures related to  comb, brush, basin.    Modelling    Effective communication
-  Cutting nails   Adding 2 numbers with  diseases    Weaving    Coping with emotions
-  Combing hair  whose sum is less than   Talking about how to keep the  USING STRUCTURES    Cutting and pasting    Assertiveness
-  Wearing clean clothes  9 horizontally  body clean   „What are you doing?‟    Finger printing    Interpersonal relationships
  Materials used for   Telling time: according   Talking about how to keep   „I am …ing my …‟    Mobility, orientation and
cleaning our bodies  to months of the year  materials for cleaning the body   „What is he/she doing?‟  rehabilitation (SNE)
e.g.  using natural events   Talking about value of   „He/She is …ing his/her
-  Water  sanitation  …‟    Care
-  Soap   Telling / signing stories   „What are they doing?‟    Responsibility
-  Sponge   Reciting rhymes   „They are …ing their …‟
-  Comb    Self-criticism
-  Basin    Obedience
PRE-READING AND READING /    Appreciation
  Importance of  TACTILE
keeping clean e.g.    Friendliness
 Matching
-  Avoid sickness    Cooperation
 Reading pictures
-  Avoid bad smell   Sequencing pictures
-  Be smart
 Fitting jigsaws
-  Be healthy
 Identifying two or more
-  Kill germs
consonants from given words.
 Reading 2-syllable words
 Reading singular and plural
words
 Using possessives with nouns
(e.g. my hand)
PRE-WRITING AND WRITING /
BRAILLING
 Writing letters and words
 Writing patterns
 Drawing pictures
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES  ARTS
4.3 Diseases   Counting 1-40  LISTENING AND SPEAKING  VOCABULARY   Singing / singing songs    Interpersonal relationships
 Common diseases e.g. :   Writing number symbols   Talking about different diseases   Naming common  related to diseases, e.g.    Self esteem
- cough  1-20   Naming common causes of  diseases, causes and  HIV and AIDS    Problem solving
- diarrhoea   Adding sum less than 20  diseases  preventive measures   Dancing    Creative thinking
- influenza  orally using concrete   Classifying different diseases,  - Diseases e.g. headache,   Reciting rhymes    Self-awareness
- measles  objects.  e.g. curable and non-curable  malaria, cough.   Moving according to    Assertiveness
- trachoma   Adding numbers whose   Identifying pictures of people  - Causes e.g., mosquitoes,  rhyme    Coping with emotions
- tuberculosis  sum is less than 10,  suffering from different diseases  house flies, pin   Painting    Decision-making
- malaria  horizontally and   Talking about various preventive   Drawing    Empathy
- mumps  vertically  and control measures of  USING STRUCTURES   Colouring    Critical thinking
- skin diseases, e.g.: scabies,  diseases like HIV and AIDS, TB,   „Are you well/ill?‟   Shading
ring worm    Effective communication
malaria   „I am very well, thank   Making patterns using
- HIV and AIDS    Mobility and orientation (SNE)
 Telling / signing stories  you.‟  shapes
 Saying riddles   „Yes, I am.‟
  Causes and spread of    Privacy
 Saying proverbs   „No I am not.‟
diseases e.g.    Honesty
 Reciting rhymes   Is he/she well/ill?
-  mosquitoes    Care
 Singing songs related to   „He/She is ill/sick.‟
-  house flies    Responsibility
diseases, e.g. HIV and AIDS   „What is this/that?
-  worms    Co-operation
 „This/that is a …‟
-  cockroaches    Unity
PRE-READING AND READING   Rhymes and
-  dirty food and water    Respect
 Matching  conversational dialogues
-  dust    Friendliness
-  sharing sharp objects   Reading words
 Reading and distinguishing
  Preventive  singular and plural words
measures, e.g.:
-  avoiding sharing sharp objects  PRE-WRITING AND WRITING
-  sleeping under mosquito nets   Drawing and labelling
-  clearing bushes around the   Copying words
home   Writing patterns and letters
-  immunising against e.g.
whooping cough, measles,
tetanus, tuberculosis, polio,
diphtheria
-  Washing hands after visiting
the toilet
Asse$mw$, $mw$NCDC Primary One Thematic Curriculum$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P1-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Thematic Curriculum$mw$, $mw$P1$mw$, 2, 5, $mw$Theme 5$mw$, $mw$Weather$mw$, $mw$Weather$mw$, null, null, $mw$The learner is able to know, appreciate and manage weather to improve production and the economy.$mw$, $mw$Learning areas in each theme: Mathematics, Literacy (local language), English (non-medium), Creative Performing Arts, Life Skills and Values, Religious Education, PE.
Theme 5: Weather
Expected Learning Outcome: The learner is able to know, appreciate and manage weather to improve production and the economy.
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES  PERFORMING ARTS
5.1 ELEMENTS AND   Matching  LISTENING AND SPEAKING  VOCABULARY   Listening    Effective communication
TYPES OF   Counting 1-40   Listening to stories   Naming elements and   Singing    Decision-making
WEATHER   Writing number symbols   Identifying elements and types of  types of weather e.g.   Dancing    Problem-solving
(1-30)  weather  sun, rain, wind,   Playing simple    Self-awareness
  Elements of weather   Adding numbers whose   Naming  cloud(s), water, hot,  percussion    Mobility and orientation
Sun  sum is less than 20   Describing  shine(ing), rain(ing),  instruments, e.g.  (SNE)
- Rain  vertically without   Saying words related to weather  cold, blow(ing), rainy,  shakers, rattles,
- Clouds  carrying   Reciting rhymes  cloudy, sunny, windy,  clappers    Endurance
- Wind   Reading number names   Telling / re-telling / signing stories    Appreciation
1-5.  USING STRUCTURES    Drawing    Responsibility
  Types   Writing / brailing number  PRE-READING AND READING /   „Is it …?‟    Tearing and
- Rainy  names 1-5.  TACTILE   „Yes, it‟s …‟  pasting
- Cloudy   Reading pictures   „No, it‟s not …‟    Shading/ Colouring
- Sunny   Matching    „Is it …? (raining)
- Windy   „Yes, it‟s...‟
 Reading at least 4 words
 Identifying more consonants from   „No, it is not …
given words   „What is the weather
 Forming short sentences  like?‟
 „It is …‟
PRE-WRITING AND WRITING /
BRAILLING
 Drawing and labelling
 Writing pattern
 Writing known letters
 Writing words
5.2 Activities for    Sorting  LISTENING AND SPEAKING  VOCABULARY    Listening to    Problem-solving
different    Sequencing   Naming activities and tools  Using vocabulary e.g. axe,  lullabies    Interpersonal
seasons    Drawing shapes:   Reciting rhymes  basket, knife, hoe, spade,    Singing / signing  relationships
 Activities:  triangles, rectangles.   Telling / re-telling / signing stories  rake, can, wheelbarrow  work songs    Decision-making
- preparing land    Counting up to 50   Asking questions    Dancing    Negotiation
- planting    Writing number symbols   Answering questions  USING STRUCTURES    Reciting rhymes    Self-awareness
- watering plants  (1- 30)   „What‟s this/that?‟    Role-playing    Assertiveness
- weeding    Writing / brailing number  PRE-READING AND READING /   „It‟s a …‟    Dramatising    Creative thinking
- harvesting  names 1-5  TACTILE   „This / That is …‟    Critical thinking
- drying seeds and crops    Recognising place   Matching   „What do we use …    Drawing    Mobility and orientation
-  marketing  value: tens and ones    Reading words  for?‟    Colouring  (SNE)
  Reading sentences differences    „We use … for …‟    Shading
  Tools e.g. axe, hoe, slasher,  between singulars and plurals.    „When do you plant    Love
panga, watering can, spade,  …?‟    Responsibility
knife, rake, basket, wheel  PRE-WRITING AND WRITING /    „I plant in …‟    Co-operation
barrow  BRAILLING    „Is he/she…?‟    Endurance
 Writing patterns    „No, he/she is not …    Sharing
 Writing letters    „Yes, he/she is …‟    Care
 Copying words    Patience
 Filling in missing letters in known
words
 Writing syllables
5.3 Effects and    Forming sets  LISTENING AND SPEAKING  VOCABULARY    Singing / signing    Effective communication
management of    Matching   Naming  Using vocabulary e.g.    Role-playing    Creative thinking
weather    Adding with sum less   Matching  jacket, shirt, dress, blanket,    Dancing    Decision-making
 Effects, e.g:  than 20 horizontally and   Reciting rhymes, tongue twisters.  sweater, shorts, socks,    Reciting rhymes    Problem-solving
- sweat  vertically without   Talking about different clothes  boots, umbrella, hat,    Interpersonal
- getting wet  carrying   Identifying singular and plural words  raincoat, plant, grass, tree,    Making crafts  relationships
- slides    Counting in 2s   Talking about ways of controlling soil  water, hoe, rake, panga,    Modelling    Critical thinking
- floods    Multiplying by 2 as  erosion  slasher    Colouring    Self-esteem
- storms  repeated addition   Listening to stories    Drawing    Assertiveness
- soil erosion    Recognising place value  USING STRUCTURES
 Talking about ways of harvesting    Shading    Mobility & orientation
- drought  tens and ones.  water   „What is this/that?‟
(SNE)
 Naming and talking about effects   „This is a …‟
  Management,   „That is a …‟
and management of weather    Responsibility
e.g:   „It‟s a …‟
 Identifying wind-breakers    Sharing
-  clothing for different types of   „What are
PRE-READING AND READING /    Acceptance
weather  these/those?‟
TACTILE
-  mulching   „Those/these are …‟
 Reading pictures
-  watering   „What do you use …
-  planting trees   Fitting jigsaw puzzles
 Reading words  for?‟
-  wind breakers   „I use … for …ing‟
-  water harvesting   Reading 2-syllable words with
double vowels   „What colour is the…?‟
PRE-WRITING AND WRITING /   „It is … (colour)‟
BRAILING
 Writing patterns
 Writing 2 short sentences
 Drawing
 Copying words
 Writing words with double vowels
Assessment Guidelines for Theme 5
Learning Area  Competences that can be Assessed
Mathematics   Count to 50 in correct order
 Recognise and write number symbols to 30
 Write number names „one‟ to „five‟
 Add horizontally and vertically to sum less than 20, no carrying
 Identify place value in a 2-digit number
 Show multiplication of 2 as repeated addition
Literacy   Name different types of weather
 Describe different elements of weather
 Read at least 5 sight words
 Recite/sign rhymes correctly
 Tell and retell/sign stories correctly
 Write at least 5 words
 Write at least 2 short sentences
English   Name 4 types of weather
 Describe the day‟s weather
 Talk about what people are wearing
Creative Performing Arts   Draw pictures related to weather
 Shade/colour pictures related to weather
 Tear and paste creatively
 Model creatively
 Sing songs correctly
 Move to the rhythm
 Play simple percussion instruments$mw$, $mw$NCDC Primary One Thematic Curriculum$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P1-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Thematic Curriculum$mw$, $mw$P1$mw$, 2, 6, $mw$Theme 6$mw$, $mw$Accidents and Safety$mw$, $mw$Accidents and Safety$mw$, null, null, null, $mw$Learning areas in each theme: Mathematics, Literacy (local language), English (non-medium), Creative Performing Arts, Life Skills and Values, Religious Education, PE.
Theme 6: Accidents and Safety
Expected Learning Outcomes: The learner is able to identify and know the common accidents, understand the importance and effects of taking precautions
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES  ARTS
6.1 ACCIDENTS AND    Counting up to 60  LISTENING AND SPEAKING  VOCABULARY    Singing / signing    Empathy
SAFETY AT HOME    Writing number symbols   Identifying things that cause bodily   Naming accidents and    Reciting e.g. rhymes    Critical thinking
 Accidents, e.g.:  up to 40  harm  safety at home e.g. pin,    Role-playing    Decision-making
- burns    Writing number names 6-   Naming sharp objects that can cause  knife, thorn, fire, razor    Telling / signing stories    Self-awareness
- falling  10  harm  blade, broken glass,    Saying riddles    Interpersonal relationships
- cutting    Reading number names   Describing given pictures  needle, sharp, hurt, fall,    Self-esteem
- poisoning  6-10   Describing dangerous situations  burn, cut.    Drawing    Mobility and orientation
- snake / dog bite    Matching symbols to   Telling / re-telling / signing stories    Colouring  (SNE)
- drowning  number names 1-10   Reciting rhymes related to safety  USING STRUCTURES    Cutting and pasting
- electric shock    Multiplying table of 2   Saying sentences related to safety,   „Don‟t play with …‟    Care
 Safety    Recognising symbol for  e.g.:   „Show me a …‟    Co-operation
precautions  multiplication „x‟  -  Don‟t play with fire.   „This is a …    Perseverance
e.g.    Adding with sum less  -  Don‟t play with knives.    „That is a …‟    Responsibility
- Avoid playing near fire  than 40 vertically and   „Are you …(hurt, burnt)?‟
and water.    Patience
horizontally, no carrying  PRE-READING AND READING /   „Yes, I am...‟    Friendliness
- Keep medicine away  TACTILE   „No, I am not ....‟
from children.   Matching
 Effects of accidents   Fitting jigsaw puzzles
e.g.:   Playing picture dominoes
- blindness
 Reading words with double vowels
- deafness
 Reading 4 simple sentences with link
- lameness
verbs (e.g. „to be‟, „to have‟)
- sickness
- death
PRE-WRITING AND WRITING /
BRAILLING
 Writing letters
 Copying words
 Copying simple sentences
6.2 ACCIDENTS AND    Sorting  LISTENING AND SPEAKING  VOCABULARY    Singing / signing    Empathy
SAFETY ON THE WAY    Matching   Naming different types of accidents  Naming accidents and safety    Role-playing    Decision-making
 Accidents on    Counting (51-60)   Listening to stories  on the way e.g. burn, bite,    Telling and re-telling /    Self-awareness
the way, e.g.    Writing number symbols   Telling, re-telling /signing stories  play, drown, knock.  signing stories    Interpersonal relationship
- snake/dog/  up to 40   Naming safe ways of moving to and  USING STRUCTURES    Saying riddles    Self-esteem
insect bites    Adding with sum less  from school, e.g.:   „Don‟t …(play)‟    Reciting, e.g. rhymes    Mobility and orientation
- motor accident  than 40 vertically without  - Walk on the path   „Be careful with …(dogs)‟    Making simple  (SNE)
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES  ARTS
-  drowning  carrying  -  Don‟t play on the road    „Never …‟  percussion instruments,    Assertiveness
-  cuts / injuries    Measuring (using non-  -  Don‟t sit by the roadside    „Are they …‟  e.g. rattles, clappers,
-  electrical shock  standard units): capacity,  -  Don‟t play in water    „Yes, they are …‟  shakers    Care
-  lightning  distance.  -  Don‟t climb trees    „No, they are not …‟    Dancing    Co-operation
-  Don‟t play with dangerous objects    Perseverance
  Safety    Reciting simple rhymes related to    Making play materials    Responsibility
precautions  safety    Modelling    Patience
e.g.    Carrying out field visits / outdoor walk    Drawing    Friendliness
-  Avoid playing on the    Role-playing first aid    Colouring
road.
-  avoid playing with sharp  PRE-READING AND READING /
objects e.g. knives, razor  TACTILE
blade.   Reading words related to accidents
and safety
  Effects of   Matching pictures to the chart
accidents, e.g.   Reading singular and plural words
-  blindness   Reading 4 simple sentences
-  sickness
-  lameness  PRE-WRITING AND WRITING /
-  death  BRAILLING
 Drawing and labelling
 Modelling letters
 Writing patterns
 Writing singular and plural words
 Writing 4 simple sentences
6.3 ACCIDENTS AND    Sequencing  LISTENING AND SPEAKING  VOCABULARY    Singing / signing    Effective communication
SAFETY AT SCHOOL    Matching   Talking about accidents at school and   Naming accidents and    Role-playing    Empathy
AND IN CLASS    Measuring length and  in the class  safety at school and in    Telling / re-telling /    Critical thinking
 Accidents, e.g.:  distance using non-   Naming different things that may  classes e.g.: cut, prick,  signing stories    Decision-making
- cuts and injuries  standard units, e.g.  cause accidents at school and in  hurt, ill, well, glass, knife    Saying riddles    Coping with emotions
- drowning  classroom floor  class  (knives), stone(s), drown,    Reciting rhymes    Coping with stress
- fractures    Playing number game   Discussing ways of protection from  fractures, fall, latrine.    Interpersonal relationships
- falling in pit    Subtracting up to 10 with  accidents    Drawing    Self-awareness
latrine, septic  concrete materials.   Describing use and misuse of things  USING STRUCTURES    Modelling using local    Self-esteem
tank    Recognising the symbol  found in school and classroom   „Be careful with ….‟  materials    Mobility and orientation
- Poisoning  for subtraction „-„   „It can … you.‟    Making educative  (SNE)
PRE-READING AND READING /    „Are you … (hurt, cut,  posters
  Safety  TACTILE  alright)?‟    Making collage    Care
precautions   Reading pictures   „No, I am not.‟
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES  ARTS
e.g.    Matching    „Yes, I am.‟    Co-operation
-  storage of    Completing words    „Are they … (hurt, cut,    Perseverance
medicine    Reading words with singular and  alright)?‟‟    Responsibility
-  Playing in safe places  plurals related to safety.    „Yes, they are.‟    Patience
  „No, they are not.‟    Friendliness
  Effects, e.g.:  PRE-WRITING AND WRITING /    Reciting rhymes and
-  lameness  BRAILLING  poems.
-  death   Completing pictures
-  blindness   Drawing pictures
-  sicknes$mw$, $mw$NCDC Primary One Thematic Curriculum$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P1-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Thematic Curriculum$mw$, $mw$P1$mw$, 2, 7, $mw$Theme 7$mw$, $mw$Living Together$mw$, $mw$Living Together$mw$, null, null, null, $mw$Learning areas in each theme: Mathematics, Literacy (local language), English (non-medium), Creative Performing Arts, Life Skills and Values, Religious Education, PE.
Theme 7: Living Together
Learning Outcomes of theme 7: The learner is able to identify people, relate and appreciate ways of living with them harmoniously.
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES  ARTS COMPETENCES
7.1 THE FAMILY   Counting 61– 70  LISTENING AND SPEAKING  VOCABULARY   Role-playing    Negotiation
 Sorting   Naming family members  Naming family members e.g.   Singing / signing    Interpersonal relationships
  Nuclear Family   Forming sets related to   Reciting rhymes  grandmother, grandfather, uncle,   Listening    Empathy
-  father  family members.   Describing pictures related to  aunt, nephew, niece, father,   Dancing    Self-esteem
-  mother   Writing number symbols  family members  mother, sister, brother, baby.   Drawing    Effective communication
-  children  41-50   Saying simple sentences using   Colouring / shading    Mobility and orientation
 Writing number names  polite expressions in situations  USING STRUCTURES   Modelling using local  (SNE)
  Extended  11-15   Talking about relationships in the   „This is my …/our …‟  materials    Responsibility
Family   Adding with sum less  family   „This is her/his …‟    Share
-  grandmother  than 50 vertically, no  READING / TACTILE   „What is … doing?‟    Care
-  grandfather  carrying   Drawing pictures of family   e.g. „Father is …    Togetherness
-  uncles  members   Role-playing different family    Hard work
-  aunts   Reading words  roles    Co-operation
-  other relatives   Matching pictures to words, e.g.:    Endurance
mother, father, sister, brother    Sympathy
 Joining jigsaws    Unity
 Reading short sentences using link
words e.g. … with …, … and …
 Reading a family tree
 Reading and recognising
possessive adjectives with nouns
WRITING / BRAILLING
 Joining dots
 Writing letters
 Writing patterns
 Writing words for family members
(e.g. son, daughter) as labels for
pictures
 Reading words with consonants
(my mother)
7.2 WAYS OF LIVING    Counting 61-70  LISTENING AND SPEAKING  VOCABULARY    Singing / signing    Self-esteem
TOGETHER IN    Writing number names   Talking about school rules and   Naming ways of living    The last two lines of the    Effective communication
THE SCHOOL  (16-20)  regulations  together e.g. share,  National Anthem    Decision-making
  Writing number symbols   Recite the school motto  care, talk, play, learn,    School anthem    Interpersonal relationships
  School activities,  41-50  - saying school prayer  work, sweep    Role-playing    Mobility and orientation
e.g.    Subtracting up to 20  - recite at least 2 lines of the    Dancing  (SNE)
-  playing  vertically, no borrowing  school prayer.  USING STRUCTURES    Listening
-  sharing    Playing number games   Telling and re-telling / signing stories   „What are you doing?‟    Responsibility
-  working    Matching symbols to  related to responsibilities in school,   „I/We …‟    Drawing and naming    Sharing
-  caring  numbers  e.g. sweeping   „What do you do every  activities, e.g. someone    Care
-  helping    Identifying 2 halves that   Discussing various ways of living  day?‟  sweeping    Togetherness
-  learning  make a whole  together, e.g. sharing, working   „I/We … (pray) every    Colouring / shading    Hard work
together, playing, using polite  day.‟    Modelling    Co-operation
  School routine,  expressions
  Endurance
e.g.   Use polite expressions as used in
  Acceptance
-  Obey rules  formal setting
-  Recite school   Making and following class rules
motto
-  Sing the anthem  READING / TACTILE
-  Say the school   Reading known words related to the
prayer  school, e.g. sharing, helping
 Reading polite notices
 Matching
 Reading simple sentences
WRITING / BRAILLING
 Writing patterns
 Writing words
 Writing simple sentences
7.3 WAYS OF LIVING    Sorting  LISTENING AND SPEAKING  VOCABULARY    Role playing    Self-awareness
TOGETHER IN THE    Sequencing   Reciting simple rhymes related to   Naming ways of living    Singing / signing    Empathy
COMMUNITY    Drawing and measuring  the activities  together related to the    Dancing    Decision-making
rectangular objects   Telling / retelling / signing stories  community, e.g.:    Playing simple percussion    Effective communication
  Working Together, e.g.    Comparing shapes  related to living together  village, care, share,  instruments e.g. rattles,    Mobility and orientation
-  clearing roads    Adding using number  clean, help cook  shakers  (SNE)
-  cleaning wells  line  READING / TACTILE    Singing school anthem    Interpersonal relationships
-  sharing    Playing number games   Reading words, e.g. village, tree,  USING STRUCTURES  („We Young women and    Creative thinking
-  caring    Matching symbols to  animal, planting   What is/he/she/they …  men‟ , chorus)    Critical thinking
number names   Matching  doing?
  Participating in different    Counting in 10s up to   Reading polite notices   He/she/they is/are …ing    Modelling, e.g. homestead    Responsibility
ceremonies, e.g.  70   Reading and recognising pronouns    Drawing    Sharing
-  wedding    Multiplying by 10 as  and possessive e.g. he/she,    Colouring / shading    Care
-  naming  repeated addition  our/yours.    Togetherness
-  baptism
  Co-operation
WRITING / BRAILLING
  Endurance
 Drawing pictures related to family
responsibilities, e.g. caring, cooking
 Writing names of objects already
learnt, e.g. village, trees, animals
 Writing patterns
 Writing short sentences
Assessment Guidelines for Theme 7
Learning Area  Competences that can be assessed
Mathematics   Count 1-70
 Write number symbols 0-50
 Write number names 1-25
 Add numbers whose sums are less than 50, vertically and horizontally, without carrying
 Compare length, breadth and width of common objects (squares and rectangles)
 Subtract horizontally, without borrowing, up to 20
 Multiplying by 10 as repeated addition
Literacy   Name people and things in the community
 Recite rhymes correctly
 Describe pictures
 Match pictures to words
 Talk about various ways of living together, e.g.: sharing, working together, playing
 Tell / re-tell / sign stories correctly
 Fit jigsaws of 2-4 pieces
 Write 5 simple sentences
 Read at least five words
Creative Performing   Sing songs correctly
Arts   Move to the rhythm
 Play simple percussion instruments
 Draw / shade / colour pictures of family members
 Model different shapes
 Trace pictures of family members
English   Use at least 5 learnt words and structures correctly$mw$, $mw$NCDC Primary One Thematic Curriculum$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P1-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Thematic Curriculum$mw$, $mw$P1$mw$, 2, 8, $mw$Theme 8$mw$, $mw$Food and Nutrition$mw$, $mw$Food and Nutrition$mw$, null, null, null, $mw$Learning areas in each theme: Mathematics, Literacy (local language), English (non-medium), Creative Performing Arts, Life Skills and Values, Religious Education, PE.
Theme 8: Food and Nutrition
Expected Learning Outcomes: The learner is able to identify sources of food, appreciate its uses and demonstrate ways of keeping it safe.
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES  ARTS
8.1 NAMES AND   Sorting and grouping  LISTENING AND SPEAKING  VOCABULARY (singular and   Singing / signing    Self-awareness
SOURCES OF FOOD   Counting (71-80)   Naming and talking about foods and  plural)   Dancing    Problem-solving
 Writing number symbols  their sources  Giving names and sources of   Story-telling    Decision-making
  Names of foods e.g.  61-70   Telling / re-telling / signing stories  food e.g.: potatoes, water,   Playing simple percussion    Creative thinking
-  fish   Writing number names   Reciting rhymes  bananas, millet, fish, peas,  instruments    Effective communication
-  peas  26-30   Talking about simple food taboos  groundnuts, beans, eggs,    Mobility and orientation
-  millet   Matching symbols to  simsim, shop, market, garden    Drawing  (SNE)
-  groundnuts  number names 16-20  READING / BRAILLING    Doodling    Self-esteem
-  bananas   Adding numbers   Fitting jigsaws  USING STRUCTURES    Making mosaic, e.g. from    Critical thinking
-  eggs  vertically whose sum is   Matching   „Where do we get …  sweet potatoes
-  simsim  less than 60, no carrying   Reading names of foods  from?‟    Colouring/ shading    Responsibility
-  potatoes   Subtracting up to 30 no   Forming words out of cut-out letters   „We get … from …‟
  Appreciation
borrowing   Making sentences in every tense   „Are these/those …?‟
  Care
  Sources of foods e.g.   Reading simple sentences about food.   „Yes, they are …‟
  Respect
-  lake   „No, they are not‟
  Share
-  garden  WRITING / TACTILE   „Do you like …
-  market   Writing patterns  (matooke)?‟
-  river   Writing the days of the week   „Yes, I do …‟
-  animals   „No, I don‟t …‟
 Writing simple sentences
-  plants
-  shops
8.2 USES OF FOOD    Counting 71-80.  LISTENING AND SPEAKING  VOCABULARY    Singing / signing    Self-esteem
TO OUR BODIES    Matching number   Naming  Giving foods and their uses    Listening    Effective communication
e.g.  symbols to number   Describing  to our bodies e.g. fish,    Playing simple percussion    Assertiveness
- health  names 16-20   Telling / re-telling / signing stories  banana, strong, weak, sick,  instrument, e.g.: clappers,    Interpersonal relationships
- strength    Adding up to 70  related to uses of food to our bodies  health.  shakers    Decision-making
- growth  vertically, no carrying   Reciting rhymes    Critical thinking
  Writing number names   Constructing sentences using the  USING STRUCTURES    Tearing and pasting    Orientation and mobility
26–30  future tense e.g.   „Do you like … ?‟    Assembling, e.g. toys  (SNE)
  Subtracting numbers  - If you eat greens you will be healthy.   „I like / don‟t like …‟    Drawing
vertically up to 30   „Do you eat …?‟    Appreciation
without borrowing  READING / BRAILLING   „We don‟t eat …‟    Identity
  Telling time for meals   Matching   „Yes, I do/No, I don‟t …‟    Acceptance
 Reading simple words   Singing a rhyme, “For    Perseverance
 Reading simple sentences about  health and strength …”.
future events
WRITING / TACTILE
 Writing simple words
 Writing patterns
 Copying simple sentences about
future events
8.3 KEEPING FOOD SAFE    Grouping  LISTENING AND SPEAKING  VOCABULARY:    Singing / signing songs    Effective communication
  Counting (71-80)   Talking about how to keep food  Naming ways and    Reciting rhymes / poems    Self-awareness
  Recognising shapes of  safe  importance of keeping food    Movement    Critical thinking
  Ways of
food containers   Telling news  safe e.g.: clean, cover,    Playing simple    Decision-making
keeping
  Multiplication by 3 using   Reciting rhymes  cook, salt, sun dry, wash,  percussion Instruments    Interpersonal relationships
food safe,
repeated addition.   Identifying edible and non-edible  store  e.g. rattles, shakers,    Creative thinking
e.g.:
-  covering    Identifying quarters to  items  clappers    Orientation and mobility
make a half and a whole.   Talking about importance of  USING STRUCTURES    Role-playing  (SNE)
-  washing
-  smoking  keeping food safe   „What are they …ing?‟    Listening    Self-esteem
-  salting   „They are …ing‟
-  cooking  READING / BRAILLING   „What are we …ing?‟    Colouring    Caring
-  refrigerating   Matching   „We are …ing‟    Printing using e.g.    Responsibility
-  sun drying   Reading words   „What is he/she  banana fibre stalk,    Honesty
-  storing   Fitting jigsaws  doing…?‟  leaves, potatoes    Respect
 Reading short sentences in   „He/she is …‟    Drawing
  Importance of keeping  present tense.
food safe, e.g.:
avoid  WRITING / TACTILE
-  contamination   Writing patterns
-  rotting   Writing simple words
-  bad smell   Writing short sentences in present
-  diseases  tense
Assessment Guidelines for Theme 8
Learning Area  Competences that can be Assessed
Mathematics   Count 1-80
 Recognise and write number symbols to 80
 Writing number names to 30
 Add vertically, numbers whose sum is less than 70
 Subtract up to 30, no borrowing
 Make drawings to show quarters
 Use containers and estimate capacity
Literacy   Talk about ways of keeping foods safe
 Talk about reasons for keeping foods safe
 Recite rhymes / poems
 Tell and re-tell stories related to food and nutrition with confidence
 Assemble graded jigsaws with at least 4 pieces
 Read 8-15 words related to food
 Write 3 short sentences about good feeding
 Read sentences in present tense
Creative   Print creatively using potatoes, leaves, fibre stalk
Performing Arts   Draw and colour at least 3 pictures of different foods
 Sing songs correctly
 Play simple percussion instruments
 Dance / move to the rhythm
 Model at least one food container
English   Recite a poem / rhyme correctly
 Name at least 5 foods
 Say what foods they like and do not like
 Say what they eat at home
TERM 3$mw$, $mw$NCDC Primary One Thematic Curriculum$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P1-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Thematic Curriculum$mw$, $mw$P1$mw$, 3, 9, $mw$Theme 9$mw$, $mw$Our Transport$mw$, $mw$Our Transport$mw$, null, null, null, $mw$Learning areas in each theme: Mathematics, Literacy (local language), English (non-medium), Creative Performing Arts, Life Skills and Values, Religious Education, PE.
Theme 9: Our Transport
Expected Learning Outcomes: The learner is able to differentiate types and means of transport, appreciate their importance and related measures.
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING ARTS  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES
9.1 TYPES AND MEANS OF   Counting 1-90  LISTENING AND  VOCABULARY    Role-playing    Self-awareness
TRANSPORT   Writing number symbols  SPEAKING   Naming types and means    Singing / signing songs and    Effective communication
81-90   Describing different  of transport e.g. road,  lullabies    Assertiveness
  Types   Writing number names  types of transport  water, air, railway car, bus,    Dancing    Decision-making
-  rail  31-35   Telling / re-telling /  bicycle, motorcycle,    Coping with emotions.
-  water   Matching number  signing stories using  donkey, camel, horse, boat,    Making models    Orientation and mobility
-  air  symbols to number  past tense form of  ship, lorry    Drawing  (SNE)
-  road  names  speech    Colouring    Critical thinking
 Telling number of days   Naming different means  USING STRUCTURES    Painting    Creative thinking
  Means  in a month  of transport and places   „What‟s this/ that?‟    Constructing
car, bus, bicycle motorcycle,   Multiplying by 3 using  where they are found,   „This/that is …‟    Patience
donkey, camel, horse, ship, boat,  repeated addition  e.g. bus park, taxi-park,   „What are these / those?‟    Responsibility
aeroplane, train, helicopter   Classifying means of  airport, railway station   „These/Those are…‟    Sharing
transport according to   Saying tongue-twisters   „Where is the …?‟    Appreciation
sizes, colour, types   Reciting riddles and   „It‟s …‟    Co-operation
rhymes   „Here is the …‟    Perseverance
 „What‟s he/she doing?‟
READING /TACTILE   „He/She is …‟
 Matching words of   „Who is on …?‟
different means of   „… is on the …‟
transport, e.g.: train –   „What are you/they doing?‟
railway, car – road
 „I am/They are …‟
 Reading pictures
 Reading words  READING
 Reading sentences in   Reading five simple
past tense form e.g. I  common words from the
came by bus.  vocabulary
 Reciting rhymes and
saying riddles
WRITING / BRAILLING
 Drawing and labelling
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING ARTS  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES
pictures
  Writing patterns
  Writing learnt words and
simple sentences
9.2 IMPORTANCE OF    Counting 1- 90  LISTENING AND  VOCABULARY:    Singing / signing    Self-esteem
TRANSPORT    Matching number  SPEAKING  Giving the plurals of means of    Critical thinking
 Carrying, e.g.  names to number   Describing common  transport e.g. bus – buses, lorry    Making models of different    Decision-making
-  people  symbols (1-40)  types of transport.  – lorries  means of transport    Assertiveness
-  foods    Writing number names   Talking about the safest    Drawing    Mobility and orientation
-  building materials  31-40  types of transport  USING STRUCTURES    Colouring/shading  (SNE)
-  animals    Adding numbers less   Reciting rhymes   „What is this/that?‟    Co-operation
-  water  than 70 no carrying   Listening to a story   „It is a …‟    Unity
 Asking and answering   „That is a …‟    Respect
questions   „What are these/those?‟    Sharing
 Imitating sounds and   „They are …‟    Appreciation
demonstrating   „How many … are there?‟
movement of different   „There are …‟
types of transport, e.g.  READING
bus, train   Reading five simple
common words from the
READING / TACTILE  vocabulary
 Sequencing pictures to
form story
 Reading simple words
and sentences
WRITING / BRAILLING
 Writing patterns
 Writing simple words
and sentences
9.3 Measures related to transport    Counting 1-90  LISTENING AND  VOCABULARY    Singing / signing    Self-awareness
- time (non unitary)    Subtracting up to 40 no  SPEAKING   Comparing measures    Reciting rhymes    Empathy
- money  borrowing   Listening to stories  related to transport e.g.:    Dancing    Critical thinking
- distance    Recognising money up   Reciting rhymes  tall-short, far-near, shorter /    Decision-making
- speed  to 500 coins   Talking about measures  longer (than), bigger /    Drawing    Assertiveness
- size    Estimating distance, e.g.  in terms of distance e.g.  smaller (than), heavy –    Colouring    Creative thinking
far - near, long - short  far – near  light, bus, lorry, bicycle    Painting    Friendship formation
  Estimating transport fare   Comparing means of    Modelling    Interpersonal relationships
  Comparing transport in  transport in relation to  USING STRUCTURES    Making, e.g. mock money    Orientation and mobility
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING ARTS  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES
terms of capacity,  speed and time   „My home is (far)… from    Making a simple percussion  (SNE)
speed, and fare  school.‟  instruction    Problem solving
READING / TACTILE   „Where is the …?‟
 Matching   „It is …‟    Appreciation
 Reading pictures   „Is the … (long/short /    Patience
 Reading word and  far/near)?‟    Responsibility
sentences related to   „Yes, it is.‟    Perseverance
transport   „Not ,it‟s not‟    Care
 The … is bigger than the …
 „It is …than …‟(longer,
WRITING / BRAILING  bigger)
 Tracing coins
 Writing patterns  READING
 Writing words and   Reading five simple
sentences related to  common words from the
measures  vocabulary
Assessment Guidelines for Theme 9
Learning Area  Competences that can be Assessed
Mathematics   Count 1-90 confidently
 Write number symbols up to 80
 Write number names up to 40
 Subtract vertically to 40, no borrowing
 Multiply by 3 using repeated addition
Literacy   Name different means of transport
 Write 3 simple sentences related to transport
 Describe different means of transport
 Write 5 words related to transport
 Respond to 3 questions about a story related to transport
 Talking about measures related to transport
Creative Performing   Recite rhymes
Arts   Sing a song related to transport
 Move according to the rhythm
 Display and talk about pictures of transport
English   Name some means of transport
 Use at least 6 vocabulary words and structures correctly
 Read about 3 words$mw$, $mw$NCDC Primary One Thematic Curriculum$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P1-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Thematic Curriculum$mw$, $mw$P1$mw$, 3, 10, $mw$Theme 10$mw$, $mw$Things We Make$mw$, $mw$Things We Make$mw$, null, null, null, $mw$Learning areas in each theme: Mathematics, Literacy (local language), English (non-medium), Creative Performing Arts, Life Skills and Values, Religious Education, PE.
Theme 10: Things We Make
Expected Learning Outcomes: The learner is able to identify, appreciate and express oneself aesthetically and imaginatively.
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES  ARTS
10.1 THINGS WE MAKE AT    Counting 1-99  LISTENING AND SPEAKING  VOCABULARY:    Dancing to the rhythm    Self-esteem
HOME AND AT SCHOOL, e.g.:    Writing number symbols   Describing objects and their    Singing / signing songs    Problem-solving
- mats  1-90  uses  Prepositions    Dancing    Critical thinking
- baskets    Writing number names   Talking about things we make   Naming things we make e.g.:    Making at least one    Creative thinking
- pots  41-60   Matching  mat, pot, basket, toy, ball,  simple percussion    Interpersonal relationships
- dolls    Matching number   Reciting rhymes / tongue  rope, in, on, under, hand bag,  instrument, e.g.    Mobility and orientation
- toys  symbols to number  twisters  shaker, necklace, skirt  clappers, rattles  (SNE)
- balls  names    Singing lullabies    Effective communication
- ropes    Adding sum less than 80  READING / TACTILE  USING STRUCTURES
- hats  without carrying   Fitting jigsaws   „This is a …‟    Cutting and pasting    Appreciation
- winnowers   Completing pictures   „The ball is (on) the (chair).‟    Weaving    Co-operation
 Reading words and sentences   „That is a …‟    Modelling    Unity
with future tense   „These are …‟    Drawing    Sharing
 „Those are …‟    Painting    Responsibility
WRITING / BRAILLING   „Where is / are the …?‟    Colouring /shading    Care
 Writing patterns   „It is/they are …(on/in) …‟
 Drawing and labelling
 Writing words and sentences  READING
 Reading five simple common
words from the vocabulary
10.2 MATERIALS WE USE AND    Forming sets  LISTENING AND SPEAKING  VOCABULARY    Listening to music    Creative thinking
THEIR SOURCES    Comparing   Describing materials we use   Naming materials we use and    Singing / signing    Critical thinking
 Materials, e.g.:    Counting (1-99)  to make things  their sources e.g. paper, palm    Reciting rhymes    Effective communication
- banana fibres    Adding numbers whose   Talking about sources of  leaf, sisal, seeds, soil, clay,    Problem-solving
- sisal  sum is less than 80, no  materials  banana fibre, stick, raffia    Modelling    Self-esteem
- seeds  carrying   Reciting rhymes / tongue    Drawing    Assertiveness
- clay    Multiplying by 2 and 3  twisters  USING STRUCTURES    Painting    Mobility and orientation
  Filling in the missing   „What do you use to make    Colouring  (SNE)
  Sources, e.g.:  number in patterns e.g:  READING / TACTILE  …?‟    Weaving
-  swamp  2, 4, □, 8, 10 and 3, 6,   Reading pictures of things we   „I use … to make …‟    Care
-  forests  □, 12, 15.  make    „What are you doing?‟    Appreciation
-  plants   Reading words and sentences    „I am making …‟    Respect
 Identifying missing words in   „What is he/she doing?‟    Sharing
simple sentences   „She/he is making …‟
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES  ARTS
  Forming simple sentences    „What are they/we doing?‟    Responsibility
  „They/We are …‟    Co-operation
WRITING / BRAILLING    „What colour is …?‟
 Writing patterns, letter, words    „It is …‟
and simple sentences
READING
 Reading five simple common
words from the vocabulary
10.3 IMPORTANCE OF THINGS    Comparing  LISTENING AND SPEAKING  VOCABULARY    Singing / signing    Self-awareness
WE MAKE e.g.    Practising buying and   Identifying materials  Giving the plurals of things we    Dramatising    Self-esteem
- income generation  selling (shopping game)   Classifying by colour  make e.g.    Dancing    Problem-solving
- domestic use    Identifying shapes of   Making simple sentences  - ball - balls    Imitating    Decision-making
- play  containers   Reciting rhyme / riddles  - bag - bags    Miming    Negotiation
- decoration    Subtracting up to 80, no   Using the language of buying  - pot - pots    Critical thinking
- teaching and learning etc.  borrowing  and selling in conversations  - basket - baskets    Modelling    Interpersonal relationships
  Measuring things e.g.   Talking about importance of  - toy - toys    Drawing    Assertiveness
edge of book, using non  things we make  - doll - dolls
  Shading    Orientation and mobility
standard units (length  (SNE)
and width)  READING / TACTILE  USING STRUCTURES
 Matching   „What is this/that?‟
  Self-criticism
 Reading words   „This is …‟
  Honesty
 Reading sentences   „That is …‟
  Appreciation
 „What are these/those?‟
WRITING / BRAILING   „These/those are ...‟
 Writing patterns   „How many … can you see?‟
 Writing letters   I can see …‟
 Writing words and sentences   „How many … do you have?
 „I have …‟
READING
 Reading five simple common
words from the vocabulary
Assessment guidelines for Theme 10
Learning Area  Competences that can be Assessed
Mathematics   Write number symbols 0-90
 Write number names 0-60
 Match names and number symbols
 Adding numbers with sum less than 80, no carrying
 Subtracting numbers up to 80, no borrowing
Literacy   Talk about the importance of the things we make
 Name at least 5 different things we make
 Read at least 6 words
 Read 5 sentences
 Write 5 words
 Write 6 sentences about things we make using the vocabulary learnt
Creative Performing   Sing songs correctly
Arts   Move according to the rhythm
 Make at least one simple percussion instrument following instructions
 Draw and colour / shade 4 things we make
English   Form plurals of common words
 Use at least 6 vocabulary words and structures correctly
 Read about 3 words$mw$, $mw$NCDC Primary One Thematic Curriculum$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P1-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Thematic Curriculum$mw$, $mw$P1$mw$, 3, 11, $mw$Theme 11$mw$, $mw$Our Environment$mw$, $mw$Our Environment$mw$, null, null, null, $mw$Learning areas in each theme: Mathematics, Literacy (local language), English (non-medium), Creative Performing Arts, Life Skills and Values, Religious Education, PE.
Theme 11: Our Environment
Expected Learning Outcomes: The child is able to explore, observe, appreciate and identify ways of conserving the environment.
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES  ARTS
11.1 COMPONENTS AND IMPORTANCE   Counting (1–99)  LISTENING AND  VOCABULARY   Singing / signing    Self awareness
OF THINGS IN OUR ENVIRONMENT   Writing number symbols  SPEAKING   Naming components of   Dancing to rhythm    Effective communication
0-99   Naming and talking  things in our   Reciting rhymes    Orientation and mobility
  Components, e.g.:   Writing number names  about different animals,  environment e.g. tree,   Playing simple percussion  (SNE)
-  people  61-99  birds and plants  bird, dog, rabbit, hen,  instruments    Assertiveness
-  rivers   Matching number names   Naming and talking  sheep, plant, zebra,    Problem-solving
-  lakes  to number symbols  about physical features  monkey, lion, elephant,    Modelling    Interpersonal relationships
-  mountains   Recording data in form  such as lakes, rivers,  snake, flower.    Drawing    Creative thinking
-  plants  of pictographs of the  hills, and mountains    Cutting and pasting
-  land  things in the school  (within the learner‟s  USING STRUCTURES    Folding and cutting    Appreciation
-  hills  environment  environment)   „Show me a/an/the…‟    Care
-  animals   Talking about the   „This is a/an/the …‟    Responsibility
importance of the   „That is a/an/the …‟
  Importance e.g.:  components   „What are these/those?‟
-  shelter   Imitating animal sounds   „These are …‟
-  transport   Telling / re-telling /   „Those are …‟
-  food  signing stories   „How many …are there?‟
-  medicine   „There are…‟
-  building materials  READING / TACTILE  READING
-  pet   Matching (following   Reading given simple
-  protection  paths) e.g.  common words
- animals and their homes
- animals and their young
 Reading simple words
and sentences
 Fitting jigsaw puzzles
WRITING / BRAILLING
 Writing patterns
 Writing simple words
and sentences
11.2 FACTORS THAT DAMAGE OUR    Counting 1-99  LISTENING AND  VOCABULARY:    Singing / signing    Decision-making
ENVIRONMENT, e.g.    Adding numbers whose  SPEAKING   Using the vocabulary    Dancing    Empathy
 cutting down trees  sum is up to 99 without   Identifying factors that  e.g. tree, cut, rain, axe,    Listening    Self-awareness
 burning grass  borrowing  damage our  grass, fire, graze, land,
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES  ARTS
  over-grazing   Filling in missing  environment  sand, ground, cow, goat,   Making simple percussion    Assertiveness
  poor farming methods  numbers, e.g. 2 + □ = 8,    Talking about factors  wind, leaf.  instruments    Mobility and orientation
  poor waste disposal, e.g. polythene  □ + 6 = 9.  that damage our  (SNE)
bags   Recognising that the  environment    Drawing    Self-criticism
  building in wet land  order of numbers in    Telling / re-telling /  USING STRUCTURES    Colouring/shading    Responsibility
  over harvesting of sand, brick making  addition does not  signing stories   „What‟s this?‟    Painting    Appreciation
  leaving uncovered holes.  change the sum, e.g.    Saying tongue twisters,   „It‟s a …‟    Togetherness
  pollution  2+3=3+2  riddles   „What are these?‟    Co-operation
  Recording and reporting   „These are …‟    Care
 „What is he/she …?‟
READING / TACTILE   „He/She is …‟
 Matching   „What are you/they
 Reading pictures  doing?‟
 Reading simple words   „I am/They are …‟
and sentences   „Why are you …?‟
 „I … to …‟
WRITING / BRAILLING
 Drawing / labelling  READING
 Writing pattern   Reading five simple
 Writing simple words  common words from the
and sentences  vocabulary
11.3 CONSERVATION OF OUR    Counting 1 – 99  LISTENING AND  VOCABULARY    Singing / signing song    Effective communication
ENVIRONMENT    Adding numbers whose  SPEAKING   Using vocabulary e.g.  related to conservation    Self-awareness
sum is up to 99   Reciting rhymes /  soil, tree, watering can,    Dancing    Assertiveness
  Ways of conserving the    Subtracting up to 99  proverbs  plant, watering, rake,    Listening    Mobility and orientation
environment, e.g.  without borrowing   Naming and talking  hoe, slasher    Making simple percussion  (SNE)
-  mulching    Saying the days of the  about ways of  instruments    Interpersonal relationship
-  watering  week, months of the  conserving the  USING STRUCTURES    Reciting rhymes
-  planting trees  year  environment.   „What are they doing?‟    Care
-  proper waste disposal    Counting and recording   Telling / re-telling /   „They are …‟    Drawing    Responsibility
-  water harvesting  in picture form  signing stories   „What is she/he doing?‟    Colouring    Appreciation
-  proper use of available resources.  (pictograph)   „She/He is …‟    Modelling    Togetherness
READING / TACTILE   „When do we/they    Co-operation
 Matching  …(water, plant)?‟
 Reading simple words   „We/They …‟
and sentences using
past tense form  READING
 Reading pictures   Reading five simple
common words from the
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES  ARTS
WRITING / BRAILLING  vocabulary
 Writing simple words
 Writing simple
sentences in different
tenses
Assessment Guidelines for Theme 11
Learning Area  Competences that can be Assessed
Mathematics   Count up to 99
 Write number symbols up to 99
 Write number names up to 99
 Identify missing numbers
 Add vertically to 99 without carrying
 Subtract vertically to 99 without borrowing
 Multiply by 2, 3, and 10 correctly
 Representing information in form of pictures
Literacy   Read at least 5 words related to the environment
 Read at least 5 simple sentences
 Write at least 5 simple sentences about the environment
 Copy 5 different patterns (see Patterns)
 Describe the uses of 3 different animals
 Talking about the importance of the environment
Creative Performing   Sing songs related to conservation
Arts   Move according to the rhythm
 Make a simple percussion instrument
 Draw and colour a picture related to the environment
 Cut and paste at least 2 pictures
English   Ask questions about things around them
 Use at least 7 vocabulary words and structures correctly
 Read about 3 words$mw$, $mw$NCDC Primary One Thematic Curriculum$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P1-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Thematic Curriculum$mw$, $mw$P1$mw$, 3, 12, $mw$Theme 12$mw$, $mw$Peace and Security$mw$, $mw$Peace and Security$mw$, null, null, null, $mw$Learning areas in each theme: Mathematics, Literacy (local language), English (non-medium), Creative Performing Arts, Life Skills and Values, Religious Education, PE.
Theme 12: Peace and Security
Expected Learning Outcomes: The learner is able to recognise and appreciate the importance of living with others harmoniously in the home, school and community.
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES  ARTS
12.1 PEACE AND   Counting up to 99  LISTENING AND SPEAKING  VOCABULARY:   Singing / signing    Interpersonal relationships
SECURITY IN OUR   Writing symbols up to 99   Talking about factors that promote   Using vocabulary e.g. fire,   stories    Sympathy
HOMES   Writing number names  peace and security in a home, e.g.  fight, spear, gun, knife,   Listening    Empathy
up to 99  good relationships, good health  needle, stick, stone, share,   Dancing    Effective communication
  Factors that promote   Matching number names   Telling / re-telling / signing stories  help, pray, play   Making simple    Negotiation
peace and security in  to symbols up to 99  related to peace-making and  percussion Instruments,    Critical thinking
our home   Adding numbers up to 99  peace-keeping  USING STRUCTURES  e.g. shakers    Problem-solving
-  good relationship in a  vertically without carrying   Talking about factors that cause   „Who has … (gun)?‟    Coping with emotions
home   Recite the multiplication  insecurity in a home   „Tom/She/He has a …    Drawing    Coping with stress
-  good health  table of 2.   Reciting rhymes  (gun)‟    Colouring    Mobility and orientation
-  love, protection,   Subtracting numbers up   Talking about ways of resolving   „Who is your friend?‟    Painting  (SNE)
obedience, respect  to 99 vertically without  conflict   „… (name) is my friend.‟
carrying or borrowing   „He/She is my friend.‟    Friendliness
  Causes of  READING / TACTILE    Co-operation
insecurityin our home,   Reading words e.g.  READING    Honesty
e.g.  - fire, gun, food, knife, spear, water   Reading five simple    Royalty
-  poor relationships in the   Sequencing pictures  common words from the
home    Obedience
 Reading short sentences with a  vocabulary
-  poverty  variety of verbs and tenses
-  diseases
-  lack of food  WRITING / BRAILING
-  violence   Writing patterns
-  defilement   Writing words related to peace and
-  isolation  security
-  child neglect   Writing sentences
12.2. Peace and security in    Counting up to 99  LISTENING AND SPEAKING  VOCABULARY    Singing / signing songs    Interpersonal relationships
our school    Reciting the   Talking about factors that promote  Identify things that promote    Reciting rhymes    Negotiation
multiplication table of 3  peace and security  peace and security e.g. share,    Dramatising    Effective communication
  Factors promoting    Comparing weight,   Telling / signing stories  help, pray, friends, play    Playing simple    Mobility and orientation
peace at school e.g.  length   Talking about ways of keeping  percussion instruments,  (SNE)
-  school rules    Interpreting information  peace  USING STRUCTURES  e.g.: shakers, clappers    Decision-making
-  observation of children‟s  on pictographs   Identifying aspects of violence, e.g:   „What do you like?‟    Listening to music    Assertiveness
rights and  bullying, fighting, corporal   „I like …‟    Self-esteem
responsibilities  punishment, theft, use of abusive   „I don‟t like …‟    Drawing    Copying with emotions
SUB-THEME / CONTENT  MATHEMATICS  LITERACY COMPETENCES  ENGLISH (NON-MEDIUM)  CREATIVE PERFORMING  LIFE SKILLS AND VALUES
COMPETENCES  COMPETENCES  ARTS
-  interacting positively  language, indiscipline, defilement   „What are they doing…?‟   Modelling    Coping with stress
-  caring for one another    Talking about ways of resolving   „They are…‟   Painting    Non-violent conflict
conflict   „What is he/she doing?‟   Colouring  resolution
  Causes of insecurity   „He/She is …‟
in our school, e.g:  READING / TACTILE   „They are …‟    Friendliness
-  Taking other people‟s   Reading words    Co-operation
things   Reading sentences related to  READING    Honesty
-  Beating others  peace and security   Reading five simple    Loyalty
-  Not following school   Writing words to match pictures  common words from the    Nationalism
rules and regulations  vocabulary    Obedience
-  Failure to show respect  WRITING / BRAILLING
-  Teasing   Writing patterns
 Writing words
 Writing sentences
12.3 PEACE AND    Counting up to 99  LISTENING AND SPEAKING  VOCABULARY:    Singing / signing    Negotiation
SECURITY IN OUR    Revising quarters and   Naming people who provide   Identifying people who keep    Listening    Interpersonal relationships
COMMUNITY  halves  security  peace and security in our    Dancing    Empathy
  Subtracting numbers up   Talking about ways of keeping  community e.g.: policeman /    Playing simple    Creative thinking
  People who keep  to 99 without borrowing  peace  policewoman, elder,  percussion Instruments,    Decision-making
peace andsecurity in    Multiplying by 10   Reciting rhymes  religious leader, child(ren),  e.g. clappers, shakers    Critical thinking
our community    Reciting the   Telling / signing stories  man / woman, boy / girl    Problem-solving
e.g.  multiplication table to 10   Talking about ways of resolving    Drawing    Assertiveness
-  Elders, men and women  conflict  USING STRUCTURES    Shading    Self esteem
Youths, LCs   „Who is she/he?‟    Colouring    Mobility orientation (SNE)
-  Security personnel;  READING / TACTILE   „She/He is …‟
LDU, police, army    Non-violent conflict
 Matching pictures to words   „What does he/she do?‟  resolution
-  parents   Reading words related to keeping   „She/ He …‟
-  teachers    Friendship formation
peace   „What can you see?‟
-  religious leaders   Reading sentences   „I can see …‟    Nationalism
 „Who are they?‟    Interdependence
WRITING / BRAILLING   „They are…‟    Unity
  Importance of Peace   Copying and labelling   „What are they doing?‟    Co-operation
and Security e.g.
 Writing patterns   „They are …ing‟    Loyalty
-  harmony
 Writing words    Sympathy
-  love
 Writing sentences  READING
-  safety
-  care   Reading five simple
common words from the
vocabulary
Assessment Guidelines for Theme 12
Learning Area  Competences that can be Assessed
Mathematics   Add up to 99 without carrying
 Subtract without borrowing up to 99
 Identifying missing numbers
 Write number symbols up to 99
 Match number symbols to number names
 Interpret information in pictorial form
 Compare weight and length of objects
Literacy   Read 5 simple sentences correctly
 Describe 5 situations that cause insecurity
 Talk about ways of keeping peace
Creative  $mw$, $mw$NCDC Primary One Thematic Curriculum$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P1-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P4$mw$, 1, 1, $mw$1$mw$, $mw$Plant Life$mw$, null, null, null, null, $mw$TERMI
THEME: World of Living Things
Topic1: Plant Life
General Background
Plants are very useful to both people and animals. Many common plants multiply by means of seeds. Seeds are formed from flowers of the
flowering plants. This topic will help learners acquire the basic scientific knowledge of plant life through studying the structure of flowering plants
in the local environment. At the start of the topic some seeds e.g. Beans and maize should be planted ready to use in the experiments
recommended to study germination. There has been an introduction to this topic in P1-3 and this work should be revised. After investigating
conditions for germination, observing the structure of seedlings, the class should be guided to compare the structure of seedlings with mature
plants of the same group.
Learning Outcomes:
The learner:
e Surveys, identifies and distinguishes the attributes of plants in the environment.
e Understands the conditions for germination and proper growth of flowering plants.
e Uses characteristics to classify a plant by studying its structure
SUBJECT COMPETENCES LANGUAGE COMPETENCES CONTENT SUGGESTED ACTIVITIES
The learner; e Names the different parts ofa 1. Parts of a flowering 1. Planting seeds
e Identifies the external parts flowering plant orally in local plant: 2. Collecting different flowering
of a flowering plant. language and in English. - roots plants
e Labels the parts of a e Labels with correct spelling a - stems 3. Naming, the parts of the
flowering plant. diagram showing the different - leaves collected plants.
e Discusses the uses of plants parts of a flowering plant. - flowers 4. Drawing, labelling the parts
e Discusses the functions of e Reads /writesshort sentences | 2. Functions of each part of of the collected plants.
the different parts of the on uses of plants to people a flowering plant 5. Discussing uses of plants to
flowering parts. e Reads/writes short 3. Seeds people
e Investigates the conditions - Seed structure. 6. Describing the structures ofa
necessary for germination. Conditions necessary for germinating seed
germination
SUBJECT COMPETENCES LANGUAGE COMPETENCES CONTENT SUGGESTED ACTIVITIES
e Describes the structures ofa sentences on conditions 4. Uses of plants to people: 7. Experimenting in pairs with
seed. necessary for seed - food local seeds.
germination. - medicinal - Seed viability
e Draws and labels diagrams of a - sold for money - Conditions for
flowering plant. - construction germination
- firewood - Noting the progress
- charcoal in germinating seed.
Life Skills Values Assessment Activities
e Creative thinking e Fluency 1. Name different parts of a flowering
e Critical observation e Audibility plant.
e Problem solving e Logic 2. Describe the functions of parts of the
e Decision making e Care flowering plant.
e Effective communication e Responsibility - Describe types and conditions
¢ Appreciation necessary for germination.
e Taking decisions$mw$, $mw$NCDC Primary Four Integrated Science Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4-Integrated-Science-Syllabus.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P4$mw$, 1, 2, $mw$2$mw$, $mw$Growing Crops$mw$, null, null, null, null, $mw$THEME: World of Living Things
Topic 2: Growing Crops
General Background
Most of your learners know about different crops grown in locality and county. In Social Studies they name other crops that grow in Uganda.
Although each crop is grown differently, there are some common activities that are carried out when growing any crop using different garden
tools, equipment and materials. Crops can be used as food or sold to get money. Crops should be cared for well by protecting them from pests and
diseases. Exposing learners to seeing, feeling and smelling real crops, enhances understanding and development of the concepts you intend to
develop especially to learners with special educational needs.
Learning Outcome:
- Demonstrate skills in growing crops for increased output.
SUBJECT COMPETENCES LANGUAGE COMPETENCES CONTENT SUGGESTED ACTIVITIES
The learner; e Names thecommoncropsin |1. Common crops: e Naming common crops
e Identifies common local language and in English. - Maize e Grouping common
crops in the e Reads / writes words with - Sorghum crops into
community. correct spelling - Peas perennials and
e Groups the common e Draws and labels annual - Ground nuts annuals.
crops into crops - Bananas e = Identifying common
perennials and e Recites rhymes / poems - Beans tools, equipment and
annuals. about crops. - Cassava materials used in
e Draws and e Names the common tools, - Coffee growing annual
labels annual equipment and materials. - Tea crops.
crops. e Reads and spells the words - Cotton e Describing the uses
e Identifies common correctly 2. Groups of crops of tools, equipment
tools, equipment and e Draws and labels the tools. - Perennial crops:coffee, tea, bananas and materials used in
materials used in ¢ Writes a short story about Annual crops: maize, sorghum, peas, growing annual
growing annual crops. tools. ground nuts, cassava, beans, cotton crops.
SUBJECT COMPETENCES | LANGUAGE CONTENT SUGGESTED ACTIVITIES
COMPETENCES
e Describes the uses of e Names the crop 3. Garden tools, equipment and materials: e Drawing and labeling
common tools, growing - hoe, spade, rake, wheel barrow, pegs, shovel, garden tools and
equipment and practices. pick axe, pot, hand folk, pangas, watering can, equipment.
materials. e Reads and writes string, garden fork, trowel, secateur pruner, e Naming the crop
e Draws and labels the words axe, pail, jerrican, sprayer, knives. growing practices.
common tools and correctly. 4. Crop growing practices e Describing what is
equipment. e Acts a dialogue - Land clearing, digging / ploughing, seed done at each stage.
e Identifies crop about crop selection, planting, gap filling, weeding, e Demonstrating some
growing growing. thinning, mulching, manuring, drying, of the crop growing
practices. e Describes common transplanting, pruning, spraying, harvesting, practices.
e Describes crop signs of pest and record keeping, storing, watering e Acting a dialogue
growing practices. disease damage in| 5. Common signs of pest and disease damage in about crop growing
e Demonstrates some of crops. crops practices.
the crop rowing e Reads and writes - Holes in leaves, fruits, seeds, roots and stems of | , Describing some
practices. sentences crops signs of pest and
e Identifies some correctly. - Spots on leaves, fruits, seeds, roots and disease damage in
common signs of pest | ¢ Writes a short stems of crops. crops and the ways
and disease damage in story about pest - Change of colour in leaves, fruits and stems. of controlling them.
crops. and disease - Rotten plant parts.
e Describes some signs damage in crops - Deformed plant parts. ; ;
of pest and disease and ways of 6. Ways of controlling pests and diseases in
damage in crops and controlling them. garden —
ways of controlling - Spraying
- Planting clean seeds
- Uprooting diseased crops
- Timely weeding
- Early planting
- Use of scare crows.
them.$mw$, $mw$NCDC Primary Four Integrated Science Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4-Integrated-Science-Syllabus.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P4$mw$, 1, 3, $mw$3$mw$, $mw$Weather changes around us$mw$, null, null, null, null, $mw$Life Skills Values Assessment Activities
e Effective communication e Fluency 1. Draw and label common tools and equipment used
e Creative thinking e Confidence for growing annual crops.
° Critical observation ¢ Responsibility 2. Demonstrate some crop growing practices e.g.
e Decision making e Appreciation mulching, pruning, and weedin
e Problem solving e Making right choices ung, P & ang: .
e Taking decisions 3. Describe signs of pest and disease damage in crops
e Care
THEME: Our Environment
Topic 3: Weather changes around us
General Background
This theme has been studied from P.1 - 3. At this level learners should be guided to study weather changes, record weather measurements and
focus on simple study on rain formation. Changes in weather and climate affect our environment. In this topic, learner’s scientific skills of making
observations, recording and interpreting are developed by measuring these changes in rainfall and temperature as developed changes in weather.
The learner must also become aware of the variation of climate conditions in different parts of Uganda. The importance of the water cycle should
be emphasized. Experiments carried out to measure rainfall during the rainy season and to measure temperature using a thermometer should be
related to daily experiences of learners.
Although each school is encouraged to have weather instrument corner, If possible a visit to a weather station should be arranged. You should note
that this topic will be more meaningfully taught when the weather changes actually exist. You should be flexible enough to change the lessons to a
more suitable time.
Learning Outcomes:
The learner makes and interprets weather records accurately.
SUBJECT COMPETENCES LANGUAGE COMPETENCES CONTENT SUGGESTED ACTIVITIES
The learner; e Describes the changes in 1. Changes in the weather. 1. Making a weather
e Describes the changes in weather orally. - sunshine chart.
the weather throughout e Reads, spells and writes the - clouds 2. Recording the daily
the year. words related to weather - rain weather changes on the
e Describes weather and draws pictures to - wind charts.
patterns and climate illustrate it. - temperature 3. Reporting on their
changes in different parts e Explains orally the water 2. The water cycle findings.
of Uganda. cycle. - sources 4. Drawing and
e Makes accurate ¢ Names the parts ofa - water in air labelling the rain
measurements of rainfall thermometer. 3. Rainfall cycle
Uses a thermometer to e Distinguishes between rain and - rain clouds 5. Draw and labela
measure temperature. rainfall, weather and climate, - effects of rain thermometer.
e Draws a simple weather sky and atmosphere. - importance of rainfall
chart. 4. 4. Simple weather chart
Life Skills Values Assessment Activities
e Effective communication e = Logic e Draw the rain cycle
e Critical thinking e Patience e Record the daily weather changes in your school
e Creative thinking e Endurance e Draw a rain gauge and a weather thermometer
e Decision making e Taking decision 4. Describe the rain cycle (for learners with visual
e Coping with stress e Fluency impairments and those with severe motor problems).
e Problem solving e Evaluating facts
e Prediction
e Self awareness$mw$, $mw$NCDC Primary Four Integrated Science Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4-Integrated-Science-Syllabus.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P4$mw$, 1, 4, $mw$4$mw$, $mw$Personal Hygiene$mw$, null, null, null, null, $mw$THEME: Human Health
Topic: Personal Hygiene
General Background
Personal hygiene is a very important element in one’s life. It is all about keeping clean in every aspect of our lives. Learners need to increase their
awareness of personal hygiene, i.e. keeping the body, clothing and bedding clean. At this level you need to encourage the learners to continue to
develop desirable habits for good personal hygiene. Simple health messages can be displayed in the classroom and around the compound to
encourage good health habits. Practical health parades were done in P1-2. The teacher needs to devise a means of ensuring regular checking on
learners’ personal hygiene. Build on what was done in P1-2 to ensure personal hygiene.
Learning Outcomes:
The learner:
e Demonstrate good practice of keeping clean.
e Appreciate the importance of keeping clean.
SUBJECT COMPETENCES | LANGUAGE COMPETENCES CONTENT SUGGESTED ACTIVITIES
The learner; e Discusses orally why wekeep | 1. Importance of keeping our 1. Talking about what we do each day
e States why we keep clean. bodies clean to keep clean
clean. e Listen to stories on keeping - Remove dirt, remove 2. Listing things we use to keep clean.
e Identifies ways of clean. germs, avoid bad smell, 3. Collecting and displaying materials
keeping clean. e Reads and writes words, keep healthy, be smart. used to keep clean
e Demonstrates keeping related to why we keep clean.| 2. Ways of keeping clean 4. Practicing activities for keeping
clean. e Reads and writes structured 3. Things used for keeping our ourselves clean, e.g.
e Discuss what can go story of howto keep clean bodies clean - Cutting the nails, brushing the
wrong if we do not ¢ Draws and labels things we 4. Keeping bedding and teeth, washing the body and
keep clean use to keep clean clothing clean washing clothes.
- Discussing what can go wrong if
we do not keep clean
Life Skills Values Assessment Activities
e Self awareness e Care 1. Discuss how and why to keep clean
e Self esteem e Responsibility 2. Draw and name materials for keeping clean
e Assertiveness e Concern 3. Write short sentences on what, how and why we keep
e Problem solving e Appreciation clean.
e Creative thinking e Acceptance$mw$, $mw$NCDC Primary Four Integrated Science Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4-Integrated-Science-Syllabus.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P4$mw$, 2, 5, $mw$5$mw$, $mw$Our Food$mw$, null, null, null, null, $mw$TERM II
THEME: Human Health
Topic1: Our Food
General Background
Food is important for the growth and development of living things. We need food with various food values. We need to feed on a variety of foods.
The learners should be encouraged to carry out practical activities such as collecting, talking about and grouping foods of different food values.
This will help them to understand what their bodies require to be healthy and the diseases that occur when there are deficiencies in their diet.
They should also be aware of how food becomes contaminated and how to prevent this. If possible you should arrange for learners to visit
nutritional centers and to observe pictures of children with diseases caused by deficiency in diet.
Learning Outcomes:
The learner:
e Show scientific knowledge and demonstrate skills of handling food safely.
e Identifies classes, appreciate different types and know the importance of proper food values.
e Recognizes diseases caused by food deficiency.
SUBJECT COMPETENCES LANGUAGE COMPETENCES CONTENT SUGGESTED ACTIVITIES
The learner; e Names classes of food and 1. Classes of food - the 3Gs 1. Using acollection of everyday
e Identifies classes of their values. - go foods foods name and label their values
food and their values. e Reads and write words, - glow foods 2. Describing how to handle food
e Describes the uses of sentences and stories - grow foods properly
food values to the body. concerning food values 2. Food values 3. Describing signs and symptoms of
e Describes how food e Recites rhymes about uses - Carbohydrates deficiency diseases and those
gets contaminated of food to us. - Vitamins and minerals caused by eating contaminated
e Practices proper e Draws and labels diagrams - Proteins food.
handling of food of the different foods. -__ Preparing local dishes
SUBJECT COMPETENCES | LANGUAGE COMPETENCES | CONTENT SUGGESTED ACTIVITIES
e Identifies some e Writes names 3. Uses of food values to the body
deficiency of different - growth
diseases. dishes - energy
e Prepares local dishes Writes and reads a story - protection
using common foods in about food preparation. 4. Deficiency diseases
the community. e Writes stages of - Night blindness
preparation of different - Kwashiorkor
local dishes. - Marasmus
- Goiter
- Beriberi
- Scurvy
- rickets
5. How food gets contaminated
- dirty hands
- dirty containers
- dusty/dirty surrounding
- flies
6. Prevention of food contamination
- cooking well
- covering food
- serving in clean containers
- serving in clean environment
7. preparation of simple dishes using
local foods$mw$, $mw$NCDC Primary Four Integrated Science Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4-Integrated-Science-Syllabus.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P4$mw$, 2, 6, $mw$6$mw$, $mw$Human Body Organs$mw$, null, null, null, null, $mw$Life Skills Values Assessment Activities
e Effective communication e Responsibility 1. Name classes of food
e Critical thinking e Care 2. Explain how food gets contaminated
e Empathy _ ° Sympathy 3. Talk about the diet chart displayed in the class.
e Decision making e Appreciation
e Creative thinking e Concern
THEME: Human Body
Topic 2: Human Body Organs
General Background
Learners now know the external parts of their bodies. This topic describes the major organs of the human body, their location and how they work.
You should make sure learners understand the use of each organ and the role it plays in the working of the human body.
Learning Outcome:
The learner:
e Locates and names the major organs of the human body.
e Appreciates the importance of the major organs of the human body.
SUBJECT COMPETENCES | LANGUAGE COMPETENCES CONTENT SUGGESTED ACTIVITIES
The learner; e Reads and writes the names 1. Major organs of the human e Naming different organs of our
e Names different of the major organs in local body body.
organs of our body. language and English. - eyes e Drawing a diagram of human body
e States the function of e Reads and answers simple - brain showing the major organs.
the different organs of comprehension questions on - ears e Labelling the major organs of the
our body. how the human body works. - stomach human body.
- urinary bladder -
SUBJECT COMPETENCES LANGUAGE COMPETENCES | CONTENT SUGGESTED ACTIVITIES
e States four ways in e Tells a story about body - heart e Matches the labels to a diagram of
which our body works. organs - lungs the major organs of our body.
e Draws and labels the e Recites a rhyme about - liver e Drawing / modelling a human body
different human body. how the body works. - kidneys in clay.
2. How the human body works e Story telling
- takes in food and oxygen e Reciting a rhyme about body
- uses food and oxygen to get functions
energy
- carries food and oxygen to
different parts of the body
- removes wastes.
Life Skills Values Assessment Activities
e Critical thinking e Logic 1. Name different organs of the body
e Creative thinking e Care 2. Match the labels to major organs of a diagram of the body
e Effective communication e Responsibility 3. State the functions of the different organs of the human
e Self-esteem e Acceptance body.
e Decision making e Confidence
e Self awareness e Fluency$mw$, $mw$NCDC Primary Four Integrated Science Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4-Integrated-Science-Syllabus.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P4$mw$, 2, 7, $mw$7$mw$, $mw$The Teeth$mw$, null, null, null, null, $mw$THEME: Human Body
Topic3: The Teeth
General Background
Oral health is important in maintaining our health. Learners of P4 age may have had an experience with their oral health. You should develop in
the learners the skills and practices that promote their oral health. You should help the learners to identify and describe the different types of teeth
and their functions. Learners should also know how to care for their teeth and the simple diseases which can affect them if not cared for properly.
Learning Outcome:
The learner:
e Identifies the characteristics and functions of different types of teeth.
e Takes care of teeth
e Describes different diseases of teeth.
SUBJECT COMPETENCES LANGUAGE COMPETENCES | CONTENT SUGGESTED ACTIVITIES
The learner; e Names different types of | 1. Sets of teeth 1. Matching different types of teeth to
e Identifies the different teeth. - milk teeth diagrams.
sets of teeth. e Reads and writes words, - permanent teeth 2. Drawing and labelling teeth
e Describes the different sentences and stories 2. Types of teeth structure.
types of teeth and their about oral health. - canines 3. Drawing diagrams of different
functions. e Draws and labels the - incisors types of teeth and labelling them.
e Identifies the diseases different types of teeth. -  pre-molars 4. Practising correct brushing of
and disorders of the e Tells stories in proper - molars teeth and correct maintenance of
teeth. sequence about their 3. Functions the mouth.
e Demonstrates how to experiences on removing - cutting
brush teeth correctly. a bat teeth. - tearing
e Practices habits - grinding
that promote oral - chewing
health.
SUBJECT COMPETENCES LANGUAGE COMPETENCES | CONTENT SUGGESTED ACTIVITIES
e Draws different types 4. Teeth structure
of teeth with correct - enamel
labellings - crown
- neck
- root
5. Care of our teeth
- brushing
- flossing
- regular dental check up
- eating correct food
- use tooth paste
6. Teeth diseases and disorders
- dental cavity
- dental caries
- tooth cracks
- dental plaque
- improper growth
- _ broken teeth
Life Skills Values Assessment Activities
e Effective communication ¢ Logic 1. Name the different types of teeth in the jaw.
¢ Self awareness ¢ Confidence 2. Name the diseases and disorders of the teeth.
° Critical thinking e Acceptance 3. Describe types of teeth and their functions.
e Problem solving e Care
e Decision making e Responsibility
e Self-esteem
e Empathy$mw$, $mw$NCDC Primary Four Integrated Science Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4-Integrated-Science-Syllabus.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P4$mw$, 2, 8, $mw$8$mw$, $mw$Sanitation$mw$, null, null, null, null, $mw$Theme: Human Health
Topic4: Sanitation
General Background
Sanitation is all about keeping our surroundings clean. We need a clean environment to maintain our hygiene. Sanitation concerns in our
communities should be addressed aggressively if diseases have to be reduced. Communities should be equipped with skills to handle sanitation
challenges. Learners should be aware that they too, can help and make a difference by being aware of the importance of good sanitation and
carrying out activities of keeping the environment clean. In this topic the learners will also learn about germs and diseases, building on the
knowledge they gained in P1-3 on how to keep our homes clean.
Learning Outcome:
The learner understands the importance of proper sanitation and practices basic habits to avoid germs and diseases.
SUBJECT COMPETENCES LANGUAGE COMPETENCES | CONTENT SUGGESTED ACTIVITIES
The learner; e Describes in English 1. What sanitation is 1. Surveying the sanitation
e States what sanitation what good sanitation is 2. Importance of good situation in our environment.
is. e Reads and writes sanitation in our 2. Writing a list ofidentified
e Discusses the words, sentences, environment sanitation concerns.
importance of proper stories, recite rhymes 3. Germs and diseases 3. Drawing and labelling
sanitation about keeping the - What they are diagrams of how they spread.
e Explains what germs local environment - Where they are found 4. Describing the germ path.
are. clean - How they are spread 5. Carrying out activities of keeping
e Discusses how the e Draws pictures about - The 4Fs germ path the environment clean.
germs spread. activities to keep the - How they cause rotting 6. Experimentation on rotting
e Describes the different environment clean 4. Ways of protecting against germs
ways of maintaining and diseases in the environment:
proper sanitation. school, on the way and homes.
Life Skills Values Assessment Activities
e Effective communication e Responsibility 1. Name the breeding places for germs.
e Self-awareness e Care 2. List ways of keeping the environment clean.
¢ Self-esteem — e Love 3. Describe the 4Fs germ path.
e = Critical thinking e Appreciation
e Creative thinking e Respect
e Problem solving
e Decision making$mw$, $mw$NCDC Primary Four Integrated Science Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4-Integrated-Science-Syllabus.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P4$mw$, 3, 9, $mw$9$mw$, $mw$Communicable intestinal diseases & worm infestation$mw$, null, null, null, null, $mw$TERM III
THEME: Human Health
Topic: Communicable intestinal diseases & worm infestation
General Background
Learners have learnt about personal hygiene and sanitation. Diseases and worm infestations are some of the things which can cause ill health.
Learners should be made aware of the types of worms and diseases and their modes of spread. Guide them to develop basic skills of managing the
diseases where prevention has failed. They should appreciate the importance of avoiding diseases and worm infestations especially through
proper sanitation and proper personal hygiene.
Learning Outcome:
The learner identifies and explains how intestinal diseases and worm infestations are spread and managed.
SUBJECT COMPETENCES LANGUAGE COMPETENCES | CONTENT SUGGESTED ACTIVITIES
The learner; e Names 1. Diarrhoeal diseases 1. Naming common
e Identifies diarrhoeal diarrhoeal - Diarrhoea communicable diseases.
diseases. diseases. - Dysentery 2. Prevention activities: cleaning a
e Describes the causes of | e Describes the steps of - Cholera latrine, boiling water.
diarrhoeal diseases and making oral - Typhoid 3. Drawing and labelling different
how they can spread. rehydration solution 2. Causes of intestinal types of worms.
e Demonstrates how to (ORS). common communicable 4. Describing the mode of spread.
mix and administer oral | ¢ Reads, writes words, diseases 5. Making SSS.
rehydration solution sentences, stories, - Bacteria 6. Mixing ORS.
(ORS) and make salt, recites rhymes, - Virus
sugar, solution (SSS). poems and acts - Protozoa
dialogues related to - Worms
vectors and diseases.
SUBJECT COMPETENCES LANGUAGE COMPETENCES | CONTENT SUGGESTED ACTIVITIES
e Identifies types of e Draws and labels 3. How some common intestinal
worms. different types of worms. communicable diseases are
e Explains how worms spread through 4Fs.
enter the body. Signs and symptoms of common
Describes signs intestinal communicable
and symptoms diseases, diarrhoea, dysentery,
of worm cholera and typhoid.
infestations. 4. Treatment and prevention of
Describes treatment of common communicable diseases.
worms and intestinal - mixing and administering
diseases. ORS
- eating well prepared foods
- drinking boiled water
- proper personal and food
hygiene
- seek medical advice
5. Worm infestation
- tape worms
- round worms (hookworms,
askaris)
- thread worms (pin worms)
6. Describe signs and symptoms of
worm infestation.
7. Treatment and prevention of
worm infestations.
- well cooked meat
- wear shoes and sandals
- _ wash all foods eaten raw$mw$, $mw$NCDC Primary Four Integrated Science Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4-Integrated-Science-Syllabus.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P4$mw$, 3, 10, $mw$10$mw$, $mw$Vectors and Diseases$mw$, null, null, null, null, $mw$Life Skills Values Assessment Activities
e Critical thinking e Care 1. Name common diarrhoeal diseases and
e Creative thinking e Sharing worm infestations.
e Effective communication ¢ Responsibility 2. Describe the steps of preparing oral
e Self-awareness e Appreciation rehydration solution
e Problem solving ¢ Concern 3. Describe prevention and treatment of worm
e Self-esteem ¢ Sympathy infestations
e Empathy e Taking decisions
e Decision making
Theme: Human Health
Topic 2: Vectors and Diseases
General Background
Disease vectors play an important role in the spread of disease and learners must recognize the common vectors in their environment. Disease
vectors include common insects like house flies, mosquitoes and animals like rates. They spread dangerous diseases. To prevent the diseases
caused by these vectors, learners should know their characteristics, their life cycles and the disease they spread.
Learning Outcome:
The learner identifies, prevents and controls disease vectors for good health.
SUBJECT COMPETENCES | LANGUAGE COMPETENCES CONTENT SUGGESTED ACTIVITIES
The learner; e Names disease vectors 1. Common vectors: bed bugs, cockroaches, 1. Naming diseases, vectors
e Names some disease in local language and ticks, fleas, house flies, mites, rats, lice, and their life cycles
vectors English mosquitoes and tsetse flies. 2. Identifying and naming the
e States characteristics e Reads and writes 2. Characteristics of disease vectors. feeding habits of some
of some disease stories about vectors. - Their body structure disease vectors
vectors e Acts dialogues about - Their habitat 3. Drawing and labelling
e Describes the life preventing the diseases - Their feeding habits different stages of the life
cycle of some vectors. spread by the vectors - The life cycle of mosquitoes, cycle of disease vectors.
e Explains how vectors e Draws and labels cockroaches and houseflies, tsetse fly. 4. Demonstrating activities to
spread disease. diagrams of different 3. How vectors spread diseases. prevent the spread of
e Identifies the diseases disease vectors - bites, dirty body, dirty environment. common vectors in the
spread by the vectors. | ¢ Matches names of 4. Prevention and control. environment.
e Practices correct diseases with their - proper hygiene 5. Tabulating to show vectors,
prevention and vectors. - covering food the germs they carry and
control of diseases - spraying the diseases
spread by vectors. - biological control spread.
- sleeping under mosquito nets.
Life Skills Values Assessment Activities
e = Critical thinking e Responsibility 1. Name vectors and the diseases they spread.
e Creative thinking e Sharing 2. Describe ways of preventing and controlling disease
e Effective communication e Appreciation vectors.
e Self-awareness e Care 3. Draw and label different stages of the life cycles of
e Problem solving e Concern a) Housefly
e Self-esteem e Sympathy b) Cockroach
e Empathy e Taking decision c) Mosquito
e Decision making$mw$, $mw$NCDC Primary Four Integrated Science Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4-Integrated-Science-Syllabus.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P4$mw$, 3, 11, $mw$11$mw$, $mw$Accidents, Poisoning and First Aid$mw$, null, null, null, null, $mw$THEME: Human Health
Topic: Accidents, Poisoning and First Aid.
General Background
Accidents are sudden bad happening which result in injuries. They include traffic accidents, cuts, falls and snake bits at home, poisoning and burns.
Many accidents are caused by carelessness and poor conditions in which we live, walk or work. Schools should provide suitable conditions for
learners. Learners should be aware of what should be done when an accident occurs and the different types of injuries that can happen. Each
school should have a First Aid Kit and the teacher should show this to the learners explaining that is contains and how it is used. A study of
poisoning is included in this topic, its causes, types and how to manage it.
Learning Outcome:
The learner identifies and manages common accidents and poisoning
SUBJECT COMPETENCES LANGUAGE COMPETENCES | CONTENT SUGGESTED ACTIVITIES
The learner; e Talks about a 1. Accidents at home, on the way e Role play how to behave
e Names common accidents and common accident and at school. safely when walking ona
poisoning at home, on the way to, which happened in - Types of injuries busy street.
from and at school. the community - Causes e Role play aroad accident
e States causes of accidents and e Reads and writes - Ways of preventing and how one should act.
poisoning. words, sentences and accidents e Discuss effects of accidents
e Demonstrates correct practices to stories about - Safety rules on the road. and poisoning and the First
avoid accidents. accidents. 2. Poisoning Aid care necessary.
e Practices habits which help to e Recites rhymes and - Causes of poisoning. ¢ Demonstrate how to
avoid accidents and poisoning at poems on accidents - Prevention ofpoisoning. administer Firsts Aid using
home, on the way and at school. and poisoning. 3. First Aid Kit the First Aid Kit.
e Demonstrates how to care for an e Draws an accident - Components Describe what to do after a
injured person. scene. - Uses of components person has been bitten by
e Describes how to take care fora - Giving First Aid. a snake.
person who has taken poison.$mw$, $mw$NCDC Primary Four Integrated Science Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4-Integrated-Science-Syllabus.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P4$mw$, 3, 12, $mw$12$mw$, $mw$Keeping Rabbits$mw$, null, null, null, null, $mw$Life Skills Values Assessment Activities
e Critical thinking e Care 1. Identify common accidents and their causes.
¢ Creative thinking ¢ Concern _ 2. Describe different types of injuries.
* Problem solving Responsibility 3. Demonstrate administering First Aid.
e Empathy e Sympathy
e Coping with stress e Acceptance
e Coping with emotions e Patience
THEME: Science in Human Activities and Occupations
Topic4: Keeping Rabbits
General Background
Animal life is an important topic which helps learners to develop interest and basic skills for managing simple projects like keeping rabbits. Note
that caring for rabbits will involve, studying the external features, feeding them, identifying some of their diseases, and treating them when they
are sick, housing them and controlling diseases that affect them.
Learners have already learnt about things in the environment and plant life. Animals are among the living things in the environment. Learners
need to be guided to acquire basic scientific knowledge and skills to study about animals taking a rabbit as a example animal. Animals are
important in the environment and our lives. Study of a rabbit will help learners to develop their production skills.
Learning Outcome:
- Understand, appreciate, the contribution of rabbits in homes.
SUBJECT COMPETENCES
LANGUAGE COMPETENCES CONTENT
SUGGESTED ACTIVITIES
The learner;
e Lists names of
external parts ofa
rabbit.
e Names different types
of rabbits and their
uses.
e Compares the
different types of
rabbits.
e Constructs a hutch for
rabbits.
e Describes breeding
habits of rabbits.
e Names common
diseases of rabbits.
e Practices the control,
prevention and
treating of rabbit
diseases.
e Demonstrates skills in
keeping rabbits.
e Listens to stories 1. External parts of a rabbit
about rabbits. e head
e = Spells the words e eyes
related to rabbit e ears
keeping correctly. 2. Types and uses
e Draws and labels the e Types
external parts of a - Local
rabbit. - Exotic
e Uses
- Meat
- Manure
- Money
- Skin for making bags and belts
3. Construction of rabbit hutch (housing)
4. Management practices (keeping Rabbits)
- Feeding rabbits
- Breeding of rabbits
- Hygiene
- Common diseases
- Ear canker,
- Flue
- Cold
- Coccidiosis
- Pneumonia
- Snuffles
- Fleas
- Mites
- Ticks
5. Control and treatment of diseases of rabbits
6. Keeping rabbit records.
e Studying a live rabbit
writing down some of
its habits
e Drawing and labeling
the external structure
of rabbit.
e Describing how rabbits
can be kept healthy
Writing down the
common diseases of
rabbits.
e Demonstrating
activities of preventing
and controlling
diseases and parasites.
e Keeping records on
rabbits.
23
Life Skills Values Assessment Activities
e Effective communication e Responsibility 1. Name the different types of rabbits.
e Critical thinking e Care 2. Describe common diseases of rabbits.
e Creative thinking e Logic 3. Draw and label external structures of rabbits.
e Decision making e Appreciation
e Problem solving e Fluency
e Patience
www.ncdc.go.ug$mw$, $mw$NCDC Primary Four Integrated Science Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4-Integrated-Science-Syllabus.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P4$mw$, 1, 1, $mw$1$mw$, $mw$Describing People and Objects$mw$, null, $mw$Describing Objects$mw$, 22, null, $mw$TOPIC 1: DESCRIBING PEOPLE AND OBJECTS  22 PERIODS
General background
This topic will enable learners to acquire knowledge and develop vocabulary and structures related to describing people and objects. It builds
on vocabulary and structures which were acquired in previous classes. Learners will be able to give vivid descriptions of self, other people
and objects both orally and in written form. It lays foundation to giving directions, through demonstrations, dialogues, conversations and role-
play by practicing language use.
Learning Outcome:
The learner will be able to describe people and objects orally; as well as read and write short descriptive texts.
Life skills and indicators
Effective communication
• Fluency
• Audibility
• Articulation
• Responding to questions.
• Accuracy
• Confidence
Self esteem
• Talking about self and others
Values
• appreciation
• care
• love
P4 English Syllabus,  1
Sub-topic 1 A: Describing People
Subject competences  Content  Suggested activities
• Describes self-using present tense.  •  Using appropriate vocabulary and
• Describes what other people look like  Vocabulary  structures in the present tense to
using present tense.  black, brown , kind, bad, good, polite, kind,  describe people.
short, , tall, smart, beautiful, ugly, thin  •  Listening to short stories and
• Listens and identifies a person from a
description.  identifying the characters described.
Grammar
• Compares the appearance of two people  Use of the present simple tense.  •  Acting characters describing a simple
in terms of height, weight and looks.  short story.
• Describes a person’s behavior and  Language Structures  •  Playing games related to
character.  Use present simple tense to describe oneself  descriptions of people e.g. a game of
• Asks questions about how someone  five people, each describing the
looks.  • I am a … girl/boy  person nearest to him/ her.
• Asks questions about how one behaves.  e.g. (I am a tall girl), ( I am a fat boy)  •  Reading short stories describing people.
• Reads, draws and matches descriptions  • How does …….look like?  •  Playing a spelling game.
of people.  e.g. how does Birungi look like? …is …  •  Reading descriptive words,
• Reads a short story about a person’s  e.g. Birungi is brown and tall  sentences and short texts.
character.  • Both …. and …. are ……  •  Identifying described people from
• Writes a simple description of someone’s  e.g., Tamale and Musumba are short.  pictures.
looks based on a picture.  • Some are………. and others are ….  •  Filling in missing words in
• Writes a paragraph of at least four  e.g., Some are big and others are small  descriptive sentences.
sentences describing people  • ….. is …. than…..  •  Writing descriptive sentences.
e.g. Tamale is shorter than Opondo  •  Writing dictated words and sentences.
• …… is the …… of the …...  •  Writing short simple stories.
e.g. Apio is the shortest of the three.
P4 English Syllabus,
Sub-Topic 1.B: Describing Objects
Subject competences  Content  Suggested activities
•  •
• Describes objects using  Vocabulary  • Using vocabulary and
the present tense.  long, short, smooth, hard, rough, heavy, light, colour, round,  structure correctly in oral
rectangular, oval, triangular, square, flat, soft, short, long  sentences
• Compares two or three
objects in terms of size,  Grammar  • Spelling descriptive words
shape, colour, or texture.  • Listening to and telling stories
• Use of the present simple tense to ask questions. Use of
• Asks and answers  comparative and superlatives.  about the environment.
questions about different  • Identifying and describing
• Use of possessive forms
objects.  object.
• Identifies objects which  Language Structures  • Giving opposites of words.
are similar or different.  • The ……… is ……..  • Reciting and acting
• Gives the similarities and  The bag is black Yes, it is/No it is not Yes the bag is black  conversations
differences between  No the bag is brown.  • Telling stories describing
objects.  • The ….. are ……..  objects.
• Reads a short description  • Yes the ….. are …/No the … are not …..
• Filling simple puzzles which
e.g. Are the stones rough? Yes the stones are rough. Which book
of a given object and  is bigger?  are based on description of
draws it.  • The … is ..than the…. one  objects.
• Writes simple descriptions  The red book is bigger than the green one.  • Reading and writing
of objects.  • Is the …… the … of the …?  descriptions of objects.
Is the blue pencil the longest of the three?  • Using appropriate vocabulary
• Yes, the …. is the  of the …  and structures in both present
e.g. Yes the blue book is the longest of the three.
and past tense to describe
• No , the … is not the … of the …
e.g. No, the red pencil is not the longest of the three.  selected objects.
• Is …. your/his/her/Maria’s/book/bag ….  • Writing guided composition.
Is your friend’s bag beautiful? Yes my friend’s bag is beautiful  • Writing simple texts using
No, my friend’s bag is not beautiful  descriptive words.
• Bogere’s ……. is ….
E.g. Bogere’s trouser is green Her/his … is ….
P4 English Syllabus,  3
Subject competences  Content  Suggested activities
• e.g. Whose …… is ….? Whose dress is this?
• e.g. It is ……..
• e.g. It is Namukasa’s dress.
• It is mine/hers /yours/his/Chadiru That is …
That is Chadiru’s dress
Suggested Assessment Competences
•  Identifies descriptive words.
•  Describes people and objects in five sentences orally.
•  Uses descriptive words in sentences
•  Reads a paragraph related to description of people and objects.
•  Writes a paragraph related to descriptions of people and objects.$mw$, $mw$NCDC Primary Four English Language Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4_ENGLISH_SYLLABUS.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P4$mw$, 1, 2, $mw$2$mw$, $mw$Giving Directions$mw$, null, null, null, null, $mw$TOPIC 2: GIVING DIRECTIONS
General background
This topic will enable learners acquire knowledge; as well as develop vocabulary and structures related to giving and responding to
directions. Illustrations, conversations, demonstrations, role-plays and dialogues should be encouraged to enable learners practice language
use.
Learning Outcome:
Learners will use a range of basic grammatical structures and vocabulary accurately to express location and direct people to places, both in
oral and written forms.
P4 English Syllabus,
Life Skills and indicators
Effective communication
• Accuracy
• Verbal expressions
• Non-verbal expressions
• Logical express cons.
Decision making
• Giving instructions
Assertiveness
• Being open
• Responding to questions.
Values
• Honesty
• Concern
• Co-operation
• Sharing
• Independence
Sub–Topic: Directing People to Places
Subject competences  Content  Suggested activities
•  Role playing giving and
The learner:  Vocabulary  following directions (school,
• Talks about appropriate direction  • far, near, next to, across, in front, behind, round  home, church).
of places.  about, sign-post after, before, junction, corner, close  • Telling short simple stories about
• Identifies and describes main  to.  places and their main features.
features of familiar places.  • Left hand side, right hand side, in front of, down,  • Acting dialogues describing places.
• Directs people to specific places.  opposite to, middle, far from, across, close turn.  • Reading maps of familiar
• Locates different places following  places and answering questions.
directions.  Grammar
• Gives direction to familiar places.  The use of the present simple tense
P4 English Syllabus,  5
Subject competences  Content  Suggested activities
•  Interprets and follows  •  Structures  •  Reciting poems about features of different
directions to specific places.  •  Describing places in relation to size  places.
•  Estimates distance to  distance and outstanding features,  •  Writing simple texts using appropriate
specific places.  using present simple tense. The … is …  vocabulary and structures that describe places.
•  Reads and uses words in  • The (school) is (far/near).  •  Present tense using appropriate vocabulary and
sentences.  • The (market) is….  structures to direct people.
•  Interprets and draws  before/after/close…(Kamsomas’ house)  •  Tracing routes to specific places or
pictures of familiar  • It is (near, far from, from, close to) The  locations(e.g. on a maze)
places.  … is on the …….  •  Writing simple texts directing people to familiar
•  Reads texts and simple  • It is on the ….. (Left/right).  places.
maps about places.  • It is on … (left/right) (church, hospital.)  •  Writing and reciting dialogues /conversations/
•  Writes simple descriptions of  • is near, far from, close to) the  poems directing people to familiar places .
familiar places.  school/church)  •  Arranging jumbled sentences related to
directing people to familiar places.
• The (school) is nearer to (the market)
•  Writes texts directing others.
than to the (church).  •  Reads and answers questions about directions.
• First (walk, go) to ….. and then….
Suggested Assessment Competences
•  Gives direction appropriately
•  Follows directions appropriately.
•  Writes texts directing others.
•  Reads and answers questions about directions.
P4 English Syllabus,$mw$, $mw$NCDC Primary Four English Language Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4_ENGLISH_SYLLABUS.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P4$mw$, 1, 3, $mw$3$mw$, $mw$What I Like and How I Feel$mw$, null, $mw$What I like; How I Feel$mw$, null, null, $mw$TOPIC 3. WHAT I LIKE AND HOW I FEEL
General background
This topic will enable the learners develop listening and speaking skills, while strengthening the vocabulary and structures learnt under Likes
and Dislikes in P.3.The topic will enable the learners express their likes and feelings,, appreciate and respect others, through a variety of
activities.
Learning Outcome:
Learners will fluently and accurately express their likes and feelings in English.
Life skills and indicators
Self esteem
• Expressing likes and dislikes
• Assertiveness
• Being open
Effective communication
• Articulation
Decision making
• Telling consequences of their decisions
Making choices
Values
•  Appreciation.
•  Care
•  Love
•  Co-operation
•  Patience
P4 English Syllabus,  7
Sub-Topic 3A: What I like
Subject competences  Content  Suggested activities
•  Taking turns to express likes.
The learner:  Vocabulary  •  Acting a dialogue about likes.
• Expresses likes using simple  foods drinks, fruits dancing, singing, reading, cooking,  •  Role playing situations expressing
present tense.  sawing, playing, football, riding, desires, enjoy, prefer soda.  likes
• Compares different people’s  •  Reading simple short texts
likes.  Language Structures  and answering questions
• Gives reasons for people’s  • I like …  about likes.
specific likes.  • I do not like … He/she/they like(s)…  •  Reciting poems.
• Reads short simple expressions  • ….. prefer ……. to …..  •  Reading words, and short texts
about likes.  • Do you prefer……to…? Yes, I prefer fish to meat. No, I  about likes.
• Writes simple expressions  prefer beans to meat  •  Writing simple texts related to
about likes  …… enjoys ….. He/she/enjoys……. I/they enjoy…  desires
Sub-Topic 3B: How I Feel
Subject competences  Content  Suggested activities
The learner:  Vocabulary  • Describing personal and other
• Expresses his/her feelings in  • Sad, happy, angry, thirsty, tired, cold, hot, worried, scared,  people’s feelings using present
present simple tense.  lazy, sick, ill, unhappy.  simple tense.
• Asks and answers questions  • Acting situational games on
about people’s feelings.  Grammar  people’s feelings.
• Identifies people’s feelings.  • Use present simple forms to express feelings.  • Writing and reciting poems about
• Responds appropriately to  feelings.
people’s feelings.  Language Structures
• Reading short simple stories
• Writes simple texts about  • ........... feels ……
about people’s feelings
personal and other people’s  • I/they feel …..(happy, cold) He/she feels …. (sad, sick)
• Writing simple letters related to
feelings.  • …… when ……  feelings.
• Expresses people’s feelings.  • I/they feel ….. (happy) when I am/they are
• …. (at home).
• … because …
I am/he/she/they are …. because …..
P4 English Syllabus,
Suggested assessment competences
•  Describes personal and other people’s likes.
•  Express our likes.
•  Reads simple short texts about feelings and likes.
•  Writes a short text about feelings and likes.
TERM II$mw$, $mw$NCDC Primary Four English Language Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4_ENGLISH_SYLLABUS.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P4$mw$, 2, 4, $mw$4$mw$, $mw$Behaviour$mw$, null, null, null, null, $mw$TOPIC 4: BEHAVIOUR
General background
This topic will enable learners to develop and use appropriate vocabulary and structures when interacting with others. The vocabulary
and structures learnt under What I like and How I feel will enhance the development of social behavior. It lays the foundation for
Shopping which is the next topic. The use of role-plays, demonstrations, situational games and other methods that call for interaction
and help in the development of appropriate social language.
Learning Outcome: Learners will be able to exhibit good behavior, express themselves accurately and fluently in oral and written forms,
for them to live in harmony with others.
Life skills and indicators
Non violent conflict resolution
• Using appropriate language.
• Resolving issues without fighting
Friendship formation
• Using, polite language
• Sharing
• Working in groups
P4 English Syllabus,  9
Negotiation
• Use of appropriate body language
• Requesting
• Apologizing
• Thanking
• Responding appropriately
Effective communication
• Articulation
Values
•  Cooperation
•  Togetherness
•  Respect
•  Honesty
•  Trustworthiness
•  Patience
SUB TOPIC 4.A: GOOD BEHAVIOUR  9 LESSONS
Subject competences  Content  Suggested activities
• Using the given vocabulary and
The learner:  Vocabulary  structure orally to make correct
• Greets people around her/him  excuse, thank, sorry, forgive, lend, borrow, please.  sentences.
using appropriate language.  • Acting dialogues and plays in
• Expresses gratitude according  Grammar
different situations using the given
to different situations.  Present simple tense
vocabulary and structures.
• Uses courteous words  Language Structures and their responses  • Identifying courteous words and
appropriately.  using them.
• May I … (have/take/use) ... please?
P4 English Syllabus,
• Asks and answers questions  •  Yes, you may …  • Asking and answering questions
about good behaviour.  •  No, I am sorry you may not…  Completing a puzzle related to
• Reads simple texts related to  •  (take/have/use Please lend me/her/him/them/Peter ……..  good behavior.
the use of polite language.  •  Here it is /they are  • Reading dialogues and
• Writes words sentences and  •  Will you please… (lend give, help, go)…….?  conversations using polite
short simple texts using polite  •  No, I am sorry …/No we are sorry…  language in different situations.
language.  •  May / I borrow … please?  • Practising reading words,
•  Yes, you may…  sentences, simple texts that have
• No, I am sorry… (I am using, it/ I don’t have one).  polite language.
• Do you have any  ?  • Practicing writing words,
Ǧ Yes, I have some…  sentences, simple texts using
Ǧ No, I don’t have any…  polite language.
• Can (I/they/she/he/Kato /Nambozo)
• Completing sentences using
• …please?
Ǧ Yes, you/they/she/he/Kato/Nambozo can  words related.
• …..  • to polite language.
Ǧ No, I am sorry … can’t
• Would you like please?
• Yes, I would … thank you. No thank-you.
• Forgive me for … (breaking your pencil)
Ǧ It is fine.
Ǧ Don’t worry.
• Please forgive (him/her /them Mary) for…
• - Its fine.
P4 English Syllabus,  11
Sub–Topic 4. B Bad Behaviour
Subject competences  Content  Suggested activities
•  Listening to short simple stories and
The learner:  Vocabulary  identifying words describing bad
• Identifies words that  •  rude, fight, steal, disobey, unkind, , careless, hit,  behaviour.
describe bad behavior.  damage, burn, abuse cheat, quarrel, lie, dodge  •  Practicing using vocabulary and structure
• Describes bad behaviour.  describing bad behavior.
• Explains the effects of bad  Grammar
•  Asking and answering questions.
behaviour.  •  Use of, must and should.  •  Talking about pictures and real life
• Reads words, sentences  situations.
and simple texts about bad  Language Structures  •  Reporting bad behaviour.
behaviour.  • It is bad to …( tell lies, come late).  •  Acting situations of reporting.
• You must not ….  •  Reading words, sentences and text.
• Writes words, sentences and
• He/she/they must not …(tell lies, come late to  •  Practicing writing words, sentences, short
short stories about bad
school.)  texts using vocabulary and structures
behaviour.
• You/he/she/they should not …(tell lies).  •  Writing guided compositions.
• Comments on behaviour of  • We/he/she should not (steal, lie) …. because  Writing sentences on pictures.
different people.  • .. .(it is bad ).
• Compare people of good and
lead behavior.
Suggested Assessment Competences
•  Uses polite language in different situations.
•  Reads words and sentences related to polite language
•  Reads texts related to behavior.
•  Writes texts related to behaviour.
P4 English Syllabus,$mw$, $mw$NCDC Primary Four English Language Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4_ENGLISH_SYLLABUS.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P4$mw$, 2, 5, $mw$5$mw$, $mw$Shopping$mw$, null, null, null, null, $mw$TOPIC 5: SHOPPING
General background
Shopping is one of the major activities carried out in our daily life. This topic creates an opportunity for the learners to acquire the functional
language related to shopping. It builds on what was covered in P.3 under Measurement and relates with what is handled in Maths in P.4.
The teacher is encouraged to engage learners in practical activities to enable them develop functional language and use social language
developed in topic 4 under Good behavior
Learning Outcome:  Learners will be able to use a wide range of basic grammatical structures and vocabulary in order to communicate
effectively in shopping situations.
Life skills and indicators
Effective communication
• - Accuracy
Self esteem
• Self expression
Self awareness
• Making choice
Friendship formation
• Use of polite language
Negotiation
• Using persuasive language
• Requesting
Decision making
• Telling consequences of their decision
P4 English Syllabus,  13
SUB-TOPIC 5.A: BUYING AND SELLING
Subject competences  Content  Suggested activities
• Asking and answering
The learner:  Vocabulary  questions about buying and
• Identifies different items in  • Some, a few, cheap, expensive, kilogramme, a bar, a litre, metre,  selling items.
a shop.  packet, cost, price, item.
• Playing a shopping game.
• Uses appropriate  • Reading simple text about
Grammar
vocabulary and  shopping.
• Present simple tense.
• structures during  • Use of “much” and “many” (teach them in the negative)  • Reading prices of
shopping.  • Use of “many” e.g. Musa did not sell many books  different items and
• Identifies categories of  • Use of “much” e.g. Father did not give me much money for shopping.  answering questions
items (countable and  • Use of “some” and “any”  • Modeling or drawing and
uncountable).  labeling items in a shop.
• Identifies units used in  Language Structures
• Writing texts
shopping.  • e.g. I have some sugar I don’t have any sugar
• Making a shopping list.
• Reads sentences  …………. much …………….
• much ?
and texts related to
• How much is … (water, salt)/ are the …(books, pens)?
shopping.
• How much is water?
• Reads price lists of
• How much are the books?
different items in a  Ͳ ... is../are shillings.
shop.  Ͳ The cloth is 1000 shillings a metre.
• Writes simple text related  Ͳ Oil is 2000 shillings a bottle
to shopping.  Ͳ ...(cloth, oil, bottle of….) is/are……(cheaper/more expensive)than
• …….(salt, a bar of soap).
Ǧ  e.g. a bottle of oil is more expensive than a bottle of soda.
Ǧ  A packet of salt is cheaper than a kilo of sugar.
• ……… some ……
• May I have some ….(salt/sugar) please?
Ǧ Yes, you may, here it is
Ǧ Here is some ..(salt/sugar/water).
Ǧ No, I am sorry I don’t have any/…(books/salt).
Ǧ …. is (buying/selling) ………
P4 English Syllabus,
Subject competences  Content  Suggested activities
•  •  E.g. Tina is buying some salt  •
•  E.g. Tina will buy some sugar.
•  …. any …….
•  Is there any salt please?
•  Do you have any milk?
•  Tina will not buy any sugar.
•  Tina is not buying any salt.
Suggested assessment competences
•  Uses appropriate language in shopping situations
•  Constructs sentences related to shopping.
•  Reads short simple texts on shopping.
•  Writes sentences to related shopping.$mw$, $mw$NCDC Primary Four English Language Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4_ENGLISH_SYLLABUS.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P4$mw$, 2, 6, $mw$6$mw$, $mw$Time$mw$, null, $mw$A Past Simple Tense$mw$, null, null, $mw$TOPIC 6: TIME
General background
This topic will enable learners to develop skills of talking about events using the correct form of verbs.
Having handled the past simple tense in P.3, this topic will consolidate what was learnt and introduce the other forms of the past tense. It will
also prepare learners for the next topic which, talks about the future. The teacher should use learners’ real life experiences, dialogues and
other active methods to develop the required competences.
Learning Outcome: Learners will be able to use appropriate vocabulary and structures to express themselves meaningfully in a wide
range of situations using the past simple and past continuous tense form.
P4 English Syllabus,  15
Life Skills and indicators:
Effective communication
• Verbal expression
• Accuracy
• Logical/sequencing of ideas.
• Confidence
Coping with stress
• narrating past experiences
Interpersonal relationship
• interacting freely with others
Empathy
• using appropriate language
Creative thinking
• Responding to questions
Values
•  responsibility
•  togetherness
•  co-operation
•  love
P4 English Syllabus,
Sub-topic 6.A Past Simple Tense  14 Lessons
Subject competences  Content  Suggested activities
•  Using vocabulary and structures
The learner:  Vocabulary  in the past simple tense correctly.
• Asks and answers  Morning, break time, afternoon, night, yesterday, midday, late,  •  Narrating events in the past
questions on past events.  early, before, after, evening, lunch time, spent.  simple tense.
• Reports on past events.  •  Saving past simple tense of given
• Reads simple texts in the  Grammar
verbs.
past tense  •  The use of ‘before’ and ‘after’
•  Acting conversations in the past
• Writes short simple
Language Structures  simple tense.
texts in past tense.
• …… do before/after …..?  •  Reading text in the past simple
• Describes events in the
Ǧ e.g. What did you do after lunch?  tense.
past tense  • … because …  •  Writing text in real and imaginary
• e.g. He mended my dress because it was torn.
events.
Sub – Topic: 6.B Past continuous tense  9 Lessons
Subject competences  Content  Suggested activities
Vocabulary  • Acting dialogue/ conversation
The learner:  • Continue, bite, off, while, hold, eat, swing, read, hide.  using past continuous tense.
• Asks and answers  Grammar  •  Re-ordering events to form
questions on past events  • Use of “while” and “when”  stories in past continuous tense
using the past continuous  Language Structures
•  Reading stories, words and
tense.  • While ….
• …while ….  sentences written in the past
• Describes events in the  continuous tense.
• e.g. I saw a woman driving a tractor while I was cutting a tree
past continuous tense.  •  Reading and writing sentences
• - While I was cutting a treeI saw a woman driving a tractor.
• Reports events using the  • When….  from substitution table.
past continuous tense.  • … when ……  •  Telling stories in past
• Reads simple texts in the  • e.g. When I was reading the lights went off. The lights went off  continuous tense.
past continuous tense.  when I was reading.  •  Writing short texts in the past
• Writes short simple texts in  • ….. as …..
• - e.g. As I was coming to school, I met the Local Council  continuous tense.
the past continuous tense.  Chairperson.
P4 English Syllabus,  17
Suggested assessment competences
•  Expresses self-using the past simple and the past continuous tense form.
•  Narrates and reports past events appropriately
•  Reads texts in past simple and past continuous tenses
•  Writes statements to make short stories in simple and past continuous tenses.
TERM III$mw$, $mw$NCDC Primary Four English Language Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4_ENGLISH_SYLLABUS.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P4$mw$, 3, 7, $mw$7$mw$, $mw$Expression of the Future$mw$, null, $mw$Expression of the future; Keeping a diary; Using study time$mw$, null, null, $mw$TOPIC 7: EXPRESSION OF THE FUTURE
General background
The learners are already familiar with the present and past simple tense. This topic will enhance their knowledge of tenses and provide the
vocabulary and structures to use in the future tense. It will also lay a foundation for discussion on democratic issues in the next topic. Use of
role-plays, demonstrations and dialogues will help in developing the required competences.
Learning Outcome
Learners will be able to use a range of vocabulary and grammatical structures appropriately to express meaning related to future events, in
oral and written forms.
Life skills and indicators
• Effective communication
Ǧ  Fluency
Ǧ  Accuracy
Ǧ  Logical flow of ideas
Ǧ  Articulation
Ǧ  Confidence
• Decision making
Ǧ  Giving reasons
Ǧ  Telling consequences of decision
P4 English Syllabus,
Values
•  Patience
•  Cooperation
•  Appreciation
Sub-topic 7.A: Expression of the future
Subject competences  Content  Suggested activities
•  Using the vocabulary
The learner:  Vocabulary  and structures in
• Talks about future  • tomorrow, next Monday next week, next month, next year, shall not,  meaningful statements.
events  will not, arrive,
•  Acting dialogues
• Explains what will  Grammar:  /conservations related to
happen  • Use shall and will when expressing the future.  future events
• Responds to questions  • NB. I/we are used with shall  •  Asking and answering
appropriately.  • You/she/he/they used with will.  questions in the future
• Narrates events related  • Use of ‘will not’  tense.
to future happenings.  •  Talking about events
Language Structures
• Read plans written by  related to the future
• I/we shall … You/she/he/they will …
their peers.  • … will….  events.
• Writes personal plans.  • E.g. Alice will go to school tomorrow.  •  Reading simple texts
• … shall …  describing future events
• E.g. I shall eat a mango tomorrow  •  Reading plans of other
• … shall not …  learners.
• We shall not go to school next Monday. Shall we ……. tomorrow/next  •  Writing sentences and
week?  short texts in the future
• Yes, we shall …… No, we shall not …  tense.
• … will not ….  •  Formulating sentences
• E.g. Masaba will not come for the meeting tomorrow.  from substitution tables.
• Will …?  •  Writing guided composition.
• E.g. Will Masaba/he/she …… tomorrow? Yes, /she/Masaba will……..  •  Writing personal plans.
• No, he/she will not………
P4 English Syllabus,  19
Sub-topic 7.B: Keeping a diary
Subject competences  Content  Suggested activities
• Using vocabulary and
The learner:  Vocabulary  structures related to keeping
• Talks about activities in a •  diary, read, note, date, day, month, year, calendar time  a diary.
diary  • Acting dialogues related to
• Reads events in a diary  Language Structures
keeping a diary.
• Records events in a diary  • …… will …. on ….
• Reading and interpreting
• e.g. Miriam will visit her grandmother on 25th August. Revise then,
• Keeps a personal diary  information in a diary.
where and what time. Will … ?
• No… will … Yes … will ….  • Recording events in a
• e.g. Will Apio go to the market on Monday?  personal diary.
Ǧ No, she will not  • Keeping a class diary.
Ǧ No, she will go to the market on Sunday Yes she will go to the market
on Monday Yes,
• she will.
Sub-topic 7.C: Using study time
Subject competences  Content  Suggested activities
• Using given vocabulary and structures
The learner:  Vocabulary  correctly to construct sentences.
• Explains activities done  • borrow, lend, library, revise, note(s), notebook.  • Studying and answering questions about
during study time.  textbook.  a study time table.
• Reads a study timetable  • Formulating sentences using a study
Grammar  timetable.
• Writes a personal study
• Use of “usually”, “sometimes”  • Telling activities done during study time.
timetable.
• Language structures.  • Reading and interpreting a study time
• Uses the study time  • ….. “usually”……  table.
effectively  • e.g. The teacher usually lends us books to read at  • Writing compositions about study time.
• Follows a study time  home  • Writing and acting conversations about
table.  • … “sometimes”……  study time.
• e.g. I sometimes write down notes after reading a textbook.
P4 English Syllabus,
Suggested Assessment Competences
•  Talks about future events
•  Reads texts related to future activities and study time
•  Writes personal diary and study timetable.
•  Writes texts in the future tense.
•  Uses a personal diary and study time table.$mw$, $mw$NCDC Primary Four English Language Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4_ENGLISH_SYLLABUS.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P4$mw$, 3, 8, $mw$8$mw$, $mw$Democracy$mw$, null, null, null, null, $mw$TOPIC 8: DEMOCRACY
General background
This topic will enable learners to develop vocabulary and structures related to democratic activities. This will enable learners to express
themselves using appropriate language in different situations. The teacher should use demonstrations, discussions, dialogues and story
telling to develop the required competences.
Learning Outcome Learners will be able to use appropriate language to express themselves accurately and fluently when expressing
appreciation, making comments, noting main points and answering questions in order to live harmoniously in society.
Life skills and indicators.
Self esteem
Ǧ  Appreciating oneself.
Assertiveness
Ǧ  Being open
Ǧ  Listening to and valuing what others say
Ǧ  Volunteering
Ǧ  Standing for one’s right
Ǧ  Giving reasons for actions taken.
Ǧ  Peer resistance
Ǧ  Defending one’s decisions
P4 English Syllabus,  21
Non – violent conflict resolution
• Negotiating
• Accepting defeat
• Use of appropriate body language
Empathy
• Supporting others
• Listening to others
Values
•  Co-operation  •  Honesty
•  Appreciation  •  Love
•  Endurance  •  Joy
•  Patience
SUB-TOPIC 8.1: GAMES AND SPORTS
Subject competences  Content  Suggested activities
• Using vocabulary and structures to construct
The learner:  Vocabulary  meaningful statements.
• Identifies games and sports  run, jump, play, football, netball, skip, race, throw  • Role playing different games and sports
played  high, long, kick, player, lose, win, happy. clap, shout,  events.
• Uses appropriate vocabulary  game, support, slow, ordinal numbers, fast, quickly  • Conducting simple conversations on games
and structures when  and sports.
volleyball, watch, coach, umpire, referee.
describing games and sports.  • Listening to and answering questions about
• Gives and follows simple  radio sports programmes.
Grammar
instructions in a given game  • Reading stories related to sports
and sport  • Use of adjectives
• Reading simple articles and adverts on games
• Sustains simple  and sports.
Language Structures
conversations  • Reading and interpreting information on a
• Reads simple articles on  •  What will …. do?  score board.
sports and games  • Writing guided compositions.
•  e.g. what will Akello do?
• Reads and interprets points  • Writing simple instructions
•  … will …
P4 English Syllabus,
on a score board.  •  Akello will play football.  • Writing simple articles on games and sports.
• Writes simple descriptions on  •  Who was the ……. (first, second)?  •  Writing descriptions of selected games and
a given game or sport.  •  …. was …. the …….  sports.
Subject competences  Content  Suggested activities
•  Writes simple articles  •  E..g. who was the first?  • Rearranging sentences related to sports
related to games and  •  E.g. Opendu was the first  and games events in a logical flow.
sports.  Why was …… the ……..
• E.g. why was Delia the last?
• ….. was the ……. because…………
• E.g. Delia was the last because she was slow
• ……want(s) to …… when …….
• I want to play volley ball when I join Primary Five
SUB – TOPIC 8.2: MUSIC, DANCE AND DRAMA
Subject competences  Content  Suggested activities
•  Using vocabulary and structures to
The learner:  Vocabulary:  describe given music events
• Describes a given music  sing, recite, conductor, costume, actor, actress, festival,  •  Reading short texts related to music,
festival.  rhyme, instruments, drama, best, worst, choir, concert,  dance and drama.
• Acts in a given play.
• Spells selected words  •  Writing guided compositions on given
Grammar.
correctly.  events.
• The use of superlatives
• Composes simple songs  •  Reading and reciting simple poems
using vocabulary learnt  and rhymes.
• Reads simple texts related  Language Structures
• .... when ……  •  Writing short texts related to music, dance
to music events
• Reads short poems or  e.g. She sang the best song Which …. will ……  and drama.
plays.  • E.g. which song will Daudi sing?
• Writes simple short texts
P4 English Syllabus,  23
SUB-TOPIC 8.3: ELECTIONS
Subject competences  Content  Suggested activities
•  Uses appropriate  •  Using appropriate vocabulary and
language in convincing  Vocabulary  structures accurately.
others.  •  prefect, vote, voter, ballot paper, head girl, head  •  Asking and answering questions
•  Conducts simple  boy, elect, monitor, candidate, election, stand, leader,
dialogues  •  Role playing electing school prefects.
rig, post, captain., campaign.  •  Conducting conversations
•  Narrates simple stories
•  Responds to instructions  •  Narrating simple stories about elections.
•  Reads simple texts.  Grammar  •  Reading short simple texts related to
•  Reads and interprets  • The use relative pronouns who and whom.  elections.
simple posters related  •  Reading and interpreting posters with
Language Structures
to elections  campaign messages
Reads simple data related  • …… who ……
•  •  Writing guided composition.
E.g. John is the boy who won the post of head boy.
to elections  •  Reading and interpreting data
• ………/are electing ……. as the ……
•  Illustrates election  •  related to elections.
E.g. We are electing Nambawa as the head-girl.
activities  •  Illustrating election activities.
•  Writes campaign  • …will …… on/in ……….  •  Drawing posters.
messages  • They will elect Mariko on Monday. Whom …  •  Writing guided compositions
• Whom are we electing as the food prefect? Is …….  •  Writing simple campaign
standing for the post of ……  messages
E.g. Is Akiiki standing for the post of class monitor Yes  •  Writing short and simple conversations
Akiiki is standing for the post of class monitor No, Akiiki  or dialogues.
is not standing for the post of class monitor
Suggested assessment competences
• Participates in democratic activities at school level.
• Writes text related to democratic practices
• Reads simple texts on democratic practices.
P4 English Syllabus,
www.ncdc.go.ug$mw$, $mw$NCDC Primary Four English Language Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4_ENGLISH_SYLLABUS.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P4$mw$, 1, 1, $mw$1$mw$, $mw$Set Concepts$mw$, null, null, 8, null, $mw$Scope and Sequence
TERM I
Theme 1: Sets
Topic: Set Concepts (8 periods)
This topic continues the work on sets which was covered in P1-3. The examples should be of everyday real life situations. There must be emphasis
on those English words which have a special meaning in Mathematics like ‘member’, ‘empty’, ‘equivalent’, etc. Learners should begin a dictionary of
such words. Pictures should be used sometimes to explain the meaning of the words.
Learning outcome(s)
The learner demonstrates the knowledge of sets in solving problems in everyday life situations.
Life skills: Logical thinking, problem solving, effective communication.
Subject Competences Language Competences Content Suggested Activities
e Names, identifies, forms e Writes and uses the words e Equivalent, empty set. e drawing equivalent sets of various
equivalent sets and empty sets set, equivalent, empty and e Members of sets. named objects e.g. fruits and animals.
using examples at home member of a set e Number of members in e Naming examples of empty sets.
e Counts number of members in sets | ¢ Describes equivalent sets. given sets. e Identifying and writes common
e Identifies and names common e Gives orally examples of an e Common members in members of sets.
members that belong to given sets. empty set. given sets. e Counting number of members in
given sets.
Assessment competences:
1. Draws equivalent sets of various named objects.
2. Describes sets in local language and English
3. Counts number of members in a set
4. Identifies common members in two given sets.
5. Writes members ofa set from everyday life.$mw$, $mw$NCDC Primary Four Mathematics Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4_MATHEMATICS_SYLLABUS.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P4$mw$, 1, 2, $mw$2$mw$, $mw$Whole numbers up to 100,000$mw$, null, null, 20, null, $mw$Theme 2: Numeracy
Topic 1: Whole numbers upto 100,000 (20 periods)
This topic is also a continuation of the work covered in P1-3. Now learners work with numbers up to 99,999. In order for it to be more interesting,
examples from every day life competitions and games should be used. Words like ‘place value’, ‘thousands’, ‘hundreds’, ‘tens’ and ‘ones’ should be
included in the learners’ own dictionaries with examples to show their meaning. Examples using Ugandan currency can be given to show how
large numbers are used in every day life.
Learning outcome(s)
The learner appreciates the need of counting in everyday life and works with whole number up to 99,999.
Life skills: Critical thinking, problem solving
Subject Competences Language Competences Content Suggested Activities
e Reads, counts, writes e Counts all the number names up to 100. e Whole numbers to e Drawing a number line to show
and orders whole e Recognizes and names any number up to 99,999. numbers in 100s from
numbers up to 99,999. 99,999. e 0- 2000.
e Counts backward for example from 466 to 450.
e Identifies the place value | e Counts in tens from 10 - 200 e Place value e Using an abacus or table to show
and value of each digit in | e Names the place values from ones to ten e Value. place value and values of various
a5 digit number. thousands. e numbers.
e Expands five digit e Expands numbers according to values of digits. | e Expanding numbers | e Using values of digits in given
numbers up to five digits. numbers to expand them.
e Rounds off whole e Write numbers to the nearest tens, hundreds, e Rounding off whole e Using anumber line to round off
numbers to the nearest and thousands numbers numbers to the
10, 100, 1,000 using e nearest 10, 100
number line. e and 1000.$mw$, $mw$NCDC Primary Four Mathematics Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4_MATHEMATICS_SYLLABUS.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P4$mw$, 1, 3, $mw$3$mw$, $mw$Operations on Whole Numbers$mw$, null, null, null, null, $mw$Subject Competences Language Competences Content Suggested Activities
e Reads and writes Roman | e Reads and writes Roman numbers e Roman numerals e Reading and writing Roman numbers.
numbers I-XX e Converting Hindu
e Arabic to Roman and vice versa.
Assessment competences:
1. Counts in hundreds to 99,999
2. Uses number line to show rounding off
3. Reads Roman numerals
4. Matches Roman to Hindu numerals
Topic 2: Operations on Whole Numbers
The basic number work on the four operations should be revised at the beginning of this topic using mental work, ‘number spiders’, games and
competitions. There are many words used which have a special mathematical meaning in English and it is important that learners can read, write
and speak them correctly. Examples can be written in the learner’s dictionary.
The examples used should be concerned with every day life.
Learning outcome(s): The learner solves mathematical problems with competence and confidence using
the four operations.
Life skills: Accuracy, critical thinking, problem solving, self esteem.
Subject Competences Language Competences Content Suggested Activities
e Adds whole numbers upto |e Adds and expresses the terms for addition |e Addition of whole e Learners in pairs make up
5 digits where the sum does 4 plus 3 equals 7 or 4 and 3 is 7. numbers simple addition problems using
numbers up to 99,999 and ask
not exceed 99,999. ¢ partner to solve them.
Subject Competences Language Competences Content Suggested Activities
e Subtracts two whole e Expresses subtraction using any of the terms; | e Subtraction of whole e Learners in pairs make up simple
numbers where both e “Subtract” numbers subtraction story problems.
terms are not greater e “Take away” e Using numbers up to 99,999 and
than 99,999, e “Minus” asks partner to solve them.
e Multiplies numbers up to | e Recites the multiplication tables up to 12. e Multiplication of e The learner multiplies 3 digit
3 digits by 10 and 100. e Uses correct whole numbers by 0, numerals by 0, 10 and 100.
e mathematical terms for multiplication e.g. 2 10 and 100
multiplied by 3 equals 6.
e Multiplies whole e Introduces the word product for e Multiplication of e The learners in pairs multiply
numbers up to 3 digits multiplication e.g. what is the product of 102 whole numbers up to numbers and later individually.
by whole numbers from and 4? 3 digits by whole
0-9. numbers from 0 to 9.
e Divides 4 digitnumbers | e Uses correctly mathematical terms for e Division of whole e Learners work out a division sum
by whole numbers 1 to division, e.g. 12 divided by 3 equals 4. numbers by numbers describing each step first in
10 with and without 1to 10. mother tongue then English.
remainders.
e Applies the operations of | e Reads problems and makes up others. e Solution of real life e Learners solve and form simple
addition, subtraction, problems. number sentences e.g. 4 +L_J= 13.
multiplication and
division to solve real life
problems.
e Solves simple word e Solves word problems both orally and in e Number sentences e Learners solve simple real life
problems using the four writing. problems in groups and
operations. individually.
Assessment competences:
1. Adds using numbers up to 99,999
2. Subtracts using numbers up to 99,999
3. Multiplies whole numbers up to 3 digits
4. Divides whole numbers by up to 2 digits
5. Applies the four operations on whole numbers in simple word problems.
6. Gives examples showing the relationship between addition and subtraction.$mw$, $mw$NCDC Primary Four Mathematics Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4_MATHEMATICS_SYLLABUS.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P4$mw$, 1, 4, $mw$4$mw$, $mw$Patterns and Sequences$mw$, null, null, null, null, $mw$Topic 3: Patterns and Sequences
This topic should be an interesting one with learners making patterns and sequences themselves and testing their neighbours. It begins with
revision of simple shapes where the language of English is used orally and in written form. In the learners’ dictionary pictures, the names of the
shapes should be illustrated with diagrams of the shapes. The use of the words ‘pattern’ for shapes and colours and ‘sequence’ for numbers should
be pointed out and used correctly and also illustrated in the dictionaries. Many other English phrases are included here for example ‘What comes
first/next?’
Learning outcome(s)
The learner recognizes and forms patterns and sequences using shapes andcolours.
Life skills: Logical thinking, problem solving, creative thinking, friendship formation.
Subject Competences Language Competences Content Suggested Activities
e Describes and names e Names shapes in mother tongue and e Different shapes. e Using pictures or cut outs of
common shapes. English. common shapes and ask
e pupils to identify and name them.
e Identifies even and odd e Counts even and odd e Even and odd numbers e Listing even and odd numbers.
numbers. e numbers e.g. even 2 up to 50. e Finds sum of even and odd
numbers.
e Fills in and continues e Discusses solution of patterns and e Forming patterns and e Forming patterns or sequences of
patterns and sequences sequences and forms others. sequences using the four numbers or shapes and solve them.
from given examples. operations.
e Forms patterns and
sequences.
Assessment competences:
1. Recognizes and names common shapes in local language and English.
2. Writes and reads sequence of even and odd numbers.
3. Forms simple patterns of shapes and sequences of numbers.$mw$, $mw$NCDC Primary Four Mathematics Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4_MATHEMATICS_SYLLABUS.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P4$mw$, 2, 5, $mw$5$mw$, $mw$Fractions$mw$, null, null, 24, null, $mw$Term II
Theme 2: Numeracy
Topic 4: Fractions (24 periods)
It is important that there is revision of all the work covered in P1-3 at the start of this topic. Many learners find fractions difficult if they do not
have a firm foundation of the basic concepts. Using diagrams and dividing real objects helps understanding of the basics. The language of fractions
in English is important with knowledge of the difference between proper, improper fractions and mixed numbers necessary. Simple equivalent
fractions have been shown in P3 but should be extended here using diagrams and real objects to illustrate.
Finally, an introduction to addition and subtraction of fractions is given using fractions with the same denominators.
Learning outcome(s)
The learner demonstrates the concepts of fractions and their relationship in real life situations
Life skills
Creative thinking, accuracy, friendship formation.
Subject Competences Language Competences Content Suggested Activities
e Identifies improper and e Names fractions, gives examples of e Proper, improper ¢ Showing examples of proper,
proper fractions and fractions that are proper, improper or fraction and mixed improper fractions and mixed
numbers using diagrams.
e Renaming mixed numbers as
improper fractions and vice versa.
converts improper mixed numbers. numbers.
fractions to mixed
numbers.
e Identifies simple equivalent | ¢ Describes and names equivalent e Equivalent fractions. e Dividing up real
fractions using diagrams fractions. objects/diagrams (e.g. orange)
e Writes equivalent fractions to show that % equals 2/, etc.
e Working out problems involving
equivalent fractions.
Subject Competences Language Competences
Content
Suggested Activities
e Orders fractions with the e Orders fractions with the same
same denominators. denominator
e Reads fractions
e Fractions with the same
denominator
Ordering and compares fractions.
e Solves simple problems e Reads and solves problems involving
using addition and fractions with the same denominator.
subtraction of fractions
with the same
denominator.
e Fractions with the same
denominators.
Drawing diagrams of fractions
with the same denominators.
Adding and subtracts fractions
with the same denominators.
Assessment competences:
1. Shows proper and mixed numbers using diagrams.
2. Names equivalent fractions and illustrates them.
3. Adds fractions with same denominator.
4. Subtracts fractions with same denominators.
5. Solves simple word problems involving fractions.
11$mw$, $mw$NCDC Primary Four Mathematics Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4_MATHEMATICS_SYLLABUS.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P4$mw$, 2, 6, $mw$6$mw$, $mw$2-Dimensional Geometry$mw$, null, null, 18, null, $mw$THEME 3: GEOMETRY
Topic 1: 2-Dimensional Geometry (18 periods)
‘Manual dexterity is important for Mathematics and learners need to practice using pencils, rulers and compasses. The simple 2-D shapes -
triangle, equilateral triangle, squares, rectangles must all be drawn by each individual learner. The names of these shapes in English must also be
known and added to the learner’s dictionary. The perimeter of shapes is introduced and also area using counting squares to compare areas of
shapes.
Learning outcome
The learner demonstrates knowledge of 2-dimensional figures and uses construction instruments in appropriate situations.
Life skills
Creative thinking, Accuracy, Effective Communication
Subject Competences Language Competences Content Suggested Activities
The learner: e Identifies 2- dimensional e 2-dimensional figures e Matching pictures of figures to
e Identifies 2 - figures their names in English.
dimensional figures e 2- dimensional figures e Drawing 2- dimensional figures.
e Names 2- dimensional figures |e Names 2- dimensional figures
e Use construction instruments e Identifies and names e 2-dimension figures: e Constructing simple 2-
to draw. e the instruments for e triangles, squares, dimensional figures.
construction rectangles.
e Recognizes right angles e Points out and names right e Right angles e Playing game to find as many right
angles in the angles in the
e classroom and the playground e classroom and or the playground.
e Measures perimeter e Explains the meaning of e Perimeter of squares and e Measuring the perimeter of
of rectangles, squares perimeter in English and rectangles. playground using large steps.
and triangles. illustrates it using his/her e Area of squares and e Working out perimeter and
e Finds areas of squares and exercise book rectangles. e area of various squares and
rectangles. rectangles.$mw$, $mw$NCDC Primary Four Mathematics Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4_MATHEMATICS_SYLLABUS.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P4$mw$, 2, 7, $mw$7$mw$, $mw$3-Dimensional Geometry$mw$, null, null, 8, null, $mw$THEME 3: GEOMETRY
Topic 1: 2-Dimensional Geometry (18 periods)
‘Manual dexterity is important for Mathematics and learners need to practice using pencils, rulers and compasses. The simple 2-D shapes -
triangle, equilateral triangle, squares, rectangles must all be drawn by each individual learner. The names of these shapes in English must also be
known and added to the learner’s dictionary. The perimeter of shapes is introduced and also area using counting squares to compare areas of
shapes.
Learning outcome
The learner demonstrates knowledge of 2-dimensional figures and uses construction instruments in appropriate situations.
Life skills
Creative thinking, Accuracy, Effective Communication
Subject Competences Language Competences Content Suggested Activities
The learner: e Identifies 2- dimensional e 2-dimensional figures e Matching pictures of figures to
e Identifies 2 - figures their names in English.
dimensional figures e 2- dimensional figures e Drawing 2- dimensional figures.
e Names 2- dimensional figures |e Names 2- dimensional figures
e Use construction instruments e Identifies and names e 2-dimension figures: e Constructing simple 2-
to draw. e the instruments for e triangles, squares, dimensional figures.
construction rectangles.
e Recognizes right angles e Points out and names right e Right angles e Playing game to find as many right
angles in the angles in the
e classroom and the playground e classroom and or the playground.
e Measures perimeter e Explains the meaning of e Perimeter of squares and e Measuring the perimeter of
of rectangles, squares perimeter in English and rectangles. playground using large steps.
and triangles. illustrates it using his/her e Area of squares and e Working out perimeter and
e Finds areas of squares and exercise book rectangles. e area of various squares and
rectangles. rectangles.
Assessment competences:
1. Draws simple shapes using instruments correctly
2. Matches shapes to names in English
3. Measures perimeter of real objects
4. Finds and compares areas of different shapes.
Topic 2: 3-Dimensional Geometry (8 periods)
Learning outcome(s)
The learner recognizes and builds 3-dimensional shapes.
Life skills: Creative thinking, Critical thinking, Problem solving.
Subject Competences Language Competences Content Suggested Activities
e Identifies solid figures
e Names solid figures
e Names and identifies common e Common solids
solids in mother tongue and
English
e Drawing figures showing solids
and matches their names.
e Builds models of solids
e Labels the parts of the models of | ¢ Models of solids
solids built.
e Making models of common solids
and displays them.
Assessment competences:
1. Identifies and names common solids
2. Makes models of simple solids and labels them in English.
13$mw$, $mw$NCDC Primary Four Mathematics Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4_MATHEMATICS_SYLLABUS.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P4$mw$, 2, 8, $mw$8$mw$, $mw$Data handling$mw$, null, null, 12, null, $mw$Theme 4: Interpretation of Graphs and Data
Topic 1: Data handling (Proposed 12 periods)
This should be a fun topic for the learners where they collect, record, display and interpret data from their everyday lives using pictographs, line
graphs and bar graphs. They should also know which is best for each set of data. Some completed graphs should be displayed on the classroom
walls. Graphs can be used which have been circulated from different government department, for example the Ministry of Health and the Ministry
of Education, Local Government.
Learning outcome(s)
The learner represents and interprets simple mathematics data in various forms.
Life skills: Effective communication, Critical thinking and friendship formation.
Subject Competences Language Competences Content Suggested Activities
e Uses tally marks to collect and | ¢ Counts objects or people e Tally marks e Counting tally marks
group data e Records e Grouping using tally marks
e Organizes data e Describe the graph e Pictographs e Drawing
e Displays data e Explains the graph. e Line graphs e Reading
e Interprets data e Bar graphs e Interpreting
e Displaying.
Assessment competences:
1. Collects data from home and community
2. Displays data
3. Draws graphs
4. Describes and explains the graph$mw$, $mw$NCDC Primary Four Mathematics Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4_MATHEMATICS_SYLLABUS.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P4$mw$, 3, 9, $mw$9$mw$, $mw$Money$mw$, null, null, 16, null, $mw$TERM Ill
Theme 5: Measurement
Topic 1: Money (16 periods)
This topic should begin with revision of the work covered in P1-3. There should be very practical lessons with role play using the classroom shop.
Learners themselves should provide many of the items and they should suggest the price for each and list the items in English with their price. The
concept of profit and loss is introduced and these words in English used carefully and written in their dictionary.
Learning outcome(s)
The learner recognizes, describes and uses money in buying and selling
Life skills:
Problem solving. Logical thinking, creative thinking, effective communication.
Subject Competences Language Competences Content Suggested Activities
e Identifies coins and notes. e Describes different coins and e Uganda currency e Describing coins and notes.
notes
e Practices buying and selling e Role plays using money in e Buying and selling e Role playing using money
items English e Calculating
e Calculates simple profit and e Uses examples to describe e Profit and loss e Role playing buyer seller
loss understanding of profit and loss. e Giving examples of profit and loss
e Working out problems involving profit
and loss
Assessment competences:
1. Finds different ways of calculating a certain sum of money.
2. Identifies and uses in role play Uganda money
3. Shows understanding of profit and loss using role play,.$mw$, $mw$NCDC Primary Four Mathematics Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4_MATHEMATICS_SYLLABUS.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P4$mw$, 3, 10, $mw$10$mw$, $mw$Time$mw$, null, null, 16, null, $mw$Topic 2: Time (16 periods)
Revision of all the earlier work from P1-3 should be done at the start of this topic using real or model Clocks. There should be practical lessons
with learners making a weekly timetable for their homework and a monthly calendar for the classroom wall.
Learning outcome(s)
The learner appreciates and uses the concept of time in everyday life situations.
Life skills:
Accuracy, problem solving, creative thinking, effective communication and decisionmaking.
Subject Competences Language Competences Content Suggested Activities
e Uses different types of Clocks |e Tells time in both local language | e Telling time e Using real or model Clocks, the learner
to tell time and English. tells time
e Converts measures of time e Gives months of the year in e Conversion of units e Making a calendar showing the months of
e e.g. months to days English of time. the year
e Makes a weekly timetable in e Working out problems involving time.
his/her exercise book
Assessment competences:
1. Tells time using digital and analogue Clocks
2. Converts bigger units of time to small ones.$mw$, $mw$NCDC Primary Four Mathematics Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4_MATHEMATICS_SYLLABUS.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P4$mw$, 3, 11, $mw$11$mw$, $mw$Length, Mass, Capacity$mw$, null, null, 20, null, $mw$Topic 3: Length, Mass, Capacity (20 periods)
This topic is a very practical one with the learners doing the measuring themselves in groups. It is similar to a topic in science and it is important
that there is not too much repetition and that the lessons are taught in a similar way. At the start of the topic, the need for standard units should be
emphasized. This can be done using an experiment measuring length using different learner’s feet and so obtaining different measures. The units
and the instruments used should be revised for each of mass, length and capacity.
Learning outcome(s)
The learner uses standard measuring instruments and converts units of measure.
Life skills:
Accuracy, problem solving, creative thinking
Subject Competences Language Competences Content Suggested Activities
e Uses standard measuring e Expresses measurement of e Theuseofstandard |e In pairs using a standard instrument,
instruments to measure length length, mass and capacity in measuring measure the height of partner.
in m. cm. and mm, mass in kg English of different items. instruments to e Discovering which unit of measurement is
and g, capacity in] and ml. e Makes a table of the different measure accurately appropriate to use in different situations.
units of length, mass and length, mass and
capacity/volume and shows capacity.
their abbreviations.
Assessment competences:
1. Measures length and mass using correct instruments.
2. Relates the different measures in English for mass, length and capacity.
3. Uses the correct units of mass, length and capacity when solving problems.$mw$, $mw$NCDC Primary Four Mathematics Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4_MATHEMATICS_SYLLABUS.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P4$mw$, 3, 12, $mw$12$mw$, $mw$Equations without Letters$mw$, null, null, 8, null, $mw$Theme 6: Algebra
Topic 1: Equations without Letters (8 Periods)
This is an introduction to Algebra but without using letters for numbers. There has been similar work before. By now, the learners are more fluent
in their English and by the end of this topic should be able to change simple word problems into mathematical sentences and solve them.
The relationships between addition and subtraction and multiplication and division are also revised.
Learning outcome(s)
The learner solves simple mathematical problems in the form of equations with no letters.
Life skills:
Critical thinking, problem solving, logical creative thinking, effective communication
Language
Subject Competences Competences Content Suggested Activities
e Uses the relationships between addition e Reads and creates e Simple equations e Asking learners in pairs to solve
and subtraction and between simple equations without letters. equations like 4 +? = 13 and 7 x?
multiplication and division to solve without letters. e Using the four e =42 using addition and subtraction. Then
problems. operations. ask them to make up their own.
e Solves simple equations without letters e Writing many equivalent sentences using
e Changes simple word problems into the relationship between + and
simple equations without letters. e -and between x and +e.g.5 + 17 = 22 is
equivalent to 22-7=5
Assessment competences:
1. Solves simple equations without letters.
2. Forms equations without letters from simple word problems and solving them.
www.ncdc.go.ug$mw$, $mw$NCDC Primary Four Mathematics Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P4_MATHEMATICS_SYLLABUS.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P4$mw$, 1, 1, $mw$1$mw$, $mw$Location of Our District in Uganda$mw$, null, null, 16, null, $mw$TOPIC 1:  LOCATION OF OUR DISTRICT IN UGANDA (PERIODS 16)
General Background to the Topic
Learners need to know the name of their district, its location and size in relation to number of sub-counties, counties,
divisions/municipalities. Learners are not expected to memorize all the sub-counties, counties and divisions, but perhaps they should
know the neighbouring sub-counties and counties. Learners can find out this information through research and readings from atlases.
This topic will enable learners to relate what they studied in P.3 (the sub-county) to the district which is a more distant environment.
Teacher should bear in mind that counties are not part of the main administrative structure of the District. They are only integral
structures in some localities. Use of resource persons is very important in this topic.
Learning Outcomes:
 Demonstrates an understanding and use of map making and map reading skills to interpret information
 Explores and knows one’s immediate and distant environment and the interactions of human and other factors.
Skills and values /attitudes to be developed
Skills  Values/attitudes
 Effective communication   Appreciation
 Creative thinking   Cooperation
 Recording   Sharing
 Observation
 Interpretation


Subject Competence  Language Competence  Content  Suggested Activities
The learner;   The learner pronounces, reads  Revision of compass points.   Drawing and naming the compass
 Revises compass  and spells words related to the  Cardinal:  points (cardinal and semi cardinal)
points  four cardinal points (North,   North (N), East (E), South   Using body parts to locate different
East, South and West) and the  (S) and West (W)  places in the school compound.
four semi-cardinal points North  Semi cardinal   Using the sun and shadows to tell
East (NE), South East (SE),   North East (NE), South East
North West (NW), South West  the direction.
(SE), South West (SW)
(SW)  North West (NW)
  Locating his/her district on the
  Locates his/her district    Location of our district, sub-  map of Uganda.
on the map of Uganda  counties and counties    Naming the sub-counties, counties,
municipality.  and municipalities in the district.
  Drawing a map of the
district.
  Compares the size of    Size of our district    Naming the sub-counties and
his/her district with    Sub-counties  counties that make up our district
the neighbouring    Divisions/counties    Comparing the size of the district
districts.    Municipalities  with its neighbours.
  Measuring distance from
different points of the district
with a ruler.
  Compare those distances
  with the distances of neighbouring
districts.


Subject Competence  Language Competence  Content  Suggested Activities
  Describes the    The learner reads and    History of our district.    Asking elders and resource
history of his/her  writes simple sentences    The importance/purpose  personas about the history
district  related to the history of  of out district.  of the district.
the district e.g. Name,    Big population    Giving reports about the
when created, meaning    Size of the mother district  history of their district to
of the name, why it was    Request by the people.  the class.
formed, etc.
  Locates important    The learner reads and  -  Important places in    Visiting some important
places in his/her  writes simple sentences  our district - towns,  places
district  related to important  district headquarters,    Observing and recording
places in our district,  hospitals, health  down what is happening in
markets, police station,  centres markets,  these important places.
post office, district  churches/mosques    Giving reports on what they
headquarters, mosques,  and roads.  have observed.
towns, churches and    Model some of these
roads.  important places.
  Location of
headquarters of the
district.
Suggested competences for assessment
 Drawing the map of the district and writing the names of the main towns and other important places
 Naming the neighbouring districts.
 Naming the cardinal and semi-cardinal (ordinal) points of the compass and indicating their direction.
 Describing how to get to the main towns in the districts (Direction from school means of transport, main features on the way
(direction from school) main features on the way.

$mw$, $mw$NCDC Primary Four Social Studies Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/Primary-Four-Social-Studies-Syllabus-Book.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P4$mw$, 1, 2, $mw$2$mw$, $mw$Physical Features in Our District$mw$, null, null, 20, null, $mw$TOPIC 2:  PHYSICAL FEATURES IN OUR DISTRICT (PERIODS 20)
General Background to the Topic
The learners should explain what physical features are, locate them on the map of the district. Describe their importance and how they
affect people and other living things. Learners should explain and discuss the relationship the physical features, people and other living
things. This topic will also lead the learners to develop skills of using and caring for the physical features. It is important that learners are
given opportunity to examine any local feature and talking to people living around it. Learners should realize that physical features are
natural resources which people in the district use to earn a living.
Learning Outcome:
 Explores, understands and appreciates the value of his/her immediate and distant environment for better health and harmonious
living.
Skills and values /attitudes to be developed
Skills  Values/Attitudes
 Describing   Caring
 Inquiry   Appreciation
 Drawing   Sharing
 Observation   Cooperation
 Creativity
 Critical thinking
 Effective Communication


Subject Competence  Language Competence  Content  Suggested Activities
The learner;  The learner:  Location of physical features    Locating main physical
Locates main physical   Pronounces words related to the  in our district  features on the map of the
features in our district  physical features in the district.  - rivers  district.
 Writes and reads simple sentences  - lakes and dams    Drawing the map of the
related to the physical features  - hills  district and showing main
- mountains  physical features.
- valleys    Visiting some of these
- rift valleys
physical features in the
- plains
neighbourhood  and
observe them.
 Uses of physical    Visiting different
 Explains the uses    Reads and writes sentences related
features  physical features.
and dangers of  to uses and dangers caused by
different physical features e.g.   Dangers of different    Listening to the resource
different physical  physical features.
growing food, growing cash crops,  person and retelling stories
features
homes of many living things,  about physical features.
Usage    Composing songs and
landslides. etc.
  Fishing, stones,  rhymes about the uses and
source of water,  dangers  of  physical
minerals.  features.
  Discussing the uses of
Dangers  these physical features in
  Landslides, harbor  groups.
bad people, floods    Identifying solutions for
 Suggests ways of  Writes and reads guided
compositions on ways of caring for    Caring for physical  dangers caused by physical
caring for physical  features
features  the physical features e.g. protecting  features.
water sources such as lakes, rivers,  -  Avoid pouring dirty    Clearing areas leading to
ponds and wells.  things, into lakes and  the water source and
rivers.  around the water sources.
-  Using physical    Discussing better methods
features carefully.  of quarrying stones and
Covering with soil areas  sand.


Subject Competence  Language Competence  Content  Suggested Activities
where bricks have been    Discussing with parents on
made and where sand  how to care for physical
has been dug out.  features.
- - Plant crops that    Practicing ways of caring for
keep water within  physical features in their
the features.  mmunity.
Suggested competences for assessment
  Discussing the importance of physical features.
  Identifying and practicing ways of caring for the physical features.
  Identifying dangers caused by physical features.
  Suggesting solutions to dangers caused by physical features.


TERM II$mw$, $mw$NCDC Primary Four Social Studies Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/Primary-Four-Social-Studies-Syllabus-Book.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P4$mw$, 2, 3, $mw$3$mw$, $mw$Vegetation in Our District$mw$, null, null, 25, null, $mw$TOPIC 3: VEGETATION IN OUR DISTRICT (25 PERIODS)
General Background to the topic
This topic introduces learners to the land cover called vegetation. In the process of learning about vegetation around their school and
district, learners will be given an opportunity to visit, study and identify different types of vegetation, their importance to people and
other living things. In addition, learners should be helped and supported to develop skills of caring and preserving vegetation to benefit
people and animals.
Learning Outcomes
The learner;
 Understands and appreciates the value of vegetation for better living.
 Plants, cares and uses of different types of vegetation correctly.
Skills and values/attitudes to be developed.
Skills  Values/Attitudes
 Description   Caring
 Inquiry   Appreciating
 Drawing   Sharing
 Observation   Cooperating
 Creativity
 Critical thinking
 Effective Communication


Subject competence  Language competence  Content  Suggested activities
The learner:   Pronounces, reads and   Each group different   Visiting different
 Identifies natural  writes words and  kinds of vegetation.  vegetation areas near
and planted  structures related to   Examples of vegetation:  the school.
vegetation.  types of vegetation.  - Forests   Comparing the
- Swamps  natural and
- Shrubs  planted forests.
- Grass
- Crops.
 Demonstrates correct   Pronounces, reads and   Uses of vegetation:   Identifying the uses
usage of vegetation.  writes words and  - Source of herbs for medicine  of different types of
structure related to the  - Source of firewood  vegetation to people
usage of vegetation  - Source of food  and other living
- Provides oxygen  things
- Supports in rain formation   Making crafts like
- Controls soil erosion and  mats, carpets
wind   Printing designs
- Improves soil fertility   Making an experiment
- For beauty.  on how plants support
 Identifies activities  in the formation of
 Pronounces, reads and   How people affect vegetation:  rainfall.
that people do  writes words and
which  affect  - Burning bushes   Identifying areas at
structures related to  - Over cultivation  school and at home
vegetation.  people’s activities that  - Over grazing  where vegetation has
affect vegetation  - Deforestation  been destroyed by
- Making bricks  peoples activities.
- Construction of roads   Planting trees and
- Building houses for  grass in school
settlement and industries  compound and at
home


Subject competence  Language competence  Content  Suggested activities
- Clearing bushes and forests   Making nursery beds
for crop growing.  for tree seedlings.
 Identifies ways of   Caring for the vegetation:   Trimming fences,
 Pronounces, reads,
caring  for the  - Watering them.  flowers and trees.
spells and writes words
vegetation.  - Add manure   Slashing compound at
and structures
connected to caring for  - Trimming them  school and home.
vegetation.
Suggested competences for assessment:
 Naming three uses of vegetation.
 Identifying three ways of caring for vegetation in the school compound.
 Giving two reasons as to why vegetation should be cared for.
 Practicing ways of caring for the vegetation. (Planting trees, flowers, shrubs sand hedges).
 Identifying three plants which provide medicine, plant them at home and care for them.
 Identifying dangerous plants which harm people and other living things.
 Naming three different animals which stay in;
(i) forests
(ii) swamps
(iii) grass.
 Reading and writing words and sentences related to:
(i) types of vegetation
(ii) importance and uses of vegetation
(iii) caring for vegetation.

$mw$, $mw$NCDC Primary Four Social Studies Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/Primary-Four-Social-Studies-Syllabus-Book.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P4$mw$, 2, 4, $mw$4$mw$, $mw$People in Our District$mw$, null, null, 15, null, $mw$TOPIC 4:  PEOPLE IN OUR DISTRICT (15 PERIODS)
General Background to the Topic
The environment is made up of two components that is the physical and social environments. People and what they make constitute
the social environment. The learners should know the major tribes in the district and the number of people found there. This topic is
meant to help learners study about the people found in their districts, their activities as well as social and political organization.
Learners should also know how their district develops and what social activities are carried out in the district.
Learning Outcomes
The learner:
 Promotes and practices desirable values in the society and shows respect for his/her own culture and for others.
 Understands the importance of independence among people within the district and other districts.
Skills and values /attitudes to be developed
Skills  Values/Attitudes
 Effective communication   Cooperation
 Self awareness   Respect for him/her self and others
 Appreciation
 Love


Subject Competence  Language Competence  Content  Suggested Activities
 The learner explains the   Pronounces, reads and   Origin of the people in our   Inquiring about the origin of
origin of the people in our  writes words and sentences  district.  clans in the district.
district  related to the origin of the  - Legends of some tribes.   Telling the common legends
people in our district.  - Tribes found in our  e.g. the story of Mundu and
district  Sera in Bugisu. The story of
- Clans that form tribes of  Labong and Gipir in Luo
people  speaking areas. The story of
 Causes of immigration  Kintu and Nambi in Buganda.
- search of water, food   Discussing the causes of
and pasture  immigration into and out of
- looking for jobs.  our district.
- epidemics
- draughts
- running away from
conflicts
search for fertile soils for
crop growing.
 Identifies factors that   Pronounces, reads and   Factors influencing   Discussing with parents why
determine settlement  writes words, structures and  settlement patterns in our  some places have more
patterns in the district  sentences related to the  district include:  people than others (Report
today.  factors that determine  - soil fertility  the findings to class).
settlement patterns in the  - enough and reliable   Writing down factors
district.  rainfall  contributing to people’s
- trade  settlement patterns. (Children
- jobs  display their work in class).
- enough food
- good security/peace
- availability of social
services like education,
water, trade, good
roads,roads, health
care and others.


Subject Competence  Language Competence  Content  Suggested Activities
 Discusses various types of  Pronounces, reads and   Types of work :   Modeling and weaving
work done by people in  writes words and sentences  - fishing  different things made by
our district.  related to the types of work  - farming  people in their locality, e.g.
done by people in our  - pottery  pots, mats, baskets.
district.  - brick laying   Displaying craft work in SST
- craft working  corner.
- trading
 Preparing gardens and
- teaching
planting crops in the school
- office work
garden.
 Identifies problems faced   Reads and writes words and   Problems faced:   Discussing problems faced by
by people as they carry  sentences related to  - insecurity/wars  people when carrying out
on their work.  problems people face as they  - diseases of animals and  their work.
carry out their work.  birds   Inquiring from community
- poor people’s health  members problems faced by
- poor transport  people doing various types of
- poor roads  work.
- lack of knowledge and
technical skills.
- weather changes
- laziness of the people
- poverty
- unstable prices of
commodities
- thieves


Subject Competence  Language Competence  Content  Suggested Activities
 Identifies social activities   Spells, reads and writes   Types of social activities: in   Demonstrating some of the
people engage in.  words and sentences related  our district  social activities.
o social activities.   Introduction in marriages   Discussing the importance of
 Weddings  social activities to the people
 Naming of children   Reciting rhymes on some
 Circumcision  social activities.
 Singing songs on some social
activities (according to the
locality).
 Participating during any social
activity in the community.
 Discusses the importance   Reads and writes words and    Importance of social   Singing cultural songs
of social activities.  sentences related to  activities.  connected to work and social
importance of social  - They keep different  activities.
activities.  families together.   Cultural fashion show.
- They promote, culture,
e.g. language,
feeding, dressing.
- Unite people.
- They promote
acceptable behaviour.
- Promoting working
together
- Strengthen family clan
ties and norms.
 Explains factors   Reads and writes words and  -  Factors contributing to   Listing down ways of how
contributing to people’s  sentences related to factors  peoples way of life.  their parents/guardians get
way of life  contributing to people’s way  -  work  money to meet family needs.
of life.  -  availability of food  Identifying ways of how
-  security  learners contribute to family
-  education  income.
-  diseases   Participating in cleaning old
-  unemployment  people’s homes in their
-  poverty  community.


Subject Competence  Language Competence  Content  Suggested Activities
- trade
- transport
- communication
Suggested competences for assessment:
 Matching tribes and languages spoken in the district
 Describing the social and economic set up of the people in the district
 Identifying main factors that contribute to people’s quality of life.
 Explaining the effect of diseases on people’s quality of life in the district
 Suggesting ways of improving quality life among the people.


TERM III$mw$, $mw$NCDC Primary Four Social Studies Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/Primary-Four-Social-Studies-Syllabus-Book.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P4$mw$, 3, 5, $mw$5$mw$, $mw$Our Leaders in the District$mw$, null, null, 25, null, $mw$TOPIC 5:  OUR LEADERS IN THE DISTRICT (25 PERIODS)
General Background to the topic
This topic introduces learners to different groups of leaders in the district. It also shows the administrative structure of different leaders
which include political, civic, cultural religious and voluntary leaders. Some leaders are elected by people, appointed by government some
inherit leadership from their ancestral leaders and yet others volunteer to lead.
These leaders help to plan and organize people as they work.
Learning Outcomes
The learner;
 Understands the different groups of leaders in the district.
 Appreciates the roles of different leaders in the district.
 Demonstrates interest and willingness to participate in the democratic and civic processes in the district.
Skills and values /attitudes to be developed
Skills  Values/Attitudes
 Inquiry   Cooperation
 Classifying   Respect
 Drawing   Honesty
 Displaying   Tolerance
 Responsibility



Subject Competence  Language Competence  Content  Suggested Activities
The Learner;   Pronounces, reads, writes  Types of leaders in our   Grouping leaders in our district.
 Identifies different  and practices structures  district.  Describing and drawing the
groups of leaders in  related to different groups  Political leaders:  political and civic administrative
the district  of leaders in the district.  LC1 – LC 5, RDC,  structures.
District Internal   Role playing an L.C I meeting
Security Officer   Identifying names of leaders in
(DISO)  our district.
 Civic leaders:   Role playing election
CAO, District  procedures.
Health Officer,   Singing patriotic songs.
District   Drawing election posters.
Agricultural   Modeling a ballot paper.
Officer,   Demonstrating campaigning to
Magistrates,  be prefects.
District Police
Commander.
 Religious
Leaders: Bishops,
Priests,
Reverends,
Sheiks, Pastors
and Khadis.
 Voluntary leaders:
Scouts, Guides, All
leaders of NGOs.,
UWESO, TASO, The Red
Cross etc
 Describes how leaders    
How leaders are
are chosen in the
chosen n Our district
district.
- By election
- By appointment
- Through inheritance.


Subject Competence  Language Competence  Content  Suggested Activities
- By volunteering
 Identifies qualities of a   Pronounces, reads, writes  Qualities of a good leader   Brainstorming on qualities of a good
good leader and roles  and practices structures  - Ability/able  leader.
of different leaders in  related to qualities of a  - Kindness   Telling a story on how she helped
the district.  good leader  - Respectful  someone in a problem.
- Knowledgeable   Discussing the roles of different
- Approachable  leaders.
- Responsible   Role – play an L.C V Council meeting.
- Tolerant   Listening to a resource person on
- Obedient
roles of cultural leaders, Civic and
- Careful
political
- Hardworking
- Cooperative   Listing down roles of different
- Exemplary  leaders in the district.
- Confident   Matching the leaders with their
correct roles.
 Identifies the rights and   Pronounces, reads, writes   Rights and   Listing children’s rights.
responsibilities of the  and practices structures  responsibilities of people   Identifying people who provide
people in our district  related to peoples rights  in our district:  services related to these rights.
and responsibilities.  Rights of the people in our   Singing songs of appreciation to the
District.  people who provide these rights.
- Life, food, Education,   Making posters of people who abuse
security  their rights and display their work in
- Right to medical care.  class and compound
 Making campaign against people
(ii) Responsibilities of  who abuse peoples’ rights in the
people in our  school and neighborhood.
district:   Discussing in groups the
Obeying laws  responsibilities people do in their
Participating in  localities to provide the basic needs.
community work, Doing   Reporting the discussed
Productive activities,  responsibilities to class
Caring for the sick,,   Writing class rules for them to follow.
going to school.


Subject Competence  Language Competence  Content  Suggested Activities
- Participating in making
laws.
- Maintaining proper
sanitation.
- Helping and caring for
others.

Suggested competences for assessment
  Encouraging class – leaders to observe how the class members are following the class rules.
  Class leaders guiding some class members who have not followed the class rules.
  Class leaders appreciating some class members who have followed the class rules.

$mw$, $mw$NCDC Primary Four Social Studies Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/Primary-Four-Social-Studies-Syllabus-Book.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P4$mw$, 3, 6, $mw$6$mw$, $mw$How to Meet People’s Needs in Our District$mw$, null, null, 25, null, $mw$TOPIC 6: HOW TO MEET PEOPLE’S NEEDS IN OUR DISTRICT (25 PERIODS)
General Background to the topic
In Primary Three,, the learner was briefly introduced to different types of social services, problems met in providing the services and the
suggested solutions to those problems at the sub – county.
The topic is intended to expand the learners’ knowledge on social services provided by the government. Government has the
responsibility of providing social services to the people for example Education, medical care, security, transport, road maintenance,
water supply, electricity, housing, and banking.
There are some people who are allowed by the government to provide social services on its behalf. Such people are religious groups,
private medical practitioners and business people.
Learning Outcomes
The learner;
 Identifies people who provide social services in the district.
 Appreciates the value of different social services in the district.
 Suggests the solutions to the problems met in providing the social services.
Skills and values /attitudes to be developed
Skills  Values/Attitudes
 Effective communication   Appreciation
 Inquiry   Care
 Creativity   Love
 Observation   Cooperation
 Sharing



  
Subject Competence  Language Competence  Content  Suggested Activities
Learner;   Pronounces, reads, writes   Explain what social   Practicing safe ways of crossing roads.
 Identifies the  and practices structures  services are.   Cleaning roads leading to their schools
different social  related to social services   Types of social services  and homes
services provided to  provided to meet  used to meet people’s   Explaining different ways how
meet people’s needs  people’s needs.  needs in our district.  government provides safe and clean
in our district.    - Education service  water.
  - Medical service   Visiting the markets to observe how
- Security service  people solve their needs in the market.
- Transport service   Drawing different social service centres.
- Water service   Listening to a resource person from
- Electricity service
police on their roles.
- Housing service

- Road maintenance
- Banking
- Postal and
communication like
telephones, faxes, E-mail
and the websites.

 Classifies different   Pronounces reads   People who provide social   Listing people who provide services to
groups of people  writes and practices  services in our district.  people in the district.
who provide social  words and structures  - Local leaders  Role playing in groups: different
services to meet  related to the people  - Teachers  social service providers for
people’s needs  who provide social  - Doctors  example: police, doctors, farmers,
services in the district.  - Veterinary Officers  shopkeepers, bankers, Teachers.
- Nurses   - Matching the social service providers
- Police officers  with the services they provide.
- Farmers
- Drivers
- Carpenters
- Bankers
- Chiefs
- Parents


Subject Competence  Language Competence  Content  Suggested Activities
- Shopkeepers
- Army officers
 Identifies problems   Pronounces, reads,   Problems in meeting   Identifying problems service providers
the district meets  writes and practices  people’s needs in our  meet.
when providing  structures related to  district.   Discussing and suggesting solutions for
social services.  problems met in  - Poverty  problems.
providing social services  - Bad weather   Composing songs, rhymes, poems and
- Shortage of food  talk shows against these bad practices
- Theft  that affect service provision to the
- Corruption  people.
- Irresponsibility/not caring
- Laziness
- Idleness.
- High population
- Poor attitude to work
 Suggests solutions   Pronounces, reads    Suggested   Identifying solutions to the
to problems  writes and practices  solutions to  problems.
identified  words and structures  problems   Discussing ways and means of
related to solutions of  identified.  reducing poverty
the problems identified.  -  Creating employment   Planting and caring for short term
opportunities  crops.
especially for young   Drawing posters on how to increase
people.  food production.
Providing education on
methods of producing
more quality food.
-  Providing medical services
-  Controlling
population
growing.
-  Introducing group farming.
 Identifies the social   Pronounces, reads,    Caring for social   Identifying ways of caring for the social
services centres in  writes words and  service centres.  service centres.


Subject Competence  Language Competence  Content  Suggested Activities
the district  structures related to  Ǧ Respecting people who   Suggesting things which destroy our
social service centres.  care for social service  social service centres.
centres.   Discussing ways of controlling things
Ǧ Cleaning social service  which destroy our social service
centres.  centres.
Ǧ Mobilizing   Arranging for a speech day for the
communities  on  parents and the community on how to
proper use of social  care for the social service centres.
service centres.
Ǧ Showing love for social
service centres.

Suggested competences for assessment
 Participating in caring for their school environment, classroom, latrines, compound.
 Organizing class members to clean some elderly people’s homes
 Maintaining a spring well in their community.



www.ncdc.go.ug$mw$, $mw$NCDC Primary Four Social Studies Syllabus$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/Primary-Four-Social-Studies-Syllabus-Book.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P5$mw$, 1, 1, $mw$1$mw$, $mw$Vehicle Repair and Maintenance$mw$, null, $mw$Parts of a Vehicle; Equipment used in vehicle Repair$mw$, 23, null, $mw$TOPIC 1:  VEHICLE REPAIR AND MAINTENANCE  23 periods
General background
This topic will enable learners to develop knowledge of crucial vehicle parts and identify tools required in vehicle repair and maintenance.
Through this topic, learners will also be helped to develop appropriate language related to vehicle repair and maintenance. It is hoped
that through the various suggested activities, learners will appreciate the need to have well maintained vehicles which may in turn reduce
accidents caused by vehicles in dangerous mechanical condition.
Learning outcome
The learner is able to use appropriate vocabulary related to vehicle repair and maintenance.
Life skills and indicators
•  Problem-solving
Ǧ Taking a decision
Ǧ Making a choice
•
Ǧ  Using persuasive language
Ǧ  Making requests
•
Ǧ  Making a choice
Ǧ  Asking questions
•
Ǧ  Appreciation
Ǧ  Trust
Ǧ  Patience
Sub-topic 1A: Parts of a Vehicle
Competences  Content  Suggested Activities
The leaner:  Vocabulary
• Uses the given  Engine, tyre, steering, wheel, windscreen, driving  •  Identifying common parts of a
vocabulary to construct  mirror, boot, seat belt, seats, wiper, head lamp,  vehicle.
oral sentences with  indicators, spokes, chain, mud guard, carrier,  •  Describing parts of a vehicle.
proper pronunciation.  saddle, reflector, brakes, bell, peddle, handle bar.  •  Constructs sentences about
parts of a vehicle.
Grammar  •  Creating stories about parts of
Use of present perfect  a vehicle.
•  Uses the present perfect  tense. Use ‘has’ and
‘have’  •  Using vocabulary and
tense to make  structures.
Use of ‘must’ and
sentences.  mustn’t.  •  Reading and writing texts
about parts of a vehicle.
Structures  •  Drawing and labelling pictures
…must …  to illustrate parts of a vehicle.
•  Constructs sentences  e.g: You must repair your vehicle.
…mustn’t drive …  •  Spelling words correctly.
using “must” and
‘mustn’t; “has” and  e.g: You mustn’t drive with flat tyres.
… has …
“have”.
e.g: Ogule has bought new tyres for his car.
… have …
e.g. The children have broken the wind screen of
Mr. Kasozi’s car.
Sub-topic 1B: Equipment used in vehicle Repair
Competences  Content  Suggested Activities
The learner:  Vocabulary
• Makes sentences using  Tool box, spanner, screw driver, pliers, hammer,  •  Reading and writing text on
the vocabulary related to  file, car jack, saw, grease, oil, sand paper, tester,  equipment used in vehicle
vehicle repair and  wire.  repair and maintenance.
maintenance.  •  Identifying and describing
Grammar  equipment used in vehicle
•  Uses conditionals “if”  Conditionals (if)  repair and maintenance.
and structures to  •  Conducting conversations on
construct sentences with  Structures
equipment used in vehicle
conditionals.  If …
repair and maintenance.
e.g. If I want to remove a tyre, I will use a car
•  Asking and answering
•  Completes the given  jack.
questions about equipment
vocabulary and  … if …
used in vehicle repair and
structures.  e.g. I will buy a spanner tomorrow if I go to town.
maintenance.
•  Constructs their own  … in order to …
•  Spelling words correctly.
structures using  Kirya used a pair of pliers in order to cut the wire.
conditionals “if” and “in  Review this sentence. Not the best, e.g. could try
order”.  e.g.: In order to get the job done well, you may
have to use pliers to cut the wire…..
Suggested Competences for Assessment
The learner:
• Uses vocabulary related to vehicle repair and maintenance orally.
• Reads texts and answers questions on vehicle repair and maintenance.
• Writes texts about vehicle repair and maintenance.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P5$mw$, 1, 2, $mw$2$mw$, $mw$Print Media$mw$, null, null, 16, null, $mw$TOPIC 2: PRINT MEDIA  16 PERIODS
General Background
This topic is intended to provide learners with adequate language to deal with all forms of print media. It will equip them with adequate
knowledge and skills to read newspapers, magazines, pamphlets, brochures, and so on.
Learning Outcomes
The learner is able to use adequate vocabulary used in the print media and shows the desire to read and write articles in the print media.
Life Skills and Indicators
•  Effective communication
Ǧ Fluency
Ǧ Confidence
Ǧ Accuracy
•  Critical thinking
Ǧ Responding to questions appropriately.
Ǧ Analysing statements.
Ǧ Making the best use of the information you have.
•  Creative thinking
Ǧ  Initiating new ideas
Ǧ  Logical reasoning
Ǧ  Finding different ways of doing things.
•  Values
Ǧ Responsibility  Ǧ Sharing
Ǧ Co-operation  Ǧ Appreciation
Competences  Content  Suggested Activities
The learner:  Vocabulary
• Uses the given vocabulary in  Cartoon, puzzle, story, news, announcement,  •  Talking about different items
sentences.  advertisement, newspaper, magazine, back  related to print media.
page, front page, reporter, article, editorial,  •  Reading different texts related
•  Constructs sentences using  columnist, editor, journalist, column, crossword,  to print media.
the appropriate structures.  media, brochure, pullout, newsletter.  •  Writing articles, adverts and
stories.
Grammar  •  Asking and answering questions
Uses articles, relative pronouns and  Use of articles: a, the, an. Relative pronouns.  in past simple and future tense.
appropriate tenses in constructing  Tenses: past, simple, future.  •  Spelling words correctly.
sentences.
Structures
The … which …
e.g. The article which appeared in the
newspaper last week was sad.
… an…
e.g: The journalist wrote an interesting story
about elections.
… a…
e.g. Mpung is a good columnist.
… will …
e.g: The advertisement on games and sports
will be in the newspapers next week.
Suggested Competences for Assessment
The learner:
• Listens to and makes oral comments about the print media.
• Reads and reports on various print media.
• Writes articles on various issues.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P5$mw$, 1, 3, $mw$3$mw$, $mw$Travelling$mw$, null, null, 15, null, $mw$TOPIC 3:  TRAVELLING  15 periods
General Background
This topic is intended to make learners use language related to travelling. It will enable learners build on knowledge acquired in P.4 under
the topic “Giving Direction”. Learners will develop vocabulary, structures and skills related to travelling.
Learning Outcome
The learner is able to use a range of vocabulary and appropriate grammatical structures related to travelling.
Life skills and Indicators
•  Effective communication
Ǧ Articulation
Ǧ Audibility
Ǧ Confidence
•  Assertiveness
Ǧ Being open
Ǧ Expressing ones point of view
Ǧ Standing in for one’s right
•  Decision-making
Ǧ Making choice
Ǧ Telling consequences of their choices
•  Values
Ǧ Responsibility
Ǧ Keeping time
Ǧ Respect
Competences  Content  Suggested Activities
The learner:  Vocabulary
• Describes different means of travel  Further, about, fare, conductor, ticket,  •  Acting dialogues on travelling.
using the given vocabulary.  seat, cycle, speed, fast, reduce, arrive,  •  Reading texts on travelling.
reach, leave, departure, destination,  •  Asking and answering questions on
•  Uses the vocabulary and grammar  luggage, passenger, travel, taxi, coach,  travel charts.
given to construct sentences using  by.  •  Writing imaginative compositions on
proper adverts and tenses.  travelling.
Grammar  •  Spelling words correctly.
Constructs own structures using the given  • Adverbs.
grammar.  • Past continuous tense.
• Past simple tense.
Structures
… while …
e.g. The conductor collected the fare
while the taxi was moving.
While …
e.g. While we were travelling, one of the
children started crying.
… often …
e.g. I often travel by bus to town.
Suggested Competences for Assessment
The learner:
• Listens to and comments about various travel reports.
• Confidently, talks about various means of travelling.
• Reads texts and answers questions on travelling.
• Writes simple texts on travelling.
TERM II$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P5$mw$, 2, 4, $mw$4$mw$, $mw$Letter Writing$mw$, null, null, 10, null, $mw$TOPIC 4:  LETTER WRITING  10 periods
General Background
This topic will enable learners to develop knowledge and skills of writing personal letters. It builds on what was handled in the previous
topic print media. It lays a foundation for formal writing which is to be handled in P.7.
Learning Outcome
The learner is able to write a variety of personal letters such as seasonal greetings and invitations.
Life skills and Indicators
•  Effective communication
Ǧ Logical presentation of ideas
Ǧ Accuracy
•  Creative thinking
Ǧ Logical reasoning
Ǧ Innovativeness
•  Critical thinking
Ǧ  Selecting and evaluating information.
Ǧ  Making best use of the information you have.
Ǧ  Analyzing statements.
•  Values
Ǧ Love
Ǧ Appreciation
Ǧ Friendliness
Competences  Content  Suggested Activities
The learner:  Vocabulary
• Identifies components of  Invite, letter, envelope, address, card, occasion, party,  •  Asking and answering
a personal letter using  guest, host, hostess, ceremony, affectionate, sincerely,  questions on personal
the given vocabulary.  yours, dear, sender, receiver, writer, friend, reply.  letters.
•  Reading personal letters.
•  Completes sentences  Grammar  •  Writing personal letters.
using the given  • Interjections.  •  Spelling words correctly.
structures.  • Punctuation.  •  Reading texts related to
• Personal pronouns.  letter writing.
•  Writes letters using the  •  Writing personal letters.
acceptable grammar  Structure
rules.  E.g. Hullo, my friend.
… would …
E.g. He would come to our party if we invited him. Would...?
E.g. Would you write a letter to your mother if she was sick?
… could…
E.g. Maria could write a letter inviting Maggy to a birthday
party.
Could …?
e.g: Could he reply that letter immediately?
Suggested Competences for Assessment
The learner:
• Uses oral expressions connected to letter writing.
• Reads and answers questions on letters.
• Write personal letters using appropriate language.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P5$mw$, 2, 5, $mw$5$mw$, $mw$Communication$mw$, null, $mw$The Post Office; The Telephone; The Internet$mw$, 74, null, $mw$TOPIC 5: COMMUNICATION  74 periods
General Background
This topic will enable learners to develop the knowledge and skills of giving and receiving information in order to enable them interact or
communicate with others freely. The topic also consolidates knowledge and skills acquired in the previous topics.
Learning Outcome
The learner is able to apply knowledge and skills acquired to communicate effectively using the post office, telephone and email.
Life Skills and Indicators
•  Effective communication
Ǧ Clarity
Ǧ Accuracy
Ǧ Logically
•  Critical thinking
Ǧ Responding to questions appropriately.
Ǧ Taking decisions.
Ǧ Making best use of the available information.
•  Values
Ǧ Co-operation
Ǧ Appreciation
Ǧ Friendliness
Ǧ Care
Sub-Topic 5A: The Post Office
      
The learner:  Vocabulary
• Uses given vocabulary in sentence  Post, stamp, letter box, directory,,  •  Role playing posting and
construction.  package, money order, private box,  receiving mail.
• Writes sentences using the future  parcel, telegram, mail, aerogram, post  •  Reading texts related to post
tense and conjunctions appropriately.  office, box, box rental, letter slot, post  office.
• Constructs own sentences using the  office, registered letter.  •  Writing compositions on post
given structures as examples.  office.
• Completes the given structures.  Grammar  •  Spelling words correctly.
• Future tense.
• Conjunctions.
Structures
… either … or …
E.g. Sarah will either send a letter or
send a telegram.
… might …
e.g. She might receive her parcel this
evening.
… unless …
e.g. Your letter will not be posted unless
you fix a postage stamp.
Unless ….
e.g. Unless you pay for your box rental, it
will be closed.
Sub-Topic 5B: The Telephone
      
The learner:  Vocabulary
• Uses the given vocabulary in  Telephone, mobile telephone, teleface,  •  Role playing telephone activities
constructing sentences.  airtime, landline, fixed line, receiver,  •  Demonstrating how to use a
• Constructs sentences using the  handset, network mast, toxins, telephone  telephone.
appropriate tenses.  directory, dial, airtime, airtime card, call,  •  Reading texts about using a
• Completes the given structures.  subscriber’s identification module (sim)  telephone.
• Constructs own sentences basing on  card, load.  •  Asking and answering questions
the given structures.  on telephone.
Grammar  •  Writing texts related to
• Past simple tense.  telephone.
• Present simple tense.  •  Spelling words correctly.
Structures
… enough … to
e.g. She did not enough have airtime to
make a call.
… need to …
E.g: You need to fix a landline at home.
… needn’t to …
E.g. You needn’t own two telephones.
Sub-topic 5C: The Internet
      
The learner:  Vocabulary
• Uses the given vocabulary in  E. mail, website, delete, save, open, scroll, folder,  •  Acting dialogues and
sentences.  surfing, computer, internet café, service fee, virus,  conversations on using
• Uses the past simple and  google, yahoo, search, page, access, sign in, sign  the internet.
appropriate conjunctions, and  out, log, internet explore, search engine.  •  Reading e-mail
interrogatives in sentences.  messages.
• Completes the given  Grammar  •  Asking and answering
structures.  • Past simple.  questions
• Conjunctions.  •  Writing e-mail messages
• Interrogative, pronoun (who, what, which).  •  Spelling words correctly
Structures
… too.. to …
e.g The internet café was too congested to sit in.
… in order to …
e.g I opened the website in order to access my e- mail.
… so as …
e.g He logged onto yahoo so as to surf news.
The learner:
• Listens and responds to various expressions on communication.
• Reads texts related to the forms of communication.
• Writes texts using language related to communication.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P5$mw$, 2, 6, $mw$6$mw$, $mw$Culture$mw$, null, $mw$Nationalities; Languages$mw$, 29, null, $mw$TOPIC 6: CULTURE  29 periods
General Background
This topic will build on what was covered in P.3 (Theme 9: Culture and Gender in Our Sub County). It will provide learners with an
opportunity to learn and appreciate other people’s cultures. It will also enable the learners develop vocabulary and structures related to
culture.
Learning Outcome
The learner is able to develop knowledge on and be able to appreciate, different cultures.
Life Skills and Indicators
•  Self- awareness.
Ǧ Self-identification
Ǧ Talking about one’s culture
•  Friendship formation
Ǧ Use of polite language
Ǧ Working in groups
•  Assertiveness
Ǧ Being open
Ǧ Giving reasons for action
Ǧ Listening and valuing others
•  Values
Ǧ  Respect
Ǧ  Love
Ǧ  Co-operation
Sub-topic 6A: Nationalities
      
The learner:  Vocabulary
• Uses the vocabulary in  Ugandan, Tanzanian, Kenyan, Rwandese,  •  Acting situational games
sentences.  Sudanese, German, French, English, Scottish,  related to nationalities
•  American, Brazilian, Chinese, Indian, Japanese.  •  Reading and answering
• Uses adjectives and  questions on nationalities.
prepositions in constructing  Grammar  •  Writing guided composition
sentences.  Adjectives.  on nationalities.
•  Prepositions.
•  Completing sentences on
• Constructs own sentences  nationalities.
Structure
using the given grammar.  •  Spelling words correctly.
I am a …
e.g. I am a Chinese.
… not a … but …
e.g. He is not a Ugandan but a Kenyan.
e.g. Egyptians come from Egypt.
…….come from…….
e.g. Egyptians come from Egypt.
Sub-topic 6B: Languages
      
The learner:  Vocabulary
• Uses the vocabulary  Luganda, Lumasaba, Runyankitura,  •  Acting dialogues and conversations related
appropriately in sentences.  Luo, Iteso, Kiswahili, French, English,  to languages.
• Uses nouns, the passive voice  German, Latin, Chinese, Ibo, lingala,  •  Asks and answers questions related to
and conditionals (if 2) in  Kinyanwanda.  languages.
sentence construction.  •  Reading different texts related to
•  Constructs own sentences  Grammar  languages
using the given grammar.  • Nouns.  •  Writing imaginative composition.
• Passive voice.  •  Writing sentence transformations.
• Conditionals (if 2).  •  Spelling words correctly.
•  Competing the structures.
Structures
… because …
e.g. She speaks Lugishu because
she comes from Bugishu.
Sentence transformation
e.g. People in England speak
English.
English is spoken in England. If …
would …
If I were a Nigerian, I would be rich.
… would … if
Muyyobo would speak Spanish if she
was from Spain.
… as …
e.g. Kinyarwanda is for Rwandese as
Linganla is for Congolese.
•  Listens and responds to various cultural expressions.
•  Reads and reacts on various articles about culture.
•  Writes various texts on nationalities and languages.
TERM III$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P5$mw$, 3, 7, $mw$7$mw$, $mw$Peace and Security$mw$, null, null, 15, null, $mw$TOPIC 7:  PEACE AND SECURITY  15 periods
General background
This topic will enable learners to develop vocabulary related to peace and security. It will enable them acquire appropriate language
necessary for harmonious living.
Learning outcome
The learner is able to use the vocabulary and structures related to security and peace in real life situations.
Life skills and indicators
•  Non – violent conflict resolution.
Ǧ Resolving issues peacefully.  Ǧ  Assisting others to come to an understanding.
Ǧ Using appropriate language.  Ǧ  Reporting bad acts.
Ǧ Accepting defeat.
•  Negotiation
Ǧ  Temper control.  Ǧ  Requesting.
Ǧ  Using persuasive language.  Ǧ  Thanking.
Ǧ  Apologizing.
•  Interpersonal relationships
Ǧ Forgiving others.
Ǧ Interacting freely.
•  Values
Ǧ Appreciation
Ǧ Care
Ǧ Love
Ǧ Respect
      
The learner:  Vocabulary
• Constructs sentences  Peace, security, judge, magistrate, report,  •  Acting conversations and
using the given  statement, offense, offend, handcuff, crime, cell,  dialogues.
vocabulary.  arrest, court, police station, police post, army,  •  Reading stories.
• Uses conjunctions and the  barracks, case, court, witness, defense, gun,  •  Telling and retelling stories.
given tenses appropriately.  arrows.  •  Asking and answering questions.
• Uses the given structures  •  Writing guided compositions.
in sentence construction.  Grammar  •  Drawing scenes related to peace
• Constructs own structures  • Conjunctions.  and security.
using the given grammar.  • Past tense (simple). Present perfect tense.  •  Spelling words correctly.
Structures
… so … that …
e.g.: The village has so many thieves that there is
no peace.
… and …
e.g. The policeman arrested the murderer and
took him to court.
… has/have …
e.g. Okumu has given his statement to the police
… about …
e.g.: The witnesses have given their statements
about the case.
Suggested Competences for Assessment
•  Listens and reads stories about peace and security.
•  Reads texts about peace and security.
•  Writes/draws scenes about peace and security.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P5$mw$, 3, 8, $mw$8$mw$, $mw$Services (Banking)$mw$, null, null, 16, null, $mw$TOPIC 8: SERVICES (BANKING)  16 periods
General Background
This topic will build on what was covered in P.3 (Theme 7 under Managing Resources). It will enable learners develop the basic
language and skills related to banking which will be used in real life situations.
Learning Outcome
The learner is able to apply the knowledge and skills acquired in real life situations.
Life Skills and Indicators
•  Decision making
Ǧ Making choices  Ǧ  Coping with stress
Ǧ Asking questions  Ǧ  Being patient
Ǧ Giving instructions  Ǧ  Accepting advice
•  Negotiation
Ǧ  Requesting
Ǧ  Thanking
•  Values
Ǧ  Appreciation.  Ǧ  Endurance.
Ǧ  Patient.  Ǧ  Responsibility.
      
The learner:  Vocabulary
• Uses the given vocabulary in  Bank, bank manager, Pass-book, bank-book,  •  Describing process of banking
sentences.  teller deposit withdraw, credit, save, safe,  •  Role playing banking situations.
• Uses conjunctions and the  balance, account, bank statement, bounce,  •  Acting dialogues and
given tenses in sentences.  cheque forge, cashier, withdraw, form, deposit  conversations on banking.
form, ATM card, machine, cheque book,  •  Reading and interpreting
•  Completes sentences using  savings, account, money.  information related to banking.
the given structures.  Grammar  •  Writing and completing texts
•  Constructs own sentences  • Conjunctions.  spelling words correctly.
using the given grammar.  • Past simple tense.
• Future tense.
• Present simple tense.
Structures
Neither … nor …
e.g. Neither is he a Manager nor a cashier at
that bank
… neither … nor …
Wafula will neither withdraw nor deposit money
to day.
… as soon as …
E.g. The cashier gave Akello money as soon as
she presented the withdraw form.
As soon as …
E.g. As soon as Apio gave in the account
number, the bank manager told him his
balance.
Suggested Competences for Assessment
The learner:
• Uses vocabulary related to banking.
• Reads and answers questions related to banking.
• Writes texts related to banking.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P5$mw$, 1, 1, $mw$1$mw$, $mw$Keeping Poultry and Bees$mw$, null, null, null, null, $mw$Topic: Keeping Poultry and Bees
General Background
Keeping poultry and bees is a very important topic which helps learners to develop interest and basic skills for managing simple projects
like poultry and bee keeping for self-reliance. It is important to note that this topic will help learners to appreciate poultry and bee farming
as a business. This topic has been retained from the old syllabus.
Learning Outcome
-  The learner is able to know and use basic scientific knowledge and skills in the management of poultry and bees.
          
The learner:
• Identifies different types  •  Names the different  •  Types of poultry  •  Naming types of poultry.
of poultry.  types of poultry.  (chicken, turkey, guinea  •  Describing the different
• Describes the external  •  Labels with correct  fowls, ducks, pigeons).  types of poultry.
parts of a domestic fowl.  spelling a diagram  • External features of a  •  Drawing the external
• Identifies the different  showing the external  domestic fowl (male and  structure of a hen.
types of chicken.  parts of a domestic  female)  •  Labelling the different
• Describes the breeds of  fowl.  Ǧ comb, beak, wing, legs,  parts of a hen.
chicken.  •  Correctly reads words  feathers, claws, wattle,  •  Naming different types of
• Explains the uses of  scales
and sentences on  chicken.
poultry.  • Types of chicken
poultry.  •  Describing breeds of
Ǧ broilers
• Describes the systems  •  Listens to stories about  chicken.
Ǧ layers
of keeping poultry:  poultry farming as a  •  Explaining uses of poultry
• Breeds of chicken
chicken.  business.  farming.
• Explains how to manage  •  Recites rhymes about  •  Describing the systems of
•  Systems of keeping
a poultry farm.  poultry farming.  keeping poultry: chicken.
poultry (chicken)
          
•  Writes words,  Ǧ Free range, deep  •  Explaining how to manage
sentences and stories  litter, fold pen,  a poultry farm
about keeping chicken.  battery
•  Management of poultry:
chicken
•  Proper feeding,
housing, pest and
disease control and
treatment e.g. spraying
and vaccination.
•  Describes the life history  •  Spells the words  •  Types of bees  •  Naming different types of
of bees  correctly.  Ǧ drones, workers,  bees.
•  States the different  • Reads stories and  queen.  •  Describing the life history
•  Importance of bees to
types of bees.  poems about the  of bees.
plants and people.
•  States the importance of  importance of bee  Ǧ pollination, honey, bee  •  Drawing and labelling the
bees.  farming.  wax, propolis.  life cycle of bees.
•  Explains the condition  • Writes stories about bee  •  Conditions and reasons  •  Stating the importance of
and reasons for  farming.  for swarming  bees.
swarming.  • Draws and labels the  Ǧ leakage in the hive,  •  Discussing the conditions
life cycle of bees.  excessive heat,
•  Identifies the types of  and reasons for swarming.
attack by enemies,
bee hives.  bad smell, noise,  •  Identifying the types of bee
looking for a new  hives.
hive.  •  Describing the different
•  Types of hives  methods of harvesting
Ǧ Traditional bee hive  honey.
e.g. Kigezi, dug out
•  Spelling, reading and
log, tin,
Ǧ Modern bee hives  writing words, sentences
e.g. box hive, top bar  and stories about bee
hive.  farming.
          
•  Describes the different  •  Harvesting honeyǦ
methods of harvesting  Ǧ Traditional and modern
honey.  methods
•  Explains the importance  •  Bee farming as a
of bee farming as a  business0.
business.  •  ǦMoney, food, candles,
plastics, employment.
     
•  Effective communication.  •  Responsibility  •  Name the different types of
•  Critical thinking.  •  Care  poultry.
•  Creative thinking.  •  Concern  •  Describe the conditions and
•  Problem-solving.  •  Appreciation  reasons for bee swarming.
•  Decision making.  •  Love  •  Explain the importance of poultry
•  Patience  and bee farming as a business.
•  Fluency
THEME:  MATTER AND ENERGY$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P5$mw$, 1, 2, $mw$2$mw$, $mw$Measurement$mw$, null, null, null, null, $mw$Topic:  Measurement
General Background
This topic should be used for increasing the learner’s skills of taking accurate measurements with the correct units and using different
instruments and apparatus. The teacher should show the relationship between mass and weight between capacity and volume. The
language of measuring must be used correctly with demonstrations to explain the meanings; as well as such as heavy and light, big and
small, floating and sinking. The topic is a preparation for the future lessons on energy and so should be carefully taught with learners
doing experiments. The teacher should relate this topic with what is taught in Mathematics. This topic is an overflow from P4 Term Two.
Learning Outcome
The learner is able to know standard units for measuring mass, weight and volume and use correct instruments to measure mass, weight
and volume.
          
The learner:
• States the different  •  Talks about measuring  1. Measuring  •  Comparing different objects
measurements of  different objects and uses  Ǧ Mass and weight.  by mass, weight and volume.
objects.  the correct English words  Ǧ Capacity and volume.  •  Carrying out experiments on
to compare  floating and sinking.
•  Explains the need for  2. Behavior of objects  •  Measuring mass, weight and
measurements.
standard measures of  with water  volume using standard
mass, weight and  Ǧ Floating and sinking  measures and correct
•  Spells the words correctly.
Ǧ Displaceme  instruments.
volume.
nt methods  •  Using the correct units of
3. Finding density of  measure in different
•  Uses the correct  •  Reads and writes
different objects in  situations.
instruments and  scientific units used for
relation to mass and  •  Finding densities of different
apparatus to take  measuring correctly.
volume.  objects.
measurements.
     
•  Effective communication.  •  Fluency  1. Name the different units used
•  Critical thinking.  •  Confidence  when measuring various
•  Decision-making.  •  Responsibility  objects.
•  Coping with emotions.  •  Taking decisions  2. Explain why objects float or sink in
•  Coping with stress.  •  Logic  water.
•  Problem-solving.  •  Endurance  3. Measure mass, weight and volume
•  Prediction  of different objects.
•  Sympathy
•  Care
THEME:  HUMAN HEALTH$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P5$mw$, 1, 3, $mw$3$mw$, $mw$Immunisation$mw$, null, null, null, null, $mw$Topic:  Immunisation
General background
Many children’s lives have perished due to diseases we could easily avoid. Learners should be made aware of the ways of preventing
the deadly childhood diseases. Immunization is an important and most effective means of protecting the young from the killer diseases.
The learners should therefore be vigilantly made to appreciate and take part in the immunization activities. This topic has been retained
but taken from Term Two to Term One.
Learning outcome
The learner is able to develop more knowledge on immunization, appreciate the importance of immunizations and actively take part in the
immunization activities.
          
The learner:
• Identifies the different  •  Talks about different types  •  Immunity  •  Naming different
types of immunity.  of immunity.  Ǧ What it is  vaccines.
•  Spells the relevant words  Ǧ Types of immunity  •  Identifying different
•  Explain the importance  correctly.  o Natural  immunisable diseases.
of immunity.  o Acquired
•  Sings songs about  •  Matching disease to
•  Importance of immunity
immunization.  vaccines.
•  Identifies different  •  Immunisable childhood
•  Reads and writes words  •  Describing treatment
vaccines and relates  diseases
and sentences and stories  and preventive
them to the immunisable  Ǧ Polio
about immunization.  Ǧ Tuberculosis  measures.
diseases.
•  Recites poems about  Ǧ Diphtheria  •  Identifies different ways
immunization.  Ǧ Measles  of administering
Ǧ Whooping cough  vaccines.
Ǧ Tetanus  •  Discussing signs and
Ǧ Hepatitis B  causes.
Ǧ Hemophilia influenza
         
 
•  Causes, spread, signs and symptoms and effects.
• Identifies signs and  •  Vaccines
symptoms of different  Ǧ What they are.
immunisable diseases.  Ǧ Storage
• Identifies other
immunisable diseases.  •  Types of vaccines
• Relates the vaccines to  Ǧ Measles vaccine
Ǧ Polio vaccine
diseases.
Ǧ DPT
Ǧ BCG, Hep B, Heb
•  Identifies immunization
centres in the area.  •  Administration of vaccines
Ǧ Orally
• Describes treatment for  Ǧ By injection.
immunisable diseases.  •  Other immunisable diseases
Ǧ Cholera
Ǧ Yellow fever
Ǧ Meningitis
Ǧ Signs and symptoms and effects of other
immunisable diseases.
     
•  Problem-solving.  •  Responsibility  1. Name the childhood immunisable
•  Critical thinking.  •  Care  diseases.
•  Effective communication.  •  Taking decisions  2. Describe the signs and symptoms of the
•  Self-awareness.  •  Fluency  childhood immunisable diseases.
•  Empathy.  •  Concern  3. Explain the importance of immunization.
•  Decision-making.  •  Confidence
•  Sympathy
THEME:  HUMAN BODY$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P5$mw$, 1, 4, $mw$4$mw$, $mw$The Digestive System$mw$, null, null, null, null, $mw$Topic: The Digestive System
General background
Learners now know the major organs of the body and their locations. The teacher should make sure that learners understand that the
digestive system consists of different organs with different functions. You should relate digestive diseases with diarrhoea diseases learnt
in Primary Four. This topic should be used for increasing skills of good feeding habits in order to have a healthy digestive system. This
topic is an overflow from P4 term 3 and also taken from P7 Term 1 and merged.
Learning outcome
Ǧ  The learner acquires knowledge about the organs of the digestive system and what happens to food within the system.
Ǧ  Appreciate the importance of the digestive organs of the human body.
          
The learner:
• Explains what the  •  Names the different parts  •  Digestive system  •  Naming the different
digestive system is.  of the digestive system.  Ǧ  What it is.  parts of the digestive
system.
•  Identifies parts of the  •  Spells the words correctly.  •  Parts of the digestive system
digestive system.  Ǧ The alimentary canal (mouth,  •  Spelling the words
•  Recites rhymes about the  aesophagus, stomach,
different parts of the  correctly.
small and large intestines).
system.  •  Functions of the different parts
•  Describes the functions
•  Reciting rhymes about
of the different parts of  of the digestive system.
•  Reads words, sentences  parts of the digestive
the digestive system.  and stories about the  system.
digestive system.  •  Diseases and disorders of the
•  Describes the signs and  digestive system.  •  Reading words,
symptoms of diseases  •  Draws and labels the  Ǧ Causes  sentences and stories
and disorders of the  different parts of the  Ǧ Signs and symptoms.  about the parts of the
digestive system.
digestive system.  digestive system.
          
•  Drawing and labeling the
•  Demonstrates  •  Prevention and management of  different parts of the
behaviours and habits  diseases and disorders of the  digestive system.
of maintaining the  digestive system.  •  Discussing ways of
efficiency of the  prevention and
digestive system.  •  Behavior and habits of  management of diseases
maintaining the efficiency of the  and disorders of the
system.  digestive system.
     
•  Critical thinking.  •  Logic  •  Name the different parts of the digestive system.
•  Self-awareness.  •  Responsibility  •  Describe the functions of the different parts of the
•  Problem-solving.  •  Taking decisions  digestive system.
•  Decision-making.  •  Concern  •  Draw and label the different parts of the digestive
•  Empathy.  •  Care
system.
TERM II
THEME:  THE ENVIRONMENT$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P5$mw$, 2, 5, $mw$5$mw$, $mw$Components of the Environment “Soil”$mw$, null, null, null, null, $mw$Topic:  Components of the Environment “Soil”
General background
The environment is not a new theme. At this level learners should be guided to study soil which is a major component of the environment.
Soil is composed of many living and non-living substances which makes things to co-exist. The learners should be helped to find out how
soil helps people to survive and its relationship with other components of the environment. Experiments should be carried out to find the
components of soil. This topic existed here and has been retained.
Learning outcome
The learner is able to:
Ǧ Recognize causes of soil degradation.
Ǧ Demonstrate good practices of conserving and protecting soil.
Ǧ Appreciate the importance of soil in nature.
          
The learner:
• Identifies the  •  Names the types of soil.  1. Soil  •  Identifying types of
different types of  Ǧ What it is  soil.
soil.  •  Describes the components  Ǧ Types of soil
o Loam
of soil.  •  Describing the different
•  Describes the  o Clay
different ways soil  o Sand  types of soil.
is formed.  •  Recites poems and
rhymes about soil.  2. Soil formation
•  Investigates to show  Ǧ Weathering of rock  •  Experimenting to show
properties of different  •  Sings songs about soil.  Ǧ Decomposition of matter  the properties of the soil.
soils.
3. Components of soil
•  Reads words, sentences  •  Describing the
Ǧ Rock / soil particles (mineral)
and stories about soil.  Ǧ Air  components of soil.
         
 
•  Writes words,  Ǧ  Water
•  Analyses the  Ǧ  Humus / organic matter
sentences
importance of soil.  Ǧ  Living things (e.g. bacteria, fungi)  •  Discussing the
and stories
importance of soil.
about soil.
4. Importance of soil
Ǧ Plant growth  •  Describing the types and
Ǧ Construction  causes of soil erosion.
•  Describes the  Ǧ Pottery
types and causes  Ǧ Home for animals  •  Stating the effects of
of soil erosion.  Ǧ Source of minerals
harmful materials on soil.
5. Soil erosion
Ǧ What it is  •  Practicing methods of soil
Ǧ Types of erosion  conservation.
Ǧ Causes of erosion
•  States the effects of
Ǧ Agents of erosion  •  Discussing ways of
harmful materials on
improving soil fertility.
soil.  6. Effects of harmful materials on soil
Ǧ Broken glasses / tins  •  Investigating the
Ǧ Plastics  advantages and
Ǧ Polythene  disadvantages of artificial
Ǧ Chemicals / oils  fertilizers and manure.
•  Demonstrates
methods of soil  7. Soil conservation  •  Making compost
conservation.  Ǧ What it is
manure.
Ǧ Methods of soil
conservation
•  Describing the various
Discusses ways of  8. Soil fertility  components of soil.
improving soil fertility.  • What it is
          
Ǧ  Ways of improving soil
fertility.  • Discussing the
Ǧ  Artificial fertilizers (in-  importance of soil.
organic).
• Participating in making
Ǧ  Natural fertilizers (organic)
e.g.  compost manure.
o Compost manure
•  Investigates the
o Farm yard manure
advantages and  o Green manure
disadvantages of  o Organic mulches
artificial
fertilizers and  9. Advantages and disadvantages
manure.  of artificial and natural
fertilizers (manure).
•  Demonstrates best
ways of making  10. Making compost manure
compost manure.  (project).
     
•  Decision-making.  •  Logic  •  Name the different types of soil.
•  Effective communication.  •  Care  •  Describe the components of soil.
•  Critical thinking.  •  Responsibility  •  Discuss the methods of conserving soil.
•  Problem-solving.  •  Taking decisions
•  Appreciation
THEME:  MATTER AND ENERGY$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P5$mw$, 2, 6, $mw$6$mw$, $mw$Heat Energy$mw$, null, null, null, null, $mw$Topic:  Heat Energy
General Background
Learners have been introduced to matter and energy in Term I. They learnt terms like mass, volume and density. You should build on
what they learnt to introduce states of matter and forms of energy. Guide learners to identify the difference between types and forms of
energy. Heat is a very essential form of energy in our day to day life. It provides optimum warmth for plant and animal growth. Many
changes essential for the survival of the ecosystem. Learners should practically be exposed to the effects of heat in matter. This will
enhance the understanding of their own environment and get ways of manipulating it and hence improving their lives. This topic existed
in Term … but has been taken to Term Two.
Learning Outcome
The learner is able to use basic scientific knowledge on effects of heat on things in the environment and demonstrate skills of
investigating effects of heat on matter.
          
The learner:  •  Describes matter and its  1. Matter  •  Naming different sates
• Analyses what matter  characteristics.  • What it is  of matter.
is.  • Weight / mass
•  Role plays on transfer of  • Properties of matter  •  Experimenting mixing
heat.  (experiments)  and separating
Ǧ Has weight/mass  mixtures.
Ǧ Occupies space  •  Describing types and
•  Investigates the  •  Spells the words correctly.
Ǧ Exerts pressure
forms of energy.
three states of  2. States of matter
matter.  •  Reads words, sentences  • Solid
and stories about heat  • Liquids  •  Carrying out activities /
energy.  • Gases  experiments that show
effects of heat on
•  Differentiates  •  Writes short stories on  matter.
between  forms of energy.
•  Drawing and labeling
          
solutes and solvents.  •  Draws and labels  3. Solutes, solvents and solutions.  thermometers.
•  Identifies the  the different types of  4. Energy  •  Measuring
differences between  thermometers.  • What it is.  temperatures.
types and forms of  • Types of energy
energy.  Ǧ Kinetic energy  •  Mixing and separating
Ǧ Potential energy  mixtures.
5. Forms of energy e.g. heat, sound,  •  Working out sums that
electric, magnetism, light (no details of  involve conversions in
•  Identifies  each needed)  ºC and ºF.
different  • Characteristics of forms of energy
sources of  (make work possible,  •  Disusing what energy is
heat.  transformation).  (the concept of energy).
6. Heat energy  •  Drawing and labelling
• What it is  different thermometers.
• Sources of heat e.g. sun, food,
candle light; hot flat iron, hot  •  Discussing the effects of
•  Describes the  charcoal, burning wood or coal,  heat on matter.
effects of heat on  etc.
matter.  • Uses of heat e.g. cook, dry  •  Explaining of heat in
food, dry clothes, warm things.  our everyday
experiences.
7. Effects of heat gain and loss
• Change of size / length  •  Practicing measuring
• Expansion (experiments on the  temperature correctly.
expansion)
• Contraction (experiments on  •  Drawing the different
Investigates methods of  thermometers correctly.
contraction)
heat transfer.
          
•  Change of state e.g. melting,
evaporation, freezing,
condensation, sublimation.
•  Increase in temperature
•  Heat transfer (how heat
travels)
•  Conduction in solids
•  Convection in liquids and gases
•  Radiation in vacuum
8. Uses of different methods of heat
transfer in our surrounding e.g.
•  States the difference  • The thermos flask
between heat energy  • The charcoal stove
and temperature.
9. Heat and temperature
• What temperature is
•  Relates heat to  10. Thermometers and measure of
temperature.  temperature
• Types and uses of
thermometers
•  Explains the types  • Celsius scale
and uses of the  • Fahrenheit scale
thermometer.  • Six’s (Minimum and
Maximum)
• The clinical thermometer
          
•  Differences between different
Converts degrees  thermometers.
appropriately.
•  11. Conversion from degree
Celsius to Fahrenheit and vice
versa.
     
•  Effective communication.  •  Responsibility  •  Describe the characteristics of different states of
•  Problem-solving.  •  Care  matter.
•  Critical thinking.  •  Cooperation  •  Explain how heat energy affects the environment.
•  Decision-making.  •  Confidence  •  Draw and label the different types of
•  Creative thinking.  •  Logic
thermometers.
•  Taking decisions
•  Making right choices
THEME: SCIENCE IN HUMAN ACTIVITIES AND OCCUPATIONS$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P5$mw$, 2, 7, $mw$7$mw$, $mw$Occupations in Our Community: Crop Growing$mw$, null, null, null, null, $mw$Topic:  Occupations in Our Community: Crop Growing
General background
Learners already have the basic knowledge and skills about the growing of crops in general. In this topic the teacher is required to guide
the learners on how to grow and care for the common tuber crops in their locality and select one for a sample study.
It is important to note that exposing learners to seeing, feeling, smelling and other practical activities enhances understanding and
development of the concepts and skills you intend to develop in learners. This topic existed in Term Three but has been brought to Term
Two.
Learning outcome
The learner is able to show knowledge about common tuber crops, demonstrate growing tuber crops and appreciate the importance of
proper harvesting, processing and storing tuber crops0.
          
The learner:
• Identifies the  •  Names the common tuber  1. Common tuber crops  •  Identifying the common
characteristics of  crops.  • Root tubers  tuber crops.
common tuber  •  Describes ways of caring  Ǧ sweet potatoes  •  Naming tuber crops.
crops.  for tuber crops.  Ǧ carrots  •  Discussing the ways of
•  Recites rhymes about the  Ǧ turnips
• Discusses ways  growing and caring for
growing and caring for  Ǧ cassava
of growing and  • Stem tubers  tuber crops.
caring for tuber  tuber crops.
Ǧ Irish potatoes and  •  Describing the
•  Reads words, sentences
crops.  yams  characteristics of
and stories about the
growing and caring for  common tuber crop
•  Identifies pests  tuber crops.  2. Growing and caring for tuber  pests.
and diseases of  •  Writes words, sentences and  crops.  •  Discussing the effects of
tuber crops.  stories about the growing and  pests and diseases on
caring for tuber crops.  3. Common pests and diseases  tuber crops.
•  Describes the
of tuber crops.  •  Discussing methods of
characteristics of
• Characteristics of  controlling pests and
common tuber crop  common tuber crop  diseases of tuber crops.
pests and their  pests.  •  Describing ways of
effects on crops.  • Effects of pests and  harvesting, processing
diseases on tuber crops:  and storing of tuber
•  Discusses methods  Ǧ Rotting of tubers  crops.
of controlling pests  Ǧ Holes on tubers and  •  Practicing the growing of
and diseases of tuber  leaves  tuber crops as a project.
crops.  Ǧ Leaf yellowing
Ǧ Leaf curling, etc.
          
•  Describes ways  •  Methods of controlling pests  •  Discussing the effects of
of harvesting,  and diseases of tuber crops.  pests and diseases on
processing and  •  Harvesting, processing and  tuber crops.
storing tuber  storage of tuber crops.
crops.
•  Science oriented clubs
•  Practices the  •  Ǧ Young Farmers’ Club
growing of tuber
crops (project by
the Young
Farmer’s Club).
     
• Effective communication  •  Fluency  1. Name the different types of tuber crops.
• Creative thinking.  •  Confidence  2. Describe the ways of growing and caring for tuber
• Decision-making.  •  Responsibility  crops.
• Problem-solving.  •  Appreciation  3. Discuss the ways of harvesting, processing and
•  Making right choices  storing tuber crops.
•  Taking decisions
•  Care
THEME:  THE WORLD OF LIVING THINGS$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P5$mw$, 2, 8, $mw$8$mw$, $mw$Bacteria and Fungi$mw$, null, null, null, null, $mw$Topic:  Bacteria and Fungi
General background
Learners are already aware of germs as disease agents. In this topic, the teacher is supported to create awareness in learners about
bacteria and fungi as disease agents. It is also important to note that some bacteria and fungi are useful to our day-to-day life
experiences. Practical opportunity if possible should be availed to the learners to observe samples of bacteria and fungi under the
microscope. This topic existed in Term Three but has been brought to Term Two.
Learning outcome
The learner is able to use scientific knowledge and skills about bacteria and fungi as disease agents and how they can be used to solve
problems of everyday experiences.
          
The learner:
• Describes bacteria,  •  Describes bacteria /  1. Bacteria  •  Describing bacteria
where they are found  fungi, where they are  • What they are.  and fungi, where they
and where they breed.  found and where they  • Where they are found.  are found and where
breed.  • Where they breed.  they breed.
•  Describes characteristics  • Acts a dialogue on  •  Describing bacterial
of bacteria.  useful and harmful  2. Nature of bacteria  and fungi as harmful
bacteria / fungi.  • Harmful  and harmless
•  Discusses ways of  • Reads words,  • Useful / harmless  organisms.
preventing, controlling  sentences and stories  •  Discussing ways of
and treating bacterial  about bacteria and  3. Prevention, control and  preventing, controlling
diseases.  fungi.  treatment of bacterial diseases.  and treating bacteria and
• Writes words,  fungal diseases.
•  Describes fungi as  4. Fungi  •  Comparing bacteria to
sentences and
harmless and harmful  • What they are.  fungi.
organisms.  stories about bacteria
and fungi.  • Where they are found
          
•  Identifies dangers  o  Examples of fungi  •
of fungi.  ▪ Harmful
•  Discusses ways of  ▪ Harmless / useful
o  Uses of fungi (mushroom
preventing and
for food, mould for penicillin
controlling bacteria  drug, in brewing).
and fungal
diseases.  5. Dangers of fungi.
6. Prevention and control of
diseases caused by fungi.
7. Facts about bacteria and fungi.
     
•  Critical thinking.  •  Sympathy  1. Name the forms of bacteria and fungi.
•  Creative thinking.  •  Care  2. State the uses of bacteria and fungi.
•  Decision-making.  •  Taking decisions  3. Describe ways of preventing, controlling and treating
•  Coping with emotions.  •  Logic  bacteria and fungal diseases.
•  Coping with stress.  •  Concern
•  Effective communication.  •  Fluency
•  Responsibility
TERM III
THEME 5:  MANAGING CHANGES IN THE ENVIRONMENT$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P5$mw$, 3, 9, $mw$9$mw$, $mw$Types of Changes – Biological, Physical and Chemical Changes$mw$, null, null, null, null, $mw$Topic 1:  Types of Changes – Biological, Physical and Chemical Changes
General background
There are many changes that happen to living organisms as they grow. Changes also happen to other things in the environment and the
atmosphere.
In P4 the learners learnt about changes in the water cycle. They also learnt about changes caused by heat to different things in the
environment. You build on what has been learnt to guide learners to understand the different changes like those they may experience.
Child growth and monitoring cards should be used to develop an understanding of biological changes. Note that physical and chemical
changes happen in our environment now and then. You should focus on daily experiences which are familiar and which the learners can
easily learn from. This topic has been retained but taken to Term Three.
Learning outcome
The learner is able to demonstrate basic knowledge and simple skills for managing changes in the environment.
          
The learner:
• Describes how  •  Names agents of change.  1. Changes in the environment  •  Naming different
changes take  •  Recites poems.  changes in the
place in the  •  Role plays.  a) Biological changes  environment.
environment.  •  Reads words and  • What they are.  •  Classifying changes
sentences about the types  • Growth in plants and  under biological, physical
of changes.  animals.  and chemicals.
•  Writes words and  • Physical changes in  •  Writing and singing
plants and animals.  songs about.
sentences about the
• Managing body  environmental changes.
environmental changes.
changes
Ǧ Body care  •  Experimenting on
Ǧ Guidance  physical changes of
states of water.
          
b) Chemical changes
• What they are
Ǧ Rusting
Ǧ Fermentation
Ǧ Respiration
Ǧ Rotting and
decaying
c) Physical changes
• What they are.
• Changes in weather.
• Changes in the states of
matter.
•  Identifies the  Ǧ Land slides
different  Ǧ Earth quakes
changes in the  • Placement faulting /
environment.  volcanic actions.
2. Characteristics of various types
• Describes the
of changes in the environment.
different changes
in the
3. Consequences of various types of
environment.
changes to: people, animals and
• Describes the
plants
different effects /
• Increases in size.
consequences of
• Increases in temperature.
various changes
• Mountain formation.
in the  • Rain formation.
environment.  • Change of state.
          
•  •  New things are formed.
•  Placement of things.
     
•  Critical thinking.  •  Responsibility  1. Name different changes that happen to living things.
•  Creative thinking.  •  Sharing  2. List changes in the environment under
•  Effective communication.  •  Care  a) Biological
•  Problem-solving.  •  Concern  b) Physical
•  Self-esteem.  •  Logic  c) Chemical
•  Empathy.  •  Confident  3. Describe ways of managing different changes that
happen in our environment.
•  Acceptance
THEME 5: SCIENCE IN HUMAN ACTIVITIES AND OCCUPATIONS$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P5$mw$, 3, 10, $mw$10$mw$, $mw$Keeping Goats, Sheep and Pigs$mw$, null, null, null, null, $mw$Topic 2:  Keeping Goats, Sheep and Pigs
General background
Learners have already learnt about the keeping of rabbits in P4. In this topic, the teacher should build on that scientific knowledge to
guide learners to keep other bigger animals like goats, sheep and pigs.
It is important to arrange field visits to nearby animal farms to emphasize the importance and skills of keeping goats, sheep and pigs.
This topic existed in term one but has been taken to Term Three.
Learning outcome
The learner is able to demonstrate scientific knowledge and skills necessary for keeping bigger animals as well as start and manage
animal keeping projects.
          
The learner:
• Identifies names  •  Names the external parts  1. Keeping goats and sheep  •  Listing external parts of
of external parts  of goats, sheep and pigs.  • External parts of goats and  goats, sheep and pigs.
of goats, pigs and  • Recites a rhyme about  sheep  • Naming different breeds
sheep.  products of goats, sheep  o Uses  of goats sheep and
and pigs.  o Breeds  pigs.
•  Describes  • Reads words, sentences,  2. Housing and management of goats  • Listing products of
different  stories on goats, sheep  and sheep.  goats, pigs and sheep.
and pigs.  • Discussing how to
breeds of
• Writes words, sentences  3. Products from goats and  control parasites and
goats and  diseases of goats,
and stories of goats,  sheep e.g.
sheep.  sheep and pigs.  sheep and pigs.
• Meat
•  Describes uses of  Draws and labels external  • Drawing and labeling
• Skins
goats and sheep.  parts of goats, sheep and  the external parts of
• Wool
•  Discusses the  pigs.  • Milk  goats, sheep and pigs.
causes, signs,  • Caring for goats, sheep
symptoms,  4. Diseases of goats and sheep  and pigs (a project).
prevention and  • Causes  • Draws and labels
control measures  • Signs and symptoms  external parts of goats
of diseases of  • Prevention and control.  and sheep.
goats and sheep.  • Lists products from
5. Keeping pigs  goats and sheep.
•  Discusses the  • External parts of a pig.  • Identifies breeds of pigs.
causes, signs,  • Breeds of pigs.  • Describes ways of
symptoms,  • Proper housing and  housing and managing
prevention and  management of pigs.  pigs.
control measures  • Common parasites and  • names common
of parasites and  diseases of pigs.
parasites and diseases
diseases of pigs.  of pigs
          
• Causes, signs and
symptoms, prevention,
control and treatment of pig
diseases and worm
•  Designs a work
infestations.
plan for and starts
an animal keeping  6. Starting pigs, goats and sheep
project.  project and record keeping of
activities carried out.
     
• Effective communication.  • Responsibility  1. Name the different breeds of goats, sheep and pigs.
• Decision-making.  • Care  2. Identify the diseases and parasites of goats,
• Critical thinking.  • Logic  sheep and pigs.
• Concern  3. Draw and label the external parts of goats, sheep
and pigs.
THEME 5:  HUMAN HEALTH$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P5$mw$, 3, 11, $mw$11$mw$, $mw$Food and Nutrition$mw$, null, null, null, null, $mw$Topic 3:  Food and Nutrition
General Background
Food and Nutrition is a primary aspect of life for both plants and animals. Food is important for growth and development of living things.
In P4 the learners learnt the need for food and classified available foodstuffs under classes of carbohydrates, proteins, vitamins and
minerals. Learners will now learn the advantages and disadvantages of breast feeding, bottle feeding, traditional customs and food
taboos.
You should guide the learners to tell the importance of feeding the vulnerable groups of people well. Lead learners to discuss appropriate
and prevailing views on the right use of the staple foods in the community. This will enable them increase their knowledge on proper food
and nutrition and acquire skills for feeding people with different needs in the community. This topic existed in Term Two but has been
taken to Term Three.
Learning Outcome
The learner is able to use scientific knowledge and skills necessary for keeping bigger animals and become able to start and manage
animal keeping projects.
          
The learner:
• Explains what  •  Names food for  1. Breast feeding  •  Writing advantages and
breast feeding  different communities.  • What it is  disadvantages of breast
is, its  •  Recites poems and  • Advantages and  feeding to:
advantages and  sings songs on  disadvantages  • Mother
disadvantages.  breastfeeding.  to:  • Baby
•  Writing food diets for  Ǧ mother  • Care family
•  Explains what bottle  the vulnerable people.  Ǧ baby  •  Explaining the instances
feeding is, its  Ǧ family
•  Explains some dishes  when bottle feeding is
advantages and
for the vulnerable.  necessary.
disadvantages.  2. Bottle feeding  •  Listing different vulnerable
• What it is.  groups of people.
          
•  Advantages and disadvantages to:  •  • Explaining why
•  Identifies the  Ǧ mother  vulnerable people
vulnerable groups of  Ǧ baby  need special feeding?
people.  Ǧ family  •  Discussing the
customs and food
3. The vulnerable groups  taboos in your society?
• Who they are?  Writing advantages and
•  Explains traditional  Ǧ weaning babies  disadvantages of food
customs and their  Ǧ the sick  taboos.
advantages and  Ǧ the elderly  •  Identifying different
disadvantages to the  • convalescents  food consumption
community.  Ǧ breast feeding  patterns in a
Ǧ pregnant mothers and their unborn  community.
•  Identifies different  children.  •  Describing food for the
food patterns for  • Food for the vulnerable  vulnerable.
Ǧ soft drinks
different
Ǧ soft foods  •  Differentiates bottle
communities.  Ǧ balanced diet
feeding.
• Traditional customs and food
taboos in communities.
Ǧ what taboos are e.g. women
should not eat chicken, eggs, etc.
Ǧ effects of food taboos in nutrition.
4. Food consumption patterns in the
community.
• Staple foods of different
communities.
• Other foods of different
communities.
     
• Effective communication.  • Responsibility  1. Write advantages and disadvantages of:
• Self-awareness.  • Care  a) Breast feeding
• Creative thinking.  • Love  b) Bottle feeding
• Self-esteem.  • Appreciation  c) Food taboos.
• List five groups of vulnerable people in the
community.
THEME:  HUMAN HEALTH$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P5$mw$, 3, 12, $mw$12$mw$, $mw$Primary Health Care (PHC)$mw$, null, null, null, null, $mw$Topic 4:  Primary Health Care (PHC)
General Background
In this topic, learners should be involved in activities which enable them to carry out health activities that use the knowledge they have so
far gained in health education theories. Community hygiene activities at this level should mainly be confined to school keeping the
compound clean disposing rubbish, latrine, hygiene, etc to be an example to the community. This topic was merged from P5 Term Three,
P6 Term two and P7 Term one.
Learning Outcome
The learner is able to apply knowledge of the elements and principles of Primary Health Care for improved quality of life.
          
The learner:
• Describes what  •  Describes what PHC is,  1. Primary Health Care  •  Describing PHC, its
PHC is, its  its elements and  • What it is.  elements and principles.
elements and  principles.  • Elements and Principles  •  Practicing activities of PHC in
principles.  • Listens to stories  of PHC.  the community.
about PHC activities  •  Demonstrating the
in the community.  2. Activities in PHC in  responsibilities of individuals,
• Sings songs about  promotion of community  families and community in
•  Demonstrates  hygiene e.g.
activities of PHC  PHC promotion in the  health promotion.
• Rubbish and  •  Naming people with special
in promotion of  community.  excreta disposal.  needs in the community.
community  • Reads words,  • Protecting water sources.
hygiene.  •  Discussing how to care for
sentences and stories
people with special needs.
about PHC activities in  Responsibility of
the community.  individuals, family and
•  Explains the  community in health
responsibilities of  promotion.
•  Writes words,
individuals,  sentences and stories  4. Suitable lifestyles and
families and the  about PHC activities in  good health practices.
community in  the community.
health promotion.  5. People with special needs
in the community e.g.
•  Identifies the  • the sick
different types of  • the elderly
people with special  • the disabled
• the young
needs in the
community and  6. Care for people with
how to care for  special needs e.g.
them.  Ǧ protection
• medication
     
•  Self-awareness.  •  Sympathy  1. List the activities of PHC in promotion of
•  Self-esteem.  •  Confidence  community hygiene.
•  Empathy.  •  Responsibility  2. Describe the responsibilities of individuals, family
•  Problem-solving.  •  Care  and the community in health promotion.
•  Decision making.  •  Logic  3. Discuss how to care for people with special needs
•  Critical thinking.  •  Concern  in the community.
•  Acceptance
•  Love
•  Sharing
•  Appreciation
Word List
Poultry Keeping
•  poultry  •  beak  •  free range
•  external  •  claws  •  deep litter
•  functions  •  wattle  •  fold pen
•  systems  •  scales  •  fowl
•  •  broilers
•  layers
Bee Keeping
•  swarming  •  leakage
•  drones  •  dug out log
•  pollination  •  top bar hive
•  wax  •  excessive heat
•  propolis
Measurement
•  mass  •  floating  •  instruments
•  weight  •  sinking
•  volume  •  displacement
•  capacity  •  density (ies)
Immunization
•  immunity  •  hemophilia influenza
•  vaccine(s)  •  Hepatitis B
•  immunisable  •  whooping cough
•  symptoms  •  Tuberculosis
•  diphtheria  •  Tetanus
•  meningitis  •  Yellow fever
Digestive System
•  digestion  •  ulcers
•  aesophagus  •  intestinal obstruction
•  rectum  •  constipation
•  salivary glands  •  vomiting
•  pancreas  •  digestive system
•  disorder(s)  •  habit
•  efficiency  •  maintain(ing)
Components of the Environment: Soil
•  fertilizers  •  properties  •  loam  •  humus
•  artificial  •  harmful  •  clay  •  green manure
•  mulches  •  components  •  bacteria  •  organic manure
•  erosion  •  fungi  •  habitat
•  agent(s)  •  chemicals  •  mining
•  conservation  •  fertility  •  polythene
•  compost  •  manure  •  mineral
Heat Energy
•  solutes  •  dissolving  •  potential energy
•  solvents  •  mixtures  •  exerts
•  characteristics  •  forms  •  pressure
•  transfer  •  kinetic energy  •  solid
•  expansion  •  gases  •  magnetism
•  evaporation  •  contraction  •  melting
•  sublimation  •  freezing  •  condensation
•  conduction  •  radiation  •  vacuum
•  Fahrenheit scale  •  convection  •  Celsius scale
•  conversion  •  clinical thermometer
Occupations in our Community: Crop Growing
•  tuber crops  •  rotting  •  rogging
•  tubers  •  spraying  •  storage
•  pests  •  crop rotation  •  potato blight
•  cassava mosaic
Bacteria and Fungi
•  organisms  •  harmless
•  agent(s)  •  fungal diseases
•  bacterial diseases
Types of Changes – Biological, Physical and Chemical Changes
•  biological  •  rusting  •  placement faults
•  chemical  •  fermentation
•  adolescents  •  respiration
•  melting  •  decaying
•  freezing
Keeping Goats, Sheep and Pigs
•  parasite(s)  •  swine flue  •  flock
Food and Nutrition
•  proteins  •  minerals  •  convalescents
•  carbohydrates  •  vulnerable  •  nutrition
•  vitamins  •  weaning  •  balanced diet
•  staple food(s)  •  consumption
Primary Health Care (PHC)
•  elements  •  disposal
•  principles  •  suitable
•  hygiene  •  practices
•  excreta$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P5$mw$, 1, 1, $mw$1$mw$, $mw$Set Concepts$mw$, null, null, null, null, $mw$TOPIC:  Set Concepts
In the previous classes, the learner was introduced to the concept of sets. This continues with the work on sets that has already been
covered. The task for the teacher is to help learners draw examples from everyday life related to sets. As you introduce them to Venn
diagrams and some notation in sets, they need enough practical work to master correct use of symbols and language used in set
concepts.
Learning Outcome
The learner is able to demonstrate the knowledge of sets to solve problems in real life situations.
Life Skills: Critical thinking, creative thinking, effective communication.
         
 
The learner:  •  Names and  • Sets  • Forming and drawing the sets.
• Forms sets.  describes the  - Equivalent  • Drawing Venn diagrams.
• Identifies the union  sets.  - Empty  • Identifying members of the union and
and intersection of  - Equal  intersection of sets on the Venn diagram.
•  Distinguishes
- Union of sets  • Drawing Venn diagrams and using them.
sets using Venn  equal sets from  - Intersection of sets
diagrams.  equivalent sets.  • Venn diagrams.
Teacher’s Notes
Ǧ Let the learners form different sets of objects of different colours, shapes and different numbers.
Ǧ The learners should pick two sets and compare the number of members of each set to find out whether the sets are equal or
equivalent.
Ǧ The learners should identify the common members of the sets being compared.
Ǧ Guide the learners to draw Venn diagrams.
Ǧ Introduce different shapes of Venn diagrams to the learners.
Assessment Competences
The learner is able to:
1. Form sets
2. Draw Venn diagrams to show union and intersection of sets.
3. Write down the union and intersection of sets from given sets.
THEME 2: NUMERACY$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P5$mw$, 1, 2, $mw$2$mw$, $mw$Whole Numbers$mw$, null, null, null, null, $mw$TOPIC: 1 Whole Numbers
This topic provides the basis for learners to develop the attitude of determination to solve problems in real life by calculation. It is when
the learner can properly count, read and write whole numbers that he/she can eventually be introduced to operations on numbers. Let the
learner use examples of real objects, such as cows, goats, chairs, etc.
Learning Outcome
The learner is able to appreciate the need of counting in everyday life and work with whole numbers up to 999,999.
Life Skills
•  Critical thinking.
•  Problem-solving.
          
The learner:  • Names place values up  • Numbers  • Identifying place values
• Identifies place value of  to millions.  - Place value  up to 6 digits.
each digit in 6-digit  - Value up to 999,999.  • Working out values of digits.
numbers.  • Reads numbers in  - Natural numbers up to  • Rounding off whole
• Finds values of digits.  expanded form.  999,999.  numbers.
• Expands six-digit  - Rounding off whole  • Reading and writes
numbers.  numbers to nearest  Roman numerals.
• Writes expanded
• Rounds off whole numbers to  10,000.  • Converting Hindu –
numbers in words.
the nearest ten thousands.  - Roman numerals.  Arabic numerals to
• Reads and writes Roman
• Reads and writes Roman  Roman and vice versa.
numerals up to fifty in
numerals.
words.
Teacher’s Notes
• Let the learners make abaci. The abacus should be used in naming and identifying place values.
• Help the learners to round off the numbers using abacus. The meaning of placing a small Roman numeral on the left or right hand
side of the bigger Roman numeral should be emphasized to the learners.
Assessment Competences
The learner is able to:
1. Name place values up to hundred thousand’s.
2. Read and writes whole numbers up to 999,999.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P5$mw$, 1, 3, $mw$3$mw$, $mw$Operations on whole numbers$mw$, null, null, null, null, $mw$TOPIC: 2  Operations on whole numbers
This topic should not be handled in isolation. The learner should be helped to realize that everyday they add something to another. For
instance they add sugar to tea, salt to soup, welcome other members to our families, etc.
Always relate these operations to real life and bring out other words that will consolidate the concepts further, for example increase,
decrease, reduce, more, less.
Learning Outcome
The learner is able to use the four basic operations to solve problems.
Life Skills:  Critical thinking.
          
The learner:  •  Describing the meaning  •  Addition of whole  •  Computing problems
- Adds whole numbers up to 6  of addition verbally.  numbers.  involving addition.
digits with or without  •  Reading word problems  •  Solving simple word
regrouping.  aloud.  problems in real life
- Solves word problems.  situations.
-  Subtracts whole numbers  •  Using other terms  •  Subtraction of whole  •  Computing problems
up to 6 digits with or without  correctly for subtraction  numbers.  involving subtraction.
regrouping.  such as decrease, take  •  Reading and solving
-  Solves simple word problems.
away, minus, less than in  simple word problems in
English sentences.  real life situations.
•  Reading word problems
verbally.
          
-  Multiplies numbers up to 4  • Using correct  •  Multiplication by 2  • Multiplying up to 4 digit
digits by 2 digit natural  mathematical terms for  digit natural numbers.  numbers by 2 digit
numbers.  multiplication in  numbers.
-  Interprets and solves word  sentences.  • Reading and solving
problems.  • Playing games involving  simple word problems in
multiplication tables.  real life situations.
-  Divides whole numbers by 2  •  Correctly using  •  Division of whole  • Working out division
digit numbers with or without  mathematical terms for  numbers by 2 digit  sums describing each
remainders.  division e.g. divided by,  numbers.  step.
-  Solves simple word  • Reading and solving
share, quotient, dividend
problems.  word problems in real life
in sentences.
situations.
•  Interpreting word
problems.
-  Uses the operations of  •  Interpreting problems  •  Mixed operations  • Reading and solving
addition, subtraction,  involving the four basic  real life problems.
multiplication and division to  operations.
solve problems in real life
situations.
-  - Counts, adds and  •  Counts numbers in Base  •  Numbers in Base  • Counting numbers in
subtracts numbers in Base  Five.  Five.  Base Five.
Five.  • Computing problems
involving addition and
subtraction of numbers
in Base Five.
Teacher’s notes
• Learners should be encouraged to use concrete objects when they are carrying out operations on numbers.
• Encourage your learners to always read aloud the mathematical problems to the whole class.
• Learners should always be reminded of the place values while carrying out operations on numbers.
Assessment Competences
The learner is able to:
Ǧ Add numbers up to 6 digits.  Ǧ Use the four operations on whole numbers in word
Ǧ Subtract numbers up to 6 digits.  problems.
Ǧ Multiply numbers up to 4 digits by 2 digit numbers.  Ǧ Add and subtract numbers in Base Five.
Ǧ Divide whole numbers by 2 digit numbers.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P5$mw$, 1, 4, $mw$4$mw$, $mw$Patterns and Sequences$mw$, null, null, null, null, $mw$TOPIC 3:  Patterns and Sequences
New ideas like Lowest Common Multiple, Highest Common Factor, increasing and decreasing progression must be introduced gradually.
Use of mental work may be helpful in stimulating the learners’ computation skills.
Learners will need a variety of patterns and sequence in order to discover the difference between the two and how one leads to the other.
Learning Outcome
The learner is able to relate and apply simple computation skills involving patterns and sequence in real life situations.
Life Skills
Ǧ Critical thinking.
Ǧ Creative thinking.
Ǧ Problem-solving.
          
The learner:  • Names and sequences  • Types of numbers  • Identifying and listing
- Forms patterns using  types of numbers.  • Factors and multiples  the types of numbers.
increasing and decreasing  of whole numbers.  • Listing factors and
progression.  •  Describes what LCM and  • LCM and GCF.  multiples of numbers.
- Identifies triangular, square  GCF are.  • Finding the LCM and
and composite numbers.  GCF.
- Prime numbers
- Works out the L.C.M and G.C.F
- Uses types of numbers to  •  Names types of numbers  • Number patterns.  •  Using the types of
form number patterns and  to form number patterns.  • Types of numbers  numbers to form and
sequences.  solve number patterns.
- Describes and solves number
patterns and sequences.
Teacher’s Notes
Various patterns and sequences should be introduced to learners. Avoid giving examples only based on the common patterns and
sequences. Let the learners form their own patterns and sequences and ask their colleagues to solve them.
Assessment Competences
The learner is able to:
1.  Recognize types of numbers.
2.  Read and write patterns and sequences of the different types of numbers.
3.  Calculate the LCM and GCF.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P5$mw$, 1, 5, $mw$5$mw$, $mw$Fractions$mw$, null, null, null, null, $mw$TOPIC 4: Fractions
The idea of LCM and GCF will practically help the learner in working out the operations of addition and subtraction. Slowly, help them to
use the idea of equivalent fractions, then L.C.M in adding and subtracting fractions. Emphasize to the learners concepts of reading and
writing fractions correctly.
Learning Outcome
The learner is able to solve problems involving fractions and relating them to real life situations.
Life Skills:
Effective communication.
Problem-solving.
          
•  Adds and subtracts fractions  •  Reading and solving  •  Addition and  • Adding fractions with
with different denominators.  problems involving  subtraction of  different denominators.
fractions with different  fractions with  • Subtracting fractions with
denominators.  different  different denominators.
denominators.
•  Multiplies fractions by proper  •  Reading and solving  •  Multiplication of  •  Multiplying fractions by
fractions.  •  problems involving  •  fractions.  fractions.
•  Multiplies fractions by natural  multiplication of fractions.  •  Multiplying fractions by
numbers.  natural numbers.
•  Divides proper fractions by  •  Reading and solving  •  Division of fractions.  •  Dividing proper fractions
proper fractions.  problems involving  by proper fractions.
•  Divides fractions by natural  division of fractions.  •  Dividing fractions by
numbers and vice versa.  natural numbers.
•  Interprets and solves
problems in real life
situations.
Teacher’s Notes
• Bring out the concept of fractions with different denominators clearly by letting the learners cut parts of a whole object. The parts
should be of different sizes.
• Let the learners name the parts they have cut as fractions of the whole object.
• The fractions named will have different denominators.
• Now let two or more learners put together (add) their parts.
• Ask them to name the new parts formed as a fraction of the original object.
• Revise the multiples of numbers and equivalent fractions.
• Learners should be helped to realize that to add or subtract fractions with different denominators, the knowledge of equivalent
fractions and multiples is applied.
Assessment Competences
The learner is able to:
• Carry out the four fundamental operations on fractions.
• Solve real life problems related to fractions.
TERM II
THEME 2:  NUMERACY$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P5$mw$, 2, 6, $mw$6$mw$, $mw$Lines, Angles and Geometrical figures$mw$, null, null, null, null, $mw$TOPIC: Lines, Angles and Geometrical figures
The concept of geometry is intended to seek opportunities for drawing mathematical experience out of a wide range of activities and this
includes identification and recognition of geometric figures like circles and regular polygons. Measurement and symmetry arise frequently
in Art and Technology and many patterns have some geometric basis. It is therefore important that the practical approach be used as
much as possible in order for the learner to conceive these ideas.
Learning Outcome
The learner is able to recognize and constructs various geometric figures and relates them to other fields such as architectural drawings.
Life Skills
•  Creative thinking.
•  Effective communication.
•  Problem-solving.
          
-  Draws and identifies parallel  • Identifies parallel  • Parallel and  • Constructs parallel lines.
and perpendicular lines.  and  perpendicular.  • Gives examples of
- Draws and measures angles.  perpendicular  parallel lines in their
- Constructs circles and regular  lines.  • Angles.  environment.
hexagons.
• Uses geometric
• Describes lines of symmetry.  • Labels angles.  • Circles and  instruments to construct
• Reads and writes  regular  angles, circles and regular
English sentences  hexagons.  hexagons.
about the angles.
• Practically folds
• Simple lines of  various models to
•  Describes in English the  folding  recognize and identify
parts of circles.  symmetry  lines of folding
- rectangle  symmetry.
- square
• Folding to form lines of
• special triangles.
symmetry.
- Draws diagrams to show  • Names examples of  • Rotations and  • Constructs rotations
rotations and revolutions.  rotations.  revolutions.  using their toes, pegs.
• Follows instructions
to draw rotations
and revolutions.
Teacher’s Notes
•  Learners should identify objects in the classroom which have parallel and perpendicular sides.
•  Encourage learners to have their own geometry sets.
•  Guide the learners in drawing parallel and perpendicular lines.
•  Practically, help the learners to construct a hexagon as you observe them carry out construction.
•  Learners fold square, rectangular, triangular papers from lines of symmetry. After the practice, learners can describe
what a line of symmetry is.
Assessment Competences
The learner is able to:
1. Construct parallel lines.
2. Use geometric instruments to construct angles, circles and regular hexagons.
3. Identify lines of folding symmetry.
4. Construct rotations and revolutions.
THEME 4:  INTERPRETATION OF GRAPHS AND DATA$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P5$mw$, 2, 7, $mw$7$mw$, $mw$Data handling$mw$, null, null, null, null, $mw$TOPIC 3: Data handling
Graphs are being used more and more in our daily life to present information in an interesting form. It is therefore important that learners
be trained to read them. Learners should also be given enough practice in drawing them to ensure that they can apply the knowledge
they have gained. Let them discover how information can be summarized into graphs.
Learners will easily acquire the intended skills if you make this topic fun and involve them in teams especially in the case of large classes.
Let them discover how information can be summarized into graphs.
Learning outcome
The learner is able to interpret and solve problems involving graphs.
Life skills
Effective communication. Critical thinking.
          
The learner:  • Reads scales on the  • Scales on the  • Drawing graphs.
- Draws and recognizes  horizontal and vertical  horizontal and  • Representing and
scales on the horizontal and  axes.  vertical axes.  interpreting data
vertical axes.  on graphs.
          
• Represents and interprets  •  Working out average of
data on bar and line  •  Reads and interprets  • Bar graphs.  given data.
graphs.  information on bar and  • Line graphs.
• Determines and uses the  line graphs.
average of the bar and line  Average.
graphs.
Teacher’s Notes
This topic should be practical, for example, learners can be tasked to find out how they scored in the previous term. Let them record the
marks scored and find the number of learners who scored those marks.
Let them record their findings in a table. Let the learners plot the number of learners on the Y-axis and marks scored on the X-axis. Guide
them to draw graphs.
Assessment Competences
The learner is able to:
1. Draw graphs.
2. Represent and interpret graphs.
3. Work out average of data.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P5$mw$, 2, 8, $mw$8$mw$, $mw$Time$mw$, null, null, null, null, $mw$TOPIC 4:  Time
This topic must at all cost be practical. It is through this that the learner will be able to read and write time correctly. Real clock faces will
be a source of emphasizing phrases such as minutes to or minutes past.
Finding duration must be introduced gradually because it sometimes involves conversion of units of time.
Learning Outcome
The learner is able to appreciate and apply the knowledge of time in real life situations.
Life Skills:
Ǧ  Effective communication.
Ǧ  Decision-making.
Ǧ  Problem-solving.
          
-  Tells time on the 12 hour  • Reads and tells time  • Time on the 12  • Reading and telling time
clock.  verbally on the 12 hour  hour clock.  up to the second.
- Recognizes minutes and  clock.  • Working out duration,
seconds.  • Constructs sentences  given two points of time.
- Finds duration.  involving phrases of time.  • Duration.  • Calculating speed,
• Solves problems related to  Time, distance and speed.  distance and time using
time, distance and speed.  simple word problems.
Teacher’s Notes
•  Bring a physical (real) clock for the learners to see.
•  Identify an hour, a minute and a second.
•  Let the learners practice how to write time.
•  Guide learners on how the phrases a.m. and p.m. are used.
•  Introduce duration by using time in the same phase i.e. starting and ending time is either a.m. or p.m.
•  Lead the learners in finding the relationship between speed, time and distance.
Assessment Competences
The learner is able to:
1. Tell time on the 12 hour clock.
2. Convert hours to minutes and vice versa.
3. Find duration.
4. Solve word problem involving time, distance and speed.
TERM III
THEME:  MEASUREMENTS$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P5$mw$, 3, 9, $mw$9$mw$, $mw$Money$mw$, null, null, null, null, $mw$Topic 1:  Money
Since the learner has some background about money, refer to that as a foundation. In this class, insist on solving practical problems
related to utilization of Uganda currency in everyday life situations. Use practical approaches as much as possible.
Learning Outcome
The learner is able to solve practical problems related to utilization of Uganda currency in everyday life.
Life Skills Problem-solving. Logical thinking.
Effective communication.
          
•  Solves practical problems  • Role plays buying and  • Money.  • Role playing buying
related to buying and selling  selling using Uganda  • Buying and selling.  and selling.
using Uganda currency.  currency.  • Profit and loss.  • Computing and solving
• Costs and prices.  • Uses practical examples  Costs and prices.  problems related to profit
• Computes simple profit and  to describe simple profit  and loss.
loss.  and loss.
Teacher’s Notes
• Use question and answer approach.
• Let the learners role play the buying and selling.
• Learners should orally discuss the profit and loss and identify which condition leads to profit or loss.
• Let them relate buying, selling, profit and loss.
Assessment Competence
The learner is able to solve problems involving money.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P5$mw$, 3, 10, $mw$10$mw$, $mw$Length, Mass and Capacity$mw$, null, null, null, null, $mw$TOPIC 2:  Length, Mass and Capacity
This topic was explored in the previous classes. At this level, let the learners practice using standard instruments to measure length,
mass and capacity accurately. Let them get involved in the practical measurement of length, mass and capacity before they can work out
area, perimeter and problems involving mass and capacity. Do also encourage guided co-operative learning.
Learning Outcome
The learner is able to recognize and use standard instruments and units for measuring length, mass and capacity.
Life Skills
Critical thinking, Effective communication Problem-solving.
          
The learner:  •  Constructs sentences  • Lengths in m, cm  •  Calculating perimeter and
• Converts mm to cm and vice  using cm, mm, perimeter.  and mm.  area of plane shapes like
versa.  • Perimeters in cm  rectangles, squares and
• Calculates area and  and mm.  triangles.
perimeter.  Areas in m2 and cm2.
• Solves mathematical  • Reads and interprets  • Mass in kg and g.  • Working out problems
problems that involve  word problems  involving mass.
mass.  involving mass.
• Converts kg to g and vice
versa.
• Solves problems with the  • Reads and interprets  • Capacity in litres and  • Working out problems
measurement of capacity.  word problems  ml.  involving capacity.
• Converts litres to m and vice  involving capacity.
versa.
Teacher’s Notes
• Using a meter rule, let the learners find out how many centimetre are in metre. Guide them on how converting from metre to
centimetre and vice versa is done.
• Get different containers marked with litres (l) and others marked milliliters (ml). Let the learners tell how many ml containers were
used to fill the container marked l. Lead them in how to convert from litres to milliliters and vice versa.
• Let the learners recall how many grams are in one kilograms. Guide them on how to convert from kg to g and vice versa.
Assessment competences:
The learner is able to:
1. Calculate area and perimeter of plane figures.
2. Solve word problems involving length, mass and capacity.
THEME 2: NUMERACY$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P5$mw$, 3, 11, $mw$11$mw$, $mw$Integers$mw$, null, null, null, null, $mw$Topic 3:  Integers
This is a new topic. Introduce it using the idea of the number line and do enough practical work with the learners.
Then introduce operations without a number line but give learners practical examples and allow them to give many more similar
examples. By so doing, learners will slowly master the concept of integers.
Learning Outcome
The learner is able to use the number line to properly work out problems related to integers.
Life Skills
Ǧ Problem-solving.
Ǧ Critical thinking.
          
-  Draws number lines.  •  Describes positive and  • Positive and  •  Using number lines to describe
-  Identifies positive and negative  negative integers on  negative integers.  positive and negative integers.
integers.  number lines orally.
-  Arranges integers.  • Describes what “ordering  • Ordering integers.  • Writing integers in ascending
integers” is.  or descending order.
-  Uses symbols =, <, >, to  • Explains phrases like less  • Comparison of  • Comparing integers using
compare integers.  than, greater than or equal  integers.  symbols.
to, to compare integers.
-  Adds integers.  • Describes addition and  • Addition and  • Adding and subtracting
-  Subtracts integers.  subtraction of integers.  subtraction of  integers.
integers.
-  Solves simple word problems  • Reads word problems  • Simple word  • Solving simple word
involving integers.  involving integers.  problems.  problems involving integers.
Teacher’s Notes
• Introduce integers using number line which has both positive and negative numbers. Starting from the point marked 0 (zero),
describe forward movement as positive movement and backward movement as negative movement.
• Positive movement is represented by positive numbers and negative movement by negative numbers.
• Let the learners relate positive and negative numbers to profit and loss respectively and other daily life experiences.
Assessment Competences
The learner is able to:
1. Draw number lines.
2. Add integers.
3. Subtract integers.
4. Use symbols to compare integers.
5. Solve simple word problems involving integers.
THEME 6: ALGEBRA$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P5$mw$, 3, 12, $mw$12$mw$, $mw$Algebra$mw$, null, null, null, null, $mw$Topic 4: Algebra
This is not a new topic since it has already been explored in the previous classes. However, at this level, learners must get actively
involved in solving of algebra problems. Use examples that learners are familiar with to get them into forming algebraic expressions.
Learning Outcome
The learner is able to solve mathematical problems and puzzles using the knowledge of algebra.
Life Skills
Ǧ Critical thinking.
Ǧ Problem-solving.
          
The learner:  • Reads mathematical  • True mathematical  • Solving simple equations of
- Solves simple equations.  statements.  statements.  one variable.
- Collects like terms.  • Uses words like simplify in  • Like terms.  • Collecting simple like terms.
- Forms algebraic expressions.  sentences.  • Expressions in  • Forming algebraic
- Solves simple word problems  • Reads algebraic  algebra.  expressions.
involving algebra.  expressions.  • Simple word problems  • Solving simple word
• Reads word problems  involving algebra.  problems involving algebra.
involving algebra.
Teacher’s Notes
•  Introduce this topic by using a lot of mental work. Write the problem on the blackboard with numbers missing. Let the learners solve
the missing number. Refer to the missing number as the unknown. Use the alphabet letters to represent the unknown.
•  Introduce the term “like terms”, guide the learners on how mathematical operations are carried out on “like terms” and finally solve for
the unknown.
•  Give many numbers to learners to solve on their own.
Assessment Competences
The learner is able to:
• Solve equations.
• Simplify algebraic expressions.
RELIGIOUS EDUCATION$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P5$mw$, 1, 1, $mw$1$mw$, $mw$Faith$mw$, null, null, null, null, $mw$TOPIC 1: FAITH
Background to the Topic
This topic presents the concept of faith. Faith is exemplified by some Bible characters in the personalities of Abraham, Moses and Daniel.
It goes further to give examples of famous Christians who emulated the examples of some of the Bible characters to live faithful lives.
To live a life of faith, we need examples to emulate and use guidance from God’s word. But the learner should also be helped to
appreciate that the life of faith has challenges. The challenges can be overcome by perseverance. Help the learner to understand that we
also need faith in authority like the constitution, Electoral Commission and the electoral process, just as we have faith in the Bible. Assist
the learner to define and identify types of values.
Learning Outcome
• The learner is able to understand and appreciate that faith is important in his/her life.
Life Skills
• Critical thinking.
• Decision-making.
• Effective communication.
Values
• Faith
• Perseverance
• Co-operation
           
      
The learner:  The learner:  Meaning of faith and values  •  Reading the Bible text.  •  Bible
• Explains the  • Writes in his  Bible characters  •  Sharing experiences
concept of faith  own words the  • Abraham – Gen. 12: 1 – 5,  about faith.  •  Profiles
and its values.  meaning of  17:5  • Dramatizing  of st
• Explains how  faith/values.  • Moses – Exodus 1:15 – 22,  the Bible characters like  Perpetual
Bible  • Writes short  2:1-10  Daniel in a den of lions.  and
Characters  notes on Bible  • Daniel 6:1 – 28.  • Answering questions  Mbaga
Expressed their  characters.  Saints and Martyrs – learning  about the text.  Tuzinde
faith.  • Talks in simple  from their experience of faith.  • Group discussion on how  and other
• Explains how  language about  • Stephen – Acts 7:54 – 8:1  some famous Christians  Uganda
some famous  how some  • Acts 9:1 – 31  expressed their faith.  Matyrs.
Christians  famous  • St. Perpetual
expressed their  Christians  • Mbaga Tuzinde
faith.  expressed their
faith.
• Describes how  • Answers  Faith in authority  •  Identifying different types of  •  The
we can  questions about  • Constitution as an authority.  authority.  Uganda
express faith  authority.  • Electoral Commission as  •  Explaining how having faith  Constitut
in authority.  body that should express  in authority benefits the  ion.
faith in authority.  community.  •  Voter
• Electoral process and the  Education
learners.  Manual.
• Tells how one  •  Tells stories on  Faith and perseverance  •  Sharing experiences on  •  Bible.
can grow in  how one can  • Relating life of faith to a  how one grows in faith.  •  Piascy
faith.  grow in faith.  race in which  •  Reading and studying the  materials
perseverance is needed in  Bible text.  .
order to win.  •  Answering questions
1Tim 6: 12  about the Bible text.
2Tim 2: 9 –10  •  Discussing different types
Heb 10:23  of values.
           
      
•  Identifies types  •  Writes down  •  Armed to face problems –  •  Dramatic Bible reading.
of values.  some values  shield.
that help one in  Ephesians 6:10 – 16  •  Guided discussion and
life.  Psalm: 91: 1-6  sharing of experiences by
Prov. 30:5  the learners.
•  Types of values people
need today
•  Personal Family$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P5$mw$, 1, 2, $mw$2$mw$, $mw$Christianity and Islam$mw$, null, null, null, null, $mw$TOPIC 2: Christianity and Islam
Background to the Topic
This topic is a comparative study of a few facts about Islam and Christianity. It is meant to help the learner appreciate the fact that people
seek God in different ways. The differences in seeking God should help pupils to live with others in a community based on respect and
love having known that we are all creatures and seekers of God.
This topic presents facts about Islamic and Christian beliefs in the principles of democracy. It also presents the learners with some
knowledge of how to relate with others and how to sustain good relationships. When handling this topic, the teacher should use story
telling, brainstorming and question and answer and field visits (Mosque/Church). It is also important to use resource persons from the
Islamic community.
Learning Outcome
The learner is able to explore the facts about Islam, appreciate its existence, and articulate behaviours that build or destroy good
relationships.
Life skills
• Decision-making.
• Friendship formation.
• Self awareness.
Values
• Love
• Tolerance
• Appreciation
           
      
The learner:  The learner  Facts about Islam  •  Asking and  •  Interpreted
• Mentions the  • Talks about the  • Why we worship God  answering questions.  Qur’an.
reasons for  reasons for  • Allah  •  Studying the  Simple books
worshiping  worshiping God.  • Mohammed  information about the  on Islam.
God.  life of Mohammed.
History of Islam  Sharing what they know of
Ǧ Life of Mohammed  the beliefs of Islam.
•  Explains the  •  Writes in short
Ǧ Beginning of Islam as
history of  sentences on the
a religion
history of Islam
Islam.
•  Identifies the  •  Writes how they  Muslims beliefs and  •  Identifying the  •  Copy of
similarities and  can show respect  practices  similarities and  Qur’an.
differences  for people of  • Reading the Qur’an.  differences between  •  Voter
between Islam  different beliefs  • Pillars of Islam.  Islam and Christianity.  Education
• Similarities and  Manual.
and Christianity.  without losing  •  Discussing the pillars
differences with  •  News spirit
•  Explains  their own.  of Islam.
Christianity.  •  Piacy
Christian and  •  Drawing the diagram of
• Islamic and Christian  materials.
Islamic beliefs  the five pillars of Islam.
beliefs and principles
and principles of  of democracy.  •  Ms Uganda
democracy.  materials on
Democracy
           
      
•  Identifies  Writes a poem about  •  Practices of  •  Sharing views on the
aspects from  good relationships.  democracy in  meaning of democracy
Christianity and  Uganda.  and how it is practiced
in Uganda.
Islam that
Relationships  •  Discussing about
develop good
Ǧ Behaviour that  democracy and how
relationships.  can build or  it is practiced.
destroy
relationships.  Brainstorming on
Sustaining good  activities that promote
relationships.  good relationships..$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P5$mw$, 1, 3, $mw$3$mw$, $mw$God’s Word for Us$mw$, null, null, null, null, $mw$TOPIC 3:  God’s Word for Us
Background to the Topic
This topic presents to the learners God’s word: the Bible. It is meant to help the learner understand the uniqueness of the Bible.
It is important in that the learner understands that the Old Testament contains books which were written before the coming of Christ.
They explain God’s intervention in the history of mankind and His promise to send a saviour. The New Testament is written after the
coming of Jesus which is the fulfillment of God’s promise.
Help the learner to understand the centrality of the Bible in the life of a Christian. The Bible teaches guides and corrects people.
Help the learner to appreciate that as the Bible guides our way of life, the constitution does the same work of guidance to our lives. It is
important to help learners to understand how to respond to the sources of guidance, that is the Bible and Constitution.
Learning Outcome
The learner is able to understand that the Bible presents God’s self-evaluation to man with the purpose of setting him/her free from
trouble.
Life skills
• Critical thinking.
• Self awareness.
• Effective communication.
Values
• Co-operation
• Appreciation
• Obedience
           
      
The learner:  The learner:  The Bible  •  Drawing the structure  Bible
• Identifies the  • Writes  • Unique book  of the Bible.
Bible structures.  different  Ǧ Is. 40: 7-8, Psalm  •  Discussing the
books of the  11:1-5,  common
Ǧ Prov. 3: 1-2, Rom.  characteristics of
•  Identifies the  Bible.
15:4  books.
different types of  Ǧ Matt. 11:28  •  Naming the different
books in the  •  Reads the Bible  • Two parts;  books in the Old and
Bible.  texts.  Ǧ Old Testament  New Testament.
and New
•  Explains why the  Testament
Bible is a unique  • Types of books
book.  Ǧ History and law books
Ǧ History books
Ǧ Poetry and wisdom books
Ǧ Prophets
Ǧ Jesus Biography
Ǧ Letters
Revelation
           
      
•  Lists  •  Writes different  Different ways of teaching  •  Discussing different ways of  Bible
different  ways God  the truth  learning about the word of
ways God  inspired people  • Psalms;  God.
118: 1 –
inspired  to write his  •  Interpreting the
4 25: 4 –
people to  word.  messages to the
5 51: 1 –
write his  learners.
2 61: 1 –
word.  Relating the messages to their
daily life.
Proverbs 11:25 12:17-18
23:13-14
•  Identifies  The learner:  The Bible in our life  •  Discussing different ways in  Bible
ways in  • Writes ways in  • The Bible as out guide.  which God’s word can be
which God’s  which God’s  Ǧ Matt 4:1 – 11  applied in his/her life.
word can be  Ǧ Eph. 6:12 – 13, 17
word can be
applied in  • It corrects out ways
applied in
Ǧ Psalms 119: 105
his/her life.  his/her life.
Ǧ  2 Timothy 3:15-17
•  Discusses  •  Reads Bible  Our response to the Bible  •  Group discussion on how the  •  Bible.
how the  verses  • Reading the Bible  Bible changed people’s lives.  •  News print
Bible is  •  Recites the  Ǧ Deut 17:18-20  • Learners discuss what they  The
Ǧ Acts 8:27 – 30  have heard.  Uganda
relevant to  Bible verses.
Ǧ Revelation. 1:1-3  Ǧ Mark 4: 1-9  Constituti
our lives.
• Listening to the Bible  Ǧ Mark 4:13 -20
•  Explains  on
Ǧ James 1:22
how the  Constitution as a source of
constitution  guidance to our daily lives.  •  Sharing what they
serves as
understand by
guidance to
constitution.
the people.
•  Discussing the constitution of
Uganda and how it guides
people.
• Jesus and the children.
Ǧ Children discuss what Jesus
said about children.
• Reading of the verses about
children in the Bible.
TERM II$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P5$mw$, 2, 4, $mw$4$mw$, $mw$God’s Word For Us: Jesus$mw$, null, null, null, null, $mw$TOPIC 4: GOD’S WORD FOR US: JESUS
Background to the Topic
This topic helps learners to see the Old Testament prophecies/promises of the Saviour fulfilled when Jesus Christ came to earth.
It also shows/presents to the learner the exemplary teaching of Jesus and the need for repentance. You should stress in this topic the
care which should be accorded to the sick especially those suffering from HIV/AIDS.
It teaches the message of the Holy Week to help the learner appreciate the passion, death and resurrection of Jesus. While teaching this
topic, use dramatization, story telling and role play.
Learning Outcome
The learner is able to understand and explain the fulfilment of God’s promise to save mankind.
Life skills
• Problem-solving.
• Critical thinking.
• Effective communication.
Value
• Forgiveness
• Care
• Love
              
The learner:  The learner:  Fulfillment of prophecies  •  Reading the Old
• Relates some Old  • Reads Bible texts.  • Old Testament  Testament prophesies
Testament  • Writes simple  Is 7:14, 53:4-9  about Jesus and writing
prophecies to  stories about a  Zech. 9:9
             
 
•  the work of Jesus.  promise that  Micah 5:2  what each Prophet
was fulfilled.  foretold about Jesus.  •  Picture of
•  New Testament  Good
Matt. 3:13-17, Matt 21: 1 -10  News
Matt 12: 18-21  Bible
•  Describes some of  Reads some  Jesus teaching  •  Discussing situations  New
Jesus’ teachings.  texts in the  • Need for repentance  where repentance and  Testame
Bible.  Ǧ Luke 15:11-24  forgiveness are
nt pg.
needed.
•  Dramatizing the story of  119.
• Love for
enemies Mat.  the lost son.
5:43 – 45  •  Answering questions
about the texts read.  •  Bible
Luke 6:27-31
Discussing PIACY how
to care for materials
• Receiving God’s
people with HIV/AIDS,
word Luke 10:8 – 16
etc
Mark 6: 1-6
• Caring for the
sick/needy Luke 4:18-19
John 11: 25 - 26
•  Explains the  •  Talks about  Message of Holy Week  •  Dramatizing the  •  Bible
importance of  the  • Welcoming the King  events of the Last
Jesus’ life, death  importance  Ǧ John 12: 12- 19  Supper.
and resurrection.  of Jesus in  •  Studying the Biblical
his/her life.  texts.
•  Respecting God’s house
Ǧ Luke 19: 45 – 48  •  Dramatic Bible reading
Ǧ John 2:13-17  of the texts.
             
 
•  Remembering Jesus’
death.  •  Dramatization of
Ǧ Mark 14:22-25  cleansing of the
Ǧ 1Corinthians 11:23-26  temple
• Faith in Jesus
• Love of God
Ǧ 1John 4:7-21  •  Discussion of the
Ǧ 1Corinthians 13:4-8  Bible texts.
•  Power of God  •  Writing of short
Luke24:1-12  prayers thanking
24:36-43  Jesus for dying for
our sins.
•  Singing an Easter
song.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P5$mw$, 2, 5, $mw$5$mw$, $mw$We are the New People of God in the Spirit$mw$, null, null, null, null, $mw$TOPIC 5:  We are the New People of God in the Spirit
Background to the Topic
This topic presents the coming of the Holy Spirit as promised by Christ after his resurrection, on the day of “Pentecost”. The learner is
expected to be exposed to the work of the Holy Spirit, the gifts and the fruits that are bestowed on the followers of Christ.
Help the learner to know/understand that symbols are used to represent the Holy Spirit since the spirit is invisible. It is also important to
make children aware that since the founding of the church, the Holy Spirit has been actively at work. It is this same spirit that helped the
Apostles Peter, John and Philip in their work of evangelization.
Use story telling, brainstorming and discussion and role playing.  Allow children to exchange ideas to enable them grasp the concept.
Learning Outcome
The learner
ii) Able to understand and narrate the work of the Holy Spirit in the church.
Life skills
• Critical thinking
• Problem-solving
Values
•  Faith
•  Voluntarism
•  Co-operation
•  Helping
             
 
The learner:  The learner:  Coming of the Holy Sprit  •  Discussing the  •  Bible
•  Explains the  • Tells the promise  • Promise for the Holy  importance of keeping
promise of the Holy  of the Holy Spirit.  Spirit John 16:5-15  the promise.
Spirit.  • Reads the text on  Ǧ Acts 1:8
the promise of the  • Fulfillment
•  Describes the  Holy Spirit.  Ǧ Acts 2:1 – 13
fulfillment of the  Ǧ John 1: 1 - 3
promise of the Holy
Spirit.
•  Identifies the gifts and  •  Reads the Bible text  The work of the Holy Spirit  •  Studying Acts 2: 1-3 and
fruits of the Holy Spirit.  about gifts and  • Seven gifts of the Holy  telling how the Holy Spirit
fruits of the Holy  Spirit.  came at Pentecost.
Spirit.  -1 Corinthians 12:4-11
• Fruits of the Holy Spirit
Ǧ Gal 5: 22 - 23
             
 
•  Explains some  •  Writes the  Symbols of the Holy Spirit  •  Discussing the  •  Bible
symbols of the  symbols of the  meaning of symbols
Holy Spirit.  Holy Spirit.  •  Dove  John1:32  of the Holy Spirit.
•  Wind  John 3:7-8 John  • Drawing the
20:21-22 Acts  symbols of the Holy
•  Fire
2:3-4  Spirit.
•  Identifies work  •  Reads and  The Holy Spirit in the Church  • Role playing  •  Bible
of the Holy  writes simple  • Stephen  situations when one  •  News print
Spirit in lives of  sentences  Ǧ Acts 6:8-15, 7:1-60  may be unable to do  •  PIACY
about Stephen,  a task and needs  materials.
some
Philip, Peter  • Philip  help.
individuals in  and John.  Ǧ Acts 8:26-40  • Studying stories of
the early  Stephen, Philip,
Ǧ Luke 12:11-12
church.  Peter and John and
• Peter and John  identifying how they
Ǧ Acts 3: 1 -10  were changed by the
•  Writes short  Holy Spirit.
•  Gives the  • Gender roles and
sentences about  • Doing an exercise
aspects of the  equality in the church.
roles of men and  Ǧ Role of women in  about gender roles
work of the
women in church.  the church.  in the church.
Holy Spirit in
Ǧ Gender equality .
the Church
today.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P5$mw$, 2, 6, $mw$6$mw$, $mw$We are the Church$mw$, null, null, null, null, $mw$TOPIC 6: We are the Church
Background to the Topic
In this Topic, learners are exposed to the concept of the church not only as a building or a group believers in Christ, but also as a Body of
Christ.
Learners get knowledge of the responsibilities of church members. This topic, also teaches learners about how a person becomes a
member of the church. Once someone becomes a member of the church, he is given instructions. Those instructions are contained in
Apostle’s creed. The learners need to understand that the church is a community of believers who have activities to do together.
You can use story telling, question and answer and group discussions while teaching this topic.
Learning Outcome
The learner is able to explore and document, appreciate and explain the importance being a church member and the responsibilities
he/she has to accomplish for the church.
Life skills
• Self -awareness
• Decision -making
Values
• Faith
             
   
The learner:  The learner:  Nature of the church  •  Discussing the  Bible
• Identifies the  • Reads the Bible  • Characteristics of the  characteristics of the
characteristics and  references.  church; the body of Christ.  church members.
nature of the church  Ǧ 1Corithians 12:12
as the body of Christ.  Ǧ Romans 12: 4-5
Ǧ Colossians 1:17 -18
            
    

•  Describes the duties  •  Writes in short  Responsibilities of church  •  Brainstorming  Bible
of church members.  sentences the  members  on
duties of  responsibilities
church  of church
members.  members.
•  Explains how one  • Writes what  Becoming a member of the  •  Reading and
becomes a member  he/she will do  church.  memorizing the
of the church.  as a member  • Baptism  Baptism and
of the church.  Ǧ Acts 2:38  Confirmation
• “Reads the  • Confirmation  prayer.
•  Explains the terms
Apostles
“Baptism and  The Apostles Creed
Creed.
Conformation.  • World wide church Gal 3:27
• Crams and  •  Reciting the
• Communion Saints  Apostles Creed.
recites the
•  Describes what is  Ǧ Revelations. 7:8-10
Apostle’s
meant by the world  Revelations 8:1 - 4
creed.
wide Communion of
Saints.
•  •  Writes  Church activities  •  Listing ways of  •  Bible
different  • Worship  worship and  •  Copy of the
church  Ǧ Acts 2:41-47  prayer from  Apostles
activities.  • Service  experience and  Creed
Ǧ Ephesians 6:19  the Bible.
• Using our gifts
Ǧ 1 Thessalonians 5:16-18
Ǧ 2 Thessalonians 3:2
           
      
•  Describes  • Talks about  Vocations  •  Role playing the roles  • Bible
different  different vacations.  • Examples of  of different vocations.  • Newsprint
vocations and  • Writes roles of  vocations e.g.  • Pictures
their roles in the  different vocations  priesthood, teachers,  reflecting
community.  in the community.  doctors etc.  different
• Recognizing  professions
individual abilities
and qualities.
•  Describes  •  Writes simple  The work Jesus  •  Children give  •  Bible
Jesus’  sentences about  did as a child  examples of
experience as a  activities Jesus got  • Luke 2:42  activities Jesus
• Luke 2:51  engaged in as a
child and  involved in as a
Lessons young  child.
outside home  child.
people learn from  •  Children discuss
Jesus as a child.  the work they do
at home and
school.
TERM III$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P5$mw$, 3, 7, $mw$7$mw$, $mw$Witness$mw$, null, null, null, null, $mw$TOPIC 7:  Witness
Background to the Topic
This topic will expose to the learners that Christ is the light of the world. Help the learner to understand how Christ’s light can be seen in
our daily life.
The topic presents the concept of witness and how Christians should live as witnesses for Christ in their respective vocations/
occupations/professions. The learner is to learn the roles of:
• Returning officer.
• Presiding officer.
• Polling assistants.
• Polling constables.
The topic also presents how learners should be witnesses while performing their duties.
Learning Outcome:
The learner is able to understand and appreciate that Christians are witnesses/disciples of Christ in whatever circumstances they find
themselves.
Life skills
• Self-awareness.
• Effective communication.
• Problem solving.
Values
•  Honesty
•  Respect
•  Commitment
•  Patience
              
The learner:  The learner:  Christ the light  •  Singing songs about
• Explains how  • Writes ways in  • How Christ is the  sharing the light of  •  Bible
Jesus is the light  which Christ is  light.  Christ.  •  Biographies/literature
of the world.  seen as a light in  Ǧ John 8:12 - 20  about the people
•  Discussing ways in
• Describes how  us and in the world.  • How Christ’s  mentioned.
which Christ is seen
Christ’s light can  light can be  •  Pictures of the people
as the light in us and
be seen in us.  seen in us.  mentioned.
in the world.
Ǧ Luke 18:35-43
Ǧ Luke 1:10 – 17
Ǧ John 11:33 – 36
Ǧ Mark 10: 13-16
•  Describes  •  Writes the meaning  Witnessing for Christ  •  Discussing ways of
different ways of  of witness and  • Concept of witness.  witnessing for Christ.
witnessing for  ways of witnessing  • Living as a
Christ.  for Christ  witness for
Christ.
Ǧ Mathew 5:14-16
• Spreading the word.
Ǧ Mathew 28:19-20
Ǧ Ephesians 4:11-12
•  Ways of  •  Discussing in groups
witnessing for  different Christians in
Christ.  history who have
Ǧ  Ephesians 4:7  witnessed for Christ.
Ǧ  Kivebulaya
Ǧ  Mother Tereza
Ǧ  Nelson Mandela
Ǧ  Nyerere
Ǧ  1Timothy 3:1 – 2
Ǧ  Mathew 5:14-16
              
•  Demonstrates  •  Talks about how  How to reflect the  •  Discussing the  •  Voter
the Christian  to reflect the light  light of Christ to  values that  Educations
service to the  of Christ to other  other people  promote good  Manual
community as a  people.  Ǧ Values that share  • behaviour.
witness to  good behaviour.
Christ.  Ǧ Avoiding moral
• Explains how to  degeneration in
form healthy  society.
relationships.  Ǧ The role of a returning
officer, presiding
officer, polling
assistant, constable,
etc.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P5$mw$, 3, 8, $mw$8$mw$, $mw$Discipleship and its Rewards$mw$, null, null, null, null, $mw$TOPIC 8:  Discipleship and its Rewards
Background to the Topic
This topic presents the idea of discipleship to the learner as well as the teaching of Jesus about discipleship. It further gives knowledge to
the learners about the qualities and examples of discipleship. It also gives examples of famous Christians who emulated the discipleship
as understood and taught by Jesus.
This topic teaches learners about relationships, qualities of a good friend and Jesus as a good friend. It also gives some knowledge on
the polling process as seen in the roles of election observers and election monitors. The teacher can use group discussion, explanation,
question and answer, and role-play in teaching this topic.
Learning Outcome:
The learner is able to understand and explain the concept of discipleship and describe Jesus’ teaching about discipleship.
Life skills
• Friendship formation.
• Critical thinking.
Values
Ǧ Cooperation  Ǧ Respect
Ǧ Love  Ǧ Patience
              
The learner:  The learner,  Discipleship  •  Brainstorming on  •  Bible
• Describes  • Tell Jesus  • Describe discipleship  Jesus’ teachings on
discipleship  teaching on  • Jesus teaching  discipleship.
Discipleship.  Ǧ Mark 1:16-20
• Ǧ Mathew 4:23-25
•  Explains Jesus’  •  Writes some  Examples of  •  Discussing what
teaching on  examples of  discipleship  Jesus taught about
discipleship  discipleship  • Spiritual uprightness  discipleship.
• Comfort in sorrow.
• Being humble.  •  Identifying different
• Being pure in heart.  examples of
• Working for peace.  discipleship.
• Courage in
persecution.
Ǧ Mathew 5:1 – 10
Ǧ Luke 12: 29 – 31
•  Lists some  •  Reads the lives of  Some famous Christians  •  Profiles of
famous  some famous  who lived a life of  famous
Christians who  Christians who  discipleship  Christians like
Ǧ St. Francis of Assisi
lived a life of  lived a life of  St. Francis of
Ǧ St. Clare
discipleship.  discipleship.  Ǧ St. Augustine  Assisi$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P5$mw$, 3, 9, $mw$9$mw$, $mw$Relationship With God$mw$, null, null, null, null, $mw$TOPIC 9:  RELATIONSHIP WITH GOD
Background to the Topic
This topic helps the learner to explore the concept of the Trinity: the “three persons in one”. It helps the learner to explore the roles of
each personality in the Trinity.
The relationship between the Trinity reflects love, it is the same love that should exist and guide the relations of God’s creatures. This
topic gives examples of Christians who to their best, lived and practiced love of God and love of fellow human beings. The topic
challenges the learner to respond to that divine love by emulating the examples of some famous Christians.
The suggested methods will include singing, reading the Bible and discussions.
Learning Outcome
The learner is able to study and articulate the roles played by the three persons: God the FATHER, God the SON and God the HOLY
SPIRIT.
              
•  The learner:  The learner:  Trinity  •  Memorizing the Bible  •  Bible
Describes the  • Writes the roles  • God the Father  verses on the Trinity.
role of the three  of the three  Ǧ 1 John 3:1  •  Discussion of the
persons of the  persons of the  Ǧ Luke 12:29-30  verses
Trinity.  Trinity.  Ǧ 1 John 4:8-10  •  Guided discovery on
• Writes a simple  • God the Son John 15:9-  the roles of each
•  Identifies the  poem about the  10  person.
three persons  trinity  Ǧ John 8:19
which make the  • God the Holy Spirit  •  Singing a song of the
Trinity  Ǧ Romans 5:5, 8:9-17  Trinity.
• Concept of the Trinity
•  Explains the
Ǧ Mathew 3:16-17  •  Creative writing
role of each
Ǧ Mathew 2:28:19
person
Ǧ 1Peterϭ͗Ϯ
              
•  Identifies the  •  Reads the  Two great  •  Studying Bible
two great  Bible verses.  commandments  references and
commandments  • Jesus teaching John  discovering the role
•  Writes the two  15:9-12  God the Father Son
Jesus taught.
great  Mathew 7:12  and the Holy Spirit
Mathew 5:43-44.  plays.
•  Responds to  commandments.
• Examples of  •  Memorizing the great
God’s love by  • Talks about  commandments taught
Christians who  Christians Who loved
obeying His  by Jesus.
showed love  without
commandments
to others.  discrimination
and loving  •  Dramatizing ways
• Reciting the two  • Our response
others  they can show Gods
great
love to others.
commandments.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P5$mw$, 3, 10, $mw$10$mw$, $mw$Hope$mw$, null, null, null, null, $mw$TOPIC 10: HOPE
Background to the Topic
This topic aims at equipping learners with knowledge and skills that will encourage them never to give up. It explains to the learners how
people waited for a Saviour right from the Old Testament times. The learners will be exposed to the messages of hope in Psalms,
Jeremiah and Isaiah.
The topic of hope will also be applied in the learners’ daily lives. The methods of instruction will include reading the Bible, discussion,
singing, creative writing and role playing.
Learning Outcome
The learner is able to:
• Appreciate the fact that God is the source of hope in all circumstances.
• Develop skills that enable him/her to keep going on even under difficult circumstances.
Life skills
• Coping with emotions
• Decision-making
Values
• Faith
• Hope
              
The learner:  The learner,  Psalms of Hope  •  Bible
• Explains  • Reads Luke 2:42  Psalms 31:24  •  Memorizing Psalms
Psalms of hope  • Psalms of hope.  33:20, 33:22  of Hope.
as reflected in  34:17-18, 42:5
71:5 – 7  •  Discussing of the
the Bible.
• God give strength.  message in the
• God gives  Psalms.
protection.
•  Writes how hope  • God listens.  •  Writing a prayer
in God can help  • God is with us.  asking God to give
him face
him hope in
difficulties.
difficulties.
•  Explains the Old  •  Tells about the hope  Old Testament teaching  •  Role playing on how to  •  Bible.
Testament  that God gives.  about Hope  cope with teenage
teaching about  • Hope in trouble  pregnancy and other  •  PIACY
Ǧ Jeremiah 6:22-28  forms of trouble.
the hope that  materials.
Ǧ 23:5-6
God gives.
              
Ǧ 31:1-5  Reading and
Ǧ 31:31-34  discussing of the
Hope for Messiah Isaiah:  Bible texts.
11:1-10
•  Describes how  •  Tells how  Coming of the Messiah  •  Memorizing the  •  Bible.
people were  people were  • Zechariah vision  Bible verses.
prepared for  prepared for the  Luke 1:5-25,
the coming of  coming of the
the Messiah.  Messiah.  •  Preparation
Luke 1:25 – 38  •  Singing a song
about the birth of
• The Messiah is born  the Messiah.
Luke 1:39-45
• Wise men welcome the
Messiah.
Mathew: 2:1-11.
•  Explains how  •  Talks about how  Christian hope  •  Role playing the
God gives  God gives hope  • Hope of external life.  wise men going to
hope for  external life.  1Thess 4:13-14  see the Messiah.
1Peter 1:3-4
external life.
Personal response.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P5$mw$, 1, 1, $mw$1$mw$, $mw$Surat Al-Zilzala$mw$, null, null, null, null, $mw$Topic 1:  Surat Al-Zilzala
General Background
Surat Al-zilzala at is the 99th chapter in the Qur’an,
It shows that any deed done in life, even the most secret, will be brought to full light of day. The Surah was intended to guide people to
do good and abandon evil. Hence this topic will help learners to know there is life after death, and that whatever a person does, good or
bad, is accounted for both here and in the hereafter. The learner will therefore be able to properly choose and develop value.
Methodology
•  Recitation
•  Rote method
•  Discussion
•  Demonstration
Life skills and Values
• Effective communication.
• Creative thinking.
• Decision- making.
Learning Outcome
• The learner is able to understand and appreciate the content of the Surah, adopt and practice values advanced by the Surah and
demonstrate life skills for maintaining peace in society.
             
 
The learner:  The learner:  •  Recitation of Surah
• Recites  • Reads,  Al-zilzala Chapter 99.  •  Invite a Mullah or school  •  Qur’an.
Surat AL-  writes,  Sheik to assist recite the  Resource
Zilzala.  pronounces  Surah correctly.  person.
and uses the  • Supervise their individual
following  recitation and ensure
words related  memorization is done
to the topic  correctly.
correctly:  Memorization of the
Ǧ Surah  Surah.
•  Interprets  Ǧ Al-zilzala  •  Meaning of the Surah.  • Guide learners to tell the  • Markers .
the  Revealed  meaning of the Surah.  • Chart
meaning  displaying
of the  the meaning
Surah.  of the Surah.
•  Relates  •  Relating the message of the  • Use brainstorming and  • Charts
the  Surah to real life.  guided discussion to get  showing
message  •  Life after death.  the message and lessons  examples of
•  Deed done in life, even the most  from the Surah.  values in
in the
secrete will be brought to the full  • Discuss factors that  our society.
Surah to  • Qur’an.
light of day.  influence values e.g.
his/her
•  Do good and abandon evil.  family, peers,
daily life.
•  What mankind does, good or  environment and how
bad, shall be accounted for.  these values prepare an
•  Proper choice and development of  individual for the Day of
values e.g. honesty, respect for self  Judgment.
and others, justice, peacefulness,
cleanliness, etc.
Suggested Competences for Assessment
• Reciting Surat Al-Zilzala.
• Explaining the meaning of the Surah.
• Relating the Surah to daily life.
THEME 2: HADITH: TRADITIONS OF THE PROPHET (PBUH)$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P5$mw$, 1, 2, $mw$2$mw$, $mw$Settlement of Debts$mw$, null, null, null, null, $mw$Topic 2: Settlement of Debts
General Background
A debt is something that needs to be paid off. It could be physical or not. It is recommended by Prophet Muhammad (PBUH) that when
you are in debt, try to repay it in order to keep good relationship with people.
Methodology
•  Brainstorming.
•  Discussion.
•  Poetry.
•  Question and answers.
Life Skills and Indicators
• Interpersonal relationships.
• Friendship formation.
• Decision-making.
Learning Outcomes
• The learner is able to read Prophet Literature and appreciate the message therein; practices life skills and demonstrates values for
settling debts.
            
      
•  Narrates two  The learner:  In groups allow learners
Hadiths  • Reads, spells,  •  Hadith concerning settlement of  to share lessons learnt
concerning  writes,  debts.  from the Hadith.
settlement of  pronounces and  Ǧ The prophet said: “if you will give me
debts.  a guarantee on six points, I will
uses the
guarantee paradise for you: when
following words
you speak, tell the truth; when you
related to the  promise, perform; when you borrow,
•  Interprets  topic correctly:  fulfill the promise ….”
the meaning  Ǧ Debts.
of the  Ǧ Guarantee.  •  Hadith concerning settlement of
Hadith  Ǧ Promise.  debts.
Ǧ Perform.  The Prophet said “ The signs of a
Ǧ Borrow.  hypocrite are three: when she/he
Ǧ Hypocrite.  talks she/he lies, when he/she is
Ǧ Embezzlement.  entrusted he/she promises she/he
Entrusted.  does not fulfill”
Interprets the  Interpretation of the meaning of the  • Interpret to the learner the  •  Chart
two prophetic  Hadiths.  meaning of the Hadith.  •  Markers
traditions.  • Guide the learner to recite  •  Learners
a poem on keeping good  textbook.
relationships.
Discusses the  •  The importance of the Hadith.  • Telling the
importance of  importance of the
Hadith.  Hadith.
Relates the two  •  Relating the two Hadiths to his/her  • Use brainstorming and
Hadiths to  daily life  guided discussion to
her/his daily life  help learners relate
            
      
•  Things that can build or  the message from
destroy relationships e.g.  Hadith to daily life.
sharing, breaking a promise,
etc.
Suggested Competences for Assessment
•  Narrating two prophetic traditions regarding settlement of debts.
•  Interpreting the meaning of the given Hadith.
•  Explaining the importance of the Hadith.
•  Mentioning lessons learnt from the Hadith.
•  Role playing consequences of not settling debts.
•  Role playing consequences that can build or destroy relationship.
THEME 3: TAWHID (FAITH)$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P5$mw$, 1, 3, $mw$3$mw$, $mw$Resurrection and Judgment$mw$, null, null, null, null, $mw$Topic 3: Resurrection and Judgment
General Background
Belief in the Day of Judgment is the fifth Pillar of Iman. It is very important because such a belief controls the actions of a believer. It
involves the belief in the Day of Judgment and everything related to that day like death, such as after death and before resurrection.
Resurrection is when the dead will come back to life. After the second blowing of the trumpet, people will be resurrected. They will be
gathered in one place where judgment will take place.
Methodology
• Guided discovery.
• Dramatization.
• Question and answer.
Life Skills and Indicators
• Decision making.
• Creative thinking.
Learning Outcome
The learner will know and tell the difference between resurrection and judgement, appreciate the events of resurrection and those that
will lead to the Day of Judgement as well as demonstrate skills for living a harmonious life leading to a better abord in the here after.
            
      
The learner:  The learner:  Resurrection  •  Review the previous
• Recognizes and  • Reads, pronounces,  Ǧ Blowing the trumpet.  topic - Surat Al-  •  Learners.
tells the  writes, spells and  Ǧ Resurrection.  Zilzala.  textbook.
relationship  uses the following  Ǧ Gathering of all people.  • Guide learners in a  •  Trumpet.
words related to the  Ǧ Receiving books of  discussion in the  •  Files.
between
topic correctly;  records.  events of the day of
resurrection and  Ǧ Resurrection  Ǧ Accountability.  resurrection.
judgement.  Ǧ Judgment  • Group learners to
Ǧ Creativeness  dramatize the
Ǧ Accountability
resurrection day.
Ǧ Gathering
•  Outlines the  •  Significance of  • Individually task
significance of  resurrection and  learners to outline the
resurrection and  judgment.  significance of the day
•  Hope in an individual.  of judgement.
judgement
•  Live well in society.
•  An individual lives
consciously.
•  Carefully to choose
what we do.
Suggested Competences for Assessment
• Describing the events of resurrection and judgment.
• Explaining the significance of resurrection and day of judgment.
THEME 4: FIQH (PRACTICE)$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P5$mw$, 1, 4, $mw$4$mw$, $mw$Fasting$mw$, null, null, null, null, $mw$Topic 4: Fasting
General Background
Fasting generally is “to abstain from doing certain things.” In Islam, it refers to abstaining from eating, drinking and sexual intercourse
from dawn until sunset with the intention of fulfilling Allah’s commands. Knowledge about this topic will help learners develop measures
for choosing values rightly and to practice patience and endurance life skills.
Methodology
• Discussions.
• Question and answer
Life Skills and Indicators
• Appreciation.
• Standing for one’s values and beliefs.
• Interpersonal relations.
Learning Outcomes
The Learner is able to know and understand the importance of fasting, appreciates the need for perfecting it and practices moral values
linking them to his/her creator.
            
      
The learner:  The learner:  •  Definition of fasting  •  Guide learners to
• Defines fasting.  Writes, spells, reads,  Abstaining from eating,  discuss the definition  •  Learners’
pronounces and uses  drinking and sexual  of fasting.  textbooks.
the following words  intercourse from dawn  •  Summarize learner’s
related to the topic  up to sunset, during the  responses.
correctly:  months of Ramadhan.
•  Explains reasons  Ǧ Fasting  •  Reasons for fasting  •  Brainstorm about the  •  Learners’ text
for fasting.  Ǧ Abstinence  Ǧ  To thank God.  importance of fasting.  books.
Ǧ Ramadhan  Ǧ  Repenting.
Ǧ Dawn  Ǧ  It is a pillar of Islam.
Ǧ Subset  To get rewards.
•  Describes people  Exempted.  •  People who should fast  •  Help learners to
who should fast  Ǧ  Mature Muslims.  mention people who
and those who  Ǧ  Sane Muslims.  should fast.
care exempted.  •  People exempted  •  Task them further to
from fasting  describe those
Ǧ  Young children.  exempted from fasting.
Ǧ  Menstruating women.
Ǧ  Breast feeding mothers.
Ǧ  Sick people.
Ǧ  The insane.
Ǧ  Travelers.
•  Very old people.
            
      
•  Explains things  •  Things that spoil fasting  •  Guide learners to  •  Learners’
that spoil fasting.  Ǧ  Menstruation.  discuss things that spoil  textbooks.
Ǧ  Eating and drinking.  fasting.
Ǧ  Playing sex during
the day.
Vomiting.
Suggested competences for Assessment
•  Defines fasting.
•  Outlining the importance of fasting.
•  Describing people exempted from fasting.
•  Explaining things that spoil fasting.
THEME 5: HISTORY OF ISLAM$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P5$mw$, 1, 5, $mw$5$mw$, $mw$Prophet Muhammad at Madina (PBUH)$mw$, null, null, null, null, $mw$Topic 5: Prophet Muhammad at Madina (PBUH)
General Background
Prophet Muhammad (PBUH) migrated from Mecca to Madina (Hejira) in the year 622A.D. It was an order from God due to increased
persecution in Mecca. Secondly, Prophet Muhammad was invited by the people of Madina to help them resolve conflicts that existed
there, and to spread Islam in Madina.
Methodology
• Discussions.
• Brainstorming.
• Story telling.
Life Skills and Values
Ǧ Appreciation.  Ǧ Interpersonal relations.
Ǧ Standing for one’s values and beliefs.
Learning Outcomes:
The learner is able to understand and appreciate the behaviours of Prophet Muhammad (PBUH) at Madina and is able to demonstrate
those behaviours into day to day life.
            
      
The learner:  The learner:  •  Prophet,
• Describes Prophet  • Reads, writes,  Muhammad  Holy Qu’ran
Muhammad’s  spells,  (PBUH) at  •  Guide learners to identify  Constitution of
leadership style in  pronounces  Madina.  some problems that were in  Uganda.
Madina (PBUH)  and uses the  Madina before migration.
•  His life as a leader  Ǧ  No unifying leader.
following words
Ǧ  Unified the people  Ǧ  Tribal wars.
related to the
under one  Ǧ  No laws governing the city of
topic,  leadership.  Madina, etc.
Ǧ Tribal wars.  Ǧ  Stopped tribal  •  Guide learners to compare the
Ǧ Constitutional  wars in Madina.  Constitution of Uganda with
Laws.  Ǧ  Introduced the  the Qur’an. (Muslim
Ǧ Leadership  Madina  constitution).
roles.  Constitution.  Help learners to identify the
importance of a constitution.
•  Mention the name  •  Write and read  •  Prophet  •  Guide learners to tell various
of the first Mosque  simple story of  Muhammad’s life  activities of Prophet
built in the history  prophet  as a massager in  Muhammad at Madina.
Muhammad’s
of Islam  Madina
work in Madina
Ǧ  Built a Mosque.
           
    

• Explain how  •  Use simple sentences to  Ǧ  Taught and preached  Ǧ  Draw the Mosque
Prophet  retell activities of prophet  the religion of ALLAH.  of Madina.
Muhammad  Muhammad at Madina  Ǧ  Sent his companions  Ǧ  Ask learners to
outside Madina.  write a story about
(PBUH) managed  •  Write short sentences  Ǧ  He sent envoys to various  Prophet’s
to spread the new  using with empathies of the  kings and tribal leaders  Muhammad’s
religion of Islam  following words.  asking them to join the  mission in Madina.
Ǧ  Preaching  religion of Islam.
Ǧ  Envoy
• Identifies battles in  •  Read, write and spell the  •  Prophet Muhammad  Ǧ  Guide learners to  Ǧ  Learners’ Text
which Prophet  following new words  as a commander  mention the battles  book
Muhammad  correctly:  Ǧ  The battle of Badr.  Prophet
Ǧ  Battle.  Ǧ  The battle of Uhud.  Muhammad
(PBUH)
Ǧ  Badr.  Ǧ  The battle of Khandaq.  participated in.
participated.  Ǧ  Uhud.  Ǧ  Help learners to
Ǧ  Khanndaq.  discuss lessons
•  Write short sentences  they learn from
showing how they can lead  Prophet
an activity.  Muhammad.
•  Share experiences where
they participate in group
activities.
Suggested Competences for Assessment
•  Explaining Prophet Muhammad’s leadership style in Madina.  •  Defining a constitution.
•  Describing how Prophet Muhammad spread the new religion of Islam.  •  Explaining the importance of a constitution.
•  Identifying various wars Prophet Muhammad participated in.  •  Comparing the Ugandan constitution with the Qur’an
(Muslim Constitution).
TERM II
THEME 1: READING FROM THE QUR’AN$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P5$mw$, 2, 6, $mw$6$mw$, $mw$Surat Al-Kauthar (Chapter 108)$mw$, null, null, null, null, $mw$Topic:  Surat Al-Kauthar (Chapter 108)
General Background
This Surah was intended to comfort Prophet Muhammad (PBUH). He was going through very hard times as his own people had turned
against him and were resisting and opposing his mission. His companions also saw no chance of success with him. Besides, the Surah
foretold the destruction of his enemies. Thus, the topic is important to the learners because it gives hope for people in problems, as it
equips them with life skills for patience, perseverance and keeping on work however hard the circumstances. The learner, therefore is
expected to:
• Protect truthfulness and stick on it.
• Have hope in the future.
• Depend on Allah and elders in case of a problem.
Methodology
•  Recitation.
•  Rote method.
•  Discussion.
•  Demonstration.
•  Role play.
Life Skills and Indicators
•  Creative thinking.
•  Patience.
•  Decision-making.
•  Perseverance.
Learning Outcomes
The learner is able to know and appreciate the life that was lived by the Prophet (PBUH) and demonstrate skills for coping with situations.
            
      
•  Surat Al-  The learner:  •  Recitation of Surat  •  - Recite the Surah in
Kauthar  • Reads, writes spells  Al-Kauthar (Chapter  its original form.
(Chapter)  pronounces and  108).  •  Let learners listen as
uses the following  •  Memorization of the  you make the
words related to the  above given Surah.  recitation atleast thrice.
•  Recite the Surah
topic:
and let learners
Ǧ Kauthar.  repeat after you.
Ǧ Slaughter.  •  Divide learners into
Ǧ Barren.  different groups.
Ǧ Belittle.  •  Make a recitation of
the Surah and let one
of the groups recite
after you while others
listen.
•  Give each group the
same opportunity.
•  Interprets  •  Meaning of the  •  Tell learners the
the  Surah  English
meaning of  Ǧ  Verse 1: Surely, we  interpretation of
the Surah.  have given you a lot of  the Surah.
good things so pray to  •  Help learners to
your God and sacrifice  discover how the
•  Relates the
to him.  meaning of the Surah
message in the
Ǧ  Verse 3: He who  relates to their actual
Surah to the
hates you is the  life.
learner’s actual
one cut off.
life.
            
      
Ǧ  The message in  •  Guide learners to
the Surah.  make a drama on
scenes depicting the
need for turning to
Allah for prayer
whenever in problems
•  Guide learners to
discuss issues in the
Surah that relate to
their daily life.
Help learners to tell
their experiences
about how they solve
their problems.
Suggested Competences for Assessment
•  Reciting the Surah.
•  Giving the meaning of verses in the Surah.
•  Telling lessons learnt from the Surah.
•  Dramatizing how turning to Allah in prayer can solve people’s problems.
THEME 2: HADITH: TRADITIONS OF THE PROPHET (PBUH)$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P5$mw$, 2, 7, $mw$7$mw$, $mw$Good Neighbourliness$mw$, null, null, null, null, $mw$Topic 2:  Good Neighbourliness
General Background
Good neighbourliness in one of the values any person is asked to promote. It is intended to knit a strong, coherent and caring society. In
this society, everybody is expected to enjoy care and protection which are a result of the good relations brought about. One of the social
misdeeds a Muslim can ever commit it to be unkind to a neighbour. Thus, this topic will help the learner to develop life skills and values
for living harmoniously in society.
Methodology
• Group discussion.
• Demonstration.
• Story telling.
Life Skills and Values
•  Effective communication.
•  Problem-solving.
•  Negotiation.
•  Empathy.
•  Caring.
Learning Outcomes
The learner is able to appreciate the need for good neighbourliness, show Islamic social values and demonstrate love and care for others
in the community.
            
      
The learner:  The learner:  •  Hadith concerning good  •  Help learners to read  •  Textbooks.
• Narrates two  • Reads, spells,  neighbourliness  and write the Hadith  •  Chart which has
prophetic  pronounces, writes  Ǧ The Prophet said “A  correctly.  the Hadiths.
traditions  and uses the  man whose neighbour
is not safe from his  •  Supervise them as they
concerning good  following words
misdeeds is not a  are writing.
neighbourliness.  related to the topic  believer in Islam”
correctly.  Ǧ The Prophet (PBUH)
Ǧ Neighbour  •  Let the learners define
said: Let the believer in
Ǧ Safe.  and write the definition
Allah and the Day of
Ǧ Misdeeds.  of a neighbour.
judgement honour his
Ǧ Believer.
Ǧ Obligations.  neighbour (Muslim and
Bukhar).
•  Lady Aisha (RA) said the
Prophet is Allah said:
Jibreal advised me so
repeatedly, to care for my
neighbour that I thought my
neighbour is my inheritor
(Bukhar and Muslim).
•  Interprets the  •  The meaning of the  •  Explain the prophetic
Prophetic  prophetic traditions.  traditions.
traditions.  •  Even if one does all other  •  Help them to identify
religious obligations but  the meaning and allow
does not treat his/her  them to write it.
neigbours well, he/she may
go to hell.
            
      
•  Relates the  •  How information in  Ǧ  In groups, help
information  the Hadith relates to  learners to explain  •  Charts.
in the Hadith  daily life.  why a neighbour  •  Textbooks
to daily life  •  Islam encourages  should be treated  .
experience.  sustenance of  well.
good relations  Ǧ  Guide them to
through the  dramatize a good and
following.  a bad neighbour.
Ǧ  Visiting neighbours  Ǧ  Ask them to write
especially on  what they learn from
occasions of death,  the drama.
sickness, births,
weddings, etc.
Ǧ  Avoiding to do any ill
to a neighbour.
Ǧ  Talking well of
the neighbours.
Ǧ  Being generous.
Extending help.
Suggested Competences for Assessment
•  Giving two traditions on good neighbourliness.
•  Explaining the meaning of the traditions.
•  Dramatizing good neighbourliness.
•  Outlining lessons learnt from the play.
THEME 3: TAWHID (FAITH)$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P5$mw$, 2, 8, $mw$8$mw$, $mw$Paradise and Hell$mw$, null, null, null, null, $mw$Topic 3:  Paradise and Hell
General Background
Description of paradise and hell are important for any person to adhere to commandments of Allah. Temporarily, life of this world is a
great temptation to man and this may lead people to ruining their lives as well as the world. Knowledge about existence of paradise and
hell is crucial to the learner for it will model one’s life and hence guarantee them safety and harmonious living in their societies.
Methodology
• Picture description.
• Demonstration.
• Discussion.
Life Skills and Indicators
•  Appreciation.
•  Honesty.
•  Trust worthiness.
•  Co-operation.
•  Obedience.
Learning Outcomes
The learner develops knowledge about the existence of Allah, appreciates the importance of life skills for succeeding both in life and in
the hereafter.
          
       

The learner:  The learner:  •  Definition of paradise and hell  •  Help learners to  •  Learners’
Defines paradise  • Reads, spells,  Ǧ Paradise (Jannah) is a  define paradise and  textbook
and hell.  pronounces, rites  house of blessing for those  hell.  •  Charts
and uses the  who do good work and believe  •  Allow them to write
following words  in God (Allah) and do what  down points.
related to the topic  God commands them to do.
•  Interprets the  Ǧ Paradise.  •  The meaning of the prophetic  •  Explain the
Prophetic  Ǧ Hell.  traditions:  prophetic traditions.
traditions.  Ǧ Hot liquids.  Ǧ Even if one does all other  •  Help them to
Ǧ Good doers.  religious obligations but does  identify the meaning
Ǧ Bad doers.  not treat his/her neighbours  and allow them to
Ǧ Jannah.  write it.
well, he/she may go to hell.
Ǧ Allah/God.
•  Describes  •  Description of paradise and  •  In groups, let the  •  Charts
paradise and  Hell.  learners describe  •  Qu’ran
hell.  Ǧ  Paradise has got everything  paradise and hell.  •  Textbooks
good that one may think of  •  Demonstrate
e.g. good rivers, good  paradise and hell.
environment, neighbour
neither hot nor cold, good
fruits, etc.
•  Hell has got burning fire which
does not stop, hot liquids with
a bad smell, etc.
Suggested competences for Assessment
• Defining hell and paradise.
• Discussing things that will be found in paradise and in hell.
• Describing the kind of people who will go to paradise and to hell.
THEME 4: FIQH (PRACTICE)$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P5$mw$, 2, 9, $mw$9$mw$, $mw$Tarawiih and Idd Prayers$mw$, null, null, null, null, $mw$Topic 4:  Tarawiih and Idd Prayers
General Background
Tarawiih and Idd are optional prayers of great significance in the life of an individual. Besides getting rewards for performing them, people
meet, socialize, acquire new friends and solve their problems as a team. They signify unity of the faithful.
Methodology
• Demonstration.
• Discussion.
• Role playing method.
Life Skills and Values
• Effective communication.
• Interpersonal relationships
• Friendship formation.
Learning Outcomes
The learner is able to perform Tarawiih and Idd prayers perfectly and demonstrate life skills for ensuring peace and unity in society.
            
      
The learner:  The learner:  •  Definitions  •  Help learners to  •  Holy Qur’an.
• Defines  • Reads, spells,  Ǧ  Tarawiih prayers are  differentiate between  •  Newspapers
Tarawiih and  pronounces, writes  specific prayers offered  the two Idds by defining  •  Textbooks.
Idd prayers.  and correctly uses  during the month of  them and Tarawiih.
the following words  Ramadhan.  •  By show of hands, ask
related to the topic:  Ǧ  It is Sunnah for both  them if they have ever
Ǧ Sunnah.  men and women. They  performed any of the
Ǧ Prayers.  are offered after the Isha  above prayers.
Ǧ Tarawiih.  prayer.
Ǧ Idd.
Ǧ  Muslims celebrate two
Ǧ Celebration.
Ǧ Praise.  Idd- days: el-Fitr which
Ǧ Unity.  marks the end of the
Ǧ Repentance.  month of Ramadhan and
Ǧ Performance.  Idd Adhuha celebrated
Ǧ Dhul Hijja.  in the month of Dhul hijja
Ǧ Congregation.  when Muslims are
performing Hijja.
•  Importance of Tarawiih  •  In groups, let learners  •  Jesus (covering
•  Describes the  and Idd prayers:  demonstrate how Idd  cloth) Hijab,
importance of  Ǧ  Brings about unity  is performed.  Kanzu.
Tarawiih and Idd  among Muslims.  • Another group  • Mats.
prayers.  Ǧ  Get rewards.  demonstrates Tarawiih  • Caps.
Ǧ  Repentance.  • Stick.
prayers with the
Ǧ  Supplication.
Ǧ  Praise.  guidance of the teacher.
Celebration.  • Summarise their
demonstrations.
          
       

•  Describes Idd  •  Description of Idd and
and Tarawiih  Tarawiih prayers.
prayers.  Ǧ  Both performed in a
congregation (group) and
led by Iman.
Ǧ  Tarawiih is offered in even
rak’ah and every after two
rak’ahs, Tahiyat is said and
salam.
Ǧ  Idd prayer has two rak’ahs
and we begin with praying
and end with Khutuba
(sermon).
Ǧ  Idd-el-fitri the sermon
reflects the month of
Ramadhan.
Idd Adhuha the sermon
reflects Prophet Ibrahim and
his son Ismail.
Suggested Competences for Assessment
•  Defining Idd and Tarawiih prayers.  •  Describing how the two prayers are performed.
•  Outlining the importance of the above prayers.
THEME 5: HISTORY OF ISLAM$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P5$mw$, 2, 10, $mw$10$mw$, $mw$Last Days of Prophet Muhammad (PBUH)$mw$, null, null, null, null, $mw$Topic 5:  Last Days of Prophet Muhammad (PBUH)
General Background
Prophet Muhammad (PBUH) lived for 63 years all of which were full of lessons for us to learn. His life ended shortly after he had
conquered the city of Mecca, a place he was rejected and later on chased from. One of the major and historical events thereof was the
farewell pilgrimage. Hence, this topic gives an insight on this pilgrimage and some of the clauses of the sermon he delivered during that
event.
The topic is important to the learner because it provides a sense of direction, more so, as provided for in clauses of the last Prophetic
sermon.
Methodology
•  Story telling.
•  Discussion.
•  Creative thinking.
•  Critical thinking.
Life Skills and Values
•  Appreciation.
•  Love.
•  Confidence.
•  Self -esteem.
•  Respect for others.
Learning Outcomes
The learner is able to appreciate and demonstrate the message got from the content of the last message of Prophet Muhammad (PBUH).
            
      
The learner:  The learner:  •  Sermon prophet last
• Describes the  • Reads, spells,  speech and guide
farewell  pronounces, writes  learner to note down
pilgrimage.  and correctly uses the  points.
following words related  •  Outline the content of the
Prophet’s last speech.
to the topic:
•  Give the lessons learnt
Ǧ Farewell.  from the last message.
Ǧ Pilgrimage.  •  Give the roles and
Ǧ Sickness.
responsibilities in
Ǧ Burial.
Ǧ Conflict resolution.  Uganda.
Ǧ Democracy.
Citizen.
•  Describes the  • Lessons learnt from  •  Let learners use their  •  Textbooks
sickness and  Prophet  experience to explain the  •  Markers.
death of the  Muhammad’s life.  sickness, death and  •  Constitution of
prophet.  Ǧ Conflict resolution.  burial of the Prophet.  Uganda.
Ǧ Establishment of a  •  A chart
•  Guide learners to
democratic Islamic  demonstrate how one  showing the
state.  can resolve a conflict  blind, the
Ǧ Need for democracy.  without fighting.  aged and the
Ǧ As a leader  •  Let learners  lame being
Ǧ Role of citizens  demonstrate the  helped to
in democracy.
quality of being  vote.
Ǧ Purposes of elections.
Ǧ Types of elections.  trustworthy and
Ǧ Trustworthy.  patient.
Ǧ Kindness.  •  Summarize their
Patience, etc.  demonstrations.
Suggested Competences for Assessment
•  Outlining the content of the Prophet’s last speech.
•  Explaining the lessons learnt from the speech.
•  Describing the sickness and death of Prophet Muhammad.
•  Outlining the lessons learnt from Prophet Muhammad’s life.
THEME 1: READING FROM THE QUR’AN$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P5$mw$, 3, 11, $mw$11$mw$, $mw$Surah Al-Alaq (Chapter 96)$mw$, null, null, null, null, $mw$Topic 1:  Surah Al-Alaq (Chapter 96)
General Background
This topic introduces chapter 96 of the Holy Qur’an. This Chapter talks about the first revelation that Allah revealed to Prophet
Muhammad (PBUH). It explains the importance of seeking for knowledge as it talks about the stages of creation of man.
Methodology
•  Recitation.
•  Rote method.
•  Discussion.
•  Demonstration.
Life skills and values
•  Appreciation.
•  Problem-solving.
•  Perseverance.
•  Confidence.
Learning Outcomes
The learner is able to appreciate the message contained in the Surah, adopts and practices values advanced therein and demonstrates
life skills for living a humble but successful life.
          
       

The learner:  The learner:  •  Surah Al-Alag verses 1- 8  Interpreting the  •  Learner
• Recites of the  • Reads, pronounces  Meaning of the Surah:  meaning of the  textbook
Surah.  and writes  Surah. Writes  •  The Qur’an
vocabularies from  Ǧ  Read in the name of your  the interpretation
the Surah  lord. He who created,  of the Surah
Ǧ  He created man from a
Ǧ Al-Alaq.
Ǧ Proclaim.  clot of blood.
Ǧ Cherisher.  Ǧ  Read and your Lord is
Ǧ Creator.  most Beautiful.
Bountiful.  Ǧ  He taught (the use of
pens)
Ǧ  He taught man what he did
not know surely, man
transgresses (the
boundaries of Allah)
Ǧ  He looks upon him self as
self sufficient.
Surely, to your lord you are
yet to return.
•  Explain lessons  •  Mentions lessons  •  Lessons learnt from the
learnt from the  leant from the Surah.  Surah.
Surah.
Suggested Competences for Assessment
• Reciting the Surah Al-Alaq.
• Explaining the meaning of the Surah Alaq.
• Reading new vocabularies from the Surah.
THEME 2: HADITH (TRADITIONS OF THE PROPHET) PBUH$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P5$mw$, 3, 12, $mw$12$mw$, $mw$Tarawiih and Idd Prayer$mw$, null, null, null, null, $mw$Topic 2:  Tarawiih and Idd Prayer
General Background:
This topic presents two important kinds of prayers i.e. Tarawiih and Idd prayers. The topic gives a clear view of what Prophet Muhammad
(PBUH) said about the two prayers and encourages learners to carry on with the message contained in the Hadiths.
Methodology
•  Discussion.
•  Demonstration.
•  Brainstorming.
•  Question and answer.
Life Skills and Indicators
•  Creativity.
•  Problem-solving.
•  Relationship with others.
•  Sharing.
Learning Outcomes
The learner is able to appreciate the Prophet’s traditions and practices the message contained therein, adopt values and demonstrate
skills for promoting unity and build a God-fearing society.
            
      
The learner:  The learner:  •  Two prophetic  •  Narrate one  •  Learners’
• Narrates a  Pronounces, spells,  traditions concerning  prophetic traditions  textbook
prophetic tradition  writes, reads and  Tarawiid and Idd  concerning  •  Charts.
concerning  correctly uses the  prayer.  Tarawiih. Prayers.
following words related  •  Talk about their
Tarawiid prayers.
to the topic:  Hadith I  experiences related
Ǧ Offer.  to Tarawiih prayer.
•  Narrates a  Ǧ Optional.  •  Tell the message
The prophet said:
prophetic tradition  Ǧ Previous.  derived from the
Whoever offers
concerning Idd  Night prayer.  Hadith.
optional prayers (e.g.
prayers.  •  Display a chart of
Tarawiih prayers)  people performing
throughout each  prayer.
night of Ramadhan  •  Narrate one prophetic
believing in Allah will  tradition concerning
have his previous sins  Idd prayers.
forgiven.  •  Discuss with learners
about their
experiences about
Hadith 2  Idd prayers.
• Lady Aisha reported:  •  Brainstorm with
The night prayer of  learners the message
each prophet used to  contained in the
be 13 (thirteen)  Hadith.
rak’at.  •  Display a chart with
people after Idd
prayer and are in a
jovial mood.
THEME 3: TAWHIID (FAITH)$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P5$mw$, 3, 13, $mw$13$mw$, $mw$Sin$mw$, null, null, null, null, $mw$Topic 3:  Sin
General Background
The concept of sin is central in the teaching of Islam. It refers to an individual’s rejection of any of Allah’s. Recognition of this concept
helps an individual to repent and therefore turn into a good, faithful person whereas denial of existence commandments of sin and how it
comes about leads to doom.
This topic will help learners to identify the categories of sin and its consequences. Learners, therefore, will be able to adopt values that
will help them to avoid sinning.
Methodology
• Demonstration.
• Discussion.
• Picture description.
Life Skills and Values
•  Problem-solving.
•  Appreciation.
•  Trustworthy.
•  Patience.
•  Respect.
•  Self -esteem.
Learning Outcome
The learner is able to know, appreciate and respect both God made laws and man-made laws.
              
The learner:  The learner:  • Definition of sin.  •  Guide learners into  •  Learner’s
• Defines sin.  • Reads, spells, writes,  Ǧ To perform an act which  a discussion on  textbook.
pronounces and uses  was forbidden by Allah.  why sinning is bad.  •  Textbooks
the following words  •  Explain how  •  Newspapers.
related to the topic  •  Examples of sin  various  •  Charts showing
Ǧ  Alcohol.  punishments for sin  punishments.
correctly.
Ǧ  Smoking.  are administered.
Ǧ Sin.  •  Identify various
Ǧ  Robbery, stealing,
Ǧ Alcohol.  punishments for
cheating
Ǧ Smoking.  different sins.
Ǧ  Corruption.
Ǧ Cheating.  •  Draw various
Ǧ  Man slaughter
Ǧ Corruption.  situations of
Ǧ  Backbiting, etc.
Ǧ Man slaughter, etc.  punishments.
Ǧ  Election
malpractices/offe  •  Demonstrate some
•  Writes simple  punishment. for
nce.
statements describing  sinning.
Ǧ  Homosexuality.
sinful situations.
Masturbation.
•  Tells ways of
overcoming sinful
situations.
•  Writes short stories
about sinful situations.
•  Describes  •  Writes short stories  •  Why is sinning bad?
why  about sinning.  Ǧ  Because it was
sinning is  •  Tells various  forbidden by God
bad.  punishments for  (ALLAH).
sinning.  Ǧ  Hurt other people in
the society.
              
•  Writes short stories  •  Various punishments
about various  for sinning
punishments.  Ǧ  Hell.
Ǧ  Prison.
•  Write sinful
Ǧ  Canning.
situations.  Ǧ  Chopping off the hand.
Ǧ  Stoning to death, etc.
Suggested Competences for Assessment
•  Describing the meaning of sinning.
•  Identifying various sin situations.
•  Explaining various punishments for sinning.
•  Explaining ways how they can avoid involvement in sinful situations.
•  Describing ways of avoiding corruption in society.
THEME 4: FIQH (PRACTICE)$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P5$mw$, 3, 14, $mw$14$mw$, $mw$Zakat$mw$, null, null, null, null, $mw$Topic 4:  Zakat
General Background
Zakat is an Arabic word meaning to increase, to purify or to bless. It is the Fourth Pillar of Islam. It is a special portion a rich Muslim pays
from his/her property for distribution to specific categories of people at specific times.
Knowledge about this topic will help learners to develop life skills for proper socialization and hence grow up as good citizens in their
societies.
Methodology
• Story telling.
• Discussion.
• Demonstration.
Life Skills and Values
• Empathy
• Appreciation
Learning Outcome
The learner is able to know and understand the importance of Zakah and show a will to pay Zakah as he/she grows up.
              
The learner:  The learner:  •  Definition of Zakah  •  Describe how Zakah is  •  Learner’s
• Defines  • Pronounces,  Ǧ Is a portion a rich Muslim pays  performed.  textbook.
Zakat.  spells, writes,  from his or her property for
reads and uses  distribution to specific people at
words as given in  specific times.
the topic e.g.
Zakah, Nasab,
mechadise etc.
• Explains in simple  •  Importance of Zakat:  •  Describe how Zakah is  •  Learners
words the meaning  Ǧ  Purifies the person from  performed.  textbook.
of Zakah.  selfishness.  •  Explain what Zakah is.
Ǧ  Zakah purifies the wealth and  •  Identify the importance
blessing to the payer.  of paying Zakah.
Ǧ  Zakah payer gets rewards from
•  Demonstrate how
Allah.
Paying Zakah protects a person  Zakah is performed.
from Allah’s punishment.
              
•  Identifies items  •  Tells names of  •  Items on which Zakah is paid:  •  Drawing different items  •  Learners
on which Zakah  items on which  Ǧ  Crops.  on which Zakat is paid.  textbook.
is paid.  Zakah is paid.  Ǧ  Merchandise.  •  Mentioning items on
•  Reads vocabularies  Ǧ  Animals (domestic).  which Zakah is paid.
related to the topic.  Ǧ  Fruits.  Describing items on
Ǧ  Merchandise.  Ǧ  Minerals.  which Zakah is paid.
Ǧ  Animals.  Gold and silver, etc.
Ǧ  Minerals.
Ǧ  Gold.
Ǧ  Silver.
Suggested Competences for Assessment
• Describing items on which Zakah is paid.
• Identifying items on which Zakah is paid.
• Explaining the importance of paying Zakah.
THEME 5: HISTORY OF ISLAM$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P5$mw$, 3, 15, $mw$15$mw$, $mw$Miracles of Prophet Muhammad (PBUH)$mw$, null, null, null, null, $mw$Topic 5: Miracles of Prophet Muhammad (PBUH)
General Background:
As a prophet, Muhammad (PBUH) performed various miracles. These were intended to prove his prophecy. The greatest miracle the
Prophet performed was the “Qur’an”; he brought it in existence while he was illiterate.
The topic, therefore, explores miracles that were performed by Prophet Muhammad (PBUH). This will help learners to appreciate the
teachings of Islam given the nature of the miracles performed.
Methodology
•  Story telling.
•  Discussion.
•  Question and answer.
•  Guided discovery.
Life Skills and Values
•  Appreciation.
•  Kindness.
•  Helpless.
•  Sympathy.
Learning Outcomes
The learner is able to gain in the issues that helped Prophet Muhammad (PBUH) to succeed in his mission and demonstrates life skill for
upholding Islamic virtues.
            
    
The learner:  The learner:  •  Meaning of “miracle”.  •  Invite a resource person to  • Charts
• Defines and  • Pronounces,  •  The nature of  introduce the topic to learners.  • Text
describes  spells, reads,  Prophet  •  Let learners brainstorm on the  books
the nature of  writes and  Muhammad’s miracle  meaning of “miracle”.
Prophet  correctly uses  (PBUH).  •  Guide learners to differentiate
between a “miracle” and a
Muhammad’  the following
“wonder”.
s miracles  words related  Tell learners the nature of Prophet
(PBUH).  to the topic:  Muhammad’s miracles (PBUH).
Ǧ Miracle.
Ǧ Miraculous.
Ǧ Escape.
Ǧ Pour.
•  Prophets miracles  •  Guide learners to identify miracle  •
Ǧ  The Qur’an.  that were performed by Prophet
Ǧ  Isra and miraj.  Muhammad (PBUH).
Ǧ  His
•  Let learner narrate stories of
escape
concerning Prophet
during
Muhammad’s miracles (PBUH).
migration.
•  Task learners to individually
Ǧ  The dust he
threw during the  list the usefulness of the
battle of Badr.  knowledge of the Prophet’s
Ǧ  The story of  miracles.
Tha’alaba.  •  Guide learners to identify
relevant answers.
•  Importance of the  •  Guide learners to do note making.
miracles.
Suggested Competence for Assessment
•  Telling the meaning of “miracle”.
•  Listing five of the miracles of Prophet Muhammad (PBUH).
•  Explaining the importance of knowledge of Prophet Muhammad’s miracles.
•  Differentiating between a “miracle” and “wonder”.
•  Telling a story explaining one of Prophet Muhammad’s “miracles”.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P5$mw$, 1, 1, $mw$1$mw$, $mw$Location of Uganda on the Map of East Africa$mw$, null, null, null, null, $mw$TOPIC 1:  Location of Uganda on the Map of East Africa
General Background to the Topic
A learner needs to know the name of his/her country, its location and size. He/she is expected to locate his/her country in relation to the
neighbouring countries. He/she must also learn how to use a compass, lines of latitudes and longitudes to locate his/her country.
The teacher should help a learner to know the elements of a map and their importance. He/she should also know the number of districts
that make up Uganda.
Learning Outcome
The learner is able to demonstrate an understanding and use of map reading skills to interpret information about one’s immediate and
distant environment and the interactions of human and other factors.
Skills and Values/attitudes to be developed
Skills  Values/attitudes
• Effective communication  • Appreciation
• Creative thinking  • Cooperation
• Recording  • Sharing
• Observation
• Interpretation
          
The learner:  The learner:  • Revision of the  •  Identifying different
• Identifies the districts  Spells, reads, and writes  districts that form  districts of Uganda.
that form Uganda.  words, structures and  Uganda.
          
sentences connected to the  •  Revision of the cardinal  •  Identifying neighbouring
location of Uganda on the map  and semi cardinal points  countries using cardinal and
of East Africa.  for identification of  semi-cardinal points.
The new words are cardinal,  neighbouring countries.
semi- cardinal, and points.
•  Locates Uganda on the  Spells, reads and writes  • Lines of latitude  •  Drawing the map of Uganda
map of East Africa.  words, structures and  showing major lines of
These are imaginary
sentences connected to the  latitude and longitude.
location of Uganda on the  lines running from the
West to the East of the  •  Identifying latitudes and
map of East Africa.
The new words are latitudes  globe.  longitudes that go through
and longitudes.  Uganda using the atlas.
• Lines of longitude  •  Locating Uganda on the map of
These are imaginary  East Africa using compass
lines running from the  directions.
North Pole to the South
Pole of the globe.
•  Identifies Uganda’s  Spells, reads and writes  • Kenya  •  Mentioning countries
neighbours.  words, structures and  • Tanzania  that share boundaries
sentences connected to  • South Sudan  with Uganda.
identifying Uganda’s  • Democratic Republic  •  Identifying compass
neighbours.  of Congo  directions of Uganda’s
The words are: directions
• Rwanda  neighbours.
and neighbours.
•  Modeling the map of Uganda
with her neighbours using
clay and seeds.
•  Tracing the map of Uganda on
hard cards and cut it out for
learners.
          
• Describes elements of a  Pronounces, reads and  • Key  •  Measuring distances
map.  writes words, structures and  • Scale  between different places on
sentences related to  • Compass direction  the map of Uganda using a
elements of a map.  • Title  ruler and record the results.
The word is elements.  • Frame  •  Reading any map of Uganda
from the atlas, using the key
to interpret the symbols.
Suggested Competence for Assessment
• Draw a map of Uganda showing the neighbouring countries.
• Which country is found in the South West of Uganda?
• List three major features of a map.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P5$mw$, 1, 2, $mw$2$mw$, $mw$Physical Features in Uganda$mw$, null, null, null, null, $mw$TOPIC 2:  Physical Features in Uganda
General Background to the Topic
The learner is expected to explain what physical features are as well as name and locate major physical features in Uganda. He/she
should discuss the formation of different types of physical features.
The learner should be:
• given the opportunity to examine any physical feature in his/her environment.
• guided to explain how different types of physical features influence people’s lives and other living things.
• guided to develop the skills of caring for physical features.
Learning outcome
The learner is able to explore, understand and appreciate the value of one’s immediate and distant environment for better health and
harmonious living.
Skills and Values/attitudes to be Developed
Skills  Values/attitudes
• Description  • Caring
• Inquiry  • Appreciation
• Drawing  • Sharing
• Recording  • Cooperation
• Observation
• Effective communication
          
The learner:  Pronounces, reads, spells  • Locating main physical features
• Physical features of
and writes words,  on the map of Uganda.
• Identifies different  Uganda
structures related to
physical features of  • Drawing the map of Uganda
different types of physical
Uganda.  features.  showing location of different
physical features.
The new words are physical
features and rift valley.  • Visiting some of the different
A rift valley is a deep and  physical features in their local
wide valley that stretches for  environment.
Recording what they have
a long distance.
observed.
Pronounces, reads, spells  • Explaining the concept on
• Explains how different  • Formation of different
and writes words and  formation of various physical
physical features  sentences related to the  physical features.  features.
were formed.  formation of different
• Demonstrating how these
physical features.
The new words are  physical features are formed.
volcanicity, faulting, folding,  • Drawing diagrams showing
warping and depression.  different formations of
physical features.
         
 
•  Explains the  Pronounces, reads, spells  • Influence of physical  • Explaining the concept of physical
influence of  and writes words, structures  features on climate.  features and their influence on
different  and sentences related to the  climate.
influence of physical features
physical
on climate.
features on  The new words are
climate.  temperature and rain
formation.
•  Explains the  Reads, spells and writes  • Influence of physical  • Identifying different ways in which
influence of  words, structures and  features on:  physical features affect vegetation,
different  sentences related  animals, birds and people.
Ǧ  Vegetation.
physical  to the influence of different
physical features on living  Ǧ  animals and birds.
features on
living things.  things.  Ǧ  human beings.
The new words are living
things and human activities.
•  Identifies the  Spells, reads and writes  • Importance of different  • Discussing the importance of
importance of  words, structures and  types of physical  mountains and highlands.
different types  sentences connected to  features:
different types of physical  • Listing activities that are carried out on
of physical    Mountains and  a plateau.
features.
features.  The new words are  highlands.
• Visiting different physical features in
boundaries, settlement,  the local environment.
  Plateau.
tourist attraction and  • Naming and identifying different types
provision of shelter.  of fish found in these lakes and rivers.
  Lakes and rivers.
• Locating the rift valley on the map of
  Rift valley.  Uganda. (From upper Lake Albert to
Kisoro).
           
• Drawing the map of Uganda
showing major physical
features.
•  Identifies  Reads, spells and writes words,  • Problems  • Visiting some of the physical
problems  structures and sentences connected to  associated with  features in their locality and
associated with  problems associated with different types  different types of  identifying some problems
of physical features.  physical features:  they cause.
different types of
- Mountains and
physical features.  The new words are associated, keep  • Writing four problems that are
dangerous animals.  highlands.  caused by physical features.
- Plateau.  • Identifying water borne diseases
-  Lakes and rivers.  • Recording their findings.
-  Rift valley.  • Identifying problems brought
about by lakes and rivers.
•  Analyses  Pronounces, spells, reads and writes  • Mountains and
• Identifying activities done by
possible  words, structures and sentences related  highlands.
to solutions to problems caused by  females and males on different
solutions to  • Lakes and rivers.
physical features to human activities.  physical features.
problems caused
The new words are: sensitizing
by physical
and educating people on how to
features.
solve problems associated with
physical features.
Suggested Competences for Assessment
•  Mention two reasons why mountains and highlands are important to Ugandans.
•  Name any mountain in Uganda formed by volcanic action.
•  State two ways in which lakes and rivers can cause problems to people.
•  Give two ways in which females and males can protect lakes and rivers.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P5$mw$, 1, 3, $mw$3$mw$, $mw$Climate of Uganda$mw$, null, null, null, null, $mw$TOPIC 3:  Climate of Uganda
General Background to the Topic
The learner should explain what climate is and locate the major climatic regions of Uganda on the map. He/she should discuss how
climate influences human activities. The learner should also be able to identify the different problems associated with climate and list
possible solutions to these problems.
Learning Outcome
The learner is able to understand and appreciate the value of climate to all living things and explain ways of maintaining climate for better
health and harmonious living.
Skills and Values/attitudes to be developed
Skills  Values/attitudes
• Observing  • Appreciation
• Inquiry  • Co-operation
• Drawing  • Sharing
• Critical thinking  • Caring
• Effective communication
• Describing
          
The learner:  Spells, reads and writes  • Climate.  • Stating meaning of climate.
Identifies and describes  words, structures and
• Climatic regions:  • Locating major climatic
the major climatic regions  sentences related to
Ǧ Hot regions.  regions on the map of
of Uganda.  climatic regions of Uganda.
Ǧ Wet regions.  Uganda.
Dry regions.  Tracing the map of
The new word is climate.  Uganda and showing the
major climatic regions.
          
• Describes how physical  Reads, pronounces and  • Influence of physical  • Locating physical features and
features influence  writes words and  features on climate:  their influence on climatic
climate conditions.  sentences related to how  conditions.
Ǧ  Highlands: relief
physical features influence  • In groups draw maps of
climate.  rainfall.
Uganda showing the different
The new words are  ǦWater bodies:  physical features with their
influence and conditions.  conventional rainfall.  climatic conditions.
Ǧ Plains: wet and dry
climate.
• Explains how climate  Reads, pronounces and  • How climate influences  • Locating wet areas on the map of
influences  writes words and  human activities  Uganda.
human activities.  sentences related to how  Ǧ Wet climate.  • Naming different crops grown in
climate influences human  Ǧ Dry climate.  dry and wet climatic conditions.
activities.
The new words are  • Locating the dry areas where
influences and human  animals are reared.
activities.  • Drawing the map of Uganda
showing major agricultural and
major cattle keeping areas.
• Identifies the problems  Reads, spells, pronounces  • Problems associated  • Identifying the different pests,
associated with wet  and writes words,  with wet and warm  viruses and vectors that cause
and warm areas to  structures and sentences  areas to living things.  diseases to plants and animals.
living things and  related to problems
possible solutions.  associated with wet and  • Discussing two methods which are
warm areas to living things.  used to destroy animal and plant
The new words are:
• Possible solutions.  pests.
vectors, problems and
solutions.
Suggested Competences for Assessment
• Name two problems faced by people in dry areas.
• Which two human activities are carried out in wet areas of Uganda?
• Write two activities people should do to maintain good climatic conditions.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P5$mw$, 1, 4, $mw$4$mw$, $mw$Vegetation in Uganda$mw$, null, null, null, null, $mw$TOPIC 4:  Vegetation in Uganda
General Background to the Topic
In Primary Four, the learner was introduced to different types of vegetation in his/her district. He/she visited various types of vegetation in
his/her environment and saw the way people and other living things benefit from it. The learner was encouraged to acquire skills of caring
and preserving the vegetation for future use.
In Primary Five, the learner is expected to exercise his/her knowledge and skills of conserving the vegetation. In addition, the learner will
understand factors that influence vegetation distribution in Uganda, its relationship with population distribution and how it meets people’s
demands for food and settlement.
Learning Outcome
The learner is able to show, understand and appreciate the importance and value of vegetation for better living.
Skills and Values/attitudes to be developed
Skills  Values/attitudes
• Description  • Caring
• Drawing  • Appreciation
• Observation
• Critical thinking
          
The learner:  Pronounces, reads, spells and writes  • Vegetation is the  •  Studying the vegetation
• Identifies different  words, structures and sentences  general plant  map of Uganda in your
types of vegetation  cover of an area.  atlas and identifying the
         
 
related to different types  different types of vegetation.
• Different types of vegetation
of vegetation.
Ǧ Natural vegetation.
Ǧ Planted vegetation.
The new word is
Examples of natural vegetation
vegetation.
Ǧ forests.
Ǧ swamps.
Ǧ shrubs.
Ǧ grass.
Examples of planted vegetation
Ǧ forests.
Ǧ grass.
Ǧ flowers.
Ǧ crops.
• Identifies  Pronounces, reads,  • Drawing the map of Uganda
factors  spells and writes words,  • Factors that influence vegetation  showing areas with different
that  structures and  distribution  rainfall patterns and resultant
influence  sentences that are  Ǧ Rainfall.  vegetation.
vegetation  related to the factors that  Ǧ Fertile soils.
distribution  influence vegetation  Ǧ Distance from the sea (altitude).
.  distribution.  Ǧ Land forms (mountains, plateau
The new phrase is  and valleys).
vegetation distribution.
• Explains  Reads, pronounces,  • Different ways vegetation  • Visiting any vegetation around
different  spells and writes words,  influences human activities:  the school:
ways  structures and sentences  Ǧ Savannah grassland.  ǦObserve and record human
vegetation  that are related to  Ǧ Rain forests.  activities which are carried out in
influences  different ways vegetation  Ǧ Mountain vegetation.  that vegetation.
human  influences human  Ǧ Swamp vegetation.  • Suggesting any other activity that
activities.  activities  can be carried out in that area.
          
influences human
activities.
The new words are
savannah and rain
forests.
• Demonstrates correct  Spells, pronounces, reads and  • Uses of  • Visiting a nearby farm:
ways of conserving  writes words and sentences related  vegetation.  Ǧ Observing and recording.
vegetation.  to the use and conservation of  • Ways of
vegetation.  conserving  Ǧ Listing human activities that
vegetation.  conserve the vegetation.
The new word is  • Planting trees, grass and flowers in
conserve.  the school compound.
Making footpaths and hedges to
protect trees and grass in the
school compound.
• Discusses human  Spells, pronounces, reads, and  • Human activities  • Visiting any possible site where the
activities that affect  writes words, structures and  that negatively  vegetation has been destroyed.
vegetation.  sentences related to human  affect vegetation.  • Planting trees, grasses and flowers in
activities that affect vegetation.  the school compound.
The new words are pollution and
dumping.
• Identifies the  Spells, pronounces, reads and  • Relationship  • Locating areas near the school
relationship between  writes words, structures and  between  where there are many people and
vegetation and  sentences related to the  vegetation and  where there are few people.
population  relationship between vegetation  population  • Finding out what kind of vegetation is
distribution.  and population distribution.  distribution.  growing there.
The new words are relationship and
population distribution.
Suggested Competences for Assessment
• Write any two activities you do at school or your home to look after vegetation.
• Mention two uses of trees in Uganda.
• List four types of vegetation.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P5$mw$, 1, 5, $mw$5$mw$, $mw$Natural Resources in Uganda$mw$, null, null, null, null, $mw$TOPIC 5:  Natural Resources in Uganda
General Background to the Topic
This topic introduces the learner to the natural resources in Uganda. It leads him/her to know the different types of natural resources and
their location on the map of Uganda.
The learner will also learn about their value, uses and how they contribute to the economic growth. He/she will also identify problems
associated with their development as well as possible ways of solving them.
Learning Outcome
The learner is able to know the natural resources in their immediate and distant environment, how people use them to earn a living and
analyse bad practices that destroy natural resources.
Skills and Values/attitudes to be developed
Skills  Values/attitudes
• Observation  • Appreciation
• Interpretation  • Sharing
• Recording  • Caring
           
The learner:  Spells, pronounces, reads,  • The concept of natural resources.  • Locating the different types of
and writes words,  • Different types of natural  natural resources in Uganda
• Explains what natural
structures and sentences  resources in Uganda.  using the map of Uganda.
resources are.  related to types of natural  • Tracing the map of Uganda
• Identifies different  resources in Uganda.  and showing the major
types of natural  The new words are  natural resources.
resources in Uganda.  natural and resources.
• Locating different  Pronounces, spells, reads  • Location of different natural  •  Tracing a map of Uganda
natural resources in  and writes words,  resources on the map of Uganda  and locating the major
Uganda.  structures and sentences  Water: Lakes, rivers and  natural resources.
related to location of  springs.
different natural resources   People: Total population –
in Uganda.
men and women.
The new words are:
natural resources and    Animals: Domestic and wild.
minerals.    Vegetation: Grasslands and
swamps.
  Climate: Sunshine and
wind.
•  Discusses the  Spells, pronounces, reads  • Importance of natural resources  • Visiting the nearest resource
importance of natural  and writes words,  and finding out how it is
Ǧ  Land.
resources.  structures and sentences  utilized (forest, swamp,
Ǧ  Minerals.
related to the importance  water source and mine).
Ǧ  Water.
of natural resources.
Ǧ  Climate.  • Discussing how resources
The new words are:
Ǧ  People.  are used.
importance, products and  Ǧ  Animals.
generation of electricity.  • Discussing with any
Ǧ  Plants.
resource persons to talk to
learners. about the natural
resources.
           
•  Identifies problems  Reads, spells, pronounces  •  Problems associated  • Discussing problems
associated with the  and writes words, structures  with development of  associated with
development of various  and sentences connected to  various natural  developing of various
development of various  natural resources.
natural resources.  natural resources.  resources.
• Debating how people
The new words are:  misuse natural
development, associated  resources.
and smuggling.
•  Discusses ways of  Spells, pronounces, reads,  •  Care for natural resources:  • Cleaning water sources.
caring for natural  and writes words, structures  - Proper land use.  • Planting trees.
resources.  and sentences connected to  - Careful  • Listening to resource
ways of caring for natural  development of  persons (Forest Officer).
resources.  minerals.  • Visiting a nearby natural
The new words are proper  resource and recording
- Avoid pollution.
land use.  what you have seen.
-  Proper health care,
nutrition, education
and government.
-  Conservation.
Suggested Competences for Assessment
• Give three different uses of each of the following natural resources:
(a) Lakes, rivers and streams.
(b) Wildlife.
(c) Minerals.
(d) Land.
• Mention any two uses of minerals to Uganda.
• Give two reasons why lakes should not be polluted.
TERM II$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P5$mw$, 2, 6, $mw$6$mw$, $mw$The People of Pre-Colonial Uganda$mw$, null, null, null, null, $mw$TOPIC 6: The People of Pre-Colonial Uganda
General Background to the Topic
In Primary Four, the learner learnt about the people in his/her district and how they use both the physical and social environment to earn
a better living.
In Primary Five, the learner should know the major ethnic groups of people, their origins and settlement in Uganda. He/she should also
know the social and political organisation of these ethnic groups. Since every human being struggles to have improved living, the learner
should also study the economic organisation of the pre-colonial societies in Uganda, the food and cash crops which were grown by those
different ethnic groups.
Learning Outcomes
The learner is able to promote and practice desirable knowledge and values in the society and show respect for his/her culture and those
of other people; demonstrate an understanding of and use map reading skills to interpret information.
Skills and Values/attitudes to be developed
•  Skills  •  Values/attitudes
•  Effective communication  •  Appreciation
•  Self-awareness  •  Cooperation
•  Friendship formation  •  Respect
•  Love
          
The learner:  Pronounces, writes,  •  The concept of ethnic.  • Locating the areas
• Identifies the  spells and names the  •  Major ethnic groups of  occupied by the different
different ethnic  words related to the  Uganda:  ethnic groups in Uganda
groups of Uganda.  ethnic groups of Uganda.  Ǧ Bantu.  using the map of Uganda.
Ǧ Luo.  • Identifying learners in class
who
          
Ǧ  Nilo-Hamites.  represent various ethnic
Ǧ  Hamites.  groups.
Locates the origin of the  Reads, pronounces,  • Different places of origin of the  • Drawing the map of Uganda
different ethnic groups.  spells, and writes  Bantu – Central West Africa.  showing routes of ethnic
structures and sentences  Luo - Bahr El Gazel (South  groups.
related to the origin of  Sudan). Nilo-Hamites –  • Telling some of their
legends they know from
different ethnic groups.  (Ethiopia).  their ethnic groups.
Hamites – North East Africa.
• Explains the concept  Reads, pronounces,  • The concept of immigration.  • Mentioning what immigration is.
of “immigration”.  spells, and writes  • Causes of immigration  • Explaining the causes of
structures and sentences  and migration:  immigration by different
related to the causes of  ethnic groups into Uganda.
immigration into Uganda.  Ǧ Scarcity of water and pasture
The new words are  for their animals.
• Reasons for internal  migration, immigration  • Scarcity of land and internal
migrations.  conflicts.
and scarcity
• Discusses the  Pronounces, spells, writes  • Factors affecting  • Identifying factors that
settlement patterns of  and reads words,  settlement patterns:  influenced the pattern of
the various ethnic  sentences and structures  - Land, vegetation, climate,  settlement of ethnic groups.
groups in Uganda.  related to the settlement  soils and water.  • Retelling the stories of
patterns of the ethnic  • Areas of settlement:  origin of ethnic groups after
people.  inquiring from parents.
The new words are  Ǧ  Agriculturalists (Bantu)
settled around lakes, rivers
agriculturalists and cattle
and mountains.
keepers.  •  Lakes (Victoria, Kyoga, Albert
and George)
           
Ǧ  Mountains (Rwenzori, Elgon
and Mufumbira) where soils
are suitable for agriculture.
Ǧ Pastoralists settled in
grassland areas of the West,
North and North East.
• Identifies the  Reads, spells,  • Political organisation of the ethnic  • Identifying different traditional
different  pronounces and writes  group.  rulers in various parts in Uganda.
political  words, sentences and
structures related to  Ǧ Centralized administration -
organisations
the political  kingdoms (kings, were leaders).
of the ethnic
groups.  organisation of  Ǧ Clan leadership (chiefs or clan
the ethnic groups.  elders).
The new words are  Ǧ Warriors as leaders.
political, organisation and
Ǧ Wisemen as leaders.
centralized
Roles of leaders of different ethnic
administration.  groups.
• Explains the  Pronounces, reads,  • Ethnic groups have their identities  • Discussing their family identities.
social  speaks and writes  Ǧ Language.
• Stating the meaning of clan
organisation  words, sentences and  Ǧ Names.
of ethnic  structures related to the  Ǧ Customs.  names.
groups.  social  Ǧ Clans – totems as a symbol.  • Discussing with parents the areas
organisation of ethnic  Ǧ Values.  of their ancestral location. Then
• Identifies  groups.  Ǧ Games – Mweso, wrestling.
report to the class.
various
• Values – meaning of values:
social values.  The new words are:  • Listing names of clan totems.
Types of values: personal, family,
language, totems, values  Practicing social norms of ethnic
community values - God fearing,
and clans.  groups (marriage, naming of
respect, cleanliness, honest,
helpful,  children, enthroning cultural
leaders, initiation to adulthood,
           
law abiding, trust, value for work.  responsible
childhood and
• Explains the  • Importance of social norms.
adulthood).
importance
• Relationships:
of social
norms.  Ǧ Meaning of relationships – how people interact with
each other.
Types of relationships: blood, peer, social and marriage
relationships.
• Identifies  Reads, spells,  • Development of economic organizations.  • Explaining how
how the  writes and  things are
Ǧ  Produced things they needed to use in their daily lives.
ethnic  pronounces words,  exchanged
groups  structures and  Ǧ  Trade developed on craft materials, salt, and keeping  today.
developed  sentences related to  domestic animals.
economic  the economic  Ǧ  Exchange of goods for goods or services for services
organisation  organisation of the  (bartering) bark cloth, salt.
s.  ethnic group.
The new words are:  Ǧ  Metal tools (hoes, spears and shields).
exchange, bartering  Ǧ  Animals like cattle, goats and sheep.
and crafts.  Grain food (millet and sorghum).
Suggested Competences for Assessment
•  Draw the map of Uganda in your exercise books showing the location of ethnic groups.
•  List different ethnic groups in Uganda.
•  Mention five goods which are given to girls’ families during marriage ceremonies.
•  List five roles and responsibilities of traditional rules in Uganda.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P5$mw$, 2, 7, $mw$7$mw$, $mw$Foreign Influence in Uganda$mw$, null, null, null, null, $mw$TOPIC 7:  Foreign Influence in Uganda
General Background to the Topic
In the last topic, the learner identified the different ethnic groups and how they migrated into Uganda. In this topic, the learner will cover
why the foreigners came to Uganda, their contribution and influence.
The Arab traders from Asia were the first to come to Uganda. They came with guns, cloth, carpets, cowrie shells, beads and other goods
which were exchanged for slaves, ivory, gold, salt and animal skins. Later, came the Europeans who were explorers, Christian
Missionaries and colonial administrators. These influenced the social, economic and political life of Ugandans.
Learning Outcomes
The learner is able to understand the importance of the interdependence among people and nations and demonstrate an understanding
of and use of map reading skills to collect information.
Skills and Values/attitudes to be Developed
Skills  Values/attitudes
Ǧ Effective  Ǧ Appreciation
communicatio
n
Ǧ Creative  thinking  Ǧ  Co-operation
Ǧ Observation  Ǧ  Respect
Ǧ  Love
Ǧ  Tolerance
          
The learner:  Spells, reads, pronounces  • The concept of  •  Locating the following places on
• Identifies the origin of  and writes words, sentences  foreigners.  the map of East Africa (Indian
different foreigners who  and structures related to  • Places of origin:  Ocean, Lake Victoria, River Nile,
came into Uganda.  foreign influence in Uganda.
Mombasa, Dar-es-Salaam,
Zanzibar, Pemba and Bagamayo.
        
    
The new words are foreigners,  •  Identifying
influence, natives and  Places of origin  People  other
contribution.  Asia  Arabs and Indian traders.  important
Europe  Colonial administrators,  places.
Christian missionaries,
explorers, traders.
Coastal areas  Coastal traders.
•  Explains  Pronounces, reads, spells, and  •  Identifying
• Reasons why foreigners came to Uganda.
the reasons  writes words and uses them in  products
why  structures related to foreign  which were
influence in Uganda.
foreigners  brought into
The new words are trading,
came into  Uganda by
missionaries, administrators,
Uganda.  foreigners.
explorers, raw materials and
imported goods.
•  Explains  Pronounces, reads, spells, and  • Foreign influence and contributions.  •  Discussing
the  writes words, sentences and  four ways
structures related to the influence  • Change of lifestyles (building, food, leadership).
influence of  foreigners
of foreigners on Ugandans.
foreigners  affected
The new words are: daggers,
and  Ugandans.
cowrie shells, beads, cloth,
contribution
guns, and barter trade.
to
Ugandans.
Suggested competences for assessment
Ask learners to:
• List the groups of foreigners that came to Uganda.
• Name three good things foreigners brought to Uganda.
• Identify two places in your district which were started by foreigners (school, hospital, farm, etc.).
(i)  Find out in which year it started.
(ii)  The people who started it.
(iii)  Who is responsible for it today?$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P5$mw$, 2, 8, $mw$8$mw$, $mw$How Uganda Became a Nation$mw$, null, null, null, null, $mw$TOPIC 8:  How Uganda Became a Nation
General Background to the Topic
In the last topic, you covered how foreigners came into Uganda, with their culture, systems of leadership and ways of trade. These led
to bringing together of many kingdoms and other areas to form one country. This country is Uganda.
The learner should explain how Uganda came to be one nation under the British rule. The learner will be exposed to various agreements
(Buganda, Toro, Ankole and Bunyoro) and even how the British extended their rule to the rest of the nation. The learner will be
introduced to the influence of British rule on Uganda.
Learning Outcome
The learner is able to explore, understand and appreciate the value of Uganda as a nation.
Skills and Values/attitudes to be Developed
Skills  Values/attitudes
Ǧ Describing  Ǧ Appreciation
Ǧ Inquiry  Ǧ Sharing
Ǧ Drawing  Ǧ Co-operation
Ǧ Observation  -  Respect
Ǧ Creative thinking  -  Love
Ǧ Effective
communication
          
The learner:  Spells, reads, pronounces  • The concept of a nation.  • Explaining what a nation
• Explains what a  and writes words,  means.
nation means.  sentences and structures
related to Uganda  • Identifying key treaties
becoming a nation.  between the British and
kings in Uganda.
The new words are: nation,
• Discussing areas apart from
boundaries, agreement,
kingdoms that came under
partitioning, colonial powers
British in Uganda.
and establishment.  • How Uganda became a
• Explains how Uganda  Meaning of a nation.  nation.
was made a nation.
• Analyses how Uganda
signed agreements with
Britain
• Analyses the influence of  • Spells, reads, pronounces  • The influence of British rule  • Drawing a map of
British rule on Uganda.  and writes words,  on Uganda as a nation.  Uganda showing
sentences and structures  colonial districts and
related in this topic.  regions.
• Identifying five schools and
hospitals which were
started by Europeans.
•  Describes the  • Spells, reads, pronounces  • The administrative  • Showing how people
administrative systems  and writes words related  systems Uganda had as a  were ruled through;
that existed during the  to British administrative  Protectorate.
(i)  direct rule.
systems.  • The laws in place were
British rule in Uganda.
• The new words are:  British laws.  (ii)  indirect rule.
protectorate, chiefdom,  • Role playing.
direct
           
• Explains the positive and  • Spells, reads, pronounces  Ǧ Effects of the colonial rule  • Explaining the political,
negative effects of colonial  and writes words,  in Uganda.  economic and social
rule in Uganda.  structures and sentences  (i)  Economic  effects of British rule in
related to effects of British  Uganda.
colonial rule.  -  Positive.  • Discussing how Africans
• The new words are:  -  Negative.  reacted towards British
development, formal  rule in Uganda.
trading, sectarianism,  (ii)  Social
exploit, imprisonment and
- Positive.
taxation.
- Negative.
(iii) Political
- Positive.
Negative.
Suggested Competences for Assessment
•  Treaties led to nation as a nation and how the British extended their rule to the rest of Uganda.
•  State three ways in which colonial rule changed the life of Ugandans.
•  Mention three ways in which African traditional culture was weakened by Britain.
•  Explain five new things which were introduced by the British Government in Uganda.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P5$mw$, 2, 9, $mw$9$mw$, $mw$The Road to Independence$mw$, null, null, null, null, $mw$TOPIC 9:  The Road to Independence
General Background to the Topic
From the previous topic, the learner is aware that Uganda during the colonial administration experienced many political, social and
economic changes. The road to independence was not a smooth move to Ugandans. There were a number of civil strives as Ugandans
during that time resisted colonial rule. However, there were a number of good things which were introduced in Uganda and these are
cash crops, formal education, Christianity, Islam, better medical services, taxation, laws and regulations.
In this topic, the learner will learn that the system of administration had unique characteristics. The legal system was not favouring the
Africans. This forced the formation of the Legislative Council (LEGCO) which had some Africans nominated to represent people in their
areas. The Africans who had fought both in the First and Second World Wars came back and joined their brothers and sisters at home to
demand and fight for independence.
The Traditional Kings, chiefs and leading personalities played key roles in mobilizing people and forming the first political parties to
struggle for independence.
Learning Outcomes
The learner is able to:
• Demonstrate knowledge and appreciate the African’s collective responsibility in bringing order and social justice.
• Understand the structures and functions of government and demonstrate willingness to participate in the democratic and civic
process of one’s country.
Skills and Values/attitudes to be Developed
Skills  Values/attitudes
Ǧ Effective communication  Ǧ Appreciation
Ǧ Creative thinking  Ǧ Tolerance
Ǧ Self-awareness  Ǧ Co-operation
Ǧ Respect
Ǧ Love
          
The learner:  Pronounces, reads, spells, writes and  •  The characteristics  • Discussing why people
• Identifies the  uses words, structures and sentences  of colonial  hated to pay taxes.
characteristics of  related to the characteristics of colonial  administration.  • Writing the food crops
colonial  administrative system and its impact.  which were generally
The new words are taxation,  grown and the cash crops
administrative system
segregation, compulsory labour,  that were
and its impact.
political grievances.
          
• Explains why there  Reads, pronounces, spells, writes and uses  •  Reactions to the  • Identifying different
were reactions to  the words, structures and sentences related  colonial rule.  ways the Africans
the colonial legal  to the colonial legal laws.  were mistreated.
laws.  The new words are protest, economic, policy,  • Mentioning two ways
favour.  Africans protested
against the colonial
rule.
• Identifies the  Pronounces, reads, spells, writes and uses  •  Factors that led to  • Discussing how
factors that led to  words, structures and sentences related to  the formation of  LEGCO and other
the formation of the  the formation of LEGCO.  LEGCO.  associations helped
Legislative Council  The new word is legislative council.  in the struggle for
‘LEGCO’.  independence.
• Discusses how the  Reads, pronounces, spells, writes and uses  • Struggles for  • Explaining the ways
World Wars I and II  words, structures and sentences related to  independence  how World War I & II
helped in the  leaders who led the struggle for national  Ǧ World War I.  helped in the
struggle for  independence and formation of political  Ǧ World War II.  struggle for
independence.  parties.  independence.
The new words are race and independence.
• Identifies groups  Reads, pronounces, spells, writes and uses  • Traditional leaders, e.g.  • Discussing why
and individuals that  words, structures and sentences related to  - Kabaka Mutesa II.  political parties were
led the struggle for  how World Wars I and II helped in the  • Political leaders  formed.
national  struggle for independence of Uganda.  Ǧ Musaazi.  • Listing the formed
independence.  The new words are traditional leaders,  Ǧ Ben Kiwanuka.  political parties and
struggle and national independence.  Ǧ Milton Obote.  their leaders.
Suggested Competences for Assessment
1. Write down two reasons why Africans struggled for national independence.
2. Write down any two parties that joined the Democratic Party (DP) in the 1961 elections.
TERM III$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P5$mw$, 3, 10, $mw$10$mw$, $mw$Uganda as an Independent Nation$mw$, null, null, null, null, $mw$TOPIC 10: Uganda as an Independent Nation
General Background to the Topic
In the previous topic, the learner covered the road to independence, the people who struggled for independence, the formation of the
Legislative Council (LEGCO) and the first political parties. These events led to an independent Uganda.
The learner should explain what independence means, when Uganda got her independence, and be able to mention the symbols of the
nation and their significance. The learner should explain what democracy means.
Learning Outcomes
The learner is able to explore, understand the values of an independent country, the national symbols and appreciate the principles of
democracy in Uganda.
Skills and Values/attitudes to be developed
Skills  Values/attitudes
Ǧ Description  Ǧ Sharing
Ǧ Inquiry  Ǧ Love
Ǧ Drawing  Ǧ Caring
Ǧ Critical thinking  Ǧ Appreciation
Ǧ Effective  Ǧ Respect
communication
Ǧ Analysis  Ǧ Sympathy
Ǧ Observation
          
The learner:  Spells, reads, pronounces  • The concept of  • Explaining what independence
• Explains what political  and writes words, sentences  independent  means.
independence means.  and structures related to  Uganda.  • Discussing good things related to
independence.  independent nations.
         
 
The new words are  • Identifying the date
political independence.  when Uganda attained
independence.
•  Identifies  Spells, reads, pronounces  • The symbols of the nation:  • Explain the symbols
national  and writes words and  - The National Flag.  of the nation.
symbols  sentences related to  - National Anthem.
symbols of the nation.  - Coat of Arms.
and
The new words are  - Emblem.
explains
symbols, anthem,  - Language (English).
their
emblem, coat of arms,  - The Constitution (supreme law).
significanc
constitution and hoisted.
e.  • The significance of the symbols of the nation:
- The Constitution (supreme law).
- The National Flag.
- National Anthem.
- Coat of Arms.  • Discussing the
- Emblem.  significance of symbols
- Language (English).  of the nation.
•  Explains the  Spells, reads, pronounces  • Democracy  • Explaining what
meaning of  and writes words properly.  Ǧ The meaning of democracy.  democracy is.
democracy  Constructs sentences  Ǧ Importance of democracy.
• Discussing and debating
using key words related to  Ǧ Functions of democracy.
and its  the importance and
democracy and elections.  Ǧ Challenges of democracy.
importance.  Ǧ Roles of the citizens in practicing  functions of democracy.
The new words are
democracy.  • Naming the different
challenges, election,
elections.
Role-playing elections.
        
    
citizen, conduct, bad  Ǧ  Types of elections.  • Discussing
practices.  Ǧ  How elections are conducted.  challenges of
Ǧ Bad practices during elections: before  democracy.
voting.  • Drawing different
during voting. after  election materials.
voting.
Ǧ Electoral commission, electoral officials,  • Suggesting two things
electoral materials and their functions.  people who get the
Ǧ Respect for democracy and elections.  least votes should do
after elections.
• Role-playing voting
exercise.
• Discussing importance of
electing leaders.
Suggested Competences for Assessment
• Identify the symbols of an independent nation.
• Explain the importance of those symbols of a nation.
• Explain the principles of democracy.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P5$mw$, 3, 11, $mw$11$mw$, $mw$The Government of Uganda$mw$, null, null, null, null, $mw$TOPIC 11: The Government of Uganda
General Background to the Topic
In the last topic, the learner learnt how Uganda became an independent nation; its symbols and their significance. The learner was also
exposed to democracy and its principles.
In this topic, he/she is going to learn about the government, the three organs of government, the constitution, duties of government,
sources of revenue and expenditure as well as rights and responsibilities of citizens of Uganda.
Learning Outcomes
The learner is able to understand the organs of the government, the constitution and duties of citizens; explain the sources of revenue
and expenditure by government and understand the rights and responsibilities of the citizens of Uganda.
Skills and Values/attitudes to be Developed
Skills  Values/attitudes
• Critical thinking  • Respect
• Observation  • Care
• Listening  • Cooperate
• Love
• Sharing
• Sympathy
           
The learner:  Spells, reads, pronounces  • The role of a government (the ruling  • Explaining the role
• Identifies the  and writes words,  body of a country).  of the government.
three organs of  sentences and  • The organs of the government:  • Discussing the roles of
government.  structures related to  Ǧ Executive (administer and implement  organs the government
organs of government.  decisions and programmes).  and their significance.
The new words are  Ǧ  Legislature (to make laws which
• Explaining the necessity
government, organs of a  people must observe and respect).
government, executive,  of the separation of
ǦJudiciary (to interpret laws made by  legislature and judiciary.
legislature, judiciary.  the legislature).
Explains the  Spells, reads,  • The constitution  • Explaining the meaning
meaning of the  pronounces and writes  of a constitution.
constitution, its  words, sentences and  -  Meaning of a constitution.
functions and  -  Functions of a constitution.  • Discussing the importance
structures related to the
importance.  constitution.  of a constitution.
-  Importance of a constitution.
The new words are  • Explaining the
constitution, function,  relationship
           
relationship.  - Relationship between a  between the
constitution and the
constitution and elections.
elections.
• Explains the  Spells, reads, pronounces  • Duties of the government  • Explaining the
duties of the  and writes words,  duties of the
  Communication:
government.  sentences and structures  government.
related to duties of the  Ǧ meaning of
government.  communication.
The new words are
Ǧ types of communication.
foreign affairs, budget,
sanity, election.  Ǧ importance of
communication.
Ǧ barriers of communication.
  Administration/leadership.
  Conduct elections.
  Provide social studies.
 Making a budget.
• Handles foreign affairs and
sanity of the nation.
• Explains the  Spells, reads, pronounces  Revenue is income by government
sources of  and writes words,
□ Taxation
revenue and  sentences and structures
expenditure by the  related to the sources of  - Income Tax  • Explaining what income
government.  revenue and expenditure  - Value Added Tax (VAT)  is.
by the government.  - Property Tax
The new words are value  • Discussing how
□ Tourism  government earns
added tax, donation,  □ Licenses  money.
tourism, license, loan,  □ Donations and gifts
           
grant, bill, property.  □ Loans and grants
□ Sale of government
bills and properties
□ Expenditure
-  salaries and allowances
• Explaining the ways
-  development  in which government
Ǧ  Expenditure is how  programmes  spends its revenue.
government uses or spends  - rent
money.  - security
- social services
• Explains the rights and  Spells, reads, pronounces  • Rights  • Explaining the rights of
responsibilities of citizens of  and later makes sentences  citizens of Uganda.
What a citizen must
Uganda.  using words related to rights
and responsibilities of citizen  have (life, food, shelter,
of a country.  education, cloth, water,
The new words are right,  medical care and
responsibility, child labour,  security)  • Explaining the
security, development.  responsibilities of
• Responsibilities  Ugandans.
What a citizen should do to
contribute to the  • Discussing causes
development of Uganda.  and ways of child
labour and how to
• Child Labour Education.  stop it.
Suggested Competences for Assessment
• Explain the various organs of a nation and their significance.
• Discuss the importance of a constitution to a nation.
• Draw a chart showing how government gets revenue and spends it.$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P5$mw$, 3, 12, $mw$12$mw$, $mw$Population, Size and Distribution$mw$, null, null, null, null, $mw$TOPIC 12: Population, Size and Distribution
General Background to the Topic
The learner has idea of numbers of learners in different classes in the school. This is called population. Every morning there is roll call
and the totals are put together, this is a simple census.
In this topic, the learner will learn about the population of Uganda, its growth and the importance of a census in a country. He/she will
also learn the size of the population and its settlement patterns or distribution. The high and low population densities have problems to
the social, economic and political environments.
The learner therefore needs to equip him/herself with possible solutions to the problem. This topic demands the learner as a member of
the young generation to develop positive attitudes of controlling population growth through family planning, and better reproductive health
practices.
Learning Outcome
The learner is able to promote and practice desirable values in society and show respect for his/her own and other cultures.
Skills and Values/attitudes to be developed
Skills  Values/attitudes
Ǧ Drawing  Ǧ Love
Ǧ Interpretation of information  Ǧ Care
Ǧ Critical thinking  Ǧ Co-operation
Ǧ Observation  Ǧ Respect
Ǧ Inquiry  Ǧ Sharing
Ǧ Effective communication  Ǧ Sympathy
Ǧ Description  Ǧ Respect
Ǧ Creativity
         
 
Learner:  Reads, spells and  • Meaning of population and  • Explaining what
• Explains the  constructs sentences  census  population and census
importance of a  using words related to  means.
Ǧ  Population is the number of
census.  the census.
people in a given demarcated  • Counting the number of
The new words are
area, e.g. a nation.  learners, teachers and non-
census, population,
Ǧ  Census is an official count  teachers in the school
teenage, teenager.
population. In this case the  (mini- census).
population of Uganda is 41.49
million (2016).  • Grouping them by sex and
tribes.
Ǧ  Meaning of teenagers (people
between 13-19 years of age).
Ǧ  Figures of teenagers by 2007 is
4,823,600 (13-19 years)
• Importance of census:
Ǧ  Know the total number of
people
Ǧ Plan for them (social,
political and economic).
•  Explains the  Reads and  • Meaning of population growth:  • Explaining what
influence of  constructs sentences  population, size or number
Ǧ  The increase of people’s
population  using words related  means.
numbers in the country.
to the population
growth on
growth.  • The factors that influence  • Discussing the factors that
communities.  The new words are:  lead to population
population growth:
population, growth  Ǧ Climate.  increase.
immigration and better  Ǧ Fertility rate of women.  • Explaining the dangers of
health.  Ǧ Immigration.  fast population growth.
        
    
Ǧ  Occupation.  Discussing how to control population
Ǧ  Food.  growth.
Ǧ  Better health (reproductive
health).
Ǧ Social services.
Security and peace.
• Explains what  Reads, spells,  • Population distribution and  • Explaining what population
population  pronounces  reasons.  distribution means.
distribution  and writes  Ǧ The spread of people in an area
means.  words related  and in this case Uganda.
to the topic.
Ǧ Some districts have more
Makes
people than others.
sentences using
those words.  Ǧ Some places like urban
centres have more people
than rural areas.
Ǧ Some places like the plateau
have more people than some
mountains.
Ǧ Some climatic areas have more
people than others.
• Discusses  Constructs  • Meaning of population density.  • Discussing factors that are
problems  sentences using  • Meaning of high population.  associated with:
associated  related words in  Ǧ high population density.
with high and  the topic.  • Meaning of low population  Ǧ low population density.
low  density.
population  • Discussing how HIV/AIDS affects
density.  • Effects of HIV/AIDS on population  population.
and economic production.  • Social and economic effects of
HIV/AIDS on the population.
           
• Problems of high
population density.
Problems associated with
low population density.
• Discusses the  Constructs sentences using  • Solutions to high  • Ex` the solutions for
solutions to  related words in the topic.  population density  low population.
problems of high and  The new words are  • Discussing the
low population  population density, sensitise,  solution for low
density.  export, labour.  population.
• Explains possible  Constructs sentences that  • Control of population  • Discussing ways of
ways of controlling  have words related to the  growth.  controlling population
population growth.  topic.  growth.
The new words are high  • Debating the
population, low population  disadvantage of
and population growth.  population growth.
Suggested Competences for Assessment
•  Write the causes of population growth.
•  List the difficulties a family finds in looking after a big number of children.
•  List the problems found in a crowded community such as a slum.
•  Write a composition “The country I want to live in”.
www.ncdc.go.ug$mw$, $mw$NCDC Primary Five Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P.-5-Curriculum.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P6$mw$, 1, 1, $mw$1$mw$, $mw$Safety on the Road$mw$, null, $mw$Safety on the Road 18 Periods; Traffic Dangers$mw$, null, null, $mw$Topic 1: Safety on the Road  Periods: 36
Background
Learners use roads every day. They need to have knowledge and skills
to enable them use roads safely. Therefore, this topic will enable learners
develop language related to safety on the road. The topic builds on what
the learners covered in P1 and P2 under the themes ‘Accidents and Safety’
and ‘Transport in our Community’. Teaching the topic effectively can
help curtail accidents.
Learning Outcome
The learner practices safe behaviour while on the road.
Life Skills and Indicators
• Effective communication
– Clarity
– Accuracy
– Logical presentation of ideas
• Decision-making
– Making choices
– Giving and following instructions
– Accepting advice
• Values
–  Patience
–  Endurance
–  Responsibility
Sub-topic 1A: Safety on the Road 18 Periods
Competences  Content  Suggested Activities
The learner:  Vocabulary  • Talking about
zebra-crossing,  keeping safe on the
• uses language  road.
pedestrians, traffic,
related to safety
cyclist, motorist,  • Pronouncing and
on the road.
signal, right, left,  writing words with
• describes how  traffic jam, taxi, bus,  sounds ‘r’ and ‘l’.
to use the road
cross, sign post, heavy,  • Role playing safety
safely.
light, police, rail-  on the road.
• distinguishes  crossing, black spot,
between ‘l’ and  • Reading texts related
seat belt, helmet  to safety on the
‘r’ sounds.
road.
• reads texts  Grammar
related to safety  The use of:  • Studying pictures
on the road.  and describing what
– adjectives  is happening.
• writes texts
– adverbs  • Discussing the role
related to safety
on the road.  Language Structures  of the traffic police.
• spells words  • … as soon as …  • Writing poems,
correctly.  e.g. The boy crossed  stories and
the road as soon as it  compositions related
was clear.  to safety on road.
• … must …  • Playing spelling
e.g. Drivers must  games.
signal at junctions.  • Acting out and
• … should not …  writing dialogues on
e.g. Children should  crossing the road.
not play in the road.
• … mustn’t …
unless…
e.g. You mustn’t
cross the road unless
it is clear.
National Curriculum Development Center
Guidance to the Teacher
• Guide learners to practice the use of adjectives and adverbs,
through engaging them in practical activities of safe road use.
• Guide learners to pronounce and write words with sounds ‘l’
and ‘r’. This can be done by using minimal pairs like:
–  light and right
–  late and rate
–  crowd and cloud
–  bleed and breed
• This topic should be taught using a practical approach. Where
there is no road, an imaginary one could be created to enhance
acquisition of competences.
Sub-Topic 1B: Traffic Dangers
Competences  Content  Suggested Activities
The learner:  Vocabulary  • Using vocabulary
cross road,  related to dangers
• explains the  on the road.
roundabout, junction,
Highway Code.
accidents, traffic  • Talking about
• applies the Highway lights, side path, first  causes of accidents
Code to use the road aid, careless, careful,  on the roads.
safely.
island, Highway  • Demonstrating
• describes words  Code, road humps  how to keep safe
related to features on  on the road.
the road.  Grammar
• Reading and
• identifies causes of  The use of
answering
accidents.  conjunctions such as  questions about
• reads texts related to when and because.  dangers on the
dangers. on the road.  road.
• writes texts related  • Writing texts
to dangers on the  related to the
road.  dangers on the
road.
• spells words  Language  • Spelling words
correctly.  Structures  correctly during
• … so … that …  dictation exercises.
• … may …
e.g. The driver was
so careless that he  • You may get an
caused the accident.  accident if you
don’t use a side
• … so ……
path.
e.g. It became dark
so he turned on the  • ... should always…
headlights.  e.g. We should
• … because …  always be aware
e.g. Trudy was  of the Highway
knocked down by  Code.
the car because she  • First … next …
crossed the road  then …
carelessly.  e.g. First look left,
next look right,
then left again
before you cross
the road.
Guidance to the Teacher
• Encourage learners to make sentences orally and in writing using
the vocabulary and structures learnt.
• Guide learners to write guided and free compositions on traffic
dangers.
• You need to use a variety of instructional materials to bring out the
meaning of the learnt vocabulary vocabularies and structures.
• You may also use real life situations where applicable.
• Remind learners about what they learnt in P2 and Science P4 on
Road Safety.
Suggested Competences for Assessment
The learner;
• describes how to use a road safely.
• writes short stories related to safety on the road.
• read texts and answers comprehension questions on road safety.$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P6$mw$, 1, 2, $mw$2$mw$, $mw$Debating$mw$, null, null, 24, null, $mw$Topic 2: Debating  24 Periods
Background
Debating helps the learners to acquire skills and techniques of sustaining
an argument effectively. This topic provides an opportunity for learners
to argue out points on the different issues that they stand for. The learners
will also develop the value of respecting other people’s views, especially
those with divergent opinions.
Learning Outcome
The learner argues out issues fluently, confidently and convincingly on
any given topic.
Life Skills and Indicators
• Effective communication
– Fluency
– Audibility
– Articulation
– Responding to questions
– Confidence
• Self-esteem
– Talking about self
– Expressing likes and dislikes
• Assertiveness
– Being open
– Listening to and valuing what others say
– Expressing one’s point of view
– Standing up for one’s rights
– Responding to questions
• Values
– Appreciation
– Respect
Primary 6 Curriculum
Competences  Content  Suggested Activities
The learner;  Vocabulary  • Constructing
sentences using
• uses appropriate speakers, motion,  the vocabulary and
vocabulary and  opposer, proposer,
structures learnt.
structures.  point of order, point
• Listening to
• responds to  of information, point
and responding
arguments  of inquiry, audience,  to arguments
appropriately.  points, argue,  in a debate
• reads texts related argument, chairperson,  appropriately.
to debate.  secretary, time  • Reading and
• reads and  keeper, roles, opinion,  interpreting
interprets given  conclude, previous,  motions.
motions.  current  • Writing points on
• writes arguments  given motions.
based on given  Grammar
• Writing notes
motions in a  The use of direct and  during a debate.
debate.  indirect speech.
• Formulating
• makes notes
Language Structures  motions and
during a debate.  critiquing them
• … even though …
• uses appropriate  before a debate.
language when  e.g. Even though the
reacting to others’ previous speaker said
views.  father buys clothes,
mother loves me more.
• … although …
e.g. She argued out her
points although people
did not accept them.
• … “if” …whereas
e.g. If I were the
chairperson, I
would chase Zika
from the debate for
misbehaviour.
National Curriculum Development Center
Guidance to the Teacher
• Organise learners for debates at least once a month.
• Encourage all learners to actively participate in debates through
the different responsibilities.
• (Revise ‘if 1’ before teaching ‘if 2’).
• Encourage learners to research on given motions to enable them
argue out points competently.
• You need to follow up and guide learners on written notes.
Suggested Competences for Assessment
The learner;
• listens and responds to arguments using appropriate
language.
• interprets given motions correctly.
• writes arguments on given motions.
• reads and answers questions on texts.
Term II$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P6$mw$, 2, 3, $mw$3$mw$, $mw$Family Relationships$mw$, null, null, 24, null, $mw$Topic 3: Family Relationships  24 Periods
Background
This topic builds on what was covered in Primary One. At this level, the
topic will enable learners to describe family relationships in depth. In
this topic, the learners will also appreciate the need to have good family
relationships and the benefits of planned and manageable families.
Learning Outcome
The learner demonstrates knowledge of family relationships.
Life Skills and indicators
• Self-esteem
– Appreciation of oneself
• Self-awareness
– Self identification
– Talking about one’s culture
• Interpersonal relationships
– Interacting with others freely
– Forgiving others
• Effective communication
– Accuracy
– Responding to questions
– Fluency
– Articulation
• Values
– Appreciation
– Care
– Love
Competences  Content  Suggested Activities
The learner;  Vocabulary  • Talking about the
grandparent,  relationships in their
• describes family  families.
relationships  stepmother,
appropriately.  stepfather, auntie,  • Explaining
relationships existing
• differentiates  brother-in-law,
among different
between family  sister-in-law, uncle,  people e.g. Marsha is
members.  cousin, mother-in-  Maria’s sister.
• reads texts  law, father-in-law,  • Asking and answering
related to family  nephew, niece,  questions related to
relationships.  half-brother, half-  family relationships.
• interprets family  sister, stepbrother,  • Drawing and
trees.  stepsister, twins,  interpreting family
• spells words  triplets, quadruplets,  trees.
correctly.  young, old, elder,  • Acting out
• defines the merits  eldest, populated,  dialogues on family
and demerits of  scarcely, densely,  relationships.
families that are
marry, give birth to, • Writing guided and
over or scarcely  free compositions on
defile, rape, incest,
populated.  family relationships.
tribe
• writes texts on  • Writing and reciting
family relations.  Grammar  poems on family
The use of:  relationships.
• Reading and
– prepositions
interpreting maps,
– adverbs (‘just’ and  charts or graphs on
‘already’)  population e.g. areas
– verbs  that are densely
– adjectives (young,  populated.
old)  • Completing a
crossword puzzle.
• Conducting debates
and quizzes related to
family relationships.
National Curriculum Development Center
Competences  Content  Suggested Activities
Language
Structures
• …. rather … than
e.g. I would rather
have twins than
triplets.
• ….too … to
e.g. Your niece is
too young to get
married.
• … just …
e.g. My aunt has
just given birth to
her twelfth baby.
• … such … that
e.g. My cousin
was such a
beautiful girl that
many men wanted
to marry her.
• … is … but … is
e.g. Hawa is my
niece but her
brother is my
nephew.
Guidance to the Teacher
• When teaching the vocabulary and structures in this topic, you
need to refer to the Christian Religious Education Topic ‘Sin’
in P6 to bring out the concept of family life education. Further
information can be obtained from the Social Studies syllabus
under the topic ‘Population’.
• During the suggested activities, place more emphasis on
contemporary issues like rape, defilement and incest. However,
handle these with caution as some learners may already be
victims.
Primary 6 Curriculum
Suggested Competences for Assessment
The learner;
• identifies and describes family relationships.
• reads stories and passages on family relationships.
• draws own family tree.
• writes a composition on family relationships.$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P6$mw$, 2, 4, $mw$4$mw$, $mw$Occupations$mw$, null, $mw$4B Tailoring; 4C Baking; 4D Keeping Animals$mw$, 36, null, $mw$Topic 4: Occupations  36 Periods
Background
At this level, learners need to be acquainted with the world of work. This
topic enables them acquire vocabulary related to different occupations
while at the same time appreciate the different professions. The topic
focuses on Carpentry, Tailoring, Baking and Keeping Animals. You are
encouraged to discuss other occupations like teaching, medicine and law
as this will inspire the learners to choose appropriate careers in future.
Learning Outcome
The learner shows appreciation for different occupations and practices
appropriate ways of caring for animals.
Life Skills and Indicators
 Effective communication
– Fluency
– Audibility
– Confidence
– Articulation
– Logical presentation of ideas
 Creative thinking
– Logical reasoning
– Initiating new ideas
 Critical thinking
– Responding to questions appropriately
– Selecting and evaluating information
– Giving reasons for actions taken
 Values
– Appreciation
– Love
– Respect
– Sympathy
– Empathy
Sub-Topic 4A- Carpentry  7 Periods
Competences  Content  Suggested Activities
The learner;  Vocabulary
wood, saw, plane,  • Talking about
• identifies  this trade in their
tools used in  carpenter, bench, drill,
community.
carpentry.  hammer, nails, plank,
wood glue, tools,  • Constructing
• describes the  meaningful sentences
processes  furniture, sandpaper,
using the vocabulary
of making  polish, screw-driver,
learnt.
wooden  timber, varnish, fix,
objects.  saw dust  • Naming and
describing tools used
Grammar  in carpentry.
The use of:  • Arranging jumbled
- present tense
- passive (present,  sentences to make a
simple, continuous  meaningful story.
and perfect tense)  • Reading and
interpreting pictures.
Language Structures
• … used for …  • Acting dialogues on
e.g. A saw is used  carpentry.
for cutting wood.  • Writing and reciting
• First … next … then  poems on carpentry.
e.g. First you plane
the wood, next you  • Role playing the use
cut it into pieces  of different tools for
then you use wood  specified activities.
glue to fix them.
• Carrying out spelling
• … besides …  exercises on learnt
e.g. The carpenter  vocabulary.
made a chair besides
a table.  • Writing creative
• Though …  advertisements to
e.g. Though John  market products from
is not a trained  carpentry.
carpenter, he makes
good chairs.
National Curriculum Development Center
Competences  Content  Suggested Activities
• … though …
e.g. John makes
good chairs though
he is not a trained
carpenter. Changing
sentences from the
active to passive
voice and vice versa.
e.g. Angela makes
good chairs. (active)
Good chairs are
made by Angela.
(passive)
Guidance to the Teacher
• You may identify a carpentry workshop so that learners can
have a practical experience or invite a carpenter to share his
experience with the learners. A resource person will have a
positive impact on the learners.
• You need to be practical and present the vocabulary using real
objects or pictures.
• When teaching structures, you ought to use learners’ experiences
on carpentry.
Sub-Topic: 4B Tailoring  9 Periods
Competences  Content  Suggested Activities
The learner;  Vocabulary
tailor, garment, bobbin,
• uses vocabulary
related to  material, tape measure,  • Talking about
tailoring.  button, stitch, texture,  this trade in their
cloth, needle, design,  community.
• reads texts
seam, article, sew,  • Constructing
related to
tailoring.  mend, weave, hemming,  sentences using
button hole, threads,  vocabulary and
• writes texts
tailoring, scissors,  structures learnt.
related to
tailoring.  sewing machine, zip,  • Naming tools used
patch, thimble, knitting,  in tailoring.
• describes  seamstress
processes of  • Acting out
making different  dialogues in
tailoring  Grammar  relation to
products.  The use of:  tailoring.
- verbs (perfect tense)  • Reading and
- adverbs  writing texts about
- conjunctions  tailoring.
Language Structures  • Creating texts on
• Be careful when …  tailoring.
e.g. Be careful when  • Acting role plays
stitching the cloth  on tailoring.
because you may hurt
your finger.
• … prefer … to …
e.g. Robert prefers
sewing to knitting.
National Curriculum Development Center
Competences  Content  Suggested Activities
• What is/ are… used
for?
e.g. What is a pair of
scissors used for?
• ... as soon as …
e.g. The seamstress
ironed the dress as
soon as she had
finished sewing it.
• As soon as …
e.g. As soon as he
bought a piece of
cloth, he took it to the
tailor.
• … immediately …
e.g. Musa patched
his pair of shorts
immediately it got
torn.
• Immediately …
e.g. Immediately
I took my piece of
cloth to the tailor, she
started measuring it.
• … but …
e.g. He had a thimble
on his thumb but still
cut his finger.
• … and …
e.g. Sarah and Peter
made good designs.
Sub-Topic: 4C Baking  11 Periods
Suggested
Competences Content  Activities
The learner;  • Constructing
Vocabulary
sentences using
• uses  oven, butter, baking tin, cookie  appropriate
vocabulary  cutter, icing sugar, food colour,  vocabulary and
related to  structures.
yeast, bake, turn off, slice, bun,
baking.
cake, bread, biscuit, cookies,  • Creating
• identifies  taste, mix, loaf, pinch, tier,  and acting
bakery  dialogues on
bakery, sprinkle, knead, roll
products.  baking.
out, sieve, baker, wedding cake,
• describes  dough, baking flour, pinch of  • Writing guided
processes  sugar, pinch of salt, margarine,  and free
involved in  compositions
ingredients, recipes, flavour
baking.  on baking.
Grammar
• interprets  • Identifying
recipes for  The use of nouns (formation of
nouns)  and sorting
baking.  different
Language structures
• ‘to’ infinitive  bakery
e.g. Don’t forget to shut the  products.
oven.
• Explaining
• … used to …  how to bake
e.g. I used to bake cakes when  different
I was young.
products.
• … used for…
e.g. A spoon is used for  • Reading texts
mixing butter and sugar.  related to
recipes.
• … prefers … to …
e.g. Musa prefers cakes to  •
bread.
National Curriculum Development Center
Suggested
Competences Content  Activities
• …. neither … nor …  • Composing
e.g. Neither Kadoma nor
Juma eat biscuits.  recipes
and talking
Inzikuru bakes neither cakes
nor cookies.  about their
• … even though…  compositions.
e.g. The cake was not tasty  • Completing
even though she had used all  word puzzles.
the ingredients to bake it.
Guidance to the Teacher
• Revise the structures, “First …. next … then“.
• If possible, carry out a practical lesson on baking, or take learners
to a bakery or call in a teacher/resource person to talk about
baking.
Sub-topic: 4D Keeping Animals  9 Periods
Suggested
Competences  Content
Activities
The learner;  Vocabulary  • Talking about how
to care for animals.
• uses vocabulary dock, pet, animal
related to animal sounds, misery,  • Acting out
welfare.  dialogues on
comfort, discomfort,  animal welfare.
• reads and  welfare, anxious,
interprets  • Reading, writing
anxiety, cruelty,
information on  and reciting poems
stray, sorrow, cruel,
animal care.  a$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P6$mw$, 3, 5, $mw$5$mw$, $mw$Hotels$mw$, null, null, 35, null, $mw$Topic 5: Hotels  35 Periods
Background
In P5, learners were introduced to banking as a service. In P6, learners
are being introduced to hotels as another service. This is meant to
enables learners to acquire language related to services common in their
community. This topic, provides learners with the opportunity to develop
vocabulary related to hotels which will enable them use appropriate
language during their daily life experiences. This topic embraces
vocabulary for both restaurants and hotels.
Learning Outcome
The learner shows ability to use appropriate language related to hotels
in oral and written forms and behaves appropriately when in hotels/
restaurants or related places.
Life Skills and Indicators
• Effective communication
– Fluency
– Audibility
– Confidence
– Logical presentation of ideas
• Critical thinking
–  Responding to questions appropriately
–  Selecting and evaluating information
–  Taking a decision
–  Making best use of the information one has
• Negotiation
–  Requesting
–  Thanking
–  Using persuasive language
–  Temper control
–  Apologising
–  Using appropriate body language
Primary 6 Curriculum
• Interpersonal relationships
–  Forgiving others
–  Interacting freely with others
• Values
–  Appreciation
–  Love
–  Care
–  Respect
Suggested
Competences  Content  Activities
The learner;  Vocabulary
• Constructing
waiter, waitress, chef,  meaningful
• uses language
menu, receipt, counter,  sentences using
appropriate to
table, meal, breakfast, lunch,  vocabulary and
hotel services.
supper, dinner, bill, cutlery,  appropriate
• reads and  customer, dessert , soup,  structures.
interprets
sauce, salad, pudding, jelly,  • Acting out
menus.
fruit , reception, serviette,  dialogues on
• writes simple  napkin, sauna, gym, lounge,  hotels.
menus.
conference room, shower,  • Writing
balcony, washrooms,  advertisements.
restrooms, air conditioner,  • Asking and
fan, book, check in, check  answering
out, serve, order, restaurant,  questions
pub, dining-room, tooth  related to hotels.
pick, swimming pool,  • Writing menus
booking, table mat, table  according to
manners, bar  their localities.
National Curriculum Development Center
Suggested
Competences  Content  Activities
Grammar
• Writing guided
The use of:  compositions on
- adjectives (formation of  hotels.
adjectives)
• Creating texts
- direct speech
on hotels.
Language Structures
• May I …?
e.g. May I have the
menu, please?
• …. may ….
e.g. Amuria Primary
School may hold their end
of year party in the hotel
conference room.
• …. no sooner ….
eg No sooner had the boss
paid for his breakfast than
the driver came for him.
• Could you ….?
e.g. Could you bring the
bill, please?
Guidance to the Teacher
• Where possible, arrange to either take learners to a hotel or
invite a resource person to talk to them about what happens in
a hotel.
• It is important to note that many localities have eating places
referred to as ‘hotels’. You should bring this to the learners’
notice by pointing out the differences between a restaurant, a
hotel and eating place.
Primary 6 Curriculum
Suggested Competences for Assessment
The learner;
• uses appropriate language related to hotels.
• reads text related to hotels.
• writes text related to hotels.
• writes adverts about hotels.$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$English Language$mw$, $mw$P6$mw$, 3, 6, $mw$6$mw$, $mw$Using a Dictionary$mw$, null, null, 25, null, $mw$Topic 6: Using a Dictionary  25 Periods
Background
A dictionary is a vital reference in the teaching and learning of English.
It gives a list of words and explains their meaning. In this topic, learners
will learn how to use a dictionary and a thesaurus correctly.
Learning Outcome
The learner uses a dictionary as a reference with ease.
Life Skills and indicators
 Effective communication
– Accuracy
– Logical presentation of ideas
– Fluency
– Articulation
– Pronunciation
– Audibility
 Problem-solving
– Taking a decision
– Making a choice
– Evaluating facts
– Finding different things
 Creative thinking
– Logical reasoning
– Innovativeness
– Finding different ways of doing things
 Values
- Appreciation
Primary 6 Curriculum
Competences  Content  Suggested Activities
Vocabulary  • Using a dictionary to find
The learner;  the meanings of words.
alphabet,
• looks for the  dictionary,  • Using vocabulary and
meaning of  meaning,  structures appropriately.
words in a  pronounce,  • Arranging given words
dictionary.  spelling,  in alphabetical order.
• uses words  abbreviations,
• Reading words with
with alternative sounds, labels,
similar sounds aloud.
dictionary  foreign words,
meanings from arrange, stress,  • Writing guided/free
a thesaurus  compositions on a
look up, refer,
correctly.  dictionary.
check, reference,
• uses a  index, guide  • Identifying words with
dictionary  opposite meaning.
word, thesaurus,
correctly.  • Using a thesaurus
acronym
• identifies  correctly.
words with  Grammar  • Completing similes.
similar sounds.
The use of:  • Playing spelling games.
• pronounces
words  - question tags
correctly.  - opposites
- superlative
forms
Language
Structures
• … after/before
e.g. Peach comes
before people in
the dictionary.
• The word
people comes
after peach in
the dictionary.
National Curriculum Development Center
Competences  Content  Suggested Activities
• Not only ....
e.g. Not
only does the
dictionary give
the meaning
of words but
also their
pronunciations.
• …. not only....
e.g. The
dictionary does
not only give
meaning of
• words but
also their
pronunciations.
• Whenever…
e.g. Whenever
you find difficult
words, refer to
the dictionary.
• …. whenever ....
e.g. Refer to
the dictionary
whenever you
find difficult
words.
• …. as … as ....
e.g. As
important as a
dictionary.
Primary 6 Curriculum
Guidance to the Teacher
• Use guiding words to make learners come up with possible
words on a given page in the dictionary.
• Encourage learners to always refer to the dictionary and a
thesaurus.
• Make the learners appreciate the need to use a dictionary and a
thesaurus.
Suggested Competences for Assessment
The learner;
• arranges words in alphabetical order.
• uses similes to make comparisons.
• find words with similar meaning.$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P6$mw$, 1, 1, $mw$1$mw$, $mw$Classification of Animals$mw$, null, null, null, null, $mw$Topic 1: Classification of Animals
Background
In P5, learners classified (grouped) domestic animals according to breeds.
This topic is meant to guide learners on how to differentiate between
vertebrates and invertebrates. You should therefore use a practical
approach with real objects where possible to avoid abstract learning.
Help learners to classify animals according to their characteristics. Let
the learners name, spell, read and write words denoting animals and
their classification. Explain the importance of different classes of animals
to the environment and people. This topic was originally in P6 Term I
and has been retained. Primary Six textbooks for the old syllabus can still
be used.
Learning Outcome
The learner acquires the skills of identifying the characteristics of different
groups of animals and their survival features.
Life Skills  Values
• Critical thinking  • Accuracy
• Creative thinking  • Confidence
• Effective  • Appreciation
communication  • Making right choices
• Decision-making  • Making decisions
• Problem-solving  • Responsibility
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;  • Classification  • Observing
• names  • names groups  of Vertebrates  the different
examples of  of vertebrates  and  groups of
vertebrates  and  Invertebrates  vertebrates and
and  invertebrates.  invertebrates.
• Vertebrates
invertebrates.  • spells words
• Warm-  • Spelling
• describes  correctly.  exercises on
Blooded
different  • acts out a  words related
Animals
classes of  dialogue  to world of
vertebrates  – mammals  living things.
about
and  vertebrates  – birds  • Acting out a
invertebrates.  and  • Cold blooded  dialogue about
• describes  invertebrates.  animals:  vertebrates/
mode of  • reads words,  – reptiles  invertebrates.
reproduction  sentences and  – fish  • Reading
in vertebrates  stories about  – amphibians  words,
and  vertebrates
• Non-  sentences and
invertebrates.  and
Vertebrates  stories about
invertebrates.  invertebrates/
(invertebrates)
vertebrates.
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
• develops  • writes words, • Arthropods  • Preparing
simple  sentences  i.e. insects,  a simple
classification  and stories  arachnids,  classification
table of  about  myriapods  table.
vertebrates  vertebrates  and  • Writing
and  and  crustaceans.  words,
invertebrates  invertebrates.  – Molluscs  sentences and
• cares for  • writes poems  e.g. snails  stories about
animals.  about caring  and slugs  vertebrates
• protects  for and  • Worms e.g.  and
animals  protecting  invertebrates.
vertebrates  – flat worms
(vertebrates &  – segmented  • Writing
invertebrates).  and  poems about
invertebrates.  worms
caring for and
– round  protecting
worms  vertebrates
• Care for and  and
Protection of  invertebrates.
Vertebrates
and
Invertebrates
Guidance to the Teacher
• Arrange for an out door lesson to allow your learners observe
and collect different animals.
• A simple example of an animal classification tree can be used.
• Let learners make notes on their observation.
Suggested Competences for Assessment
The learner;
• names classes of animals.
• differentiates between vertebrates and invertebrates warm-
blooded and cold-blooded animals.
• describes the common examples of invertebrates and
vertebrates.
Theme: Matter and Energy  20 Periods$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P6$mw$, 1, 2, $mw$2$mw$, $mw$Sound Energy$mw$, null, null, null, null, $mw$Topic 2:  Sound Energy
Background
In earlier classes, learners identified sounds produced by different animals.
Sound is all around us. In this topic you need to guide learners on how to
explore the sound we hear and how it is produced. Encourage learners to
explore the environment for sounds made by animals and other objects.
Use an inquiry-based approach where learners are practically involved
with hands on activities to produce sound and experiment with sound.
This topic was in P6 Term I and has been retained.
Learning Outcomes
The learner;
• appreciates the natural and artificial sources of sound.
• acquires scientific knowledge on how sound is produced, stored
and reproduced.
• appreciates the importance of the ear as the organ of perceiving
sound.
Life Skills  Values
• Effective communication  •  Concern
• Critical thinking  •  Making right choices
•  Making decisions
• Decision-making
•  Acceptance
• Creative thinking
•  Logic
• Empathy  •  Care
• Self-esteem  •  Responsibility
• Self-awareness  •  Sympathy
•  Appreciation (self)
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;  • Sound Energy • Carry out
• Experiments  • describes  experiments
– what it is
on sound  sound  on sound as a
as a form of  energy.  • Sources of  form of energy
energy.  Sound:  and how it is
• correctly
• identifies the  spells words  –  natural  and  produced.
sources of  related to  artificial  • Reading
sound.  sound.  – musical  words,
instruments  sentences and
• describes  • reads words,
e.g.  stories about
how sound  sentences
travels in  and stories  percussion  sound energy
wind  and the ear.
different  about sound.  string
materials.  • Pitch,  • Experimenting
• states the  Frequency  sound with
different  • writes words,  and Volume  different
ways through  sentences  of Sound  materials and
which sound  and stories  environment.
• How Sound
is produced,  about  sound  • Writing
Travels
stored and  energy.  in correct
 Echo:
reproduced.  spelling and
– what it
• carries out  is and its  grammar
• names  words, stories
experiments  importance.
different  and sentences
on behaviour  • How Sound
parts of the  about sound
of sound  is Produced,
human ear.  energy and
with different  Stored and
materials.  the ear.
Reproduced
• names the  • Making
• The Human
different  simple model
Ear (structure
parts of the  of the human
and functions)
human ear.  ear.
• draws and
labels the
structure of
the human
ear.
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
• states the  • names organs  • Drawing and
functions of  of hearing in  labelling the
the human  fish, snakes,  structure of
ear.  insects,  the human
• names  amphibians  ear.
diseases and  and birds.  • Stating the
disorders of  • Diseases and  functions of
the human  Disorders of  the human
ear.  the Human  ear.
• compares the  Ear  • Naming
human ear  • Care for the  diseases and
with organs  Human Ear  disorders of
of hearing  – Compare  the human
in other  the human  ear.
animals.  ear with  • Comparing
• discusses  organs of  the human ear
ways of  hearing  with organs
caring for the  in other  of hearing in
human ear.  animals  other animals.
like fish,  • Discussing
snakes,  ways of caring
insects,  for the human
amphibians  ear.
and birds.
Guidance to the Teacher
• Learners should be helped to carryout experiments on sound
as a form of energy and how sound stimulates the sense of
hearing.
• Provide materials which enable your leevers carry experiments
on sound with different materials and environment.
• Explain the terms such as pitch, vibrations, volume and frequency
and how sound is produced, stored and reproduced.
National Curriculum Development Center
• You should consult the teacher of music and arrange for the
learners to differentiate sound produced by different musical
instruments.
• Sound vibrations can be illustrated by tapping plastic materials
stretched over a mug on which sand and sugar crystals have
been put.
Suggested Competences for Assessment
The learner;
• lists the sources of sound.
• describes how sound travels.
• explains how to care for the human ear.
• prepares, carries out and reports on experiment on sound with
different materials and conditions.
Theme: Human Body  10 Periods$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P6$mw$, 1, 3, $mw$3$mw$, $mw$Circulatory System$mw$, null, null, null, null, $mw$Topic 3: Circulatory System
Background
Learners have classified animals as vertebrates and invertebrates. All
vertebrates have blood which circulates throughout their bodies to keep
life. Guide learners on how blood flows throughout the body, its functions,
diseases and disorders related to the circulatory system. Use a variety of
instructional materials such as models where possible in order to avoid
abstract learning. Guide learners to make models of the circulatory system
showing location of major blood vessels and their functions. This topic
has content from P5 Term II and P6 Term III which have been merged and
put to P6 Term I.
Learning Outcomes
The learner;
• appreciates the importance of blood in the body.
• develops further understanding of how blood circulates in the
body.
Life Skills  Values
• Problem solving  • Appreciation
• Critical thinking  •  Making right choices
• Creative thinking  •  Making decisions
• Effective  •  Care
communication  •  Logic
• Self-awareness  •  Acceptance
•  Sympathy
• Empathy
•  Concern
• Self-esteem
•  Love
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;  • Blood  • Observing
• describes  • describes  Circulation:  a model
blood  blood  on blood
– what it is
circulation.  circulation.  circulation.
• Structure and
• describes  • write  Functions of  • Studying
the  about the  the Heart:  from drawing
structure  composition  or real heart
and  and  – Parts of the  of animal
function of  functions of  heart.  structure and
the heart.  blood.  – Structure  functions of
of the left  parts in the
• identifies  • names
and right  heart.
blood  blood
ventricles.
vessels.  vessels.  • Drawing and
– Functions of  labelling parts
• reads  the parts of
words,  of the heart.
the heart
sentences  • Naming blood
• Blood Vessels
and stories  vessels.
about  – Veins and
arteries  • Reading
composition
attached to  words,
and
the heart  sentences and
functions of
stories about
blood.  – Capillaries  composition
and functions
of blood.
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
• mentions  • writes  • Composition  • Writing
the diseases  words,  and Functions  words,
and  sentences  of Blood  sentences,
disorders  and stories  – Plasma  effective
of the  about  messages and
circulatory  diseases and  –  Red  blood  stories about
system.  disorders  cells  diseases and
of the  –  White  blood  disorders of
• describes  cells
ways of  circulatory  the heart and
increasing  system.  –  Platelets  the circulatory
the volume • explains  • Diseases and  system.
of blood in  how to  Disorders of  • Explaining
circulation.  increase  the Circulatory  how to
the volume  System  increase
• discusses
the effects  of blood in  • HIV/AIDS and  the volume
of HIV and  circulation.  Blood  of blood in
AIDS on the • discusses  circulation.
• Effects of HIV
individual,  the effects  and AIDS on  • Making
the family  of HIV and  the Individual,  models of the
and  AIDS.  the Family and  human blood
community.  the Community  circulatory
system.
• Increasing
the Volume  • Participating
of Blood in  in PIASCY
Circulation  activities.
• Writing
HIV/AIDS
messages for
the school.
National Curriculum Development Center
Guidance to the Teacher
• Prepare and get ready the different models for learners to
observe
• You should compare how the heart works with how a pump
works.
• Make a clear difference between veins and arteries and how
they transport blood.
• Work with your learners to make a model of the human
circulation system.
Suggested Competences for Assessment
The learner;
• names the blood vessels.
• describes the structure and function of the heart.
• describes ways of increasing blood in circulation.
• writes at least 5 PIASCY messages.
• draws and labels the parts of the heart.
Theme: Human Health  10 Periods$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P6$mw$, 1, 4, $mw$4$mw$, $mw$Alcohol, Smoking and Drugs in Society$mw$, null, null, null, null, $mw$Topic 4:  Alcohol, Smoking and Drugs in Society
Background
In our families and communities, we have people who smoke, drink
alcohol and take drugs which affect their lives in many ways. In this topic,
you should guide the learners on the dangers of smoking, alcoholism and
drug dependence. Demonstrate delicate experiments such as distillation
of alcohol as learners record their observations. Use examples within the
community to guide learning. This topic has content taken from P6 Term
I, Term II and merged to that of P7 Term III. Therefore, more information
can be found in the relevant textbooks based on the old syllabus.
Learning Outcomes
The learner;
• appreciates that smoking and drugs contain dangerous
substances that are harmful to the body.
• acquires, appropriate life skills to safe guard against smoking,
alcoholism and drug abuse.
Life Skills  Values
•  Self-awareness  •  Care for oneself and others
•  Self-esteem  •  Responsibility
•  Critical thinking  •  Appreciation
•  Making right choices
•  Creative thinking
•  Logic
•  Problem-solving  •  Defending one’s decision
•  Decision-making  •  Acceptance
•  Peer resistance  •  Making useful decisions for
•  Coping with emotions  self and others
•  Innovativeness
•  Coping with stress
•  Honesty
•  Effective communication  •  Sympathy
•  Empathy  •  Confidence
•  Expressing likes and dislikes
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;  • Alcohol and  • Carry out
• describes  • describes  Alcoholism:  experiments
alcohol and  alcoholism.  on how
– what they
alcoholism.  • listens to  alcohol is
are.
• discusses  stories about  made.
– how alcohol
factors that  effects of  is made.  • Dramatising
lead to  alcohol to  causes and
– factors that
alcoholism,  individuals,  effects of
lead to
smoking,  family  factors
alcoholism.
drug abuse  and the  alcoholism,
and misuse.  community.  – effects of  smoking,
alcoholism to  drug abuse
• states the  • reads words,  an individual,
effects of  sentences  and misuse.
family and
alcoholism  and stories  community.  • Describing
to an  about effects  smoking.
• Smoking:
individual,  of alcohol,
– what it is.  • Mentioning
family and  smoking and
effects of
community.  sniffing to  – Factors  smoking
• describes  people.  that lead to  to an
smoking.  smoking.  individual,
– Effects of  family and
• mentions
smoking to  community.
effects of
an individual,
smoking
family and
to an
community.
individual,
family and
community.
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
• discusses  • writes  • Drugs:  • Describing
the effects of  words,  – what they  drug abuse,
drugs to an  sentences  are.  misuse and
individual,  and stories  – essential  dependence.
family and  about drugs,  drugs:  • Discussing
community.  drug abuse  – what they  the effects of
• identifies  and misuse.  are.  drugs to an
essential  • acts out a  – storage of  individual,
drugs.  dialogue  drugs.  family and
• mentions  about life  – characteristics  community.
ways of  skills to  (uses) of  • Identifying
storing  safe guard  essential  essential
drugs.  against  drugs.  drugs.
alcoholism,  • Drug Abuse,
• states life  smoking  • Mentioning
skills to  Misuse and  ways of
and drug  Dependency
safe guard  dependence.  storing
against  – Factors that  drugs.
alcoholism,  • Writes  lead to drug
effective  • Stating life
smoking  abuse/  skills to
and drug  campaign  misuse and
messages  safe guard
dependency.  dependency  against
against
• participates  alcohol,  – Effects of  alcoholism,
in campaigns  smoking and  drug abuse to  smoking
against  drugs.  an individual,  and drug
alcohol,  family and  dependence.
smoking and  community.
• Writing
drugs.  • Life Skills to  and sharing
Safeguard  campaign
against  messages
Alcoholism,  against
Smoking  these bad
and Drug  habits.
Dependency
National Curriculum Development Center
Guidance to the Teacher
• Invite resource person to talk to your class about alcohol.
smoking and drugs.
• You need to point out that cigarettes contain substances such as
tar and nicotine which are harmful to the body.
• Help learners to develop life skills of resisting smoking,
alcoholism, drug abuse and misuse.
Suggested Competences for Assessment
The learner;
• lists the effects of smoking and alcoholism to an individual,
family and community.
• explains how essential drugs can be stored.
• describes the life skills to safeguard against alcoholism, smoking
and drug dependence.
• writes and displays campaign messages against smoking,
alcohol and drugs.
TERM II
Theme: The World of Living Things
20 Periods$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P6$mw$, 2, 5, $mw$5$mw$, $mw$Classification of Plants$mw$, null, null, null, null, $mw$Topic 5:  Classification of Plants
Background
Learners have already classified animals according to their biological
characteristics. In this topic, help learners to classify plants using their
biological characteristics too. In our environment, we have plants of
different categories, some of them flower and others do not. Guide learners
to use the environment as much as possible when classifying plants. Use
real objects intensively and field study to avoid abstract learning. This
topic was in P6 Term II of the old syllabus volume one and is retained.
Learning Outcomes
The learner;
• acquires scientific skills and knowledge of classifying plants.
• develops an understanding of plant propagation.
• appreciates the economic values of plants.
Life Skills  Values
• Critical thinking  • Making decisions
• Creative thinking  • Responsibility
• Decision-making  • Logic
• Effective communication  • Care
• Confidence
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;  • Classification  • Observe
• classifies  • names the  of:-  different
plants into  classes of  plants in the
• flowering
flowering  plants.  environment
plants
and non-  • describes
– Legumes  • Describe the
flowering.  flowering
and cereals  classes of
• names  and non-  plants.
examples of  flowering  • non-
flowering  • Using
flowering and  plants.  characteristics
non-flowering  plants
• reads words,  to group plants
plants.  sentences  – spore
bearing  • Making
• uses  and stories  a simple
characteristics  about classes  plants
(mosses,  classification
to prepare  of plants.  table of
a simple  ferns,
• writes words  lichens)  common
classification  about seed  plants.
for common  – Conifers
dispersal  • Carrying
plants.  and plant  – Algae
simple study
• describes the  propagation.  • Seed
to identify
mechanism of • draws  Dispersal:
different
seed dispersal. and labels  – mechanism  examples in
flowering  – agents  their habitat
and non-  – importance  • Describing
flowering  the
plants.  mechanism
of seed
dispersal.
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
• describes  • Writes  • Plant  • Carrying
plant  simple  Propagation:  out simple
propagation.  description  – seeds  investigations
• lebel parts of  of some  on plant
common  – suckers  propagation.
the flowering  – cuttings
and non-  plants.  • Drawing
flowering  – leaves  and labelling
plants  – budding  flowering and
correctly.  – layering  non-flowering
• participates  – marcotting  plants.
in plant  – grafting
conservation  – bulbs
activities.  • Economic
Values of
Plants to
People
Guidance to the Teacher
• Organise simple field study for you learners to interact with
different plants in their natural habitat.
• You should classify the plants based on what was learnt in P4
Plant life. The details of each part of the flowering plant were
done in P4.
• Work with your learners to prepare a simple classification table
which can be exhibited in a science fair.
Suggested Competences for Assessment
The learner;
• gives examples of flowering plants.
• uses characteristics to classify different plants.
• uses new words learnt.
• describes the mechanisms of seed dispersal.
• discusses the different propagation methods.
Theme: Science in Human Activities and
Occupations  20 Periods$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P6$mw$, 2, 6, $mw$6$mw$, $mw$Keeping Cattle$mw$, null, null, null, null, $mw$Topic 6: Keeping Cattle
Background
Learners already have basic skills and knowledge of keeping animals such
as goats, sheep, pigs and rabbits. Build on that knowledge and guide
learners on how to care for cattle for economic gain. Guide learners to
discuss the milking process, describe milk products, identify cattle pests
and diseases and how to prevent and treat them. Also help learners to
describe the practices that harm domestic animals and how they can start
a livestock farm. Visiting livestock farms and use of resource persons to
talk to pupils will help a lot to make learning concrete. This topic was in
P6 Term I but has been brought to Term II. You may use the old P6 books
to obtain more information.
Learning Outcomes
The learner;
• appreciates the importance of cattle to people.
• acquires basic scientific knowledge and skills of managing
cattle.
Life Skills  Values
• Critical thinking  • Making decisions
• Creative thinking  • Concern
• Decision-making  • Articulation
• Effective  • Responsibility
communication  • Care
• Self-awareness  • Love
• Empathy
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;  • Types of  • Observe
• identifies the  • names  Cattle e.g.  different
different types  types of  dairy, beef,  types of cattle
of cattle.  cattle.  dual purpose,  in a farm.
• identifies the  • names  work type  • Discussing
different breeds  breeds of  • Breeds  the different
of cattle.  cattle.  of Cattle:  breeds of
• names the  • acts out a  indigenous  cattle and
external  dialogue  and exotic  their external
features of a  about  • External  features.
cow and a bull.  external  Features of  • Attending a
• participate in  features of  a Cow and a  presentation
care for cattle.  a cow and a  Bull  of cattle
bull.  farmer on:
• mentions ways  • Caring for
Cattle  names,
of grazing,  breeds, care,
watering and  • Grazing and  feeding, and
housing cattle.  Watering  diseases their
• describes  Cattle  control.
mating,  • Feeding Cattle
gestation
period and
calving in
cattle.
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
• describes  • reads  • Housing  • Visit to a
milking process  words,  Cattle  cattle farm
in a farm.  sentences  • Mating,  observe the
• names milk  and stories  Gestation  different
products.  about  Period and  farm
mating, the  Calving in  practices/
• identifies the  gestation  activities
pests and  Cattle
period and  like mating,
diseases of  calving in  • Milking and  care, milking,
cattle.  cattle.  Milk Products  signs and
• describes  e.g. butter,  symptoms
• states  cheese, ghee,
the causes,  practices  of different
spread, signs,  yoghurt and  cattle
that harm  whey
symptoms,  cattle.  diseases.
prevention,  • Cattle Pests  • Preparing
control,  • writes  and Diseases:
words,  a brief and
treatment of  – causes,  simple
cattle pests and  sentences
and stories  spread,  write-up on
diseases.  signs/  the causes,
about
• role play  diseases  symptoms,  spread, signs
practices that  and how  prevention,  / symptoms,
harm cattle and  to care  control and  prevention,
other domestic  for cattle  treatment  control and
animals.  and milk  • Practices that  treatment
products.  Harm Cattle  of pests and
• participates
and other  diseases.
in starting a  • acts out a
simple livestock  dialogue on  Domestic  • Carrying
keeping.  cattle pests,  Animals (at  out activities
diseases  home, in  which care
and how  the field, in  for and
to start a  transit, in  protect
livestock  abattoir)  domestic
farm.  • Starting a  animals.
Livestock  • Discussing
Farm  ways of
starting a
livestock
farm.
National Curriculum Development Center
Guidance to the Teacher
• Organise a class visit to a cattle farm with good examples of
farm practices.
• You do not need to teach about the internal features or
reproductive systems of cattle.
• For any technical aspect of this topic, you may need to work
with a resource person from the veterinary department or cattle
farmer in your area. The importance of animal welfare during
feeding, transportation, housing, health care and slaughter,
should be emphasised.
Suggested Competences for Assessment
The learner;
• names the two types of cattle.
• describes ways of grazing cattle.
• explains how to manage cattle pests and diseases.
Theme: The Environment  10 Periods$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P6$mw$, 2, 7, $mw$7$mw$, $mw$Resources in the Environment$mw$, null, null, null, null, $mw$Topic 7:  Resources in the Environment
Background
Within the environment we have resources of different types. Resources
are things in the environment that satisfy people’s needs. Guide learners
to discover that some resources are living and others are not and all
around us. Use real objects and field study to make learning interesting.
Encourage learners to collect as many useful living and non-living things
as possible. Let them identify those things according to their characteristics
and point out whether they originate from living or non-living things.
This topic was taken from P6 Term I and brought to Term II.
Learning Outcome
The learner;
• appreciates the importance of the environment as a resource
base.
• acquires scientific knowledge and skills for harvesting and
using resources in the environment.
Life Skills  Values
• Critical thinking  • Care
• Decision-making  • Making decisions
• Effective communication  • Logic
Creative thinking
• Concern
• Problem-solving
• Responsibility
• Self-awareness
• Confidence
• Making a choice
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;  • Non-Living  • Observing
• identifies  • names  Things as  things around
resources  resources.  Resources  us which
from living  • describes  e.g. soil,  are useful
and non-  living and  minerals,  resources.
living things.  non-living  sun, fuel,  • Discussing
• groups  things as  water, and  what different
examples of  resources.  air  things can
resources  • recites  • Living  be useful as
under living  rhymes about  Things as  resource.
and non-  resources.  Resources  • Participating
living things.  e.g.
• reads words,  in planning
• describes  sentences  – plants:  for ways of
ways of  and stories  fibres,  harvesting
harvesting  about  wood,  resources.
resources.  resources.  food and  • Finding
• participates in • writes  medicine.  out from
campaigns for  – animals:  community
words and
sustainable  meat,  how people
sentences
use available  skins/  use available
about how
resources  hides,  resources.
people
in the  horns,
make use of  • Discussing
environment.  milk,
renewable  examples of
honey and
• describes  and non-  renewable
medicine
renewable  renewable  and non-
and non-  resources  • Harvesting  renewable
renewable  and their  Resources  resources.
resources.  conservation. • How People
Make use of
Available
Resources
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
• participates in • writes ways  • Renewable  • Discussing
the different  of caring for  Resources  ways of
ways of  animals as  e.g. wind,  caring for and
conserving  resources.  water,  conserving
resources.  sunshine  resources.
• explains ways  and non-  • Practical:
of caring for  renewable  preparing
animals as  resources  campaign
resources.  (minerals)  messages for
• Caring  sustainable
for and  use of
Conserving  resources
of Animals  in the
as Resources  environment.
Guidance to the Teacher
• Organise a nature walk in the surrounding so that learners can
get aquainted with resources available in the environment.
• Emphasise ways of caring for and conserving environmental
resources (living and non-living).
• Work with your learners to participate in environmental
conservation activities in the community.
• NEMA resource materials may be very useful for this topic. Try
to access and read more from them.
Suggested Competences for Assessment
The learner;
• lists any three examples of resources.
• describes how people make use of resources.
• discusses ways of conserving resources.
• uses new words to write about resources in the environment
and their utilisation.
Theme: The Human Body  10 Periods$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P6$mw$, 2, 8, $mw$8$mw$, $mw$Respiratory System$mw$, null, null, null, null, $mw$Topic 8:  Respiratory System
Background
Learners have already got knowledge about the different body systems.
In order for our bodies to function normally, oxygen needs to be supplied
through the respiratory organs. Oxygen is used to burn food in the muscles
to release energy needed for growth. At this level of P6 it important to
help learners focus more on names of organs of the system and how they
function. The detailed information on cell respiration is for later level of
learning. This topic will guide learners to acquire knowledge about the
respiratory systems’ operation. Guide learners to acquire the skills of
keeping the system in a healthy working condition. This topic has content
from P5 Term II that was merged with that from P7 Term III.
Learning outcomes
The learner;
• appreciates the importance of the respiratory system in the
production of energy for life processes.
• acquires scientific knowledge and skills for maintaining the
efficiency of the respiratory system.
•
Life Skills  Values
• Problem-solving  • Care
• Critical thinking  • Sympathy
• Decision-making  • Concern
• Effective communication  • Responsibility
• Empathy  • Making decisions
• Acceptance
• Confidence
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;  • Respiration:  • Observing
• identifies  • names  models of
– what it is.
respiratory  respiratory  respiratory
organs.  organs.  • Respiratory  organs.
Organs
• describes  • listens to  • Carrying
lungs and  stories  • Lungs and  out an
breathing.  about  Breathing  experiment
• demonstrates  breathing  • Respiration  to illustrate
an experiment  and  in Relation  breathing
on human  respiration.  to Food and  in and out
respiration.  • reads  Oxygen  in relation
words,  • Diseases  to food and
• identifies  oxygen.
diseases and  sentences  and
disorders of  and stories  Disorders of  • Discussing
the respiratory  about  the System  diseases and
system.  diseases  disorders
• Keeping the
and  of the
• participates  System in
disorders of  respiratory
in campaigns  a Healthy
the system.  system.
to keep the  Working
system in  • writes  Condition  • Listening
a healthy  words,  talks from
working  sentences  resource
condition.  and stories  person
on how to  onhow to
• draws the  keep the  keep the
respiratory  system in  system in
organs.  a healthy  a healthy
working  working
condition.  condition.
• Drawing the
respiratory
organs.
National Curriculum Development Center
Guidance to the Teacher
• Arrange for talks by resource persons on organs of respiration
and how to care for the system.
• With your learners set up an experiment to demonstrate the
process of breathing.
• Use model of the system to help your learners get to know the
organs.
• Guide learners to make a clear difference between breathing
and respiration.
• Work with your learners to make a model of the respiratory
organs for displaying during the school science day.
Suggested Competences for Assessment
The learner;
• names the respiratory organs.
• lists the diseases of the respiratory system.
• describes ways of keeping the respiratory system in a healthy
working condition.
• draws and labels the respiratory system.
Term III
Theme: Science in Human Activities and
Occupations  10 Periods$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P6$mw$, 3, 9, $mw$9$mw$, $mw$Science at Home and in Our Community$mw$, null, null, null, null, $mw$Topic 9:  Science at Home and in Our Community
Background
Many science activities take place in our homes. Quite often we are able
to notice them. Guide learners to discuss these activities that benefit
them and help to solve common problems. To remain healthy, we need
clean and safe water for drinking and washing. Guide learners on how
to prepare clean and safe water for drinking and washing. Use practical
demonstrations in class to make learning meaningful, real and interesting.
Making use of resource persons will be of great importance. This topic
has been retained in P6 Term III.
Learning Outcome
The learner acquires problem solving skills in life situations of a scientific
and technological nature.
Life Skills  Values
• Critical thinking  • Care
• Creative thinking  • Sympathy
• Decision-making  • Responsibility
• Problem-solving  • Concern
• Effective communication  • Making decisions
• Empathy  • Fluency
• Self-awareness  • Articulation
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;  • Preparation  • Carrying out
• describes  • names ways  of Clean and  experiments
ways of  of preparing  Safe Water  on different
preparing  clean and  for Drinking  ways of
clean and  safe water  and Washing:  preparing
safe water  for drinking  clean and
– boiling
for drinking  and washing.  safe water
and washing. • reads words,  – filtering  for drinking
– treating  and washing.
• discusses  sentences
ways of  and stories  – distilling  • Discussing
cleaning  about  – decanting  ways of
clothes in a  preparation  • Water  cleaning
home.  of clean and  inpurities  clothes in a
• participates  safe water  home.
– human
in preparing  for drinking
wastes  • Preparing
clean and  and washing.
– animal  clean and
safe water  • recites  wastes  safe water
for drinking  poems about  for drinking
– pollutants
and washing.  cleaning  and washing.
from farm
clothes in a
chemical  • Discuss what
home.
– silt from  makes water
erosion  unsafe
• Cleaning  • Words and
Clothes in a  sentences
Home  about getting
– sorting  local salt
from ash.
– soaking
– washing
– rinsing
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
• Constructs a  • reads  – wringing  • Preparing
simple water  words and  – drying  clean and
purifying  sentences  – ironing  safe water
system.  about getting  for drinking.
local salt  • Constructing
from ash.  a simple
• Writes down  water
clear steps in  purifying
the process  system.
of preparing
clean water
for drinking
and washing.
Guidance to the Teacher
• Set up practical experiment to clean water from different
impurities.
• With your learners set up an experiment with a water filter
constructed by the class.
• You should encourage the learners to practically demonstrate
the steps people should follow to clean clothes.
• Clearly outline steps that are followed when making salt from
ash.
Suggested Competences for Assessment
The learner;
• describes what safe drinking water is.
• outlines ways of preparing clean and safe water for drinking
and washing.
• describes the steps people should follow to clean clothes in a
home.
• carries out a science oriented activity on preparation of clean
and safe water during science show.
Theme: Human Health  15 Periods$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P6$mw$, 3, 10, $mw$10$mw$, $mw$Accidents and First Aid$mw$, null, null, null, null, $mw$Topic 10:  Accidents and First Aid
Background
Learners began to learn about accidents and first aid in P4. You should
build on the work they did then. In our day to day activities, we may get
involved in accidents whose victims require assistance in form of first
aid. Guide learners on how to administer first aid to victims of accidents.
Practical demonstration is important to make learning real. Help the
learners to acquire knowledge and skills that can help them to avoid
accidents. This topic has been retained in the same P6 term.
Learning Outcomes
The learner;
• becomes increasingly aware of accidents in places where they live.
• develops the necessary skills and knowledge for applying first aid.
Life Skills  Values
• Problem-solving  • Care
• Critical thinking  • Concern
• Creative thinking  • Sympathy
• Effective communication  • Fluency
• Decision-making  • Responsibility
• Empathy  • Patience
• Coping with stress  • Acceptance
• Coping with emotions  • Negotiating
• Non-violent conflict  • Working together
resolution
• Apologising
• Negotiation
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;  • Burns and  • Talking from
• describes burns  • describes  Scalds  a resource
and scalds  different  person (first
• Fever and
• discusses  types of  Aider) about
Convulsions:
the causes  accidents.  the different
– what they  types of
prevention and  • reads
are  accidents.
treatment of  words,
fever.  sentences  – causes,  • Discussing
and stories  prevention  the causes,
• describes near  and first
drowning.  about  prevention
accidents  aid  and first aid
• mentions  and first  • Near-  for fever
causes,  aid.  Drowning:  different types
prevention and  of accidents.
– what it is
first aid for near • writes
drowning.  words,  – causes,  • Discuss
sentences  prevention  different
• describes  and stories  and first  safety
causes of  about  aid  precautions.
fainting, and  accidents
how to give  and first
first aid.  aid.
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
• acts out  • Fainting:
• identifies  • Describing
foreign bodies  dialogues  – causes,  fainting,
in the passages.  and plays  conditions  causes and
about  and first  first aid.
• participates  accidents  aid
in activities  and first  • Identifying
which prevent  • Foreign  foreign
aid.  Bodies in
accidents.  bodies in the
• Write down  Passages  passages.
• gives effective  clear steps  (mouth,
first aid to  of giving  nose, ears,  • Writing steps
burns, fevers,  first aid  anus, eyes,  for first aid
fainting and  to victims  throat and  to different
removal of  of various  vagina):  accident
foreign body.  accidents.  victims.
– First Aid
Guidance to the Teacher
• Arrange for a resource person to talk about various aspects of
accidents injuries, first Aid, and prcautions for safety.
• Work with your learners to make practical demonstration on
first aid to the different accidents. You can do this with help of
a resource person.
• Help the learners to clearly differentiate between:
–  causes of fainting and conditions that lead to fainting.
–  burns and scalds.
Suggested Competences for Assessment
The learner;
• identifies passages where foreign bodies can get stuck.
• outlines the causes of fever and convulsions.
• describes the first aid for fainting and near drowning.
• uses the new words leant to describe how to handle the various
forms of accidents.
Theme: Human Health  15 Periods$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P6$mw$, 3, 11, $mw$11$mw$, $mw$Sanitation$mw$, null, null, null, null, $mw$Topic 11:  Sanitation
Background
Our activities and the way we live may make our environment dirty
and unhealthy. Guide learners on how to keep clean and healthy where
they live and how to use toilets and latrines properly. This will help to
prevent the spread of diseases especially diarrhoeal diseases. You may
invite a health worker to talk to the pupils about proper sanitation and
hygiene of a toilet / latrine. Involve your learners to participate in the
maintance of sanitation. In earlier classes learners were taught how to
wash hands before eating and after visiting the latrine/toilet. Ensure that
they demonstrate this as an example to younger pupils. This topic has
been retained in P6, Term III.
Learning Outcome
The learner acquires scientific skills and knowledge of keeping proper
sanitation for a healthy living.
Life Skills  Values
• Critical thinking  • Care
• Creative thinking  • Concern
• Decision-making  • Responsibility
• Effective  • Fluency
communication  • Making decisions
• Problem-solving  • Acceptance
• Assertiveness  • Volunteering
• Being open
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;  • Toilets and  • Sanitation
• identifies  • names the  Latrines:  walk around
toilets,  types of  the school
– what they
latrines and  latrines and  to identify
are
potty.  toilets.  toilets,
• The VIP  latrines ,
• names types  • reads  Latrine and
of latrines.  words,  potty and
Ecosan  rubish
• describes the  sentences
and stories  • Conventional  disposal in
importance  (ordinary)  the school.
of using a  about
latrines and  Latrine and  • Discussing
latrine / toilet  Potty
correctly.  toilets.  the
• acts out a  – Characteristics  importance
• demonstrates  and differences  of proper
proper use of  dialogue
about  • The Water  using the
latrines and  latrine/toilet
latrines and  Closet/borne
toilets.  correctly.
toilets.  toilets
• draws the  • Discussing
different types  proper
of latrines.  use and
maintenance
of toilets and
latrines.
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
• uses local  • writes  • Importance  • Drawing
resources to  messages  of Using a  the different
make tools  about  Latrine/Toilet  types of
for cleaning  importance  Correctly  latrines and
latrines and  of proper  • Proper  labelling
toilets.  sanitation  use and  them.
• participates in  in latrines  Maintenance  • Cleaning
maintaining  and toilets.  of Toilets and  latrines and
the cleanliness  Latrines  toilets.
of latrines and
toilets.
Guidance to the Teacher
• Ecosan refers to Ecosystem Sanitation Conveniences. This may
be new to many learners. It must be thoroughly explained if it
is not in your school.
• Point out to the learners that the water closet toilet is used where
there is a piped sewage system.
• Organise a practical activity for your learners to participate in
the proper maintenance of the school latrines and toilets.
Suggested Competences for Assessment
The learner;
• names the different types of latrines.
• describes the importance of using a latrine/toilet.
• describes how we can maintain the toilets and latrines in a good,
hygienic condition.
Theme: Human Body  20 Periods$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Integrated Science$mw$, $mw$P6$mw$, 3, 12, $mw$12$mw$, $mw$The Reproductive System$mw$, null, null, null, null, $mw$Topic 12:  The Reproductive System
Background
For any species of organism to multiply, there is need to reproduce. In
this topic, learners will study the structure and function of the human
male and female reproductive systems and the process of reproduction.
Guide learners to acquire knowledge and skills about reproductive
health. For instance you may use PIASCY and Adolescence Reproductive
Health information and messages to make this concept clearer. Learners
need to understand the changes that take place in their bodies when
they reach puberty and be able to describe primary and secondary sex
characteristics.
Use a variety of models and charts to avoid abstract learning. Help
learners to know that there are also problems in pregnancy including
diseases and disorders of the system. The content on this topic has been
taken from P6 Term II and merged to that of P7 Term II.
Learning Outcomes
The learner;
• develops further knowledge about his/her reproductive
system.
• acquires scientific knowledge and life skills for improving and
maintaining the efficiency of his/her reproductive system.
•
National Curriculum Development Center
Life Skills  Values
• Critical thinking  • Care
• Creative thinking  • Sympathy
• Problem-solving  • Responsibility
• Effective  • Making decisions
communication  • Fluency
• Decision-making  • Logic
• Peer pressure  • Standing by one’s
resistance  principles.
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;  • Growth and  • Making
• describes  • describes  Development in  observation
growth and  growth and  Human Beings  of their own
development in  development.  to identify
• Puberty and
human beings.  growth and
• reads words,  Adolescence
• identifies  sentences  development
– what they are.  in human
primary and  and stories
secondary sex  about puberty,  • Primary and  beings and
characteristics.  adolescence  Secondary Sex  primary and
and care for the  Characteristics  secondary sex
• describes social  characteristics.
reproductive  • Social and
and emotional
organs.  Emotional  • Discussing
changes.
• recites  Changes  social and
• describes  emotional
rhymes about  • Reproductive
reproductive  changes which
primary and  Organs and
organs and  take place in
secondary sex  Cells (male and
cells in human  young people..
characteristics.  female)
male and
female.  • acts out a  • Observing
• Fertilisation,
dialogue about  models of are
• discusses  Conception and
problems in  productive
fertilisation,  Pregnancy
pregnancy.  organs and cells
conception and  in males and
pregnancy in  females.
humans.
• Drawing the
reproductive
organs.
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
• prepares  • writes stories  • Reproductive  • Discussing
effective  about the  Health:  fertilisation,
messages on  consequences  conception and
– problems in
reproductive  of teenage  pregnancy.
pregnancy
health.  pregnancy.
• Teenage  • Stating
• mentions  • writes words,  Pregnancy:  problems in
problems in  sentences,  pregnancy.
pregnancy.  messages and  – meaning
of teenage  • Discussing
stories about
• discusses  pregnancy  consequences
the care of
consequences  of teenage
reproductive  – consequences
of teenage  pregnancy.
organs,  of teenage
pregnancy.
diseases,  pregnancy  • Discussing
• demonstrates  disorders of  • Care for  PIASCY
proper  the system  Reproductive  messages
mentions ways  and family  Organs  • Practicing the
of caring for  planning.
• Common  correct ways
reproductive
• acts out a  Diseases and  of caring for
organs.
dialogue about  Disorders of the  reproductive
• identifies  myths and  System (STIs)  organs.
diseases and  misconceptions
• Family Planning:  • Identifying
disorders of the  about family  diseases and
system.  planning.  – importance  disorders of the
• describes the  • Prepares  – methods  system.
importance  effective  (natural and
• Discussing the
of family  messages to  artificial)
importance of
planning, uses,  their peers on  – myths and  family planning
methods and  reproductive  misconceptions  methods and
child spacing.  health.  about family  child spacing.
• discusses  planning
• Discussing
myths and  – child spacing.
myths and
misconceptions  • PIASCY  misconceptions
about family  Messages about  about family
planning.  Adolescence  planning.
• draws the  Reproductive
Health  • Writing
reproductive
reproductive
organs.
health messages
to peers.
National Curriculum Development Center
Guidance to the Teacher
• Arrange for resource persons a male and female to give a
concellors talk to the boys and girls respectively.
• Help the learners to make a clear difference between:
–  Primary and secondary sex characteristics.
–  Fertilisation, conception and pregnancy.
Suggested Competences for Assessment
The learner;
• mentions the common diseases of the reproductive system.
• explains what puberty and adolescence are.
• outlines the secondary sex characteristics in an adolescence.
WORD LIST
You will need to guide your learners to spell and use these words correctly
in sentences. The learners should explain the meaning of these words
Term I  Term II  Term III
Topic 1: Classification  Topic 5: Classification  Topic 9: Science
of Animals  of Plants  at Home
and in Our
– Classification  – Legumes  Community.
– Crustaceans  – Cereals
– Filtering
– Vertebrates  – Spores
– Distillation
– Arthropods  – Conifers
– Decantation
– Invertebrates  – Propagation
– Wringing
– Mammals  – Dispersal
– Reptiles  – Mechanism  – Rinsing
– Amphibians  – Algae
– Molluscs$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P6$mw$, 1, 1, $mw$1$mw$, $mw$Set Concepts$mw$, null, null, null, null, $mw$Topic 1: Set Concepts
Background
This is not a new topic since it has been explored in the previous classes.
However, at this level, learners will be introduced to some new concepts.
Real life experiences or examples should be used while handling this$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P6$mw$, 1, 2, $mw$2$mw$, $mw$Practical work should be emphasised. The learners should be$mw$, null, null, null, null, $mw$topic. Practical work should be emphasised. The learners should be
given opportunities to get actively involved during lessons and should
be encouraged to apply the knowledge gained.
Learning Outcome
The learner demonstrates the knowledge of sets to solve problems in real
life situations.
Life Skills
• Creative thinking
• Critical thinking
• Problem-solving
• Effective communication
• Interpersonal relationship
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;  • Types of sets:  • Colleting
• forms:  • describes  items.
– equivalent sets
different  – equal sets  • Sorting items
– equal sets
types of sets.  – unequal sets  according to
– complement
sets  • defines  – universal sets  colour, shape.
– subsets  probability.  • Complement  • Describing
• differentiates:  sets  sets formed.
• describes
• Subsets  • Stating the
– between  information  relationship
equivalent  on Venn  • Venn diagrams  between
and equal  diagrams.  • Probability  sets formed
sets.
and the set
– between
of collected
universal
items.
and subsets.
• Forming
• defines:
subsets from
– complement  a set.
sets.  • Finding the
– universal  relationship
sets.  between a
– identifies:  subset and a
– difference of  universal set.
sets.  • Relating
– unequal  union and
sets.  intersection of
• forms subsets  sets to Venn
from a set.  diagrams.
• finds the  • Finding the
number of sub-  complement
sets.  of a set.
• displays  • Representing
information  information
on a Venn  on a Venn
diagram.  diagram.
• draws Venn  • Calculating
diagrams for  simple
up to 2 sets.  probabilities
• finds  using Venn
probability of  diagrams.
simple sets.
National Curriculum Development Center
Guidance to the Teacher
• Revise the work covered on sets in previous classes with the
lessons.
• Use correct set language.
• Encourage cooperative learning.
• Remember to display information on Venn diagrams up to only
two sets.
Suggested Competences for Assessment
The learner;
• forms equal, equivalent and unequal sets.
• draws Venn diagrams to show union and intersection of sets.
• displays and reads information using Venn diagrams.
• forms subsets from a given set.
• calculates probabilities using information displayed on Venn
diagrams.
• finds/defines a relationship between a set, complement set and
universal set.
• finds the difference between equal, equivalent and unequal
sets.
• represents and reads information on Venn diagrams.
Theme 2: Numeracy$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P6$mw$, 1, 3, $mw$3$mw$, $mw$Whole Numbers$mw$, null, null, 5, null, $mw$Topic 1: Whole Numbers  5 Periods
Background
This topic provides opportunities for learners to further develop their
numeracy skills. Learners should be encouraged to make connections
between what is new and what is known especially when they are dealing
with seven digit numerals. They should be helped to read, count and
write numbers correctly.
Learning Outcome
The learner appreciates the need of counting in everyday life and works
with whole numbers up to 9,999,999.
Life Skills
• Critical thinking
• Effective communication
• Creative thinking
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;  • Place values  • Making
• identifies place  • reads and  up to millions.  abaci with
values.  writes  • Expanded  place values
• writes  numbers  form.  up to 9
numbers in  in figures  million.
and words  • Numbers in
expanded  words and  • Reading
form.  correctly.  place values
figures.
• writes  • describes  as indicated
the  • Roman  on abaci.
numbers in  numbers up
words and  relationship  • Identifying
between  to M.
figures up to  place values
9,999,999.  numbers  • Hindu Arabic  and values
and their  numerals up  of digits.
• reads numbers  expanded  to 9,999,999.
in words and  form.  • Reading
figures up to  • Real life  numbers up
9,999,999.  • cites  applications  to 9,999,999.
examples  of Roman
• reads and  where  numerals.  • Writing
writes  Roman  numbers in
numbers  numerals  words up to
using Roman  are used.  9,999,999.
numerals up  • Reading
to M.  and writing
• gives examples  Roman
where Roman  numerals up
numerals are  to M.
used.  • Giving
examples
where
Roman
numerals
are used.
Primary 6 Curriculum
Guidance to the Teacher
• Let the learners revise work covered in the previous classes.
• Encourage practical work such as number puzzles, games,
quiz.
• Give adequate, relevant and varied mental work.
• Give learners opportunity to read and write numbers as much
as possible.
• Roman numerals must be written in capitals.
Suggested Competences for Assessment
The learner;
• writes Hindu-Arabic numerals up to 9,999,999 in figures and
words.
• writes and reads in Roman numbers up to M.
• identifies place values and values of digits.$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P6$mw$, 1, 4, $mw$4$mw$, $mw$Operations on Whole Numbers$mw$, null, null, 5, null, $mw$Topic 2: Operations on Whole Numbers
5 Periods
Background
The mathematical potential of most learners is much greater than is
often realised and we are confident that they will find great pleasure in
using the four basic operations. Learners should be encouraged to use
everyday experiences when they are carrying out addition, subtraction,
multiplication and division.
Learning Outcome
The learner solves mathematical problems with competence and
confidence using the four operations.
Life Skills
• Cooperation
• Effective communication
• Creative thinking
• Critical thinking
• Problem-solving
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;  • Addition  • Adding
• adds whole  • reads the  of whole  numbers with
numbers  mathematical  numbers with  or without
whose  statements of  or without  regrouping.
sum does  addition.  regrouping.
• Computing
not exceed
problems
9,999,999.
involving
• solves word  addition.
problems
involving
subtraction.
• subtracts  • reads  • Subtraction  • Computing
whole  mathematical  of whole  problems
numbers  statements of  numbers with  involving
up to seven  subtraction.  or without  subtraction.
digits with  regrouping.
• uses other
or without
terms for
regrouping.
subtraction
• solves word  such as
problems  decrease, take
involving  away, minus,
multiplication.  less than or
difference of.
• multiplies  • reads  • Multiplication  • Revises
whole  mathematical  of whole  multiplication
numbers  statements of  numbers.  tables.
whose  multiplication.   Multiplying
product does  numbers.
not exceed
9,999,999.
• Solves word
problems
involving
division.
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
• divides whole  • reads  • Division  • Dividing 5
numbers  mathematical  of whole  digit numbers
by 2 digit  statements of  numbers.  by 2 digit
numbers with  division.  numbers.
or without
remainders.
• solves word
problems.
• solves  • reads and  • Mixed  • Reading,
problems  solves  operations  understanding
involving  problems  and solving
mixed  involving  word
operations  mixed  problems.
on whole  operations.
numbers.
Guidance to the Teacher
• Proper alignment of digits according to place value is very
important when carrying out the operations.
•  (BODMAS) and division, multiplication, addition and
subtraction (DMAS) should be carefully used when teaching
mixed operations.
• Give learners enough practice on the application of the four
operations.
Suggested Competences for Assessment
The learner;
• adds whole numbers whose sum does not exceed 9,999,999.
• subtracts whole numbers up to seven digits with or without
regrouping.
• multiplies whole numbers whose product does not exceed
9,999,999
• divides whole numbers by 2 digit numbers with or without
remainders.
• solves problems involving mixed operations.$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P6$mw$, 1, 5, $mw$5$mw$, $mw$Patterns and Sequences$mw$, null, null, 4, null, $mw$Topic 3: Patterns and Sequences 4 Periods
Background
New terms like divisibility, square numbers and square roots are
introduced in this topic. The terms should be explained to the learner
properly so that he/she understands them. Learners should be given
examples of various patterns and sequences so as to consolidate what they
already know. Let the learners also give their own examples of patterns
and sequences and discover how one leads to the other.
Learning Outcomes
The learner;
• forms various forms of patterns and sequences.
• relates and applies simple computation skills in real life
situations.
Life Skills
• Critical thinking
• Creative thinking
• Effective communication
• Problem-solving
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;  • Tests of  • Listing various
• describes  • reads the  divisibility  types of numbers
types of  following  of 2, 3, 5.  such as even and
numbers.  vocabulary:  • Number  odd numbers.
• identifies  patterns,  patterns  • Stating
numbers  sequence,  differences of
squares,  • Square
divisible by  numbers  various types of
2, 3 and 5.  square roots,  numbers.
divisibility  • Square
• forms  tests  roots of  • Describing types
different  numbers  of numbers.
number  • explains the
meaning  • Identifying
patterns.  numbers which
of square
• identifies  numbers and  are divisible by 2,
square  square roots.  3 and 5.
numbers  • Finding multiples
and finds  • explains the
relationship  of 2,3 and 5.
square roots.
between  • Adding digits of
squares and  numbers divisible
square roots.  by 3.
• describes the  • Writing the last
formation  digits of any
of various  number divisible
number  by 2 or 5.
patterns.
• Calculating
• describes  squares of
steps for  numbers.
divisibility
• Forming number
tests.
patterns.
Primary 6 Curriculum
Guidance to the Teacher
• Help the learners recognise how patterns lead to sequences.
• Point out to the learners that one good way to find patterns is to
discover what was done to the first number to get the next.
• Stress the importance of using the correct symbols.
Suggested Competences for Assessment
The learner;
• identifies numbers divisible by 2, 3 and 5.
• calculates squares of numbers.
• finds the square roots of numbers.
• forms number patterns and sequences.
Term II$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P6$mw$, 2, 6, $mw$6$mw$, $mw$Fractions$mw$, null, null, 6, null, $mw$Topic 4: Fractions  6 Periods
Background
The knowledge on fractions learnt previously will be very important at
this level as we further develop this concept. New ideas such as ratio,
proportion, simple interest and percentage will be introduced. Vulgar
fractions and decimals must be well defined gradually bringing out the
difference between the two. Make this topic simpler by letting learners
do several practical exercises since we experience the usage of fractions
in our daily experiences.
Learning Outcome
The learner solves problems involving fractions and relates them to real
life situations.
Life Skills
• Effective communication
• Problem-solving
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;  • Multiplication  • Revising
• multiplies  • reads and  of fractions by  multiplication
fractions.  uses the  fractions.  tables.
• divides  following  • Division of  • Multiplying
fractions.  vocabulary  fractions.  fractions by
correctly:  fractions.
• applies  BODMAS,  • Mixed
BODMAS.  DMAS,  operations on  • Dividing
• adds  vulgar  fractions.  fractions.
fractions.  fractions,  • Rounding off  • Applying the
mixed  decimals.  knowledge of
• subtracts
numbers,  BODMAS.
fractions.  • Operation on
decimals,
• adds,  decimals.  • Identifying
ratio,
subtracts,  • Problems  place values of
proportion,
multiplies  involving  decimals.
percentage,
and  loss, profit,  fractions from  • Carrying out
divides.  interest  everyday life  operations on
situations.  decimals.
• reads vulgar
fractions  • Giving
and decimal  examples
names.  where
fractions are
• reads word
applied in
problems
everyday life.
involving
fractions.  • Solving
problems
involving
fractions.
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences Competences  Activities
• identifies  • makes  • Ratio and  • Describing
the  correct  proportion  ratio,
relationship  sentences  • Percentages  proportion,
between  using loss,  loss, profit and
ratio and  profit, ratio,  • Loss and profit  interest.
proportion.  proportion,  • Simple interest • Solving
• solves  interest and  problems
problems  percentage.  involving
involving  • changes  ratio and
ratio and  word  proportion.
proportion.  problems  • Converting
• converts  into number  fractions into
fractions  problems  percentages
into  correctly.  and vice versa.
percentage  • defines loss  • Solving
and vice  and profit.  problems
versa.  • compares  involving
• solves  interest to  percentages.
problems  profit.  • Explaining
involving  • explains the  the difference
percentage.  relationship  between loss
• solves  between  and profit.
problems  loss, profit,  • Solving
involving  percentage  problems
loss and  and interest.  involving
profit.  interest.
• solves
problems
involving
interest.
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
• Explaining the
relationship
between loss
and profit,
percentage
and interest.
• Solving word
problems
involving
percentage
and simple
interest.
Guidance to the Teacher
• Promote the use of mental maths to check whether learners still
remember what was covered in the previous classes.
• Use various manipulatives to help learners understand fraction
concepts.
• Stress the use of correct language when reading and writing
fractions.
• Point out to the learners the importance of using correct and
exhaustive steps while solving problems.
Suggested Competences for Assessment
• works out operations on fractions.
• solves word problems involving fractions using real life
experience.
• calculates word problems involving profit and loss.
Theme 3: Interpretation of Graphs
and Data$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P6$mw$, 2, 7, $mw$7$mw$, $mw$Data Handling$mw$, null, null, 6, null, $mw$Topic 1: Data Handling  6 Periods
Background
Graphical representation makes an immediate appeal to learners of all
ages. Teachers must not therefore hesitate to introduce further ideas such
as pie charts and measures of central tendency to emphasise this concept.
Let the learners “make” graphs rather than only drawing them and allow
them sufficient practice so as to acquire the intended skills.
Learning Outcome
The learner represents and interprets simple mathematical data in various
forms.
Life Skills
• Problem-solving
• Effective communication
• Critical thinking
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner  • Collection  • Collecting
• collects data.  • reads and  of data.  data from
• presents data  explains  • Presentation  different
in tables.  information  of data in  sources.
on pie charts  tables, pie  • Presenting
• presents and  and line
interprets  charts and  data in
graphs.  line graphs.  tabular form.
data on a pie
chart.  • Presenting
data on pie
charts and
line graphs.
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
• presents and  • Reads and  • Simple  • Calculating
interprets  used the  statistics.  simple
data using a  following  • Probability  statistics.
line graph.  vocabulary  • Calculating
• calculates  correctly:  probabilities.
simple  graph, data,
pie charts, line  • Working out
statistics.  problems
graphs, scale,
• calculates  statistics,  involving pie
probabilities  probability,  charts and
of simple  mean, median,  line graphs.
events.  mode, range
Guidance to the Teacher
• Point out the purpose of using graphs.
• Engage learners in collecting and presenting data on graphs.
• Stress that a numerical scale is one of the axes and the categories
are on the other.
Suggested Competences for Assessment
The learner;
• collects data from different sources and presents it in tabular
form on pie charts or on line graphs.
• reads and interprets data presented on tables, pie charts and
line graphs.
• calculates simple statistics.
• solves problems involving probabilities.
Theme 4: Measurements$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P6$mw$, 2, 8, $mw$8$mw$, $mw$Money$mw$, null, null, 4, null, $mw$Topic 1: Money  4 Periods
Background
Learners have some background about money. In this class, learners are
being introduced to conversion of money. This involves changing one
currency to an equal value of another correctly. Use the experience of the
learners. Use currencies learners know to carry out conversion.
Learning Outcome
The learner changes money from one currency to another and explains
why conversion of money is done.
Life Skills
• Effective communication
• Interpersonal relationship
• Problem-solving
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;
• names  • reads and  • Exchange  • Collecting
money/  uses the  rates.  various
currencies  following  • Conversion  currencies.
for different  vocabulary  of currency.  • Identifying
countries.  correctly:  the values
• converts  exchange  of various
Uganda  rate,  currencies.
money/  shillings,
• Reading
currency  francs,
exchange
to another  dollar,
rates from
currency and  pound
newspapers.
vice versa.  sterling
• Reading
• reads, counts
exchange rates
and writes
tables.
currency
rates  • Converting
correctly.  Uganda
currency
• explains
to another
reasons for
currency and
currency
vice versa. (use
conversion.
currencies of
• describes  East African
steps of  states, Britain
converting  and USA).
one currency
to another
verbally.
Primary 6 Curriculum
Guidance to the Teacher
• Use real money when naming and identifying Uganda
currency.
• Let learners read exchange rates from newspapers or pre-
prepared charts. It is very important to use current exchange
rates.
• Stress to the learners that different countries have different
currencies with different values.
• Give learners the opportunity to explain why we convert
money.
Suggested Competences for Assessment
The learner;
• reads exchange rates.
• explains why currency conversion is done.
• converts Uganda currency to another currency and vice versa.$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P6$mw$, 2, 9, $mw$9$mw$, $mw$Distance, Time and Speed$mw$, null, null, 6, null, $mw$Topic 2: Distance, Time and Speed
6 Periods
Background
This topic should be taught practically. It is important and helpful to
build on what the learners already know. Pre-prepared travel graphs
will be of great help and the idea of scale ought to be introduced to the
learners so that it is easy for them to read and interpret the graphs. Let
the learners discuss what happens when the speed is reduced, does time
increase or reduce?
Encourage them to derive the formula themselves because it will not only
stick in their brain, but they will be able to use it appropriately when
faced with such problems. Emphasise correct units because lack of this
changes the intended task.
At this level, the learners should be able to distinguish between arrival
and departure, point of time and duration and the correct way of writing
time.
Learning Outcome
The learner appreciates and applies the knowledge of time, speed and
distance to solve problems in real life situations.
Life Skills
• Effective communication
• Decision-making, problem-solving
• Critical thinking
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;
• solves  • reads and  • Time  • Stating the
problems  uses the  • Distance  relationship
involving time,  following  between time,
• Speed  speed and
speed and  vocabulary
distance.  correctly:  • Distance  distance.
distance,  – time  • Applying
• reads distance,
time, speed,  graphs  formula relating
speed and
time from line  rate, plot.  to distance,
graph.  • explains the  time and speed.
• plots distance  relationship  • Reading:
- time graphs  between
– distance
(avoid plotting  time, speed
and distance  – time from a
return journeys  line graph.
and bodies  verbally.
• Revising
moving in  • reads time
plotting
opposite  and distance
coordinates
directions).  from a line
graph.  • Drawing lines
• applies
to join points on
formulae to
a graph.
find time,
speed and
distance.
Guidance to the Teacher
• Use correct units of distance, time and speed, i.e.
– distance – kilometre, metre
– time – hours, seconds
– speed – km/hr, m/sec
• Help the learners understand the relationship between distance,
time and speed.
• Help the learners understand the meaning of the slash “/” in
the above units.
National Curriculum Development Center
• Give the learners the opportunity to read data from pre-prepared
graphs drawn on scale.
• The learners should plot their own graphs and interpret
them. (Avoid return journeys and bodies moving in opposite
directions).
• Guide the learners to understand that whereas time continues,
distance does not increase when somebody is resting.
• Emphasise that on a travel graph, the return journey does not
go back to the starting point but on the horizontal axis (x axis).
• Use examples which bring out relevancy in relation to real life.
Suggested Competences for Assessment
The learner;
• reads information from a line graph.
• solves problems related to distance, speed and time.
• plots distance, time graphs.
Term III$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P6$mw$, 3, 10, $mw$10$mw$, $mw$Length, Mass and Capacity$mw$, null, null, 5, null, $mw$Topic 3: Length, Mass and Capacity
5 Periods
Background
Learners have already got experience of identifying and recognising
geometric figures. In this topic, the learner will find length, mass
and capacity using practical approaches. It is very important that the
learner is exposed to various manipulatives so as to grasp the intended
competences. Use examples from the learner’s experiences in order to
bring out the relevancy as related to the real world.
Learning Outcome
The learners find length, mass and capacity of various objects.
Life Skills
• Creative thinking
• Effective communication
• Problem-solving
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;
• solves  • reads and uses  • Circumference  • Measuring
problems  the following  the length of a
• Area
involving:  vocabulary  straight string.
correctly:  • Volume
– circumference  • Making a
area, volume,  • Capacity
– area  circle with
circumference,
the same
– volume  capacity,
string and
– capacity  length, pi,
measuring the
• applies the use  radius,
circumference.
of formulae  diameter,
litres, cubic  • Comparing
for area,
units, square  the length and
circumference,
units.  circumference.
volume and
capacity  • describes  • Practically
in real life  correctly:  using a small
situations.  square to
– circumference
calculate
– area  the area of a
– volume  figure.
– capacity  • Using
• constructs  standard
English  containers
sentences  to find the
using words:  capacity of the
given figure.
– circumference
– area  • Comparing
the number
– volume
of smaller
– capacity  containers
poured in
a bigger
container and
its volume.
National Curriculum Development Center
Guidance to the Teacher
• Emphasise the units used in this topic.
• While comparing units of the same measure, use a practical
approach, for instance to find out how many half litres can fill a
20 litre container. The learners need to do it practically.
• Use examples which bring out relevancy in relation to real life.
Suggested Competences for Assessment
The learner;
• finds the circumference, area, volume and capacity in relation
to real life situations.
• solves problems involving circumference, area, capacity and
volume.
Theme 5: Geometry$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P6$mw$, 3, 11, $mw$11$mw$, $mw$Lines, Angles and Geometric Figures$mw$, null, null, 5, null, $mw$Topic 1: Lines, Angles and Geometric Figures
5 Periods
Background
It is important that a practical approach is used as much as possible in order
for the learners to conceive the ideas within this topic. Measurement and
geometry arise frequently in many fields such as architecture, engineering,
carpentry and others. As such, the learners must be given enough practice
to acquire the intended concepts. Let the learners gain experience out of
a wide range of activities like identification and recognition of geometric
figures.
Learning Outcome
The learner recognises and constructs various geometric figures and
relates them to other fields.
Life Skills
• Creative thinking
• Critical thinking
• Effective communication
• Problem-solving
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;  • Naming
• constructs  • reads and uses  • Construction  various
a regular  the following  of regular  polygons.
hexagon.  vocabulary  polygons.
• Drawing
correctly: lines,  • Construction
• constructs  different
angles, parallel,  of parallel and
parallel and  polygons.
perpendicular,  perpendicular
perpendicular
polygon, prism,  lines and  • Stating the
lines.
hexagon,  using a  difference
• uses the  Pythagoras,  corresponding  between
symbols of  quadrilaterals,  symbols.  constructing
parallel and  planes, ray,  and drawing.
perpendicular  vertex, intersect,  • Construction
of angles.  • Describing
lines.  arc, bisect,
properties
• constructs  line segment,  • Pythagoras  of various
angles 30o, 45o,  complementary,  theorem and  polygons.
60o, 90o.  supplementary,  application.
transversal  • Identifying
• applies  • Simple  objects in class
line, vertical,
Pythagoras  properties of  which have
adjacent,
theorem  prisms.  parallel and
diagonal,
to find the  symmetry  • Quadrilaterals  perpendicular
length of a  and their  lines.
right-angled  • constructs
properties  • Using
triangle.  correct English
and angle  geometric
sentences
• states the  properties.  instruments to
using words
properties of a  like parallel,  construct:
prism.  perpendicular,  – parallel lines
• identifies  polygon, angle
– perpendicular
quadrilaterals  and prism.
lines
and their  • describes the  – angles
classifications.  right angles,
– polygons
parallel lines
and polygons.  • Constructing
right angled
triangles and
using small
squares to
derive the
Pythagoras
theorem.
Primary 6 Curriculum
Guidance to the Teacher
• Use the application at the beginning of the topic to further the
learners’ understanding of the terms perpendicular, parallel
and skew lines.
• Give the learners the ample time to identify and name basic
geometric figures.
• Give the learners opportunity to draw, measure and construct
lines, angles and geometric figures with mathematical
instruments.
• Encourage the learners to recognise and find lines of folding
symmetry using practical approaches.
• Allow the learners to spend adequate time discussing and using
geometric terms.
• Help the learners to recognise the development of the formula
for the sum of angles of a polygon by relating it to the number
of triangles or right angles in the polygon.
Suggested Competences for Assessment
The learner;
• constructs parallel and perpendicular lines, regular polygons
and angles using geometric instruments.
• works out problems involving angles.
• derives Pythagoras theorem by constructing right-angled
triangles and finding the areas of squares made up by each side
of the triangle.
Theme 2: Numeracy$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P6$mw$, 3, 12, $mw$12$mw$, $mw$Integers$mw$, null, null, 4, null, $mw$Topic 5: Integers  4 Periods
Background
This topic was introduced in P5. Revise the work which was done in P5
and continue using number lines. Relate integers to daily life experiences
like in business: positive may mean profit and negative may mean loss or
positive numbers may be described as forward movement and negative
numbers as backward movement. Number lines for the learners can be
drawn on the ground within or outside classroom.
Learning Outcome
The learner manipulates integers and relates them to real life situations.
Life Skills
• Critical thinking
• Creative thinking
• Effective communication
• Problem-solving
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;
 adds  • reads and uses  • Addition of  • Drawing
integers.  the following  integers.  number lines.
• subtracts  vocabulary  • Subtraction  • Plotting
integers.  correctly:  of integers.  integers on
• plots integers  integers,  number lines.
• Integers on
on a number  positive,
a number  • Adding and
line.  negative,
line.  subtracting
forward,
• gives  integers
backward,  • Application
examples  on number
additive  of integers.
where  lines using
inverse,
integers are  forward and
absolute value,
applied in  backward
opposites.
daily life.  movements.
• explains what
• Adding and
integers are.
subtracting
• constructs  integers
sentences  without
using the  number lines.
word integers
i.e. positive
and negative.
• explains
situations
where integers
can be applied.
Guidance to the Teacher
• Use a number line drawn on the ground as a model to emphasise
the terms integers, positive, negative, opposites (additive
inverse).
• Give the learners ample time to work out operations on integers
using number lines.
National Curriculum Development Center
• Let the learners describe ways in which positive and negative
integers are used.
• Let the learners demonstrate addition and subtraction of integers
by using a number line.
Suggested Competences for Assessment
The learner;
• draws number lines showing integers.
• adds and subtracts integers.
• identifies situations where integers are used.
• solves problems involving integers.
Theme 6: Algebra$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Mathematics$mw$, $mw$P6$mw$, 3, 13, $mw$13$mw$, $mw$Algebra$mw$, null, null, 6, null, $mw$Topic 1:  Algebra  6 Periods
Background
Learners were introduced to using letters in algebraic expressions and
the task was to find the value of the letter. Introduce some terms like
“unknown”, and “like terms” and relate them to the letters used in
algebraic expressions. Encourage mental work so that learners can find
the unknown.
Learning Outcome
The learner forms and solves algebraic problems.
Life Skills
• Critical thinking
• Problem-solving
• Creative thinking
• Effective communication
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;
• simplifies  • reads and uses  • Algebraic  • Identifying
algebraic  the following  expressions.  unknowns.
expressions.  vocabulary  • Substitution  • Identifying
• substitutes  correctly:  like terms.
• Simple
values  variable,
equations.  • Finding the
for the  substitute,
value of the
unknown.  equation,
unknown.
inequality,
• solves  expression,  • Substituting
simple  solving,  value for the
equations  comparison,  unknown.
with one  identities, like  • Simplifying
unknown.  terms  algebraic
• explains the  expressions.
following
terms:
– unknown
– like terms
– equations
– substitution
• makes correct
sentences
using the
above terms.
Primary 6 Curriculum
Guidance to the Teacher
• Use application at the beginning of the topic to further learners’
understanding of algebra.
• Give the learners several examples, stressing the key steps
followed when simplifying expressions and solving equations.
• Encourage the learners to always check the reasonableness of
their answers.
• Emphasise the importance of using correct inequality symbols.
• Give the learners a lot of mental maths exercises.
Suggested Competences for Assessment
The learner;
• identifies the unknown.
• simplifies algebraic expressions.
• substitutes value for the unknown.
• solves equations.$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P6$mw$, 1, 1, $mw$1$mw$, $mw$God Created Me$mw$, null, null, 7, null, $mw$Topic 1: God Created Me  7 Periods
Background
This topic builds on the topic of creation which was covered in P4. In
P6, emphasis is put on the uniqueness of an individual, his development,
talents, sexuality, weaknesses and strengths.
The learner will be introduced to cross-cutting issues like adolescent
development and its challenges and responsible behaviour for the young
people. Focus will also be put on how people relate with others right
from the family level, to school and the community in general. These
issues will be discussed in light of the Bible. The application aspect of
what is taught is very important and has to be emphasised. Work in this
topic will be taught at length and will involve its value and the types.
Learners will be guided on how to work responsibly.
You need to be familiar with the creation story and the ability to relate it
to the various aspects of life. You have to study the chapters and verses
with related information for example, Psalm 139.
The resources include the newspaper, Bible, books on adolescent growth
and development and textbooks.
Learning Outcome
The learner discovers his strengths and weaknesses, develops responsible
behaviour as a youth and displays a positive attitude to working alone
and with others using his/her God-given talents.
Methods
• Discussion
• Brainstorming
• Bible reading
• Sharing of experiences
National Curriculum Development Center
Life Skills
• Friendship formation
• Decision-making
• Self-awareness
Values
• Respect
• Cooperation
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner:  The learner
• describes  reads,  • Understanding  • Guided
his/her own  pronounces,  and  Bible
spells, writes  appreciating  reading
uniqueness.  and uses the
following  myself as a  • Sharing of
• identifies  unique person
his/her  words in  experiences
constructing:  Psalm 139:13 –
own talents,  sentences  16.  • Discussion
weaknesses,  correctly.
– The unique  • Debate
strengths.  – talents
talents,  • Group
• develops  – personality
weaknesses  work
responsible  – unique  and strengths
attitude and  – adolescence  of each
behaviour.  individual.
– respect
– youth  – Adolescent
– work  growth and
development
(physical,
social,
emotional,
intellectual).
– Definition and
characteristics
of an
adolescent.
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
• mentions  – responsible  • How to  • Creative
ways of  – relation  relate with  writing
relating with  – family  others with  • Singing
others.  consideration
– school  and respect at:  • Storytelling
• uses his/  community
her God-  – behaviour  – family level
given talents  – school level
to work  – community
responsibly.  level
• Definition and
value of work:
– reasons why
people work.
– how to work
responsibly
using God-
given talents.
Mathew 25:14-
Guidance to the Teacher
• This topic is expected to take 7 periods.
• Introduce the topic using familiar methods e.g. telling learners
to sing a song about their own uniqueness.
• Use Bible texts which reflect the uniqueness of an individual
but at the same time emphasise the fact that God knows each
and every one as an individual.
• Emphasise the fact that each individual is endowed with talents
and therefore should be able to use them.
• Bring the idea of adolescent growth by first helping them discover
who an adolescent is and the characteristics of adolescents
through guided discovery.
National Curriculum Development Center
• Let the learners have a group discussion about relationships
and how and why they relate. Give them a chance to give their
views on how they relate with others and the environment.
• Guide the learners into discovering the meaning and reasons for
work and how to work responsibly using God-given talents.
• Present work as something positive; encourage learners to work
because it is the will of God.
• Devise methods that will cater for learners with special needs
such as the partially blind, deaf, slow learners and extremely
intelligent learners, among others.
Suggested Competences for Assessment
The learner;
• explains what is meant by being unique.
• identifies the different talents one’s classmates possess.
• mentions ways of relating with others.
• explains how one can use his/her talents to work responsibly.
• describes one’s weaknesses towards work.$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P6$mw$, 1, 2, $mw$2$mw$, $mw$Evil and Suffering$mw$, null, null, 11, null, $mw$Topic 2: Evil and Suffering  11 Periods
Background
This topic is vital to the learners in P6. It will clearly bring out the view
that evil is the main cause of suffering.
The different forms of suffering will be brought out strongly and a point
in focus will be how suffering affects people. Responsibility for individual
suffering should be discussed at length. Important cross cutting issues in
the area of HIV/AIDS, teenage pregnancy and election malpractices will
feature as some of the causes of suffering. The topic also brings out Jesus
Christ’s suffering for the whole of humanity.
Learners should be led into understanding the correct response to
suffering, for instance developing a positive attitude instead of despair or
revenge. They should further be led into realising and appreciating the
need to act responsibly in case of suffering and other related challenging
situations.
Learning Outcome
The learner discovers the true meaning of evil and suffering and develops
the ability to accept and cope with suffering.
Resources
• The Bible
• Textbooks
• PIASCY materials
• Voter Education Manuals
National Curriculum Development Center
Methods  Life Skills
• Storytelling  • Effective communication
• Brainstorming  • Coping with stress
• Group discussions  • Decision-making
• Bible reading
• Sharing of experiences
Values
• Self-respect
• Faithfulness
• Abstinence
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner
• explains the  pronounces,  • Suffering:  • Storytelling
meaning,  reads, writes  – Suffering  about a
forms and  and uses the  forms,  person who
causes of  following  causes and  went though
suffering.  words in  effects of  suffering.
• describes how  constructing  suffering.  • Bible reading –
the fall of  sentences  Genesis: 3  Genesis 3
man caused  correctly:  – HIV/AIDS  • Sharing of
suffering.  • evil  as a form  experiences
• suffering  and cause of  about a person
• explains how
suffering.  who was
personal  • HIV/AIDS
irresponsibility  – Election  affected by
• elections  malpractices  HIV/AIDS and
can lead to
suffering.  • malpractices  as a cause of  suffered.
suffering.
• positive
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
• describes how  – Teenage  • Brainstorming
Jesus shared  pregnancy  about how
in people’s  as a cause of  irresponsibility
suffering.  suffering.  leads to
• avoids  • Jesus’  suffering.
situations  example as  • Bible reading
which can lead  sharing in  about stories
to suffering.  suffering  which reflect
with others  Jesus sharing
• describes the  John 8: 1 – 11;
importance  in the suffering
John 18: 10 –  of others.
of acting  11.
responsibly  • Group
in times of  • How to  discussions
suffering.  share in the  about how
suffering of  people
others.  can avoid
• Our response  situations that
to suffering  can lead to
suffering.
• Mark 11: 1 –
16; John 16:
1 – 7; Luke,
10:25 – 37;
The book of
Job
– Caring for
the suffering
in our
community.
– Planning and
preparing for
a project to
care for the
suffering.
National Curriculum Development Center
Guidance to the Teacher
• This topic is expected to take 11 periods.
• Use methods that are familiar and interesting to the learners,
such as brainstorming, sharing of experiences, discussion and
guided discovery.
• Introduce the topic with stories of people who have gone
through suffering.
• With the help of the Bible, read stories of people like Job who
suffered as a way of bringing out the meaning of suffering.
• From the stories both read and told, the learners can discuss or
write down what they understand by suffering.
• The aspects of HIV/AIDS, election malpractices and teenage
pregnancy as causes of suffering have to be discussed. They
should be discussed in line with the causes of suffering.
• Use PIASCY materials and other materials related to HIV/AIDS
and reproductive health.
• Help the learners to realise that even in cases of suffering under
circumstances like HIV/AIDS and teenage pregnancy, they
should behave responsibly.
• The learners have to be exposed to the fact that not all suffering
is attributed to evil.
• Suffering is often attributed to the sinful nature of man but in
the case of Jesus this does not apply. This should be clearly put
to the learners’ understanding. Read the relevant biblical texts
with the learners.
Suggested Competences for Assessment
The learner;
• explains the forms and causes of suffering.
• describes how the fall of man caused suffering.
• explains how personal irresponsibility can lead to suffering.
• describes how Jesus shared in people’s suffering.$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P6$mw$, 1, 3, $mw$3$mw$, $mw$God Calls His People$mw$, null, null, 10, null, $mw$Topic 3: God Calls His People  10 Periods
Background
This topic brings to the learners the message that there is need for a
redeemer who would bring light to the world. It shows the learners that
people on their own are unable to help themselves mainly due to the
broken relationship between humanity and God. The topic endeavours
to bring out specific Bible characters who carried messages to people as
a way of mending the broken relationship between humanity and God.
Responses given by those who were called by God will be used as an
illustration of people’s responses in the modern society.
The learners will also be introduced to the idea of learning to accept God
in their own lives, just like some Bible characters did. This should be the
response that people in the modern society emulate.
Learning Outcomes
The learner;
• explores how God revealed His promise of a redeemer through
various messengers and develops an appreciation of God’s
messengers and their messages.
• applies the knowledge acquired to develop skills and values.
Resources
• The Bible
• Textbooks
• Newspapers
Methods
• Bible reading
• Role plays and poems
• Discussion
• Sharing of experiences and ideas
Life Skills  Values
• Decision-making  • Faithfulness
• Problem-solving  • Repentance
• Critical thinking  • Forgiveness
• Responsibility
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  Learners read,  • Restoration  • Bible reading
• explains  pronounce,  of broken  about the
passages  write and use  relationships  need for a
in the Bible  the following  redeemer.
– The need for a
that tell the  key words  redeemer  • Role play
need for a  correctly:
– Genesis. 3: 1 –  about John
redeemer.  – message
3, 4: 1 - 10  the Baptist
• describes  – messengers  1 John 3:  and his
the broken  – redeemer  11-12  message.
relationship  – plan  • Bible  • Creative
between God  characters
– forgive  writing
and man.  who received
– salvation  • Storytelling
• differentiates  messages from
God.  about the
between the
message
message and  – Messages from  given to Mary
messengers.  God and how  by Angel
people respond  Gabriel.
to the message
- Genesis 12:
1 – 9, Exodus 3:
1 – 2, 13; 6:8-9,
Jeremiah. 1: 1-9
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
• explains the  • The promise of  • Singing
message  salvation:  songs about
of John the  – Message Mary  messages
Baptist.  received  • Dramatisation
• describes the  – Luke 1: 26 – 38  of various
message to  – Message  Bible stories
Mary.  from John the  • Discussion
• explains the  Baptist - Luke  about how
Christian  3:3 - 16  Christians
response  • God’s message  should
in God’s  for his people  respond
message.  today.  to God’s
messages.
Guidance to the Teacher
• This topic is expected to take 10 periods. Use an interesting
introduction; for instance a story about an individual who
helped others out of a difficult situation or learners could be
asked to describe what happened after the fall of man in the
Garden of Eden.
• Explain God’s plan for mankind right from the beginning of
time and how God wanted man to live.
• Help the learners explore the meaning of message and messenger.
Ask them to give you examples of messengers in the Bible and
the messages they carried.
• Give necessary explanations to consolidate the message.
• Guide the learners into role playing one of the messengers of
God using the words from the Bible.
• Ask them to write messages received from any of the messengers
in the Bible.
National Curriculum Development Center
• Guide them to discover how Mary received and responded to
messages from God.
• Use methods that will cater for all categories of learners ranging
from gifted learners to slow learners.
• Be mindful of learners with special needs.
Suggested Competences for Assessment
The learner;
• describes the broken relationship between God and man.
• explains the need for a redeemer.
• explains the message of John the Baptist.
• describes the message Mary received and her response.
• gives the Christian response to God’s message.
Term II$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P6$mw$, 2, 4, $mw$4$mw$, $mw$Christ is the Answer$mw$, null, null, 6, null, $mw$Topic 4: Christ is the Answer  6 Periods
Background
This topic aims at equipping the learners with the knowledge and attitudes
necessary to deal with people who are in need. It also gives the learners
the skills to cope with given different situations. Values of repentance and
forgiveness are also included here as a way of creating good relationships
with mankind.
The need to pray is also an important aspect that comes out boldly in this$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P6$mw$, 2, 5, $mw$5$mw$, $mw$Jesus Christ is given as an example of one of those who engaged$mw$, null, null, null, null, $mw$topic. Jesus Christ is given as an example of one of those who engaged
in prayer. This should therefore serve as an example to learners because
this is the main channel of communication between God and man. It
also points out that learners and Christians should look to Christ as the
answer especially in difficult times.
Learning Outcomes
The learner;
• explores the importance of repentance and forgiveness and
discovers the need for a good relationship between self and
Jesus Christ.
• demonstrates the ability to repent, forgive and make healthy
relationships.
Resources
• The Bible
• Textbooks
Methods
• Role play
• Personal reflections
• Sharing of experiences
• Discussions
• Brainstorming
• Guided discovery
Primary 6 Curriculum
Note: You need to use the methods tactfully to avoid indoctrinating
learners. Teach objectively.
Life Skills
• Decision-making
• Coping with stress
Values
• Repentance
• Forgiveness
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  • Christ’s concern • Bible reading
• explains  The learner  about Christ’s
– Christ’s concern
Christ’s  reads,  concern for
for different
concern for  pronounces,  different
people - Mark
different  writes and  people.
1: 29-45.
people.  uses the
– Concern for the  • Sharing of
• describes  following  one in need -  experiences
different  words  Mark 2: 1-12.  about the
incidences  correctly  importance of
– Jesus’ concern
where Jesus  in making  prayer.
for sinners -
showed
sentences:  Mathew 9: 9-13,  • Discussion
concern for
Luke 6: 27–35,  of the Bible
others.  – concern
John 18: 19- 23.  readings
• explains the  – love
• Prayers  • Creative
meaning of  – need
– Importance of  writing
prayer.  – needy
prayer Mathew  about the
• tells the  – sick  26: 40 – 41.  importance of
importance  – forgiveness  prayer
– Jesus as an
of prayer.
– repent  example of  • Storytelling
• describes  – pray  a prayerful  about
Jesus as an  individual.  forgiveness
– prayer
example of  • Meaning and  and
a prayerful  importance of  repentance.
individual.  forgiveness.
• explains the  – Peter’s
meaning of  experience
forgiveness
– Importance of
and its
forgiving others
importance.
- Mathew 18: 21
– 24, Luke 22:
54 – 64, John 21:
15-19.
Primary 6 Curriculum
Guidance to the Teacher
• This topic is to take six periods.
• Introduce the topic using a simple song that motivates learners,
for example, they can sing a song which reflects need and
helping.
• Guide the learners to understand what is meant by human
needs.
• Help the learners to identify needy people and how they should
show concern for them.
• Help the learners to read the Bible and point out aspects which
reflect Jesus showing care for people in need.
• Introduce to the learners some behaviours that can lead to
suffering such as sexual immorality and teenage pregnancy.
• Let the learners give you their views on how to cope with
suffering.
• Explain to the learners what is meant by prayer.
• Let them write a prayer on a subject of their choice.
• Let the learners give you ideas of when they should pray. Give
the appropriate guidance.
• Guide the learners to read about the texts in the Bible which reflect
Jesus praying, for example, in the Garden of Gethsemane.
• Tell a story reflecting conflicts, repentance and forgiveness.
• Guide the learners to read about Peter and discuss the idea of
forgiveness.
• Ask the learners to write a poem or song about forgiveness.
• Make arrangements for the learners with special needs in order
for all to benefit.
National Curriculum Development Center
Suggested Competences for Assessment
The learner;
• explains Christ’s concern for different people.
• describes the different incidences where Jesus showed concern
for others.
• explains the importance of prayer.
• describes Jesus as an example of a prayerful individual.
• explains the meaning of forgiveness and its importance.$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P6$mw$, 2, 6, $mw$6$mw$, $mw$Christ’s Gift for the Journey$mw$, null, null, 5, null, $mw$Topic 5: Christ’s Gift for the Journey
5 Periods
Background
This topic aims at equipping the learners with knowledge about the gifts,
both spiritual and material, that Christ gives to people. The spiritual gifts
such as the sacraments of baptism and Holy Communion will be studied
in particular.
You have to bring the spiritual aspects closer to the learner instead of
discussing them as Christian doctrines. The element of the Holy Spirit has
to be brought out strongly and the gifts of the Holy Spirit discussed by
the learners, with your guidance.
Learning Outcome
The learner explores and develops a deep understanding of the sacraments
of baptism and Holy Communion and applies the knowledge and skills
acquired to daily life.
Resources  Methods
• The Bible  •  Discussion
• Textbooks  •  Debate
• Water  •  Guided discovery
•  Role play
Life Skills  Values
•  Decision-making  • Appreciation
•  Self-awareness  • Forgiveness
•  Self-esteem
•  Interpersonal relationships
National Curriculum Development Center
Subject  Language  Suggested
Content
Competence  Competence  Activities
The learner;  The learner  • Sacraments  • Discussion
• discovers the  reads,  about the
– Meaning, need
meaning and  Sacrament
pronounces,  and importance
importance  of Baptism
writes and  of baptism.
of baptism,  and Holy
and Holy  uses the  – Meaning, need
and importance  Communion.
Communion,  following
words  of Holy  • Debate about
• describes  communion.  forgiveness
how Jesus is  correctly:
– The institution  and revenge.
the way to  – sacrament  of the  • Bible
God.
– baptism  sacrament  reading.
• explains  – Holy  of baptism
how the  and Holy  • Sharing of
Communion
Holy Spirit  Communion.  experiences
– Holy Spirit  about
teaches,   Jesus as a way
encourages  – temptation  to God  sacraments.
and guides  – confession  • John 14:16-26  • Designing
one to  – forgiveness  of posters
• Holy Spirit
overcome  indicating a
temptations.  – Pentecost - Acts  Christian’s
2: 1-13  Journey.
– Gifts of the
• Dramatising
Holy Spirit -
a baptism
John 14: 16-26
ceremony.
– Importance of
the gifts of the  • Role playing
Holy Spirit  on confession
and
– Overcoming
forgiveness.
temptation - 1
Corinthians 12:
1-11
Primary 6 Curriculum
Guidance to the Teacher
• This topic is expected to take 5 periods.
• Since baptism is a common practice among Christians, ask
learners to role play a baptism ceremony.
• Using the steps they give you, guide them to point out the
importance of baptism.
• Hold a debate about forgiveness as opposed to revenge.
• Help them discover the meaning of Holy Communion and its
importance as spiritual food for the soul.
• Guide them to read about the Last Supper and emphasise to
them that it was the beginning of Holy Communion.
• Draw them to the mystery of Jesus’ death and resurrection so
that you put Holy Communion into perspective.
• Explain to them the mystery of the Pentecost through Bible
reading.
• Guide them to write the gifts of the Holy Spirit after reading
what happened on Pentecost.
• Explain to the learners how the Holy Spirit can help people
avoid temptations.
• Use methods appropriate for all learners. Attention should be
paid to learners in your class with special needs of any kind.
Suggested Competences for Assessment
The learner;
• explains the meaning and importance of baptism.
• tells the meaning, need and importance of Holy Communion.
• describes how Jesus is the way to God.
• mentions the gifts of the Holy Spirit.
• explains the importance of the Holy Spirit.$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P6$mw$, 2, 7, $mw$7$mw$, $mw$How to Behave on the Way$mw$, null, null, null, null, $mw$Topic 6: How to Behave on
the Way  10 Periods
Background
This topic brings out the skills, qualities and attitudes that a learner needs
to practice in the community. Christians are part of the community and
as such have to actively involve themselves in the community activities.
The virtues of co-operation, responsibility, helping, justice and other
good behaviours are discussed herein. Roles to be played by different
individuals are clearly brought out in this topic.
While discussing co-operation and responsibility, the element of gender
is one of the cross-cutting issues which should be addressed. You need
to get information on gender and related issues.
It is of great importance that the role of Jesus as an example of good
behaviour is brought out as recorded in John 13:13-15 and Luke 23:33-
34.
Learning Outcome
The learner develops an appreciation for unity, cooperation, justice,
consideration, love for others and for the environment and demonstrates
behaviour that reflects it.
Resources
• The Bible
• Newspapers
• Written materials about community life
Method
Sharing of experiences, guided discovery, text reading, community-based
projects and creative writing, among others.
Primary 6 Curriculum
Life Skills  Values
• Interpersonal  • Sharing
relationship
• Justice
• Empathy
• Cooperation
• Friendship formation
• Consideration
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner
• describes  reads  • Community life  • Discussing
the  pronounces,  – Christian  about
Christian  writes and  qualities  qualities
qualities  uses the  needed to  which bring
needed  following  bring about the  out a true
to bring  words  community life  community.
about true  correctly:  - John 13:34-35,  • Sharing of
community.  • community  John 4: 7-8.  experiences
• explains the  • family  – Different roles  of roles
different  of people in the  people
• selfishness  community.  have in the
roles of
people  • justice  – The Christian  community.
in the  • unselfish  family -  • Creative
community  Ephesians 4:1  writing
life.  • benefit  -6
• habitat  • Taking care of
• eco-system  God’s creation
Genesis 1: 28
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
• explains  – case study of  • Role playing
how St.  St. Francis of  about cases of
Francis  Assissi  unselfishness
of Assissi  – project  and its
showed  on taking  benefits.
God’s  care of the  • Bible
creation.  environment.  readings
• explains the  • Selfishness and  about the
meaning of  its results -  various
justice and  Genesis 4.  aspects.
relates it to  • Unselfishness  • Project
daily life.  and its benefits  work done
• describes  • Justice and  by learners
how we can  injustices in  reflecting
take care  the community  taking care of
of God’s  - Proverbs 21:  environment.
creation.  6-15, 22: 22-23
Guidance to the Teacher
• This topic is expected to take 10 periods.
• Introduce this topic using a question and answer technique
since all learners are part of given communities.
• Ask them about activities that take place in their communities
and how the people participate in them.
• Tell them to list the qualities Christians are supposed to show
their communities.
• Guide them to read about St. Francis of Assisi and identify his
role in preserving God’s creation including wild animals and
birds.
• Help the learners to identify ways in which they can emulate
the example of St. Francis of Assissi.
Primary 6 Curriculum
• Engage them in a community project which helps to preserve
the environment (God’s creation).
• Remind the learners about the topic they covered in P4 about
selfishness and unselfishness.
• Encourage them to write a poem about selfishness and its
results.
• Give them a story about justice so that they are able to grasp the
meaning of justice.
• Read biblical texts which reflect justice and injustices in
society.
• Guide them into acting out some situations of injustice in the
community.
• Help them discuss what they learn from the act.
Suggested Competences for Assessment
The learner;
• mentions Christian qualities needed to bring about true
community life.
• Lists the different roles of people in the community.
• explains the different roles of people in the community.
• describes how St. Francis of Assissi cared for God’s creation.
• writes Christian principles about justice.$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P6$mw$, 2, 8, $mw$8$mw$, $mw$People on the Way$mw$, null, null, 10, null, $mw$Topic 7: People on the Way  10 Periods
Background
This topic will equip the learners with the skills and knowledge to live
with others in the community. It will enable the learners realise the
importance of diversity and how to live in it.
Reference to the Bible is very important because it will clearly indicate the
benefits of diversity of all the people in the world as indicated in Galatians
3:26-28. It will also enable learners to develop good interpersonal
relationships.
Learning Outcome
The learner appreciates interacting and living with the different groups
of people they meet in life.
Resources  Methods
• The Bible  • Discussion
• Textbooks  • Debate
• Newspapers  • Guided discovery
• Creative writing
Life Skills  Values
• Critical thinking  • Appreciation
• Creative thinking  • Respect
• Decision-making  • Responsibility
• Care
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner reads,  • The people we  • Sharing of
• discovers the  meet  experiences
pronounces,
advantages of  about
writes and uses  – Contribution
interacting with  interacting
of people we
others.  the following  with others.
meet.
• describes the  words correctly:  • Bible reading
– The values
ways in which  – international  of diversity -  on values of
people benefit  1Corinthinans  diversity.
– diversity
from others.  11: 12 – 21.
– communication  • Discussing
• explains  • International  about the
– relationship
how good  diversity,  importance of
communication  Galatians 3:26-  diversity.
improves a  28:
• Creative
relationship.
– Benefits of  writing.
diversity
• Debate
– Good  about the
communication  advantages
as a way of  and
relating with  disadvantages
people.  of interacting
with others.
• The needs
• Bible reading.
and desires of
people we meet
- Mark 6:31 – 44,
1:29-34
• Our response
to the different
needs
• Value of an
individual -
Luke 2: 46 - 48
– good
relationship
– church
relationships
– our response to
relationships
National Curriculum Development Center
Guidance to the Teacher
• This topic is expected to cover 10 periods.
• Brainstorm with learners on their lineage, ethnicity and
religion.
• Show the learners that each one of them is unique and therefore
has value for each other.
• Explain to the learners that wherever they go whether it is to
school, church, village and so on, they meet new people.
• Discuss with them the benefits of living with people from
different areas of the country or even other parts of the world.
• Discuss with the learners the importance of respecting people’s
rights and freedoms in all life aspects including voting.
• Read with them the Bible verses related to diversity.
• Hold a debate that brings out the advantages and disadvantages
of international diversity.
• Let the learners write poems or songs about diversity.
• Discuss with the learners the people’s needs and how people
respond to them.
• Learners should be guided into identifying good relationships
and what they entail.
• Communication in making good relationships should be an
element for discussion.
• Use methods which will accommodate learners with special
needs.
Suggested Competences for Assessment
The learner;
• identifies the different people we meet.
• explains the advantages of interacting with others.
• describes the value of diversity.
• describes how good communication improves relationships.
• explains how different gifts (1Cor 11:12-21) promote
development.
Term III$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P6$mw$, 3, 9, $mw$9$mw$, $mw$Friends on the Way$mw$, null, null, 8, null, $mw$Topic 8: Friends on the Way  8 Periods
Background
Friendship is an essential virtue in society. All people need friends for
support, care, companionship among other things. They meet friends as
they move to new places like schools, churches, hospitals, markets and
so on.
This topic helps the learner discover what true friendship is all about.
It further enables the learner distinguish between good and bad friends.
This topic is important to the learners because they are growing towards
adolescence and teenage when relationships are being formed. Therefore,
the topic gives them guidance. The qualities and importance of good
friends are clearly discussed in this topic. The topic leads us to an even
stronger and lifetime relationship that is, marriage.
Learning Outcome
The learner develops skills of forming and keeping true friendships and
acknowledges that friendship is a gift that should be cherished.
Resources
• The Bible
• A copy of the Christian marriage vows
Methods  Life Skills
•  Group work  •  Self-awareness
•  Discussion  •  Friendship formation
•  Role play  •  Decision-making
•  Brainstorming  •  Interpersonal
relationships
Values
•  Caring
•  Love
•  Respect
•  Sharing
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner
• explains the  • Friendship  • Group work
reads,  discussion
meaning of  – Meaning and
pronounces  about the
friendship.  importance of
writes, spells  friendship.  meaning of
• describes the  and uses the  friendship.
importance of  – Jesus’ example
following  of friendship  • Bible
friendship.
words  John 15:12 – 15.  readings and
• describes  correctly:  • Qualities of a  discussions
from the  good friend:  about
gospel how  – friend
– Importance  friendship.
Jesus showed  – friendship
of advice,  • Role playing
friendship to  – relate
2Samuel 12,  about how
his Apostles  – relationship  Mathew 19:16-
and other  Jesus showed
– advice  22
people.  friendship to
– crisis  – Good and bad  people.
• mentions the  – marriage  advice.
qualities of a  – Crisis and how  • Creative
good friend.  friends offer  writing about
support in  qualities
• describes  of good
times of crises
Jesus’  - Proverbs 17:  friendship.
qualities as a  17- 18
good friend.  • Brainstorming
– Building a good
about good
• distinguishes  friendship.
friendship.
between  • Qualities
good and  people look
bad advice in  for in marriage
friendship.  partners.
• lists qualities  – Marriage is
of a marriage  a bond of
partner.  friendship
for life - 1
• describes  Corinthians 13:
how a friend  4 – 7.
should
– Marriage vows.
behave.
National Curriculum Development Center
Guidance to the Teacher
• This topic is expected to cover 8 periods.
• Guide learners to come up with an acceptable definition of
friendship.
• In groups, tell the learners to suggest ways in which the word
friendship is used.
• In groups, guide the learners to describe relationships they have
with their best friends. They should record their discussion and
a report should be made and presented to the whole class.
• Help the learners to read the Bible texts which show Jesus as a
good friend.
• Help the learners identify the qualities of a good friend.
• You need to emphasise to the learners that not all people are
good friends because some of them are misleading and thus they
should distinguish between good and bad advice.
• Guide the learners to role play a crisis situation where friends
offer each other support.
• Lead the learners into discovering how strong friendship
between a man and a woman can lead into marriage.
• Help the learners discuss in groups the qualities one would look
for in a marriage partner. The learners should write them down
and share with the class.
• Role play a wedding ceremony.
• Brainstorm with the learners about the importance of marriage
and marriage vows.
• Be mindful of the learners with special needs.
Suggested Competences for Assessment
The learner;
• describes the importance of friendship.
• explains how Jesus showed friendship to his apostles and other
people.
• outlines the qualities of a good friend.
• Lists the qualities of a marriage partner.
• explains how a friend should behave.$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P6$mw$, 3, 10, $mw$10$mw$, $mw$Christian Involvement$mw$, null, null, null, null, $mw$Topic 9: Christian Involvement
in the World  11 Periods
Background
Christians should not leave world affairs to non-Christians alone. They
have a duty to participate in the affairs of the world at all times. This
includes religious, social, economic and political affairs. They thus have
to make a contribution to the world they live in. This in the end makes the
world a better place for people to live in. The role of science and technology
is discussed and how it has developed and affected the world. The topic
further brings out the role of Christian organisations in developing the
world.
It brings out the fact that the Christians should also fulfil their duties and
responsibilities in the community and country at large. The Christians
are also urged to be law abiding citizens.
Learning Outcome
The learner discovers events and circumstances where Christians have
contributed towards the development of the world and develops skills to
enable him/her become a better citizen.
Resources  Methods
• The Bible  • Dramatisation
• Pictures  • Pole play
• Textbooks  • Discussion
• Voter Education Manual  • Debate
Life Skills  Values
• Self-awareness  • Responsibility
• Effective communication  • Support
• Decision-making  • Love
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner
• describes the  reads,   Our talents  • Discussing
talents he/she pronounces,  – Meaning of  about
writes, spells  talents.  talents.
possesses.  and uses the
following  – Using God-  • Bible
• uses God-  given talents
given talents  words correctly:  reading of
to improve the
to improve the – talents  world we live
texts which
world.  – co-operation  reflect
in - Mathew  talents.
– science
• explains  25: 14-30.
– technology  • Debating.
the role of  – Using talents
Christian  – contribution
in cooperation  • Role playing
organisations  – duties  about God
with others - 1
in  – responsibility  Corinthians  given talents
development.  3:5 – 10,  • Bible
• explains how  Genesis. 2:15  reading and
science and  • The role of  discussions.
technology  Christians in
• Discussing
contributes to  development.
about
development  • The role  participating
of education.  of science,  in an
• describes a  technology,  electoral
good citizen.  and  process.
• relates  education in
• Role playing
Christianity  development
about good
to good  and Christian
citizenship.
citizenship  and the law.
like  Deuteronomy.
participating  5: 16-21, Mark
in an election  12: 13-17
process.
• mentions
qualities of a
good citizen.
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
• Participating
in an electoral
process:
– voting
– rights and
freedoms of
voters
– duties of the
Electoral
Commission
• Demonstrating
good
citizenship
Guidance to the Teacher
• This topic is expected to cover 11 periods.
• Help the learners to identify their God-given talents by
mentioning them and demonstrating where it is applicable.
• Discuss with them the importance of talents and how they are
useful in developing the community.
• Guide them into realising the value of cooperation.
• The learners should point out the Christian organisations they
know and discuss their contribution to the communities in
which they operate.
• Debate about the role of science and technology in
development.
• Have class discussions on the reasons why they are expected as
Christians to obey rules and regulations.
• Discuss the rules and laws the learners have collected.
• Guide learners towards discovering the importance of obeying
laws as Christians.
• Help the learners develop an understanding that the Electoral
Commission performs a vital role in the world affairs.
National Curriculum Development Center
• In groups, the learners discuss the functions of the Electoral
Commission.
• Use the teacher’s resource book for voter education to get more
information.
• Devise methods which cater for learners with special needs
Suggested Competences for Assessment
The learner;
• identifies talents that can be used as a contribution to creating
a better world.
• explains the role of a Christian in developing the world.
• explains how science and technology contribute to the
development of the world.
• describes some aspects of a good citizen.$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Christian Religious Education$mw$, $mw$P6$mw$, 3, 11, $mw$11$mw$, $mw$Happiness on the Way$mw$, null, null, null, null, $mw$Topic 10: Happiness on the Way
to Arrival  12 Periods
Background
This topic brings out the aspect of happiness and the different ways
in which we can achieve it. The topic emphasises the fact that a good
relationship with God is the most important source of happiness. Giving
and receiving are also presented as a source of happiness.
It further brings out to the learners the Biblical aspects and understanding
of the life hereafter and the concept of Heaven. The topic also discusses
suffering and the skills needed to endure and persevere in order to achieve
happiness.
Learning Outcome
The learner discovers Christian beliefs that are the source of happiness
and hope and develops a persevering spirit/attitude in her/his Christian
journey of faith.
Resources  Methods
• The Bible  • Discussion
• Textbooks  • Debate
• Guided discovery
• Sharing of experiences
Life Skills  Values
• Effective communication  • Appreciation
• Friendship formation  • Endurance
• Coping with stress
• Interpersonal
relationships
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner
• explains how  reads,  • Developing a  • Discussing
God is the  pronounces,  relationship with  about ways
writes, spells
source of  and uses the  God:  through
happiness.  following  – Happiness -  which God
• relates  words correctly:  meaning. Giving  brings
– happiness  happiness to
happiness  and receiving
and God.  – suffering  as a source of  men.
– endure  happiness - John  • Debating.
• describes
– heaven  13: 14–14.
giving and  • Sharing of
– interpersonal  – Good
receiving as  experiences
a source of  – relationship  relationship  about cases
happiness.  with God as  where they
a source of  received
• explains the  happiness,
concepts  and became
Psalm 1: 1–3,  happy.
of life and  Psalm112:4-7
death.  • Life and death -  • Bible
• describes  John 11:1 – 44  reading
what  of cases of
– The Biblical  happiness in
Christians  teaching about
believe about  the Bible.
death - 1
heaven.  Corinthians  • Group
• mentions  15:55 – 57.  discussions
the cause of  about the
• Suffering: causes
suffering.  Biblical texts
and how to
read about
endure - Mathew
life and
26: 39 - 42
death.
– Biblical concept
• Discussing
of heaven.
about the
– Biblical teaching  causes and
of purity.  endurance
– A life of purity  during
as a way to go to  suffering.
Heaven.
Primary 6 Curriculum
Guidance to the Teacher
• This topic is expected to cover 11 periods.
• Introduce the topic to the learners using a known song related
to the topic.
• Let the learners discuss how they can develop their relationship
with God.
• In groups, the learners can discuss the types of happiness they
receive from God. The outcome should be shared with the
whole class.
• Guide the learners to read the Bible to get verses which reflect
God as a source of happiness through what He did.
• Discuss with the learners how good relationships lead to
happiness.
• Introduce to the learners the concept of life after death by
asking them if they have any one they know who died and put
emphasise on the story of Lazarus.
• Read the Bible with them in order to help them understand the
concept of life after death.
• Ask the learners to give the meaning of suffering. Discuss with
them the different types of suffering.
• Ask them to write a story about someone they know who has
gone through suffering and how he/she endured.
• Read the Bible with them to give them examples of people who
suffered and how they endured.
• Ask them about their understanding of Heaven. Tell them to
write what they think is in Heaven.
• Read the Bible with them and discuss the concept of Heaven.
• Tell them about purity as a requirement for heavenly rewards.
Suggested Competences for Assessment
The learner;
•  explains how God is the source of happiness.
•  describes how giving and receiving can bring happiness.
•  explains the Jesus’ teaching about death.
•  describes the Christian belief about Heaven.
•  lists the causes of suffering.
Part II: Islamic Religious
Education
Introduction to Islamic Religious Education$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P6$mw$, 1, 1, $mw$1$mw$, $mw$Surat Al-Fiil (Chapter 105)$mw$, null, null, 7, null, $mw$Topic 1:  Surat Al-Fiil (Chapter 105)  7 Periods
Background
This topic explores an event that happened in the year 570 AD - of the
birth of Prophet Muhammad (PBUH). Intoxicated with power, Abraha, an
Abyssinian King invaded Mecca. He had wanted to assume its leadership
but Allah saved the city. This topic warns transgressors against their
mischief, as it gives assurance to those who have trust in Allah that they
have His security bestowed on them. The topic will help learners to
develop the ability to refrain from evil doing and to work towards the
well being of their societies.
Learning Outcome
The learner develops understanding and appreciation for the content
of the Surah, adopts and practices values advanced in this Surah and
demonstrates life skills for maintaining security in society.
Resources
• Qur’an
• picture of Kabah
• picture of small birds
• picture of a baked clay
Methods
• Storytelling  • Discussion
• Rote method  • Question and answer
Life skills
•  Appreciation
•  Respect
•  Decision-making
•  Hope
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
• Inviting a
The learner;  The learner  • Recitation of  mullah or
• recites  pronounces,  Surat Al-Fiil.  school sheikhs
Surat Al-  (Chapter 105).
spells, writes,  to assist recite
Fiil.
reads and uses  • Memorisation  the Surah
the following  of the Surah.  correctly.
words related  • Using the
to the topic  learners’ prior
correctly:  knowledge
– flights of  of Qur’an
birds  recitation to
– baked clay  have them read
– invade  the verses.
– mischief  • Using a rote
– transgressor  method to
– evil  ensure that
the Surah is
memorised.
• Rehearsing the
recitation to
ensure proper
pronunciation
of the verses.
• interprets  • Meaning of  • Brainstorming
the  the Surah.  on the meaning
meaning of  of Surah.
the Surah.
• Letting learners
copy in their
notebooks the
meaning of the
Surah.
• Ensuring
that learners
are writing
the correct
meaning.
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
• relates the  • Importance of  • Using the
Surah to  the Surah and  meaning of the
his/her  relevance to  Surah to show
daily life.  daily life.  how the Surah
relates to the
learners’ daily
life.
• Helping
learners to tell
the story of
Abraha.
• Finding out
how the story of
Abraha relates
to the learners’
lives.
Guidance to the Teacher
• Invite a mullah to recite the Surah correctly.
• Help the learners recite and memorise the Surah.
• Ask the learners to relate the message in the Surah to their daily
life.
• Devise methods that will cater for learners with special needs.
• The main theme of the Surah is “God’s power, ’’ create scenarios,
or give real life situations of the way God has saved or can save
believers through miracles.
• Ask the learners to give personal testimonies on how God has
saved them from difficult situations.
• Help the learners recite and use correctly the key words of the
Surah e.g. flights of birds, transgressor, etc.
• Use the learners to dramatise the story of Abraha.
Primary 6 Curriculum
Suggested Competences for Assessment
The learner;
• recites Surat Al – Fiil.
• gives the meaning of Surat Al-Fiil.
• narrates the story of Abraha.
• relates the message in the Surah to daily life.
Allocation of Periods
• Recitation and memorisation of the Surah ( 3 periods)
• Meaning of the Surah ( 2 periods)
• Importance and relevance to daily life (2 periods)
Theme 2: Tawhiid (Faith)$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P6$mw$, 1, 2, $mw$2$mw$, $mw$The Power of God$mw$, null, null, 5, null, $mw$Topic 2:  The Power of God  5 Periods
Background
The Sixth Article of faith in Islam is belief in the power of God reflected in
divine decree (Qadha) and predestination (Qadar). Muslims believe that
whatever befalls man is from Allah whether good or bad. If something
good happens, a Muslim thanks God and shows his/her gratitude to Him
by saying: Al hamdu Lillah (thanks be to Allah). If something bad happens
to a Muslim, he/she says: Inna Lillahi wa inna ilaihi raj’un (we belong to
Allah and to Him is our final destination).
Learning Outcome
The learner develops awareness that ‘‘whatever happens to man is from
God the Almighty and the Lord of creation’’ and applies this awareness
in his daily life.
Resources
• Qur’an
• Chart bearing pictures of God’s creatures
• Pictures of Kabah, mosques and other holy places showing God’s
signs on earth
Methods  Life Skills and Values
• Discussion  • Self-confidence
• Rote method  • Taking decisions with
• Drama  firmness
• Demonstration  • Courage
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;  • God’s  • Using tokens
• explains the  • recites the  power and  to elicit an
power of God.  following  control  appropriate
phrases:  of the  response
– Al-Hamdu  universe.  from
Lillah  • God’s  learners by
– Inna  mastery  reciting an
Lillahi wa  over  appropriate
Inna ilaihi  creatures.  phrase i.e.
• explains the
Raji’un.  • Belief in  “thank you”.
way the topic is
divine  • Reciting an
related to daily
• Interprets  decree  appropriate
life.
correctly the  and pre-  Islamic
meaning of  destination.  phrase for
the above  • Relevance  accidents
phrases and  of the belief  and
• explains divine
specifies the  in divine  unfavourable
decree and
occasions on  decree  events.
predestination.
which they  and pre  • Reciting an
are recited.  destination  appropriate
• Uses the  to daily life.  Islamic
following  phrase for
words  favourable
related to  events.
the topic
correctly:
– Qadha
– Qadar
– divine
decree
– pre-
destination
National Curriculum Development Center
Guidance to the Teacher
• Use this occasion to rehearse with learners various Islamic
phrases that a Muslim recites at different occasions, e.g. when
going to bed, after sneezing, when going to the toilet, etc.
• Tell them that the phrase “Al-Hamdu Lillah” is said always in
Arabic and covers the whole range of fortunes a learner may get
e.g. good marks, passing examinations, being elected a perfect,
accomplishing a given task successfully. On the other hand
the phrase “Inna Lillahi …” covers a whole range of accidents,
and unfavourable incidents e.g. forgetting one’s book at home,
failing a test, power going off, etc.
• Be mindful of learners with special needs.
• Try to relate this topic to the previous one because both of them
deal with God’s power.
Suggested Competences for Assessment
The learner;
• explains God’s powerful and control of the universe.
• discusses God’s mastery over creatures.
• gives the relevance of the belief in divine decree and
predestination to daily life.
Allocation of Periods
• God’s mastery over creatures (1 period)
• Belief in divine decree and predestination (2 periods)
• Relevance of the belief in divine decree and predestination to
daily life (2 periods).
Theme 3: Fiqh (Practice)$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P6$mw$, 1, 3, $mw$3$mw$, $mw$Difference between Zakah and Sadaqah$mw$, null, null, 3, null, $mw$Topic 3:  Difference between Zakah and Sadaqah
3 Periods
Background
Zakah is the fourth pillar of Islam while Sadaqah refers to any favour a
Muslim does in good faith to another person. Some favours which are
called Sadaqah are simple and negligible e.g. greeting a fellow Muslim
with a smile. Whereas Zakah is obligatory to those who can afford it,
Sadaqah is optional.
Learning Outcome
The learner understands and appreciates the significance of Sadaqah and
demonstrates values and benefits of sharing and generosity.
Resources
• A chart displaying differences between Zakah and Sadaqah
• A chart displaying benefits of Sadaqah
Methods
• Discussion
• Drama
• Demonstration
Life Skills and Values
• Generosity
• Kindness
• Co-operation
National Curriculum Development Center
Subject  Language  Content  Suggested Activities
Competences  Competences
The learner;  The learner  • Definition • Identifying
• mentions the  defines the  of  differences
difference  Sadaqah.  between Zakah and
following
between  • Difference  Sadaqah.
Zakat and  terms
between  • Mentioning any
Sadaqah.  correctly:
Zakah and  good things they
• defines  – Zakah
Sadaqah.  have ever done to
Sadaqah.  – Sadaqah  • Relevance  help those in need.
• describes the  – charity  of  • Mentioning any
significance  Sadaqah  voluntary activities
of Sadaqah  to daily  they have ever
and Zakah.  life.  participated in at
school:
• membership to
wild life
- child to child
- scouts and
guilds
- environmental
alert
Guidance to the Teacher
• You should be careful when handling Zakah, because payment
of Zakah is a rare practice in Uganda. However, you should
capitalise on Sadaqah which is more common.
• Explain Sadaqah in a broad sense of sharing:
–  information
–  joy and pleasure
–  physical items
–  ideas
• Slow learners and those with special needs should be catered
for.
• You should not go into details of Zakah collection and
distribution. These details are handled elsewhere. You should
only concentrate on the difference between the Zakah and
Sadaqah.
Primary 6 Curriculum
• Help the learners remember that Zakah is a pillar of Islam.
• Much as there is a difference between Zakah and Sadaqah, there
is an overlap between the two. For example they both target the
same categories of people using different means.
• Help the learners identify the variety of local usage of the word
“Saddaka” e.g. “sacrifice”.
• Encourage learners to share.
Suggested Competences for Assessment
The learner;
• gives difference between Zakah and Sadaqah.
• defines Sadaqah.
• explains the relevance of Sadaqah to daily life.
Allocation of Periods
• Difference between Zakah and Sadaqah (1 period)
• Definition of Sadaqah and its relevance to society (2 periods)
Theme 4: Hadith (Traditions of the
Prophet (pbuh)$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P6$mw$, 1, 4, $mw$4$mw$, $mw$Road Usage and Enjoining others to do Good (Counselling)$mw$, null, null, null, null, $mw$Topic 4:  Road Usage and Enjoining others to do
Good (Counselling)  8 Periods
Background
This topic explains the way people ought to behave while on the road.
It spells out very clearly guidelines for all road users. Telling others to
do good is a duty of every Muslim. Muslims are also urged to share all
useful information. This topic is intended to help the learners develop life
skills for associating with other people amicably.
Resources
•  Qur’an
•  Hadith books
•  Picture of a road
•  A chart showing different roads
Methods  Life Skills and Values
•  Narration  •  Devotion
•  Guided discuss  •  Effective communication
•  Excursion  •  Respect
•  Question and answer  •  Association
•  Storytelling  •  Friendship formation
•  Poem
Learning Outcomes
The learner;
• understands and appreciates the message contained in the
Hadith, adopts rules for road usage and demonstrates ability to
interact with other road users.
• develops the desire to do good and shares useful information
and urges other Muslims to do the same.
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner  • Hadith  • Using the
• narrates  pronounces,  concerning  learners’ prior
one Hadith  road  knowledge to
spells, writes,
concerning  usage and  introduce the
Road  reads and uses
enjoining  topic, e.g. ask
usage and  the following
others to do  learners about
enjoining  words related  good.  the road signs
others to do  to the topic  • Meaning of  they know and
good.  correctly:  the Hadith.  their usefulness.
• tells the  • road usage  • Relevance  • Asking the
meaning of  • enjoining  of the  learners to tell
the Hadith.  • sharing  Hadith to  their experiences
• relates the  information  daily life.  while on the
message  • counselling  road.
contained  • Narrating the
in the  given prophetic
Hadith to  Hadith.
daily life.  • Guiding the
learners to
discover the
importance of
the Hadith.
• Guiding the
learners to
compose or recite
a poem on road
usage.
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
• Telling the
learners to write
the Hadith in
their notebooks.
• Asking learners
to tell their
experiences
about the way
they share useful
information, and
urge others to
do good things
(counselling and
guidance).
Guidance to the Teacher
• Divide learners into groups depending on the size of the class.
• Let each group write down how they can help others to do
good.
• Ask the learners what one would do if one found an old woman
going to cross a road.
• Make arrangements for learners with special needs.
• You can narrate the following Hadith: Muhammad (PBUH)
Said:
• “Avoid sitting on the road junctions.” The companions said “O
Prophet of Allah, they are our meeting points for conversation”.
The Prophet said “If you have insisted, then accord the road its
rights”. They said “O, Prophet of Allah, what are the rights of
the road?”
The prophet said “Lower gaze, remove harmful objects, answer
the greeting, enjoin others to do good and forbid evil”.
• Brainstorm with the learners on the meaning, spelling and use
of the key words found in the topic.
Primary 6 Curriculum
• Guide the learners to write a story on road usage.
• Help the learners discover the meaning of the Hadith.
• Write fill-in-notes on the chalk board and ask learners to fill
them.
• Use the same method to assess the lesson.
Suggested Competences for Assessment
The learner;
• narrates one Hadith concerning road usage and enjoining others
to do good.
• tells the meaning of the above mentioned Hadith.
• outlines lessons learnt from the Hadith.
Allocation of Periods
•  Hadith concerning road usage and enjoying others to do good (
3 periods)
• Meaning of the Hadith (3 periods)
• Relevance of the Hadith to daily life (2 periods).
Theme 5: History of Islam$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P6$mw$, 1, 5, $mw$5$mw$, $mw$Introduction of Islam in Uganda$mw$, null, null, 5, null, $mw$Topic 5:  Introduction of Islam in Uganda
5 Periods
Background
Islam was introduced in Uganda in 1844 by traders. The first Arab to visit
Kabaka Suuna II’s court was Ahmad Bin Ibrahim from Zanzibar. By the
19th Century, Arabs had settled at the coast of East Africa. They left their
homes because of conflicts and wars. Ahmad Ibin Ibrahim persuaded
Kabaka Suuna II to join Islam. Kabaka Sunna was reluctant, but all the
same he learnt some chapters of the Qur’an and persuaded the courtiers
to join Islam.
The learner is expected to explain the coming of the Arabs and the
introduction of Islam in Uganda and appreciate circumstances under
which Islam was introduced in Uganda.
Learning Outcome
The learner develops appreciation for the circumstances under which
Islam was introduced in Uganda.
Resources
• Pictures of Suuna and Ahmad Bin Ibrahim
• Map showing Arab early settlements along the coast of East Africa
Methods  Life Skills and Values
• Discussion  • Creative thinking
• Role play  • Appreciate change
• Drama
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learners uses  • Coming of  • Asking the
• explains the  the following  Arabs.  learners to
coming of the  give their
words related to  • Introduction
Arabs.  experiences
the topic:  of Islam to
• gives an  Uganda.  in
– settlement
account of the – migration  migration.
• Circumstances
introduction  • Identifying
– coast  of the
of Islam  the
– circumstances  introduction
in Uganda  causes of
of Islam in
during the  – century  migration.
Uganda.
19th Century.  – courtier
• Relevance  • Discussing
• explains  – Kabaka  the
of Islam to
circumstances – Arab  outcome
Ugandan
of  of the
cultural
introducing  interaction
heritage.
Islam in  between
Uganda.  Arab
settlers and
the local
people.
• trade
• new
religion
(Islam)
• Swahili
culture
Guidance to the Teacher
• This topic is also taught in Social Studies, so the learners may be
familiar with the content.
• Encourage the learners to discover the effects of Islam on
indigenous cultures.
• Use appropriate methods that will not discriminate against
learners with special needs.
National Curriculum Development Center
• Spend little time discussing the coming of the Arab and spend
more time discussing the results of their coming and the way
their coming influenced local society in various aspects of its
life, e.g.
i)  diet
ii)  dress
iii) religion
iv) language
• The coming of Islam did affect those who converted in a
significant way as a new culture called Swahili emerged.
Suggested Competences for Assessment
The learner;
• gives reasons for the coming of the Arabs to Uganda.
• explains the circumstances of introducing Islam in Uganda.
• outlines the relevance of introduction of Islam to Uganda to
daily life.
Term II
Theme 1: Reading from the Qur’an$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P6$mw$, 2, 6, $mw$6$mw$, $mw$Unity of God Verses 163 – 164 and 255 –$mw$, null, null, null, null, $mw$Topic 6:  Unity of God Verses 163 – 164 and 255 –
258 of Surat Al-Baqarah  8 Periods
Background
This topic contains verses from the Qur’an that explain the necessity to
acknowledge the unity of God. Unity in diversity in nature and the social
laws of human society are also reflected.
The wonderful examples cited in this topic concerning diversity in nature
are intended to enhance our view and to prepare us for the laws regulating
daily routine and ordinances which follow.
Learning Outcome
The learner develops understanding and appreciation for the message
contained in the verses, adopts values advanced therein, and demonstrates
ability and readiness to adhere to Allah’s ordinances.
Resources
• Qur’an
• Chart showing various objects of nature
• Chart showing a life cycle which represents unity in diversity
Methods  Life Skills and Values
•  Recitation  • Appreciation
•  Rote method  • Respect
•  Discussion  • Devotion
•  Demonstration
•  Drama
•  Excursion
Primary 6 Curriculum
Subject  Language  Content  Suggested Activities
Competences  Competences
The learner;  The learner;  • Recitation  • Using the learner’s
• Recites  • spells,  of Surat  prior knowledge
selected  pronounces,  Al-Baqara  to study verses 163
verses  writes,  verses 163  – 164 of Surat Al-
from Surat  reads and  – 164  Baqara.
Al-Baqara,  correctly  • Recitation  • Putting learners
i.e. Q2: 163  uses the  of Surat  in manageable
– 164 and  following  Al-Baqara  groups and asking
255 – 258.  words  verses  each group to read
related to  255 – 258  after you.
the topic:  (Ayat Al-  • Using a rote
– nature  Kursi)  method and
• explains
the  – natural  supervising the
meaning of  laws  learners’ recitation
the selected – ordinance  session.
• Meaning
verses.  • Allowing each
– Ayat Al-  of the
group to read as
Kursi  selected
you correct their
verses.
mistakes.
• Asking individual
learners to recite
while others are
listening.
• Guiding the
learners to
discover the
meaning of the
given verses.
National Curriculum Development Center
Subject  Language  Content  Suggested Activities
Competences  Competences
• explains  • Relevance  • Helping the
the way  of the  learners discover
they relate  verses to  how unity of God
to daily  daily life.  leads to unity of
life.  humanity.
• Using a chart to
explain various
natural creatures
as described in Q
2: 163 – 164.
• Telling learners
how the messages
in the verses relate
to the learner’s
daily life.
Guidance to the Teacher
• You should explain the relationship between the unity of God
which is traditionally treated as a theological issue and the unity
in diversity in the universe. Everything in the universe obeys
laws of God (traditionally called laws of nature or physical
laws). This is what is meant by “worship” in a broad sense.
Q.255-258.
• You may use appropriate examples to demonstrate unity in
diversity:
–  a being with diverse attributes – man
–  life cycle
Primary 6 Curriculum
Sun
Unity in diversity
Atmosphere
Plants
Man
• Use methods that will accommodate learners with special
needs.
•  Ayat al Kursi is an important verse. It is recited before going to
bed, and is an important part of every “Duwa” (supplication to
God”.
• This group of verses contains the most important attributes of
God.
Suggested Competences for Assessment
The learner;
• recites Qur’an chapter 2 verses 163 – 164.
• recites Qur’an chapter 2 verses 255-258.
• explains the meaning of the above verses.
• explains the way unity of God leads to unity in humanity.
Allocation of Periods
• Recitation of Surat Al-Bagara verses 163 – 164 (2 periods)
•  Ayat Al-Kursi verses 255 – 258 (2 periods)
• Meaning of the above verses (2 periods)
• Relevance of the verses to daily life (2 periods)
Theme 2: Tawhiid (Faith)$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P6$mw$, 2, 7, $mw$7$mw$, $mw$Kufr and Shirik$mw$, null, null, 7, null, $mw$Topic 7:  Kufr and Shirik  7 Periods
Background
Kufr is rejection of what God has revealed. If a person fails to observe
one of God’s commandments because of temptation or negligence rather
than rejection, such is not a Kafir but a sinner. If one fails to observe
a commandment because of rejection, objection to it or arrogance, then
such a person is a Kafir.
Shirk is an association of God with his creatures or a belief in false gods.
It is the gravest of all sins. The learner is expected to, know the meaning
of Kufr, Shirk, explain the difference between Kufr and Shirk as well as
explain types of Shirk.
Learning Outcome
The learner becomes a model person who is morally upright and obeys
God’s commands.
Resources
• Chart displaying types of Kufr and Shirk
• Chart displaying seven grave sins.
Methods
• Role play
• Discussion
• Drama
Life Skills and Indicators
• Obedience
• Uprightness
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner  • Definition  • Building
• defines Kufr  defines the  of Kufr and  the lessons
and Shirk.  Shirk.  around the
following terms
• gives  • Origin of  concept of
appropriate  related to the
Shirk.  “obedience
examples of  topic correctly.
• Types of  and loyalty to
the two.  – Kufr
Shirk.  authority”
• traces the  – Shirk  • Major  • Identifying
origin of  – minor Shirk  Shirk.  the types of
Shirk.  – Riya  • Minor  authorities
• explains types  Shirk.  – school
of Shirk.  • Shirk acts  authority
• relates the  in our daily  – religious
topic to daily  life.  authority
life.
– civil
authority
Guidance to the Teacher
• Kufr is basically a deliberate refusal to obey God’s orders; this
should be clearly mentioned to learners.
• Use the learner’s knowledge about the concept of sin to introduce
the topic Kufr and Shirk.
• Involve the learners in an attempt to discover the meaning of
Kufr and then Shirk.
• Guide the learners to discover and write down the different
types of Shirk.
• Ask the learners to identify the acts of Shirk performed in their
societies.
• Be accommodative of learners with special needs.
• Tell the story of Yaquth, Yau’qa and Nasra which explains the
origin of Shirk or worship of idols. If you do not know the
story, ask the school Sheikh to assist you.
National Curriculum Development Center
• Showing off (Riya) is a form of Shirk. Instead of doing things
in order to please God, a person may choose to do things that
please fellow human beings.
• Help learners identify Shirk acts in our daily life e.g. witchcraft,
magic and sorcery.
• P6 learners are old enough to know about witchcraft, ask them
to share their knowledge with others.
• Help the learners explain why witchcraft is considered Shirk.
Suggested Competences for Assessment
The learner;
• defines Kufr and Shirik.
• Outlines the different types of Shirik.
• mentions Shirik acts in our daily life.
• explains the origin of Shirik.
Allocation of periods
• Definition of Kufr and Shirk ( 1 period)
• Origin of Shirk (2 periods)
• Types of Shirk (2 periods)
• Shirk acts in our daily life (2 periods)
Theme 3: Fiqh (Practice)$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P6$mw$, 2, 8, $mw$8$mw$, $mw$Recipients of Zakah$mw$, null, null, 6, null, $mw$Topic 8:  Recipients of Zakah  6 Periods
Background
The Qur’an regards Zakah as an important pillar of Islam. It goes to length
to explain all aspects of this pillar. It lists categories of the recipients of
the Zakah. If Zakah were distributed to the categories mentioned in the
Qur’an, there would be no economic inequalities in the world.
The categorisation of the recipients of Zakah is not haphazard, it is logical
and purposeful and therefore well-justified. The learner is expected to
know the 8 categories of the recipients of Zakah and give justification of
the categorisation
Learning Outcome
The learner;
• develops appreciation for Islam’s concern for the disadvantaged
and the needy and its determination to solve their economic
problems and promote their welfare.
• applies the knowledge acquired to help the needy in society.
Resources
• Qur’an
• Chart displaying the 8 categories of the recipients of Zakah
• Chart showing different types of needy people
Methods  Life Skills and Indicators
• Discussion
• Charity and generosity
• Drama
• Care
• Role method
• Concern
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner uses  • 8 categories  • Using
• mentions 8  the following  of Zakah  real life
categories of  recipients.  examples
words related to
the recipients  • Justification  to
of Zakah.  the topic:
for these  introduce
• gives  – Zakah
categorisation.  the topic
justification  – needy  • Relevance of  i.e.
for the  – poor  the topic to  – the needy
categorisation.  – Way Farer  daily life.  people
• relates the  – heavily  – street
topic to daily  depted  boys
life.
– cause of God  • Identifying
– those whose  those who
hearts should  deserve
be reconciled  Zakah.
• Discussing
the reasons
why the
eight
categories
deserve
Zakah.
Guidance to the Teacher
• Identify among the learners those who belong to the 8 categories
of the recipients of Zakah.
• Discuss with learners the benefits of charity and generosity.
• Be mindful of the learners with special needs.
• Refer to Theme 3 Topic 3 “Difference between Zakah and
Sadaqah”. The discussions under this topic will throw more
light on the nature of Zakah and will help learners understand
it better.
• Have you noticed that the 8 categories almost cater for all
sections of society? Discuss this with the learners and find out
which section of society is not covered?
Primary 6 Curriculum
• If Zakah is well managed, it will cater for different sections of
society. This will include street children, those with low income,
orphans, destitute, and learners who cannot pay school fees.
• Encourage learners to add more sections of society to this list.
Suggested Competences for Assessment
The learner;
• gives the 8 categories of the recipients of Zakah.
• gives justification for the categorisation of Zakah.
• explains the relevance of Zakah to daily life.
Allocation of Periods
• Recipients of Zakah ( 2 periods)
• Justification for the recipients (2 periods)
• Relevance to daily life (2 periods)
Theme 4: Hadith and Moral Teachings$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P6$mw$, 2, 9, $mw$9$mw$, $mw$Hygiene$mw$, null, null, 6, null, $mw$Topic 9: Hygiene  6 Periods
Background
Islam encourages hygiene in all activities of life. Many Islamic rituals have
hygiene components e.g. circumcision, ablution, (major and minor) and
toilet manners. The Prophet said “cleanliness is part of faith”. Hygiene is
the study and practice of preventing illness or stopping it from spreading
by keeping things clean.
The learner is expected to explain the Prophet’s teaching on hygiene,
give different meanings of hygiene and explain the different types of
hygiene.
Learning Outcome
The learner develops appreciation for Islamic teachings on hygiene and
demonstrates good hygienic practices in daily life.
Resources
•  Hadith books
• Newspaper cuttings
• Written materials about hygiene
• Pictures showing cleaning materials
• Charts and posters of non-hygienic items
• A chart showing people practicing personal hygiene
• A roll of toilet paper
Methods  Life Skills and Indicators
• Discussion  • Self-awareness
• Rote play  • Critical thinking
• Drama  • Self-esteem
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;  • A Hadith on  • Writing a
• recites one  • defines the  hygiene:  list of school
Hadith on  following  – meaning of  requirements
hygiene.  words  the Hadith  that are needed
• gives the  related to  • Public and  for personal
meaning of  the topic  personal  hygiene e.g.
the Hadith.  correctly:  hygiene.  toilet paper,
• explains  – hygiene  • Materials  sanitary towels,
different  – faith  needed for  etc.
forms of  – cleanliness  personal  • Mentioning
hygiene.  hygiene.  the hygienic
• gives the  – personal
activities they
effects  hygiene
carry out
of poor  – public  e.g. bathing,
personal  hygiene  ablution, etc.
hygiene.  • describes
• outlines the  the effects
materials  of poor
used in  personal
personal  hygiene.
hygiene.
Guidance to the Teacher
• Introduce this topic using question and answer techniques.
• Ask the learners to mention what they do before going for
prayers.
• Ask them to mention the different types of hygiene.
• Tell the learners to list down the effects of poor hygiene e.g.
diseases, being isolated by others, etc.
• Devise methods to cater for those with special needs.
• A Hadith on hygiene: The Prophet said, “cleanliness is part of
Iman (faith).
National Curriculum Development Center
• Hygiene is reflected in almost all Islamic rituals and behaviour,
i.e.
– Muslims remove their shoes when entering the mosque.
– They wash parts of their bodies (ablution) five times a day.
– They perform Ghusl (ritual bathing) very often.
• White is the preferred colour for Muslims’ dress.
• The use of water is encouraged in all activities.
• Discuss toilet manners with learners and identify those prescribed
by Islam in order to preserve cleanliness and purity.
Suggested Competences for Assessment
The learner;
• mentions one Hadith on hygiene.
• defines of hygiene.
• mentions the materials used in personal hygiene.
• explains the effects of poor personal hygiene.
Allocation of Periods
• A Hadith on hygiene (2 periods)
• Meaning of the Hadith and personal hygiene (2 periods)
• Materials needed for personal hygiene (2 periods)
Theme 5: History of Islam$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P6$mw$, 2, 10, $mw$10$mw$, $mw$Spread of Islam Outside Buganda$mw$, null, null, 3, null, $mw$Topic 10:  Spread of Islam Outside Buganda
3 Periods
Background
Islam reached Uganda through trade between the Acholi and the
Sudanese. Falaro in Acholi was an important trading centre. The Nubian
soldiers also spread Islam to people they came into contact with especially
around their military barracks. In Eastern and Western Uganda, Islam was
spread by Baganda Missionaries and freed slaves especially in Toro and
Bunyoro. The colonial policy in Uganda did not favour Islam, however,
this hostility in a way helped the spread of Islam.
Learning Outcome
The learner appreciates the challenges that faced Islam which may have
accelerated or slowed down its spread.
Resources
• History books
• Map of Uganda
Methods
• Discussion
• Role play
• Drama
Life Skills and Indicators
• Ability to predict future events
• Simulation
• Logical reasoning
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;  • Spread  • Helping the
• explains the  • uses the  of Islam  learners to
spread of  following  outside  discover methods
Islam outside  words  Buganda.  through which
Buganda.  related to  • Colonial  Islam spread
• explains  the topic  policy  outside Buganda.
colonial  correctly:  towards  • Identifying
policy  – colonial  Islam.  the problems
towards  policy   Impact of  between
Islam.  – spread  Islam on  colonialists and
• explains  Ugandan
– impact  culture.  Muslims.
the impact  • Discussing with
of Islam on  learners the
Ugandan  impact of Islam
culture.  on Ugandan
culture e.g.
Kanzu, Arabic
words in local
languages).
Guidance to the Teacher
• Use the previous topics namely introduction of Islam in Uganda
and spread of Islam in Buganda as a background to this topic.
• Help learners discover the interrelatedness between the above
three topics.
• Use methods that will favour those with special needs.
• The spread of Islam outside Buganda followed a different
pattern:
–  in the north, it was through trade and Nubian soldiers.
–  in the west, it was through Baganda refugees and freed slaves.
–  in the east, it was through Baganda missionaries.
Primary 6 Curriculum
Suggested Competences for Assessment
The learner;
• explains the spread of Islam outside Buganda.
• explains the colonial policy towards Islam.
• explains the impact of Islam on Ugandan culture.
Allocation of Periods
• Spread of Islam outside Buganda ( 1 period)
• Colonial policy towards Islam (1 period)
• Impact of Islam on Ugandan culture (1 period)
Term III
Theme 1: Reading from the Qur’an$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P6$mw$, 3, 11, $mw$11$mw$, $mw$Surat Al-Kafirun$mw$, null, null, 6, null, $mw$Topic 11:  Surat Al-Kafirun  6 Periods
Background
This is a Meccan Surah. It tells Muslims the way they should behave
towards members of other religions. They should exercise tolerance. In
matters of truth, Muslims should make no compromise. However, there
is no need to persecute or abuse anyone because of his faith. The Meccans
asked Prophet Muhammad (PBUH) to reconcile his new religion (Islam)
with their paganism. They would then worship Allah alone one year,
and worship the gods of Quraish the following year. This Surah rejects
that attempted compromise.
The learner is expected to know that there is no compromise in religion.
People should have freedom of worship and it is possible to have peaceful
co-existence among adherents of different religions.
Learning Outcome
The learner develops appreciation for the meaning of the Surah, acquires
life skills and develops the ability to relate amicably with others.
Resources
• Qur’an
• Resource person e.g. a sheikh
• Chart displaying the benefits of freedom of worship
Methods  Life Skills and Values
• Recitation  • Freedom of worship
• Rote method  • Self-confidence
• Discussion  • Logical argument
• Role play
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner  • Recitation of  • Using the
• recites Surat reads, writes,  the Surat Al  learners’
Al-Kafirun.  Kafirun.  experience
pronounces
• interprets  • Memorization  to introduce
and uses the
the meaning following  of the Surah.  the new
of the Surah.  topic.
words related  • Meaning of
• relates the  to the topic  the Surah.  • Identifying
message in  the different
correctly:  • Relevance of
the Surah  – Al Kafirun
types of
the Surah to  worship for
to his/her  – freedom of  daily life.  members
daily life.  worship
of other
– compromise
religions.
– reconciliation
Guidance to the Teacher
• Invite a mullah or a school sheikh to assist to recite the Surah
correctly.
• Supervise the recitation by the learners individually, and ensure
memorisation.
• Help learners explain the meaning of the Surah.
• Use methods that will not discriminate against learners with
special needs.
• Select 5 pupils and ask them to parade, give them labels of
different religions and ask them to say prayers of the religions
of their labels.
• The theme of this Surah is “tolerance”. Give as many scenarios
of people with different religions as possible and ask learners to
suggest ways of living together in harmony.
Suggested Competences for Assessment
The learner;
• recites the Surat Al-Kafirun.
• memorises of the Surah.
• gives the meaning of the Surah.
• explains the relevance of the Surah to daily life.
Theme 2: Tawhiid (Faith)$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P6$mw$, 3, 12, $mw$12$mw$, $mw$Worship$mw$, null, null, 3, null, $mw$Topic 12:  Worship  3 Periods
General Background
Worship is called Ibadah in Arabic. Allah created man and Jinn for
nothing else but to worship. Hence whatever man does with an intention
to please Allah is called in Islam worship and is rewarded. Islam does not
differentiate between religious and mundane life. Since it is a complete
way of life, Islam encompasses all aspects of life i.e. political, economic,
social and moral. Even work and recreation are elements of worship if they
are done in accordance with Islamic teachings. The phrase “Bismlillah”
(in the name of Allah) is the most significant pronunciation in a life of a
Muslim. It signifies that whatever is done is in the name of Allah the
Almighty, the Absolute and the Omnipotent, so all human activities are
dedicated to Allah.
The relationship between man and Allah is a master-servant relationship.
By worshiping Allah and nothing else, man acknowledges the supremacy
of Allah and man’s absolute dependence on Him, as a servant.
Learning Outcome
The learner develops appreciation for the master – servant relationship
between Allah and man.
Resources
• Qur’an
• Hadith
• Chart displaying various forms of worship
Methods  Life Skills and Indicators
•  Discovery  • Appreciation
•  Discussion  • Recognition
•  Role play  • Commitment
•  Drama
• Loyalty
•  Storytelling
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner  • Definition of  • Using the
• defines  pronounces,  worship.  experiences of
worship.  the learners to
spells, writes  • Forms of
• explains  worship.  introduce the
and uses the
forms of  topic.
following  • Islam as a
worship.  • Identifying
words related  compete way
• explains  to the topic:  of life.  different
Islam as a  – worship  forms of
complete  worship, e.g.
– Ibada  • Relevance of
way of life.  ritual, work,
– Bismillah  the topic to  recreation, etc.
• relates the  – master  daily life.
topic to  • Discovering
– servant  the fact that
daily life.
– Niyya  Islam is a
complete way
of life.
• Identifying
activities in life
that fall under
worship.
Guidance to the Teacher
• Explain the significance of “Bismillah” and its implication to the
learners.
• Do not involve learners in advanced discussions of Islam as a
complete way of life. At this level learners may not understand
political, economic, and social aspects of life.
• Make extensive quotations from the Qur’an and Hadith with
respect to learner’s activities that are considered part of Iman or
worship.
• Be mindful of the learners with special needs.
• Help the learners appreciate that worship is part and parcel of
every religion.
• Use pictures to show to the learners the different places of
worship.
Primary 6 Curriculum
Suggested Competences for Assessment
The learner;
• defines worship.
• gives the different forms of worship.
• explains how Islam is a complete way of life.
Allocation of Periods
• Definition of worship and forms of worship ( 1 period)
• Islam as a compete way of life (1 period)
• Relevance of the topic to daily life (1 period)
Theme 3: Fiqh (Practice)$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P6$mw$, 3, 13, $mw$13$mw$, $mw$Ratio of Zakah$mw$, null, null, 4, null, $mw$Topic 13:  Ratio of Zakah  4 Periods
Background
Before a Muslim pays Zakah, there are two things that must be taken into
account, namely Nisaab, and the percentage that one pays for items that
attract Zakah. Nisaab is the minimum quantity of items one should be in
possession to qualify to pay Zakah. The question that arises is how much
should one pay who is in possession of the minimum quantity (Nisaab) of
a given item? If the answer is one goat per 40 goats for example, then the
issue of ratios now sets in.
Learning Outcome
The learner develops the skill of calculating the ratios of Zakah for different
items.
Resources
• Qur’an
• Hadith
• Chart showing Nisaab for different items
• Chart showing Zakah ratios
Methods  Life Skills and Indicators
• Discovery  • Counting
• Quiz  • Decision-making
• Question and answer  • Calculation
• Discussion  • Appreciation
• Drama
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  • The learner  • Definition of  • Calculating
• defines  pronounces,  Nisaab.  percentages
Nisaab.  spells, writes, • Calculation  of 2 ½ for
• calculates  and uses the  of  different
percentages  following  percentages  figures (50,
of different  words related  of different  100, 1000).
items.  to the topic  items.  • Comparing
correctly:  Nisaab with
• relates the  • Relevance of
topic to  – Nisaab  the topic to  pass mark.
daily life.  – ratio  daily life.  • Leading an
– percentage  exercise of
– calculate  calculating pay
as you earn
(PAYE) taxes
payable by
teachers.
• Helping
learners to use
the same skills
in calculating
ratios of Zakah
items.
• Discovering
the logic
behind Nisaab
and ratios.
Guidance to the Teacher
• This topic involves knowledge of mathematics. Prepare your
learners to handle mathematical tasks.
• Provide the learners with accurate formulae to enable them
carry out calculation exercises of the Nisaab and ratios of Zakah
items.
• Prepare a detailed chart showing the Nisaab and the ratios e.g.
40 goats – 1 goat, 5 cows – 1 cow.
National Curriculum Development Center
• Use an approach that will cater for learners with special needs.
• Calculate the payable amounts on different items and put those
amounts on a big chart.
Suggested Competences for Assessment
The learner;
• defines Nisaab.
• calculates percentages of different items.
• Explains the relevance of the topic to daily life.
Allocation of Periods
• Definition of Nisaab and calculation of percentages of different
items (3 periods)
• Relevance of the topic to daily life (1 period).
Theme 4: Hadith (Traditions of the
Prophet)$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P6$mw$, 3, 14, $mw$14$mw$, $mw$Uprightness and Adolescence$mw$, null, null, 10, null, $mw$Topic 14:  Uprightness and Adolescence
10 Periods
Background
Uprightness is an Islamic virtue that is highly regarded.  Prophet
Muhammad (PBUH) gave guidelines to individuals to attain this virtue.
It should be pointed out that many adolescents defy established value
systems and adopt behaviour they copy from people of other cultures.
For this topic, we have cited one prophetic tradition. Its essence is to
provide learners with information about the importance of uprightness
and the dangers of moral decay. The topic will avail learners with skills
for living in harmony within society.
Learning Outcome
The learner understands and appreciates the content of Hadith, adopts
skills and practices values advanced therein.
Resources
•  Qur’an
•  Hadith
•  Pictures of elders
•  Pictures of young men and women
•  A picture of a young man or woman greeting an elder
Methods
• Narration  • Dramatisation
• Discussion  • Demonstration
• Storytelling  • Sharing experiences
National Curriculum Development Center
Life Skills and Indicators
• Hard work  • Responsibility
• Cooperation  • Respect
• Kindness  • Friendship formation
• Appreciation  • Devotion
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner  • Hadith  • Describing an
• narrates  pronounces,  concerning  upright person.
a Hadith  spells, writes,  uprightness  • Identifying the
concerning  reads, and uses  and  problems of
uprightness  the following  adolescence.  adolescence.
and  words used  • Meaning of  • Discussing
adolescence.  in the topic  Hadith.  the benefits
• tells the  correctly.
meaning of  – uprightness • The  of respecting
– adolescence  relevance  elders.
the Hadith.
of Hadith to  • Describing
• relates the  – elders  daily life.
– juniors  learners’
message
relationship
contained in  – authority  with their
the Hadith to  – loyalty  parents and
daily life.
other elders.
• Describing their
relationship
with their
peers.
Guidance to the Teacher
• Invite a counsellor to talk to learners about uprightness and
adolescence.
• Let the learners ask questions.
• Help the learners find out how to behave and what to do in the
adolescent stage.
Primary 6 Curriculum
• Develop appropriate methods to cater for learners with special
needs.
• Suggested Hadith: The Prophet said “He is not one of us who
does not respect our elders and has no regard for our juniors”.
• Discuss problems of a generation gap between elders and
learners e.g.:
–  practices of old generation.
–  practices of new generation.
Suggested Competences for Assessment
The learner;
• gives one Hadith on uprightness and adolescence.
• defines adolescence.
• mentions the qualities of an upright person.
• explains the signs of adolescence.
Allocation of Periods
•  Hadith concerning uprightness and adolescence (3 periods)
• Meaning of Hadith (3 periods)
• Relevance of Hadith to daily life (2 periods)
• Things most adolescents value (2 periods)
Theme 5: Islamic History of Islam$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Islamic Religious Education$mw$, $mw$P6$mw$, 3, 15, $mw$15$mw$, $mw$Islam in Buganda$mw$, null, null, 8, null, $mw$Topic 15: Islam in Buganda  8 Periods
Background
Islam in Buganda is associated with the struggle for power in the palace
politics. Since its introduction during the reign of King Suuna II, Islam
has been a palace religion. Thus, whatever took place in the palace did
affect Islam in a significant way.
Muslims participated actively in the removal of Kabaka Mwanga and in
the installation of Kabaka Kiweewa. The struggle for dominance in the
palace politics led to religious wars of 1880s. These wars took place between
protestants, who were representing British interests, Catholics who were
representing French interests and the Muslims who were representing the
Arab interests. During the time of Muteesa I, Islam reached the climax of
its glory and was declared a state religion by Muteesa I. Muteesa I is to
be remembered for his significant contributions to the spread of Islam in
Buganda.
The learner is expected to describe Islam during the reign of Muteesa I
and to explain the causes and effects of religious wars prevailing by then
in Buganda.
Learning Outcome
The learner develops appreciation for the role played by Muteesa I in the
spread of Islam and the circumstances under which Islam was spread in
Buganda.
Resources
• A picture of Muteesa I welcoming the Arabs
• A picture showing Muteesa I receiving guns from Arabs
Primary 6 Curriculum
Methods  Life Skills and Indicators
• Discussion  • Creative thinking
• Drama  • Appreciation
• Rote play  • Respect
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner  • Role of  • Asking the
• describes  uses the  Muteesa I.  learners to
the role of  following
words related  • Golden age  say what they
Muteesa I in  to the topic:  know about
of Islam.
the spread of  – Muteesa I  Muteesa I.
Islam.  • Causes of
– role  • Developing
religious
• gives an  – spread  the lesson
wars in
account of  basing on what
– religious  Buganda.
the causes  learners know.
wars
of religious  • Effects of
– effects  religious  • Helping
wars in
– causes  wars.  the learners
Buganda.
discover why
• explains  the time of
the effects  Muteesa I is
of religious  considered
wars in  the golden
Buganda.  era of Islam in
Uganda.
• Explaining
the causes of
religious wars.
• Discussing
the effects of
religious wars.
National Curriculum Development Center
Guidance to the Teacher
• Ask the learners to tell what they know about Muteesa I.
• Help the learners to explain why Muteesa I’s reign is called the
golden era of Islam.
• Discuss with the learners the causes of religious wars.
• Let the learners say the effects of wars on society.
• Be mindful of the learners with special needs.
• Effects of religious wars:
– political parties
– Democratic Party (DP) for Catholics
– Uganda People’s Congress (UPC) for Protestants
– Kabaka Yekka (KY) for Protestants and Muslims
• Use a history book to get facts about religious wars and their
effects on society.
Suggested Competences for Assessment
• describes the role of Muteesa I in the spread of Islam.
• explains “The golden era of Islam”, Muteesa’s reign.
• gives the causes and effects of religious wars in Buganda.
Allocation of Periods
• Role of Muteesa I (2 periods)
• Golden age of Islam (2 periods)
• Causes of religion wars (2 periods)
• Effects of religions wars (2 periods)
Primary 6 Curriculum
Word List
Flights of birds, baked clay, invade, mischief,
transgressor, evil, Al-Hamdu Lillah, Inna Lillahi wa Inna
TERM I  ilaihi Raji’un, Qadha, Qadar, divine decree, pre-destination,
Zakah, Sadaqah, charity, settlement, migration, coast,
circumstances, century, courtier, Kabaka, Arab
Nature, natural laws, ordinance, Ayat Al-Kursi, Kufr, Shirk,
minor Shirk, Riya, needy, poor, wa-farer, heavily depted,
TERM II  cause of God, those whose hearts should be reconciled,
hygiene, faith, cleanliness, personal hygiene, public
hygiene, colonial policy, spread, impact
Al Kafirun, freedom of worship, compromise, reconciliation,
worship, Ibada, Bismillah, master, servant, Niyya, Nisaab,
TERM III  ratio, percentage, calculate, uprightness, adolescence,
elders, juniors, authority, loyalty, Muteesa I, role, spread,
religious wars, effects, causes.$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P6$mw$, 1, 1, $mw$1$mw$, $mw$The East African Community$mw$, null, null, 50, null, $mw$Topic 1: The East African Community
50 periods
Background
In P5, the learner was taken through the topics concerning our country,
Uganda. This year, the learner will be introduced to the East African
countries in the cooperation, the historical background of the cooperation,
causes of separation and the revival of the cooperation. The East African
Community (EAC) is an inter-governmental organisation. It currently
comprises of five countries, namely: Burundi, Kenya, Rwanda, Tanzania
and Uganda. The EAC was originally founded in l967, comprised of three
countries, Uganda, Kenya and Tanzania but it collapsed in 1977. It was
then officially revived in 2001, and in 2007, the EAC expanded to include
Rwanda and Burundi.
The learner has already been introduced to the people of pre-colonial
Uganda, their origin, settlement patterns, social-economic and the political
organisations of different ethnic groups were also discussed in P5. Basing
on what was learnt in P5, the learner will focus on EA countries, Uganda
inclusive. The topic will tackle the ethnic groups, the tribes there in,
their ways of life, migration pattern, settlement as well as the causes and
effects of their migration in the old and new settlements. The learner will
be exposed to the concept of population census and its importance to the
Government as well as the people. The topic should be able to bring out
clearly, who and how new religions were introduced and their influence
on the peoples of East Africa.
Learning Outcomes
The learner;
– develops an appreciation of the importance of the East African
Community and applies the acquired knowledge in everyday
living.
– describes the ethnic groups and the cradle of human race and
appreciates the contributions of the religions brought to East
Africa.
National Curriculum Development Center
–  develops an understanding of the factors which influence
population growth, distribution and how they affect planning
for the people in East Africa.
Life skills
Values/Attitudes
• Effective Communication  –  Respect
- Clear pronunciation of  –  Trust
term
–  Appreciation
- Giving accurate
information
• Friendship formation
- Sharing with others
- Solidarity
- Working together
• Non-violent conflict
 Cooperation
resolutions  –  Honesty
- Using appropriate  –  Patience
language
–  Unity
- Resolving issues without
–  Respect
fighting
• Negotiation skills
- Using persuasive
language
- Demonstrating temper
control
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;  • Historical Background  • Using a map
• analyses the  • constructs  of the East African  of East Africa
historical  proper sentences  Community (1967-  to name the
background  using the  1977)  countries that
of the EAC  following  formed the
– Countries that
(1967 to 1977).  identified new  EAC long ago.
formed the East
words:
• studies the  African Community  • Describing
map of East  – symbol  (EAC) and their  the position
Africa and  – latitude  location  of East
identifies  – longitude  – Main characters  Africa using
the different  involved in the  latitudes and
– community
countries and  formation of EAC i.e.  longitudes.
their sizes.  – location
Obote, Nyerere and  • Naming the
– map reading  Kenyatta
• discusses the  presidents and
objectives and  – time zone  – Objectives  personalities
benefits of  involved in
the EAC since  forming the
1967.  East African
• pronounces and  Community in
• outlines and
writes correctly  1967.
explains
the different
the services  • Discussing
East African
provided by  the reasons
Community
the EAC  why the EAC
countries.
(1967-77)  was formed in
• explains the new  l967.
• Locates the  terms latitudes,
E.African  longitudes  • Explaining the
countries on  reasons that
the map.  caused the fall
of the EAC.
• Discussing
the challenges
of the
corporation.
• Drawing an
accurate map
of E.Africa
showing sister
countries.
National Curriculum Development Center
• identifies the  •  pronounces  – Benefits of  • Explaining
factors that  and writes  the following  the reasons
led to the  the following  corporations:  that led to the
collapse of the  terms:  East African  disintegration
EAC.  Development Bank  and the
- cradle
East African Posts  effects of the
• studies the  - archaeology
and  disintegration.
map of Africa
and identifies  • Uses the  Disintegration/  • Role-playing
the five East  following  Collapse of the  the heads
African  key words in  EAC  of state’s
Community  meaningful  – Reasons for  contribution
countries.  sentences:  disintegration  to the collapse
– Effects of  of the East
• compares  - archaeologists
disintegration  African
their sizes.
Community.
• describes their
• Using atlases
position in
to study and
East Africa.
• Revival of the East  identifying the
• explains the  African Community  five countries
revival and  (2001)  of the EAC.
expansion of
– Countries that form  • Writing the
EAC.
East Africa (2000)  description of
the position
– Location of former
of East Africa
East African
showing
countries.
latitudes and
– Presidents of  longitudes.
the East African
countries  • Discussing in
small groups
– Objectives
the reasons
– Presidents of the  for the revival
present EAC  and expansion
– Benefits to the  of the East
individuals, the  African
country, the EAC  Community.
and beyond.
• Discussing the
– National symbols  personalities
of East African  involved, the
countries  benefits and
how they
contribute to
the harmony
of the EAC.
Primary 6 Curriculum
• describes  •  uses the  Telecommunications
  • Using
the roles  following terms  The East African
  prepared
played by  in meaningful  Railways and  charts
the different  sentences:  Harbours  showing
heads of states  different
- origin  East African
  national
• discusses the  - migration  Literature Bureau  symbols to
objectives,  - settlement
The East African
  distinguish
benefits of the  - organisational
Court of Justice  the symbols.
new formed  structure
East African  - Missionaries  The East African
  • Outlining the
cooperation  - Catholic  Airways  symbols of the
- Pentecostal  East African
• identifies the  East African

- African  Community.
symbols of  Customs and Excise
heritage
the countries  • Role-playing
- Adventists  East African

of the present  the heads
- Protestant  Meteorological
EAC.  of state
- Islam  Department  negotiating
• explains the
– Symbols of  East African
  the revival
importance of
EAC  Examination  of the East
the origin of
Councils  African
human race.
Community.
• draws a map  East African

of East Africa  Tryponosomiasis
showing  Research  • Discussing
archaeological  the human
– East Africa
sites.  origin and its
Headquarters
importance
• discusses the  – Secretaria
importance  • Using Atlas
of historical  for studying,
sites.  identifying
and drawing
archaeological
sites in East
Africa
• Discussing the
importance of
historical sites.
• Identifying
ethnic groups
of E$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P6$mw$, 2, 2, $mw$2$mw$, $mw$Major Resources of East Africa$mw$, null, null, null, null, $mw$Topic 2: Major Resources of
East Africa  30 periods
Background
In this topic, the learner will be introduced to the types of resources
available in the East African countries. These resources have been grouped
into the following land, water, minerals and air. The topic highlights the
resources available in the East African region, their location and impact on
the lives of the people. When handling this topic, begin by explaining the
new terminologies, so as to enable the learners appreciate the resources
around them.
Learning Outcome
The learner develops an understanding and appreciates the resources
found in East Africa, and demonstrates how the communities benefit
from them.
Life Skills  Values
 Problem-solving
– Analysing differences  –  Trustworthiness
in information  –  Honesty
– Making choices  –  Appreciation
 Critical thinking
– Making the best use of
available information
– Taking decisions
 Environmental awareness
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner:  The learner:  • Land  • Brainstorming
on what
• defines natural  – Plants (crops,
• reads,  natural
resources.  forests)
pronounces  resources are.
– Cultivation
• identifies  and  • Visiting
(traditional and
natural  constructs  the nearby
current cash
resources in the  correct  environment
crops)
environment.  sentences  to identify
– Animals  different
• identifies the  using the  (domestic and  resources.
importance  following  wild)
of plants as  • Discussing
key words:  – Tourism
resources in the  how plants
EAC.  – vegetation  – Location of  contribute to
cover  forests, game  the economic
• locates major  – traditional  parks, and cash  status of the
forests, game  cash crops  crops in East  EAC.
parks and  Africa  • Using an Atlas
crops on the  – domestic and
• Problems Related  to study the
map of East  wild life
map of East
Africa.  to Land and their
Africa showing
Solutions  natural
• discusses both
traditional  • correctly uses  vegetation.
and modern  the following • Minerals  • Identifying and
methods of  key words in  locating the
farming.  – Types of
sentences:  minerals in East  major forests,
• classifies  Africa  game parks
– minerals
traditional and  and cash crops
– mining  – Specimens of
non-traditional  on the map of
minerals
cash crops.  – extraction  East Africa.
– Types of mining
• outlines  – explosives  (traditional and  • Discussing
problems  modern)  methods of
and suggests  farming and
– Location of
solutions.  the crops
minerals on the
grown in East
• identifies the  map of East
Africa.
different types  Africa
of animal  – Minerals as  • Discussing
resources.  source of  problems and
income in east  suggesting
Africa  solutions
about forests,
domestic and
wild life and
cultivation.
National Curriculum Development Center
• identifies the  – exploit  – Problems of  • Identifying
different types  – petroleum  mining in East  different types
of minerals in  Africa  of animal
– mineral
East Africa.  – Solutions to the  resources
ores
• describes  problems  • Stating
– rocks
methods of  • Water  traditional
mining.  minerals and
• correctly uses  – Drainage in East
methods of
• discusses the  Africa (lakes,
importance of  the following  processing.
rivers, oceans
minerals.  words in  and swamps)  • Discussing
sentences:  ways of mining
• identifies  – Uses of water in
– hot springs  (traditional
and locates  East Africa
and modern) of
minerals on a  – hydro-   Fishing  minerals.
map of East  electricity  – Fishing
Africa.  – irrigation  methods  • Discussing
(traditional  the uses of
• explains
and modern)  different
the uses of
minerals.
minerals to the  – Fish
people of East  preservation  • Identifying
Africa.  (traditional  minerals in
and modern)  the present
• collects
East African
samples of  – Importance  countries.
available  of fishing to
minerals in the  the people of  • Explaining
locality.  East Africa.  how minerals
benefit the
• discusses  – Problems  EAC.
problems faced  and
in the mining  solutions to  • Drawing the
of minerals  the fishing  map of East
in East Africa  industry.  Africa showing
and suggests  where minerals
solutions.  are located e.g.
oil, diamonds,
copper, etc.
• Collecting
samples of
any available
minerals in the
locality.
• Discussing
problems of
mining in East
Africa and
suggesting
solutions.
Primary 6 Curriculum
• outlines the  • Brain storming
different  different
types of water  types of water
masses.  masses of East
Africa.
• locates and
draws lakes,  • Identifying
rivers and  and locating
oceans on the  oceans, lakes,
map of East  rivers, and
Africa.  swamps on a
map of East
• discusses the
Africa.
importance of
lakes, rivers  • Drawing a
and oceans to  map of East
the people of  Africa in an
East Africa.  exercise book
and indicating
• names types of
lakes, rivers,
fish.
oceans.
• describes both
• Discussing
traditional
uses of lakes,
and modern
rivers, oceans
methods of
to the people of
fishing.
East Africa.
• explains the
• Naming types
importance of
of fish caught
fishing to the
in East Africa.
people of East
Africa.  • Describing
both traditional
• discusses
and modern
problems
methods of
and suggests
fishing.
solutions
related to  • Explaining the
fishing in East  importance of
Africa.  fishing in East
Africa.
• Discussing
problems and
suggesting
solutions
related to
fishing in East
Africa.
National Curriculum Development Center
Guidance to the Teacher
• Organise field visits for the learners to survey, collect, record
and discuss the resources available in their environment.
• Organise for the learners to make notes about the resources
available in their environment.
• Use map drawing and map reading skills to enable the learners
to see the distribution of resources in East Africa.
• Bring out the advantages and challenges that stem from the
existence of resources.
• Talk about the oil deposits in the East African countries and
their likely economic impact.
Suggested Competences for Assessment
The learner;
• names the different types of resources available in East Africa.
(These should include subsistence and cash resources).
• distinguishes between export and non-export resources.
• identifies the tourist attractions found in the natural scenery
and those that are human made in East Africa and discusses
their importance.
• draws a map of East Africa and shows the resources distribution.
• speaks and relates ideas while debating.$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P6$mw$, 2, 3, $mw$3$mw$, $mw$Transport and Communication$mw$, null, null, null, null, $mw$Topic 3: Transport and
Communication  25 periods
Background
Introducing the learners to the traditional methods of transport and
communication will give them an insight of the genesis of the different
systems and how they have continued to improve over time. The
improvement today is more sophisticated and fast. This improvement,
however, also has some negative effects, some of which are health related
e.g. air pollution and lack of exercises for the users, etc.
Learning Outcome
The learner understands the transport and communication systems that
were used in the past and those used in the modern times and applies the
knowledge acquired to everyday life.
Life skills
 Effective communication  Values
–  fluency  –  Privacy
–  audibility  –  Appreciation
–  articulation  –  Concern
 Decision-making
– innovativeness
– logical thinking
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;  • Communication  • Brainstorming on
• defines  • correctly  the meaning of
– Definition of
communication  reads,  communication.
communication
pronounces
• names the  – Traditional  • researching
and uses the
different  means of  from the elders
following
means of  communication  on the types of
communication  terms:  communication
(drums, alarms,
– the  horns, smoke,  used long ago.
• records the
different  internet  specialised  • Sensitising the
traditional  – e-mail  messengers,  community
means of  rock pictures/  around the school
– fax
communication  signs, trumpets,  through role play
– land lines  whistles)  on modern means
• discusses  – mobile/  – Challenges  of communication
the uses of  cell  of traditional  e.g. responsible
the modern  phones  communication  use of mobile
communication
– Modern  phones, the
gadgets
means of  internet, faxes,
• analyses the  communication  television, etc.
advantages and  (post office  • Discussing the
disadvantages  – telegrams,  advantages and
of the various  mails;  disadvantages
communication  telephones  of the different
systems in the  – mobile,  means of
past and today.  landline;  communication.
radio calls;
the internet;  • Collecting
notice boards/  pictures of
billboards;  gadgets of the
neon signs;  various means of
e-mails; faxes;  communication.
television).  • Making models
– Challenges in  of the different
communication  communication
– Solutions to  gadgets.
overcome  • Creating a
some of the  communication
challenges  corner and
displaying
different types of
communication
gadgets.
Primary 6 Curriculum
• collects pictures  • writes and  • Transport  • Drawing and
of various  reads guided  locating the
– Types of
means of  compositions  major transport
transport
communication  on:  network systems
from  – Traditional  i.e. roads,
magazines,  – traditional  means:  railways, airports
newspapers,  transport  water –
  and ports on
etc and  and  the map of East
canoe, rafts,
displays them.  modern  Africa.
systems of
dhows
• makes models  transport.  Foot
  • Discussing
of the different  Animals
  the means of
communication  • correctly  Ropes
  transport used
gadgets.  uses the  Legs
  long ago and
following  stepping
  today.
words:  stones  • identifying the
– canoes/  bridges
  different goods
boats  – Modern means:  and services
• identifies the  transported
– stretchers  Road

importance of  by the various
the different  – bridges  Railway

Air
  means of
means of  – railway  transport.
transport in  Water

– ferry
East Africa.  Pipeline
  • Documenting the
– pipelines  major products
– Advantages
– steamers  and  being transported
– liners  disadvantages  in their area, and
of various  by what means.
– tankers
forms of  • Presenting the
– cargo
transport  findings in charts
– containers
– Solutions  and displaying
to transport  them in the class.
problems in
• Discussing
East Africa e.g.
dangers and
traffic rules, etc.
solutions related
to the different
means of
transport in East
Africa.
National Curriculum Development Center
Guidance to the Teacher
• Ask the learners to use their experiences and describe the
means of transport and communication systems available in
their communities.
• Build on the information derived to bring out the following:
–  Traditional systems (canoes, boats, stretchers, on foot, ships,
drums, alarms, horns, smoke, specialised messengers, rock
pictures/signs, trumpets, whistles)
– Modern systems (bicycles, vehicles, trains, aero planes,
animals, pipelines, containerisations; post office – telegrams,
mails; telephones – mobile, landline; radio calls; the internet;
notice boards/billboards; neon signs; e-mails; faxes;
television)
• Use pair and group discussions to bring out the advantages and
disadvantages of traditional and modern systems of transport
and communication.
• Guide the learners to write compositions bringing out the
importance of communication systems in East Africa.
• Use the map of East African to show the roads, railways and air
networks in East Africa.
• Discuss problems related to transport and how to overcome
them.
Suggested Competences for Assessment
The learner:
• defines modes of communication and transport.
• locates the major transport systems on a map of East Africa.
• documents and categorises different goods and how they are
transported.
• analyses the advantages and disadvantages of the various
means of communication.
TERM III$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P6$mw$, 3, 4, $mw$4$mw$, $mw$The Road to Independence$mw$, null, null, null, null, $mw$Topic 4: The Road to Independence
in East Africa  40 periods
Background
The learners have already learnt that some people from other lands came
to East Africa. These people had different aims and interests. Among them
were administrators, commonly referred to as colonialists. They had a
different administrative setup that suppressed the indigenous people’s
way of living. Time came when unrest was felt in these five East African
countries and forced some key people to lead the struggle to get rid of
foreign administration.
In the process of teaching this topic, try to bring out the positive and the
negative things associated with colonial rule. Show why the revolutions
started, methods used and the achievements in each of the five countries.
The topic should also bring out the meaning of the terms `republic’ and
`democracy’.
Learning Outcome
The learner knows the rights of a citizen and applies the democratic
processes in selecting leaders.
Life Skills and Values
• Effective communication
– Writing meaningful essays
– Presenting information logically
• Critical thinking
– Making the best use of information available
– Selecting and evaluating information
• Non-violent conflict resolution
Values/Attitudes
–  Resolving issues without fighting
• Respect
–  Decision making
–  Freedom of speech  • Obedience
–  Using appropriate langue  • Honesty
Primary 6 Curriculum
Subject  Language  Suggested
Content
Competences  Competences  Activities
The learner;  The learner;  • Colonial Period  • Identifying
• outlines  • correctly  different
– Explorers:
positive and  pronounces  foreigners who
who they
negative  and uses the  came to East
were, when
contributions  following  Africa.
they arrived
of foreigners  identified  and where,  • Explaining the
to East Africa.  key words in  how they  purpose of their
• demonstrates  sentences:  came, purpose  coming to East
positive  – administration  of coming  Africa.
contributions  – Achievements,  • Debating the
– explorer
of explorers,  settlements  contributions of
colonialists  – democracy
and mode of  the explorers,
and  – republic  administration  colonialists and
missionaries  – direct rule  – The challenges  missionaries to
who came to  – indirect rule  of colonial rule  the development
East Africa.  of East Africa.
– Impact of
• draws maps  colonialists to  • Discussing
showing  the people of  the effects of
journeys of  East Africa:  the coming of
foreigners in  foreigners on the
 positive
East Africa.   negative  East African’s
culture.
• identifies the  • Discussing and
benefits from  developing a
the struggle  chart showing
against  positive
foreign rule in  contributions of
East Africa.  the missionaries
and explorers
• explains the
which should be
political,
upheld in our
economic
society.
and social
situation of  • Drawing
the present  maps showing
independent  journeys of
East African  different
countries.  foreigners in
East Africa.
• Writing a guided
composition
on the
achievements
and challenges
met by the
foreigners in
326  East Africa.
National Curriculum Development Center
• analyses the  • Struggle for  • Post-  • Discussing
achievements  Independence in  Independence in  the causes
of post  the East African  East African  and effects of
independent  Countries  rebellions in East
– Leaders of the
East African  Africa.
– Kenya  independent
countries.
Colony  East African  • Explaining
• differentiates  – Tanganyika  countries  the process of
the positives  (Tanzania)  – Formation  colonial rule in
from the  territory  of republics  East Africa.
negatives  in the East
– Uganda  • Identifying the
of the  African
Protectorate  key personalities
independent  countries
– Burundi  who led the
East African
Colony  – Current  struggle for
countries.  political  independence
– Rwanda
parties of the  for the East
Colony
• defines  East African  African
democracy.  countries  countries and
– Challenges  the means used.
• explains the  of post
importance  • Identifying
independent  achievements as
of democratic  East African
rule in East  a result of the
countries  struggle and
Africa.
their effect on
the people.
• Identifying
presidents
who led from
independence to
date and their
roles.
• Discussing how
the countries
of East Africa
became
republics.
• Identifying
different current
political parties
in East Africa.
• Discussing the
challenges being
faced and how
to overcome
them.
Primary 6 Curriculum
• identifies  • Uses the  • Democratic Rule  • Defining
the role of  following words  in the East African  democracy.
the Electoral  in constructing  Countries
• Describing ways
Commission  sentences:
– Definition of  in which one can
in democracy.
– campaign  democracy  be a citizen of
• describes  – constituency  – Democratic  a country (e.g.
ways in which  processes  by birth, decent,
– candidate
one can be a  registration,
– rigging  – Political and
citizen of a  adoption).
civic education
country.  – citizenship
– Citizenship  • Discussing the
• discusses  – civic  democratic
education  – Basic rights of
solutions to  process of
citizens
problems in  – basic rights  governance in a
the electoral  – Electoral  country.
– ballot papers
process.  process
– polling  • Identifying
– Challenges of
stations  the role of
the electoral
– incumbents  the Electoral
process
Commission in
– Solutions to  democracy.
the challenges
• Debating the
rights and
responsibilities
of citizens.
• Writing articles
on democracy.
• Writing a
composition
about the basic
rights.
• Drawing posters
showing the
democratic
process.
• Discussing the
importance of
political stability
in East African
countries.
• Role-playing
democratic ways
of choosing a
class monitor.
National Curriculum Development Center
Guidance to the Teacher
• Begin the topic by reminding the learners about what they learnt
in P5 on foreigners who came to Uganda, their achievements
and shortcomings.
• Use the pair and group discussion methods and make sure that
all the learners are participating in the discussions.
• Make use of role-plays to enable the learners get the concepts
practically.
• Help the learners to write guided compositions and endeavour to
mark them. Select some few children to read their compositions
to the rest of the class.
• Discuss the meaning of key terms, like citizenship, democracy
or any other identified terminologies during the teaching and
learning process.
• Guide the learners to discuss the role of citizens in the governance
of democracy.
• Guide the learners to role-play the democratic and undemocratic
ways of choosing their leaders and hold a discussion of what
they see and feel.
Suggested Competences for Assessment
The learner:
• exhibits good morals.
• writes on the good and bad of the post independence East
African countries.
• writes on the meaning of the key terms used e.g. citizenship
• draws meaningful posters of the electoral commission process.
• gives the importance of political stability in East Africa.$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);
insert into public.ai_curriculum_topics (level, subject, class, term, seq, topic_code, topic, theme, sub_topics, periods, competency, details, source_title, source_url, verified) values ($mw$primary$mw$, $mw$Social Studies$mw$, $mw$P6$mw$, 3, 5, $mw$5$mw$, $mw$Responsible Living in the East African Environment$mw$, null, null, null, null, $mw$Topic 5: Responsible Living in the East
African Environment  15 periods
Background
In this topic, introduce the learners to environmental issues, especially
on sustainable use of the environment. Proper ways of disposing
waste should be emphasised, highlighting littering of the environment
with rubbish e.g. empty bottles, polythene bags, and paper and other
unacceptable behaviour in the use of the environment.
Learning Outcome
The learner appreciates and demonstrates good practices of environmental
management.
Life Skills and Values
• Peer resistance
– Defending one’s decision
– Standing by one’s principles
• Values
–  Care for the environment
–  Love for the environment
National Curriculum Development Center
Subject  Language  Suggested
Content
Competences  Competences  Activities
• Environmental  • Discussing
The learner;  The learner  protection  the uses of the
constructs  environment in
• discusses the  – Sustainable use of
E.ast Africa.
uses of the  sentences using  the environment
environment  e.g. afforestation,  • Brainstorming
the following
in East Africa.  proper methods  on the positive
identified new  of farming,  and negative
• outlines the  alternative  environment
words:
positive and  energy use,  practices.
the negative  • environment  conservation of
environmental  • Visiting the
• afforestation  the environment.
practices.  community
– Waste  and identifying
• demonstrates  • conservation  management e.g.  good and bad
proper  • waste  proper disposals,  environmental
uses of the  management  recycling of  practices.
environment.  waste, sewage.
• irresponsible  • Carrying out
• demonstrates  – National
• NEMA  intervention
responsible  Environmental
projects in the
living in the  • recycling  Management
community.
environment.  Authority
• gulley  (NEMA)  • Composing
• generates  a poem/a
• soil erosion  • Climate change
topics for  song on
debate on  • culture  – Consequences  environmental
causes of  of irresponsible  protection.
climate  living in the
change.  environment:  • Generating
floods; mud/  topics for
• simulates  debate on
newspaper  landslides;
desertification;  causes of
articles on  climate change.
consequences  pollution of land,
of  water and air;  • Simulating
irresponsible  diseases; resource  newspaper
environmental  depletion, over  articles on
behaviour.  production of  consequences
children.  of irresponsible
• devises means  – Solutions to  behaviour.
of managing  environmental
waste in the  • Devising
problems
community.  means of
managing
waste in the
community.
Primary 6 Curriculum
Guidance to the Teacher
• This topic should be aiming at instilling good behaviour
in the learners to be mindful of the importance of having an
environment that is well cared for.
• The teaching should draw examples from the immediate
towards the peripheral environment.
• Use a lot of discussions and visitations to look at and compare
what is and what should be.
• Use the group discussion methods to enable the learners come
up with suggestions on the importance of the environment to
the individual, the nation and EAC. Also generate methods of
conserving and managing waste in the environment.
• In small groups, let the learners discuss the consequences of
environmental pollution and depletion.
• Organise the learners in small groups to compose poems and
songs for sensitising the community and generating topics for
debate on climate change.
• Involve the learners into becoming responsible citizens by
developing good habits of managing and protecting our
environment. Let them start by caring for the school and home
environment.
• Guide the learners to plant trees and prepare seedlings for
making tree nursery beds, etc.
• Let the learners take seedlings and plant at their homes and
bring regular reports on the development and growth of the
seedlings.
Suggested Competences for Assessment
The learner:
• cares for the environment.
• designs regulations that would enable the protection, care
and conservation of the environment at the school and in the
community.
• Participates in a project of tree planting in their homes, school
and community.$mw$, $mw$NCDC Primary Six Curriculum, Set One$mw$, $mw$https://ncdc.go.ug/wp-content/uploads/2024/02/P6-Final-Set-One-Sept-2010_book_new-versiom.pdf$mw$, true);

commit;
