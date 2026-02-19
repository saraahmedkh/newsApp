class CategoryModels {
  String id;
  String label;
  String image;

  CategoryModels({required this.id, required this.label, required this.image});

  static List<CategoryModels> getCategoies() {
    return [
      CategoryModels(
        id: "general",
        label: "General",
        image: "assets/images/general.png",
      ),
      CategoryModels(
        id: "business",
        label: "Business",
        image: "assets/images/business.png",
      ),
      CategoryModels(
        id: "sports",
        label: "Sport",
        image: "assets/images/sports.png",
      ),
      CategoryModels(
        id: "technology",
        label: "Technology",
        image: "assets/images/technology.png",
      ),
      CategoryModels(
        id: "entertainment",
        label: "Entertainment",
        image: "assets/images/entertainment.png",
      ),
      CategoryModels(
        id: "health",
        label: "Health",
        image: "assets/images/health.png",
      ),
      CategoryModels(
        id: "science",
        label: "Science",
        image: "assets/images/science.png",
      ),

    ];
  }
}
