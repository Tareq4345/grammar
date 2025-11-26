class CategoryModel {
  final String title;
  final String description;
  final String? image;

  CategoryModel({
    required this.title,
    required this.description,
     this.image,
  });
}

final List<CategoryModel> categoryList = [
  CategoryModel(
    title: "Noun",
    description: "Check your understanding of nouns",
    // image: "assets/images/noun.png",
  ),
  CategoryModel(
    title: "Pronoun",
    description: "Identify and use pronouns correctly",
    // image: "assets/images/pronoun.png",
  ),
  CategoryModel(
    title: "Verb",
    description: "Learn action and linking verbs",
    // image: "assets/images/verb.png",
  ),
  CategoryModel(
    title: "Adjective",
    description: "Understand descriptive words",
    // image: "assets/images/adjective.png",
  ),
  CategoryModel(
    title: "Adverb",
    description: "Master how adverbs modify",
    // image: "assets/images/adverb.png",
  ),
  CategoryModel(
    title: "Preposition",
    description: "Learn preposition usage",
    // image: "assets/images/preposition.png",
  ),
  CategoryModel(
    title: "Conjunction",
    description: "Practice joining words & phrases",
    // image: "assets/images/conjunction.png",
  ),
  CategoryModel(
    title: "Interjection",
    description: "Understand expressions & emotions",
    // image: "assets/images/interjection.png",
  ),
  CategoryModel(
    title: "Article",
    description: "Learn a, an, and the correctly",
    image: "assets/images/article.png",
  ),
  CategoryModel(
    title: "Tense",
    description: "Master past, present, and future",
    // image: "assets/images/tense.png",
  ),
];
