
import '../models/quiz_question.dart';

const List<QuizQuestion> quizQuestions = [
  // GLUTEN BASICS

  QuizQuestion(
    id: 'q1',
    question: 'Which of these grains contains gluten?',
    options: ['Rice', 'Wheat', 'Corn', 'Potatoes'],
    correctAnswerIndex: 1,
    explanation:
        'Wheat contains gluten. Rice, corn and potatoes are naturally gluten-free.',
    category: 'Gluten Basics',
  ),
  QuizQuestion(
    id: 'q2',
    question: 'Which food is naturally gluten-free?',
    options: [
      'Regular wheat bread',
      'Barley soup',
      'Plain rice',
      'Wheat pasta',
    ],
    correctAnswerIndex: 2,
    explanation:
        'Plain rice is naturally gluten-free. Check additional ingredients and preparation methods when choosing food.',
    category: 'Gluten Basics',
  ),
  QuizQuestion(
    id: 'q3',
    question: 'Which grain should someone with coeliac disease avoid?',
    options: ['Barley', 'Rice', 'Corn', 'Quinoa'],
    correctAnswerIndex: 0,
    explanation:
        'Barley contains gluten and must be avoided by people following a gluten-free diet for coeliac disease.',
    category: 'Gluten Basics',
  ),
  QuizQuestion(
    id: 'q4',
    question: 'What is gluten?',
    options: [
      'A type of vitamin',
      'A protein found in certain grains',
      'A type of carbohydrate',
      'A natural food colouring',
    ],
    correctAnswerIndex: 1,
    explanation:
        'Gluten is a group of proteins found in grains such as wheat, barley and rye.',
    category: 'Gluten Basics',
  ),
  QuizQuestion(
    id: 'q5',
    question: 'Which of these grains is naturally gluten-free?',
    options: ['Rye', 'Barley', 'Millet', 'Wheat'],
    correctAnswerIndex: 2,
    explanation:
        'Millet is naturally gluten-free, although products should still be checked for possible contamination.',
    category: 'Gluten Basics',
  ),
  QuizQuestion(
    id: 'q6',
    question: 'What is coeliac disease?',
    options: [
      'An allergy to dairy products',
      'An autoimmune condition triggered by gluten',
      'An intolerance to sugar',
      'An infection caused by bacteria',
    ],
    correctAnswerIndex: 1,
    explanation:
        'Coeliac disease is an autoimmune condition in which eating gluten causes the immune system to damage the small intestine.',
    category: 'Gluten Basics',
  ),

  // GLUTEN-FREE FOOD CHOICES

  QuizQuestion(
    id: 'q7',
    question: 'Which of these is a suitable naturally gluten-free food?',
    options: [
      'Fresh apples',
      'Wheat crackers',
      'Regular barley bread',
      'Wheat noodles',
    ],
    correctAnswerIndex: 0,
    explanation:
        'Fresh apples are naturally gluten-free. Always consider added ingredients and preparation when choosing processed foods.',
    category: 'Food Choices',
  ),
  QuizQuestion(
    id: 'q8',
    question: 'Which flour is naturally gluten-free?',
    options: [
      'Wheat flour',
      'Barley flour',
      'Almond flour',
      'Rye flour',
    ],
    correctAnswerIndex: 2,
    explanation:
        'Almond flour is naturally gluten-free and can be used in some gluten-free baking recipes.',
    category: 'Food Choices',
  ),
  QuizQuestion(
    id: 'q9',
    question: 'Which pasta is a gluten-free alternative to regular wheat pasta?',
    options: [
      'Barley pasta',
      'Chickpea pasta',
      'Rye pasta',
      'Standard semolina pasta',
    ],
    correctAnswerIndex: 1,
    explanation:
        'Pasta made from chickpeas can be a gluten-free alternative. Check its packaging and ingredients.',
    category: 'Food Choices',
  ),
  QuizQuestion(
    id: 'q10',
    question: 'Which ingredient is commonly used in gluten-free baking?',
    options: [
      'Wheat flour',
      'Barley flour',
      'Rice flour',
      'Rye flour',
    ],
    correctAnswerIndex: 2,
    explanation:
        'Rice flour is commonly used in gluten-free baking as an alternative to wheat flour.',
    category: 'Food Choices',
  ),
  QuizQuestion(
    id: 'q11',
    question: 'Which of these foods is naturally gluten-free?',
    options: [
      'Plain eggs',
      'Wheat biscuits',
      'Barley bread',
      'Regular couscous',
    ],
    correctAnswerIndex: 0,
    explanation:
        'Plain eggs do not naturally contain gluten. Check any sauces or additional ingredients used in preparation.',
    category: 'Food Choices',
  ),
  QuizQuestion(
    id: 'q12',
    question: 'What should you check when buying gluten-free oats?',
    options: [
      'Their colour',
      'Whether they are specifically labelled gluten-free',
      'Their shape',
      'Whether they are sweetened',
    ],
    correctAnswerIndex: 1,
    explanation:
        'Oats can become contaminated with gluten during growing and processing. Choose oats specifically labelled gluten-free.',
    category: 'Food Choices',
  ),

  // READING FOOD LABELS

  QuizQuestion(
    id: 'q13',
    question: 'Why should you check food labels?',
    options: [
      'To check the price',
      'To find hidden sources of gluten',
      'To see the food colour',
      'To check the package size',
    ],
    correctAnswerIndex: 1,
    explanation:
        'Processed foods can contain gluten-containing ingredients. Read the ingredients and allergen information carefully.',
    category: 'Reading Labels',
  ),
  QuizQuestion(
    id: 'q14',
    question: 'Which ingredient is a source of gluten?',
    options: [
      'Corn starch',
      'Potato starch',
      'Wheat flour',
      'Rice flour',
    ],
    correctAnswerIndex: 2,
    explanation:
        'Wheat flour contains gluten and should be avoided by people following a gluten-free diet for coeliac disease.',
    category: 'Reading Labels',
  ),
  QuizQuestion(
    id: 'q15',
    question: 'What does a gluten-free label indicate under EU rules?',
    options: [
      'The food contains no ingredients at all',
      'The food contains no more than 20 mg/kg of gluten',
      'The food contains no carbohydrates',
      'The food contains no added sugar',
    ],
    correctAnswerIndex: 1,
    explanation:
        'Under EU rules, foods labelled gluten-free must contain no more than 20 mg of gluten per kg of food.',
    category: 'Reading Labels',
  ),
  QuizQuestion(
    id: 'q16',
    question: 'Which ingredient name should raise concern when checking a food label?',
    options: [
      'Wheat starch',
      'Olive oil',
      'Plain salt',
      'Fresh lemon juice',
    ],
    correctAnswerIndex: 0,
    explanation:
        'Wheat starch is derived from wheat. Check whether it is specially processed and whether the finished product is labelled gluten-free.',
    category: 'Reading Labels',
  ),
  QuizQuestion(
    id: 'q17',
    question: 'What should you do if a food label is unclear about gluten?',
    options: [
      'Assume it is safe',
      'Ignore the ingredients',
      'Check with the manufacturer or choose a clearly labelled alternative',
      'Eat a small amount to test it',
    ],
    correctAnswerIndex: 2,
    explanation:
        'If you cannot establish whether a product is suitable, check with the manufacturer or choose a clearly labelled gluten-free alternative.',
    category: 'Reading Labels',
  ),
  QuizQuestion(
    id: 'q18',
    question: 'Which grain-derived ingredient commonly contains gluten?',
    options: [
      'Malt made from barley',
      'Pure sunflower oil',
      'Plain table salt',
      'Fresh strawberries',
    ],
    correctAnswerIndex: 0,
    explanation:
        'Barley malt commonly contains gluten and should be avoided unless the product is specifically confirmed suitable.',
    category: 'Reading Labels',
  ),

  // FOOD SAFETY AND CROSS-CONTAMINATION

  QuizQuestion(
    id: 'q19',
    question: 'What is gluten cross-contamination?',
    options: [
      'Eating too quickly',
      'Mixing two gluten-free foods',
      'Gluten transferring to gluten-free food',
      'Freezing food for too long',
    ],
    correctAnswerIndex: 2,
    explanation:
        'Cross-contamination happens when gluten gets into gluten-free food, for example through crumbs on shared equipment.',
    category: 'Food Safety',
  ),
  QuizQuestion(
    id: 'q20',
    question: 'Why should separate toasters be used for gluten-free bread?',
    options: [
      'To make bread cook faster',
      'To prevent crumbs from contaminating the bread',
      'To improve the colour',
      'To reduce electricity use',
    ],
    correctAnswerIndex: 1,
    explanation:
        'A shared toaster can contain crumbs from regular bread, which may contaminate gluten-free bread.',
    category: 'Food Safety',
  ),
  QuizQuestion(
    id: 'q21',
    question: 'What should you do before preparing gluten-free food?',
    options: [
      'Use the same unwashed equipment',
      'Clean surfaces and utensils properly',
      'Add extra flour',
      'Leave crumbs on the counter',
    ],
    correctAnswerIndex: 1,
    explanation:
        'Cleaning preparation surfaces and utensils helps prevent gluten-containing crumbs and residue from contaminating food.',
    category: 'Food Safety',
  ),
  QuizQuestion(
    id: 'q22',
    question: 'Why can shared cooking water be a problem?',
    options: [
      'It makes food too cold',
      'It can transfer gluten from regular pasta',
      'It removes all nutrients',
      'It changes the food colour',
    ],
    correctAnswerIndex: 1,
    explanation:
        'Water used to cook regular wheat pasta can contain gluten and should not be reused for gluten-free pasta.',
    category: 'Food Safety',
  ),
  QuizQuestion(
    id: 'q23',
    question: 'What should you do when using butter shared with people eating regular bread?',
    options: [
      'Use a clean, separate container or utensil',
      'Remove the top layer',
      'Mix the butter thoroughly',
      'Ignore any crumbs',
    ],
    correctAnswerIndex: 0,
    explanation:
        'Bread crumbs can transfer gluten into shared butter. Using a separate container or clean utensil helps prevent contamination.',
    category: 'Food Safety',
  ),
  QuizQuestion(
    id: 'q24',
    question: 'What should you tell restaurant staff when ordering gluten-free food?',
    options: [
      'Nothing, as ingredients never change',
      'That you need to avoid gluten and prevent cross-contamination',
      'That you only dislike bread',
      'That you want extra seasoning',
    ],
    correctAnswerIndex: 1,
    explanation:
        'Clearly explain your dietary requirements and ask how the restaurant prevents cross-contamination.',
    category: 'Food Safety',
  ),

  // EVERYDAY GLUTEN-FREE KNOWLEDGE

  QuizQuestion(
    id: 'q25',
    question: 'Which of these drinks is naturally gluten-free?',
    options: [
      'Plain water',
      'Barley-based malt drink',
      'Beer made with barley',
      'Wheat-based malt drink',
    ],
    correctAnswerIndex: 0,
    explanation:
        'Plain water is naturally gluten-free. Some drinks made with barley or wheat contain gluten.',
    category: 'Everyday Knowledge',
  ),
  QuizQuestion(
    id: 'q26',
    question: 'Can sauces and gravies contain gluten?',
    options: [
      'No, never',
      'Yes, some use wheat flour as a thickener',
      'Only homemade sauces',
      'Only cold sauces',
    ],
    correctAnswerIndex: 1,
    explanation:
        'Some sauces and gravies contain wheat flour or other gluten-containing ingredients, so check the label.',
    category: 'Everyday Knowledge',
  ),
  QuizQuestion(
    id: 'q27',
    question: 'Which of these is a suitable gluten-free grain alternative?',
    options: [
      'Barley',
      'Rye',
      'Quinoa',
      'Wheat',
    ],
    correctAnswerIndex: 2,
    explanation:
        'Quinoa is naturally gluten-free and can be used in place of some gluten-containing grains.',
    category: 'Everyday Knowledge',
  ),
  QuizQuestion(
    id: 'q28',
    question: 'Why is it important to check food labels every time you shop?',
    options: [
      'Products and ingredients can change',
      'All packaging changes daily',
      'Prices determine gluten content',
      'Gluten disappears over time',
    ],
    correctAnswerIndex: 0,
    explanation:
        'Manufacturers can change ingredients or production processes, so checking labels regularly is important.',
    category: 'Everyday Knowledge',
  ),
  QuizQuestion(
    id: 'q29',
    question: 'Which statement about fresh fruit is correct?',
    options: [
      'All fruit contains gluten',
      'Fresh fruit is naturally gluten-free',
      'Only frozen fruit is gluten-free',
      'Fruit contains barley proteins',
    ],
    correctAnswerIndex: 1,
    explanation:
        'Fresh fruit is naturally gluten-free, although processed fruit products may contain additional ingredients.',
    category: 'Everyday Knowledge',
  ),
  QuizQuestion(
    id: 'q30',
    question: 'What is the best approach when choosing packaged food for a gluten-free diet?',
    options: [
      'Choose products based only on appearance',
      'Ignore allergen information',
      'Check ingredients and gluten-free labelling',
      'Assume expensive products are safe',
    ],
    correctAnswerIndex: 2,
    explanation:
        'Checking ingredients and gluten-free labelling helps you make informed choices about packaged foods.',
    category: 'Everyday Knowledge',
  ),
];
