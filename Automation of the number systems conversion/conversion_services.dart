class ConversionService {
  /// Convert any number between bases 2-36
  static String convert(String value, int fromBase, int toBase) {
    if (fromBase == toBase) return value;
    
    // Handle negative numbers
    bool isNegative = value.startsWith('-');
    if (isNegative) value = value.substring(1);
    
    // Convert to decimal first
    BigInt decimalValue = _toDecimal(value, fromBase);
    
    // Convert from decimal to target base
    String result = _fromDecimal(decimalValue, toBase);
    
    return isNegative ? '-$result' : result;
  }
  
  /// Convert to decimal (base 10)
  static BigInt _toDecimal(String value, int fromBase) {
    return BigInt.parse(value, radix: fromBase);
  }
  
  /// Convert from decimal to any base
  static String _fromDecimal(BigInt decimalValue, int toBase) {
    if (decimalValue == BigInt.zero) return "0";
    
    String result = "";
    BigInt number = decimalValue.abs();
    const String digits = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ";
    
    while (number > BigInt.zero) {
      int remainder = (number % BigInt.from(toBase)).toInt();
      result = digits[remainder] + result;
      number = number ~/ BigInt.from(toBase);
    }
    
    return result;
  }
  
  /// Validate input for specific base
  static bool isValidInput(String input, int base) {
    if (input.isEmpty) return false;
    
    // Check for negative sign
    if (input.startsWith('-')) {
      input = input.substring(1);
    }
    
    // Check each character is valid for the base
    const String validDigits = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ";
    final validChars = validDigits.substring(0, base);
    
    for (int i = 0; i < input.length; i++) {
      if (!validChars.contains(input[i].toUpperCase())) {
        return false;
      }
    }
    
    return true;
  }
  
  /// Get all conversions at once
  static Map<String, String> getAllConversions(String value, int fromBase) {
    try {
      if (!isValidInput(value, fromBase)) {
        throw FormatException("Invalid input for base $fromBase");
      }
      
      return {
        'Decimal': convert(value, fromBase, 10),
        'Binary': convert(value, fromBase, 2),
        'Octal': convert(value, fromBase, 8),
        'Hexadecimal': convert(value, fromBase, 16),
      };
    } catch (e) {
      return {
        'Decimal': 'Error',
        'Binary': 'Error',
        'Octal': 'Error',
        'Hexadecimal': 'Error',
      };
    }
  }
}