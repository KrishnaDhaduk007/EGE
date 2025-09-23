class FilterOption {
  final String title;
  final String subtitle;
  final String image;
  final bool selected;

  FilterOption({
    required this.title,
    required this.subtitle,
    required this.image,
    this.selected = false,
  });
}