class IhseSummaryChartModel {
  final int Score;
  final String CategoryName;

  IhseSummaryChartModel({required this.Score, required this.CategoryName});

  factory IhseSummaryChartModel.fromJson(Map<String, dynamic> json) {
    return IhseSummaryChartModel(
      Score: json['Score'],
      CategoryName: json['CategoryName'],
    );
  }
}
