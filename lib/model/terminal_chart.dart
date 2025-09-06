class TerminalChartModel {
  final int Score;
  final String CategoryName;

  TerminalChartModel({required this.Score, required this.CategoryName});

  factory TerminalChartModel.fromJson(Map<String, dynamic> json) {
    return TerminalChartModel(
      Score: json['Score'],
      CategoryName: json['CategoryName'],
    );
  }
}
