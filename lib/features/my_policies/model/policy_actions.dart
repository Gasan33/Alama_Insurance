class PolicyAction {
  final String title;
  final String iconPath;

  PolicyAction({
    required this.title,
    required this.iconPath,
  });

  /// From JSON
  factory PolicyAction.fromJson(Map<String, dynamic> json) {
    return PolicyAction(
      title: json['title'],
      iconPath: json['iconPath'],
    );
  }

  /// To JSON
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'iconPath': iconPath,
    };
  }
}
