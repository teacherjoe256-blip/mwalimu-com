// How Ugandan teachers and learners actually write class levels and exams, so pages match
// searches such as "Senior 6 Chemistry", "S.6 chem", "UACE chemistry" or "PLE maths".

const WORDS = ['', 'One', 'Two', 'Three', 'Four', 'Five', 'Six', 'Seven'];

export const CLASSES = ['P1', 'P2', 'P3', 'P4', 'P5', 'P6', 'P7', 'S1', 'S2', 'S3', 'S4', 'S5', 'S6'];

// Common short forms used in titles and searches.
const SUBJECT_ALIASES = {
  Chemistry: ['Chem'], Biology: ['Bio'], Physics: ['Phy'], Mathematics: ['Maths', 'Math', 'MTC'],
  Geography: ['Geog'], History: ['Hist'], English: ['English Language'], 'Social Studies': ['SST'],
  'Religious Education': ['RE', 'CRE', 'IRE'], ICT: ['Computer Studies'], Science: ['Integrated Science'],
  Agriculture: ['Agric'], Entrepreneurship: ['Entrep'], 'Literature in English': ['Literature', 'Lit'],
  'Physical Education': ['PE'], Kiswahili: ['Swahili'],
};

export function classInfo(code) {
  const c = String(code || '').toUpperCase().replace(/[^PS0-9]/g, '');
  const m = c.match(/^([PS])([1-7])$/);
  if (!m) return null;
  const n = Number(m[2]);
  const primary = m[1] === 'P';
  const long = `${primary ? 'Primary' : 'Senior'} ${n}`;
  const info = {
    code: c, n, primary, long,
    words: `${primary ? 'Primary' : 'Senior'} ${WORDS[n]}`,
    dotted: `${m[1]}.${n}`,
    slug: `${primary ? 'primary' : 'senior'}-${n}`,
    level: primary ? 'Primary' : 'Secondary',
    stage: primary ? (n <= 3 ? 'Lower Primary' : 'Upper Primary') : (n <= 4 ? 'O-Level' : 'A-Level'),
    exam: '', examLong: '',
  };
  if (c === 'P7') Object.assign(info, { exam: 'PLE', examLong: 'Primary Leaving Examinations' });
  if (c === 'S4') Object.assign(info, { exam: 'UCE', examLong: 'Uganda Certificate of Education' });
  if (c === 'S5' || c === 'S6') Object.assign(info, { exam: 'UACE', examLong: 'Uganda Advanced Certificate of Education' });
  return info;
}

export function classFromSlug(slug) {
  const m = String(slug || '').match(/^(primary|senior)-([1-7])$/);
  return m ? classInfo((m[1] === 'primary' ? 'P' : 'S') + m[2]) : null;
}

export function subjectSlug(subject) {
  return String(subject || '').toLowerCase().replace(/&/g, ' and ').replace(/[^a-z0-9]+/g, '-').replace(/^-+|-+$/g, '');
}

export function hubPath(cls, subject) {
  const info = classInfo(cls);
  if (!info) return '/resources';
  return '/resources/' + info.slug + (subject ? '-' + subjectSlug(subject) : '');
}

// "S6 · S.6 · Senior Six · A-Level · UACE Chemistry" — the other names people search for.
export function searchNames(cls, subject) {
  const i = classInfo(cls);
  if (!i) return [];
  const subj = subject ? [subject, ...(SUBJECT_ALIASES[subject] || [])] : [''];
  const names = new Set();
  for (const s of subj) {
    const sp = s ? ' ' + s : '';
    names.add(i.long + sp); names.add(i.code + sp); names.add(i.dotted + sp); names.add(i.words + sp);
  }
  if (subject) {
    if (!i.primary) names.add(`${i.stage} ${subject}`);
    if (i.exam) { names.add(`${i.exam} ${subject}`); names.add(`UNEB ${i.exam} ${subject}`); }
  }
  return [...names].map(x => x.trim());
}

// O-Level (S1–S4) and A-Level (S5–S6) subject pages: /resources/a-level-biology,
// /resources/a-level-biology-notes. Most people search by stage ("a level biology notes"), not class.
export const STAGES = {
  'a-level': { slug: 'a-level', name: 'A-Level', classes: ['S5', 'S6'], range: 'S5 & S6', long: 'Senior 5 and Senior 6', exam: 'UACE' },
  'o-level': { slug: 'o-level', name: 'O-Level', classes: ['S1', 'S2', 'S3', 'S4'], range: 'S1–S4', long: 'Senior 1 to Senior 4', exam: 'UCE' },
};

// Pages with fewer resources than this are too thin for search: they work, but are noindex and unlisted.
export const STAGE_MIN = 3;

export function stageOf(cls) {
  const i = classInfo(cls);
  return !i || i.primary ? null : STAGES[i.n >= 5 ? 'a-level' : 'o-level'];
}
