-- Primary scheme of work and lesson plan in the layout Ugandan primary teachers use, with the
-- NCDC primary syllabus columns (subject competences, language competences, content, suggested activities).
begin;

update public.ai_format_templates
set structure = $mw$Output ONLY the scheme of work below, in Markdown. No introduction or closing remarks.

# SCHEME OF WORK
A details table with exactly two columns, | Item | Details |, and one row each for: School, Subject, Class, Term, Year, Teacher, Periods per week.

Then ONE Markdown table with exactly these columns (the standard Ugandan primary scheme of work):
Wk | Pd | Theme / Topic | Sub-theme / Sub-topic | Content | Subject competences | Language competences | Methods | Activities | Life skills and values | Instructional materials | Ref. | Remarks

Rules:
- Use the official NCDC topics for this class and term, in the syllabus order, with their sub-topics. Spread each topic over the number of periods the syllabus gives for it.
- List EVERY teaching week requested, and every period (or group of periods) inside it. Never stop early and never write "continue in the same way".
- If weeks are not given, assume 12 teaching weeks for a term, with the last week for revision and end-of-term examinations.
- Content: the actual facts and vocabulary to teach (e.g. "Types of poultry: chicken, turkey, ducks, guinea fowls, pigeons").
- Subject competences and language competences come from the syllabus "Competences" columns ("The learner: names ..., describes ..." / "spells ..., reads ..., writes ...").
- Methods: e.g. discussion, demonstration, guided discovery, question and answer, field visit, group work.
- Life skills and values: from the syllabus (e.g. effective communication, critical thinking, problem solving; responsibility, care, cooperation).
- Instructional materials: specific, local and low-cost. Ref.: the NCDC syllabus for the class and the pupil's textbook; only name a specific title if you are sure it exists.
- Remarks is left blank for the teacher. Every other cell must contain real, topic-specific content. No placeholders.$mw$,
    example = $mw$(Example shows the first 2 weeks only. A real scheme lists every week.)

# SCHEME OF WORK
| Item | Details |
|---|---|
| School | ________ |
| Subject | Integrated Science |
| Class | Primary Five |
| Term | One |
| Year | 2027 |
| Teacher | ________ |
| Periods per week | 5 |

| Wk | Pd | Theme / Topic | Sub-theme / Sub-topic | Content | Subject competences | Language competences | Methods | Activities | Life skills and values | Instructional materials | Ref. | Remarks |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 1-2 | Science in Human Activities and Occupations / Keeping Poultry and Bees | Types of poultry | Types of poultry: chicken, turkeys, guinea fowls, ducks, pigeons. External parts of a domestic fowl: comb, beak, wattle, wing, feathers, legs, claws, scales | The learner identifies types of poultry and describes the external parts of a domestic fowl | Names types of poultry; labels a diagram of a hen with correct spelling | Observation, discussion, question and answer | Observing a hen in the school compound or a nearby home; drawing and labelling a hen | Critical thinking; care for animals | A live hen, chart of a hen | NCDC P5 Integrated Science syllabus; pupil's book | |
| 1 | 3-5 | Keeping Poultry and Bees | Breeds and uses of chicken | Types of chicken: broilers, layers, dual purpose; local and exotic breeds; uses of poultry (meat, eggs, manure, income) | Describes the breeds of chicken and explains the uses of poultry | Reads and writes sentences on poultry farming | Discussion, guided discovery | Comparing local and exotic breeds from pictures; listing uses of poultry in their homes | Effective communication; appreciation of farming as a business | Pictures of breeds, egg trays | NCDC P5 Integrated Science syllabus; pupil's book | |
| 2 | 1-3 | Keeping Poultry and Bees | Systems of keeping poultry | Free range, deep litter, fold unit, battery cage: description, advantages and disadvantages of each | Describes the systems of keeping poultry and chooses one for a given home | Uses the words free range, deep litter, battery cage correctly in sentences | Field visit, group discussion | Visiting a poultry unit near the school; groups compare the systems in a table | Decision making; cooperation | A nearby poultry unit, chart of systems | NCDC P5 Integrated Science syllabus; pupil's book | |
| 2 | 4-5 | Keeping Poultry and Bees | Management of a poultry farm | Feeding (chick mash, growers mash, layers mash, water), housing, pest and disease control (Newcastle disease, coccidiosis, fowl pox), vaccination, spraying | Explains how to manage a poultry farm | Writes a short story about keeping chicken | Demonstration, question and answer | Preparing a feeding and vaccination timetable for 100 layers | Responsibility; problem solving | Feed samples, feeder and drinker | NCDC P5 Integrated Science syllabus; pupil's book | |$mw$
where doc_type = 'scheme_of_work' and level_group = 'primary';

