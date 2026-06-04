class TPricingCalculator {
  /// calculate price based on tax and shipping cost
  static double calculateTotalPrice(double productPrice, String location) {
    double taxRate = getTaxRateForLocation(location);
    double taxAmount = productPrice * taxRate;
    double shippingCost = getShippingCost(location);

    double totalPrice = productPrice + taxAmount + shippingCost;
    return totalPrice;
  }

  // calculate shipping cost
  static String calculateShippingCost(double productPrice, String location) {
    double shippingCost = getShippingCost(location);
    return shippingCost.toStringAsFixed(2);
  }

  // calculate tax amount
  static String calculateTax(double productPrice, String location) {
    double taxRate = getTaxRateForLocation(location);
    double taxAmount = productPrice * taxRate;
    return taxAmount.toStringAsFixed(2);
  }

  // get tax rate based on location
  static double getTaxRateForLocation(String location) {
    // lookup the tax rate for the given location from a tax rate database api
    // return the appropiate tax rate based on the location
    return 0.10;
  }

  // get shipping cost based on location
  static double getShippingCost(String location) {
    // lookup the shipping cost for the given location from a shipping cost database api
    // return the appropiate shipping cost based on the location
    return 5.00;
  }
}
