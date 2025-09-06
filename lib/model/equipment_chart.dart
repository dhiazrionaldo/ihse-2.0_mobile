class EquipmentChartModel {
  String? ChartId;
  String? EquipmentName;
  int? TotalPart;
  int? TotalEquipment;
  int? EquipmentReady;
  int? TotalEQList;

  EquipmentChartModel({
    this.ChartId,
    this.EquipmentName,
    this.TotalPart,
    this.TotalEquipment,
    this.EquipmentReady,
    this.TotalEQList,
  });

  EquipmentChartModel.fromJson(Map<String, dynamic> json) {
    ChartId = json['ChartID'];
    EquipmentName = json['EquipmentName'];
    TotalPart = json['TotalPart'];
    TotalEquipment = json['TotalEquipment'];
    EquipmentReady = json['EquipmentReady'];
    TotalEQList = json['TotalEQList'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ChartID'] = ChartId;
    data['EquipmentName'] = EquipmentName;
    data['TotalPart'] = TotalPart;
    data['TotalEquipment'] = TotalEquipment;
    data['EquipmentReady'] = EquipmentReady;
    data['TotalEQList'] = TotalEQList;

    return data;
  }
}