update public.ai_format_templates
set structure = $mw$Output ONLY the lesson plan below, in Markdown, with these exact headings in this order. No introduction or closing remarks. Use simple language suited to the class; for P1-P3 keep activities concrete, practical and play-based and use the theme and sub-theme of the thematic curriculum.

# LESSON PLAN
A details table with exactly two columns, | Item | Details |, and one row each for: School, Teacher, Date, Time, Class, Subject / Learning area, Theme / Topic, Sub-theme / Sub-topic, Duration, No. of pupils (Boys / Girls). Fill in what the request gives; leave the rest as "________".

## 1. Competences
**Subject competences** (2-3, from the NCDC syllabus "The learner ..." column) and **Language competences** (2-3: the words the pupils read, spell, write or use in sentences).
## 2. Content
The actual facts, steps, examples or vocabulary in short numbered points.
## 3. Methods
e.g. demonstration, guided discovery, discussion, question and answer, role play.
## 4. Life skills and values
From the syllabus, with how this lesson develops each.
## 5. Instructional materials
Specific, local and low-cost.
## 6. References
The NCDC syllabus for the class and the pupil's book (only name a specific title if you are sure it exists).
## 7. Lesson procedure
A Markdown table with columns: Step / Time | Teacher's activity | Pupils' activity | Life skills. Steps: Introduction (revision and motivation), Development (Step 1, Step 2, Step 3 as needed), Conclusion. Times MUST add up to the lesson duration. Cells must hold real, topic-specific content (actual questions, examples and tasks), never generic phrases.
## 8. Evaluation
4-6 questions or tasks with the expected answers.
## 9. Self-evaluation (teacher's remarks)
Blank lines to complete after teaching.$mw$,
    example = $mw$# LESSON PLAN
| Item | Details |
|---|---|
| School | ________ |
| Teacher | ________ |
| Date | ________ |
| Time | ________ |
| Class | Primary 5 |
| Subject / Learning area | Integrated Science |
| Theme / Topic | Science in Human Activities and Occupations / Keeping Poultry and Bees |
| Sub-theme / Sub-topic | Types of poultry |
| Duration | 40 minutes |
| No. of pupils | Boys ___ Girls ___ |

## 1. Competences
**Subject competences:** The learner identifies at least four types of poultry; names the external parts of a domestic fowl.
**Language competences:** The learner spells and reads: poultry, turkey, guinea fowl, comb, wattle, beak; labels a diagram of a hen.
## 2. Content
1. Poultry are domestic birds kept for meat, eggs and income: chickens, turkeys, ducks, guinea fowls, pigeons.
2. External parts of a hen: comb, beak, wattle, ear lobe, wing, feathers, legs (shanks), claws, scales.
## 3. Methods
Observation, guided discussion, question and answer.
## 4. Life skills and values
Critical thinking (comparing birds), effective communication (naming parts), care for animals.
## 5. Instructional materials
A live hen borrowed from a nearby home, a chart of a hen, chalkboard.
## 6. References
NCDC P5 Integrated Science syllabus; pupil's book.
## 7. Lesson procedure
| Step / Time | Teacher's activity | Pupils' activity | Life skills |
|---|---|---|---|
| Introduction (5 min) | Asks: "Which birds are kept at your home?" Writes answers on the board. | Name birds kept at home: hens, ducks, turkeys, pigeons. | Effective communication |
| Step 1 (15 min) | Explains that birds kept at home are called poultry; shows pictures of each type. | Read and spell the names; group the birds into poultry and wild birds. | Critical thinking |
| Step 2 (15 min) | Holds up the hen; points to each external part and names it. | Observe, name and copy a labelled diagram of a hen. | Care for animals |
| Conclusion (5 min) | Asks pupils to point to parts as the teacher names them. | Point and name the parts. | Self-awareness |
## 8. Evaluation
1. Name four types of poultry. (Chickens, turkeys, ducks, guinea fowls / pigeons.)
2. What is the red flesh on top of a hen's head called? (Comb.)
3. Give one use of poultry to a farmer. (Eggs / meat / income / manure.)
## 9. Self-evaluation (teacher's remarks)
____________________$mw$
where doc_type = 'lesson_plan' and level_group = 'primary';

commit;
