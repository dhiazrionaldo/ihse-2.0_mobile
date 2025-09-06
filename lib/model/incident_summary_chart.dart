class IncidentSummaryModel {
  String? Terminal;
  String? InProgress;
  String? Closed;
  String? Total;

  IncidentSummaryModel({
    this.Terminal,
    this.InProgress,
    this.Closed,
    this.Total,
  });

  IncidentSummaryModel.fromJson(Map<String, dynamic> json) {
    Terminal = json['Terminal'];
    InProgress = json['InProgress'];
    Closed = json['Closed'];
    Total = json['Total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Terminal'] = Terminal;
    data['InProgress'] = InProgress;
    data['Closed'] = Closed;
    data['Total'] = Total;

    return data;
  }
}
