class CurrencyModel {
  final String baseCurrency;
  final Map<String, double> rates;

  CurrencyModel({
    required this.baseCurrency,
    required this.rates,
  });

  factory CurrencyModel.fromJson(Map<String, dynamic> json) {
    final ratesData = json['rates'] as Map<String, dynamic>;

    final Map<String, double> convertedRates = {};

    ratesData.forEach((key, value) {
      convertedRates[key] = (value as num).toDouble();
    });

    return CurrencyModel(
      baseCurrency: json['base_code'] ?? json['base'] ?? '',
      rates: convertedRates,
    );
  }
}