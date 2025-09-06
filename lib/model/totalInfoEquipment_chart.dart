class TotalInfoEquipmentModel {
  final String equipmentName;
  final String CategoryName;
  final double percentage;

  TotalInfoEquipmentModel({
    required this.equipmentName,
    required this.CategoryName,
    required this.percentage,
  });

  factory TotalInfoEquipmentModel.fromJson(Map<String, dynamic> json) {
    return TotalInfoEquipmentModel(
      equipmentName: json['EquipmentName'],
      CategoryName: json['CategoryName'],
      percentage: json['Percentage'].toDouble(),
    );
  }
}
