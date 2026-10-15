import 'package:flutter/cupertino.dart';
import '../../generated/l10n.dart';

String? validateField(
    {required BuildContext context,
    required String? value,
    required String message}) {
  if (value == null || value.isEmpty) {
    return message;
  }
  return null;
}

String? validatePassword(BuildContext context, String password) {
  final RegExp passwordRegex = RegExp(
      r'^(?=.*?[a-zA-Z])(?=.*?[0-9])(?=.*?[!@#$%^&*()-_=+{}|\\[\]:;<>/?]).{8,30}$');
  if (password.isEmpty) {
    return Localized.of(context).please_enter_a_password;
  }
  if (password.length < 8 || !passwordRegex.hasMatch(password)) {
    return Localized.of(context).password_must_be_at_least;
  }
  return null;
}

String? validateConfirmationPassword(
    BuildContext context, String? password, String? confirmPassword) {
  if (confirmPassword == null || confirmPassword.isEmpty) {
    return Localized.of(context).please_confirm_the_password;
  } else if (password != confirmPassword) {
    return Localized.of(context).passwords_do_not_match;
  }
  return null;
}

String? validateEmail(BuildContext context, String? value) {
  if (value == null || value.isEmpty) {
    return Localized.of(context).please_enter_an_email_address;
  }
  Pattern pattern =
      r'^[a-zA-Z0-9]+([._%+-]?[a-zA-Z0-9])*@[a-zA-Z0-9-]+(\.[a-zA-Z]{2,})+$';
  RegExp regex = RegExp(pattern as String);
  if (!regex.hasMatch(value)) {
    return Localized.of(context).please_enter_a_valid_email_address;
  }
  return null;
}

String? validateName(BuildContext context, String? value) {
  if (value == null || value.isEmpty) {
    return Localized.of(context).please_enter_a_first_and_last_name;
  }
  Pattern pattern = r"^[a-zA-ZÀ-ÿ\s\'-]+$";
  RegExp regex = RegExp(pattern as String);
  if (!regex.hasMatch(value)) {
    return Localized.of(context).name_can_only_contain_alphabetic_characters;
  }
  return null;
}

String? validateZipCode(BuildContext context, String? value) {
  if (value == null || value.isEmpty) {
    return Localized.of(context).please_enter_a_zip_code;
  }

  Pattern pattern =
      r'^\d{4,10}$'; // Adjust the pattern based on the ZIP code format you need
  RegExp regex = RegExp(pattern as String);
  if (!regex.hasMatch(value)) {
    return Localized.of(context).please_enter_a_valid_zip_code;
  }
  return null;
}

String? validatePhoneNumber(String? value, String countryCode) {
  if (value == null || value.isEmpty) {
    return 'Ce champ est obligatoire';
  }

  // Remove all non-digit characters for validation
  String cleanNumber = value.replaceAll(RegExp(r'\D'), '');

  switch (countryCode) {
    // North America
    case '1': // US/Canada
      return validateUSCanadaPhoneNumber(cleanNumber);

    // Europe
    case '33': // France
      return validateFrenchPhoneNumber(cleanNumber);
    case '44': // United Kingdom
      return validateUKPhoneNumber(cleanNumber);
    case '49': // Germany
      return validateGermanPhoneNumber(cleanNumber);
    case '39': // Italy
      return validateItalianPhoneNumber(cleanNumber);
    case '34': // Spain
      return validateSpanishPhoneNumber(cleanNumber);
    case '31': // Netherlands
      return validateDutchPhoneNumber(cleanNumber);
    case '32': // Belgium
      return validateBelgianPhoneNumber(cleanNumber);
    case '41': // Switzerland
      return validateSwissPhoneNumber(cleanNumber);
    case '43': // Austria
      return validateAustrianPhoneNumber(cleanNumber);
    case '45': // Denmark
      return validateDanishPhoneNumber(cleanNumber);
    case '46': // Sweden
      return validateSwedishPhoneNumber(cleanNumber);
    case '47': // Norway
      return validateNorwegianPhoneNumber(cleanNumber);
    case '48': // Poland
      return validatePolishPhoneNumber(cleanNumber);
    case '351': // Portugal
      return validatePortuguesePhoneNumber(cleanNumber);
    case '420': // Czech Republic
      return validateCzechPhoneNumber(cleanNumber);
    case '421': // Slovakia
      return validateSlovakPhoneNumber(cleanNumber);
    case '36': // Hungary
      return validateHungarianPhoneNumber(cleanNumber);
    case '358': // Finland
      return validateFinnishPhoneNumber(cleanNumber);
    case '372': // Estonia
      return validateEstonianPhoneNumber(cleanNumber);
    case '371': // Latvia
      return validateLatvianPhoneNumber(cleanNumber);
    case '370': // Lithuania
      return validateLithuanianPhoneNumber(cleanNumber);

    // Asia-Pacific
    case '81': // Japan
      return validateJapanesePhoneNumber(cleanNumber);
    case '82': // South Korea
      return validateKoreanPhoneNumber(cleanNumber);
    case '86': // China
      return validateChinesePhoneNumber(cleanNumber);
    case '91': // India
      return validateIndianPhoneNumber(cleanNumber);
    case '61': // Australia
      return validateAustralianPhoneNumber(cleanNumber);
    case '64': // New Zealand
      return validateNewZealandPhoneNumber(cleanNumber);
    case '65': // Singapore
      return validateSingaporePhoneNumber(cleanNumber);
    case '60': // Malaysia
      return validateMalaysianPhoneNumber(cleanNumber);
    case '66': // Thailand
      return validateThaiPhoneNumber(cleanNumber);
    case '62': // Indonesia
      return validateIndonesianPhoneNumber(cleanNumber);
    case '63': // Philippines
      return validatePhilippinesPhoneNumber(cleanNumber);
    case '84': // Vietnam
      return validateVietnamesePhoneNumber(cleanNumber);
    case '92': // Pakistan
      return validatePakistaniPhoneNumber(cleanNumber);
    case '880': // Bangladesh
      return validateBangladeshiPhoneNumber(cleanNumber);
    case '94': // Sri Lanka
      return validateSriLankanPhoneNumber(cleanNumber);

    // Middle East & Africa
    case '971': // UAE
      return validateUAEPhoneNumber(cleanNumber);
    case '966': // Saudi Arabia
      return validateSaudiPhoneNumber(cleanNumber);
    case '965': // Kuwait
      return validateKuwaitPhoneNumber(cleanNumber);
    case '974': // Qatar
      return validateQatarPhoneNumber(cleanNumber);
    case '973': // Bahrain
      return validateBahrainPhoneNumber(cleanNumber);
    case '968': // Oman
      return validateOmanPhoneNumber(cleanNumber);
    case '962': // Jordan
      return validateJordanianPhoneNumber(cleanNumber);
    case '961': // Lebanon
      return validateLebanesePhoneNumber(cleanNumber);
    case '972': // Israel
      return validateIsraeliPhoneNumber(cleanNumber);
    case '90': // Turkey
      return validateTurkishPhoneNumber(cleanNumber);
    case '98': // Iran
      return validateIranianPhoneNumber(cleanNumber);
    case '20': // Egypt
      return validateEgyptianPhoneNumber(cleanNumber);
    case '27': // South Africa
      return validateSouthAfricanPhoneNumber(cleanNumber);
    case '234': // Nigeria
      return validateNigerianPhoneNumber(cleanNumber);
    case '254': // Kenya
      return validateKenyanPhoneNumber(cleanNumber);
    case '233': // Ghana
      return validateGhanaianPhoneNumber(cleanNumber);
    case '212': // Morocco
      return validateMoroccanPhoneNumber(cleanNumber);
    case '216': // Tunisia
      return validateTunisianPhoneNumber(cleanNumber);
    case '213': // Algeria
      return validateAlgerianPhoneNumber(cleanNumber);

    // Latin America
    case '52': // Mexico
      return validateMexicanPhoneNumber(cleanNumber);
    case '55': // Brazil
      return validateBrazilianPhoneNumber(cleanNumber);
    case '54': // Argentina
      return validateArgentinePhoneNumber(cleanNumber);
    case '56': // Chile
      return validateChileanPhoneNumber(cleanNumber);
    case '57': // Colombia
      return validateColombianPhoneNumber(cleanNumber);
    case '51': // Peru
      return validatePeruvianPhoneNumber(cleanNumber);
    case '58': // Venezuela
      return validateVenezuelanPhoneNumber(cleanNumber);
    case '593': // Ecuador
      return validateEcuadorianPhoneNumber(cleanNumber);
    case '598': // Uruguay
      return validateUruguayanPhoneNumber(cleanNumber);
    case '595': // Paraguay
      return validateParaguayanPhoneNumber(cleanNumber);
    case '591': // Bolivia
      return validateBolivianPhoneNumber(cleanNumber);

    // Oceania
    case '679': // Fiji
      return validateFijianPhoneNumber(cleanNumber);
    case '685': // Samoa
      return validateSamoanPhoneNumber(cleanNumber);
    case '676': // Tonga
      return validateTonganPhoneNumber(cleanNumber);

    // Default case for unknown country codes
    default:
      return validateGenericPhoneNumber(cleanNumber);
  }
}

// North America
String? validateUSCanadaPhoneNumber(String number) {
  if (number.length != 10) {
    return 'Le numéro de téléphone doit comporter 10 chiffres.';
  }
  if (!RegExp(r'^[2-9]\d{9}$').hasMatch(number)) {
    return 'Format de numéro US/Canada non valide.';
  }
  return null;
}

// Europe
String? validateFrenchPhoneNumber(String number) {
  if (number.length != 10) {
    return 'Le numéro français doit comporter 10 chiffres';
  }
  if (!RegExp(r'^0[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro français invalide';
  }
  return null;
}

String? validateUKPhoneNumber(String number) {
  if (number.length < 10 || number.length > 11) {
    return 'Le numéro britannique doit comporter 10 à 11 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8,9}$').hasMatch(number)) {
    return 'Format de numéro britannique invalide';
  }
  return null;
}

String? validateGermanPhoneNumber(String number) {
  if (number.length < 10 || number.length > 12) {
    return 'Le numéro allemand doit comporter 10 à 12 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{9,11}$').hasMatch(number)) {
    return 'Format de numéro allemand invalide';
  }
  return null;
}

String? validateItalianPhoneNumber(String number) {
  if (number.length < 9 || number.length > 11) {
    return 'Le numéro italien doit comporter 9 à 11 chiffres';
  }
  if (!RegExp(r'^[0-9]\d{8,10}$').hasMatch(number)) {
    return 'Format de numéro italien invalide';
  }
  return null;
}

String? validateSpanishPhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro espagnol doit comporter 9 chiffres';
  }
  if (!RegExp(r'^[6-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro espagnol invalide';
  }
  return null;
}

String? validateDutchPhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro néerlandais doit comporter 9 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro néerlandais invalide';
  }
  return null;
}

String? validateBelgianPhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro belge doit comporter 9 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro belge invalide';
  }
  return null;
}

String? validateSwissPhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro suisse doit comporter 9 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro suisse invalide';
  }
  return null;
}

String? validateAustrianPhoneNumber(String number) {
  if (number.length < 10 || number.length > 13) {
    return 'Le numéro autrichien doit comporter 10 à 13 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{9,12}$').hasMatch(number)) {
    return 'Format de numéro autrichien invalide';
  }
  return null;
}

String? validateDanishPhoneNumber(String number) {
  if (number.length != 8) {
    return 'Le numéro danois doit comporter 8 chiffres';
  }
  if (!RegExp(r'^[2-9]\d{7}$').hasMatch(number)) {
    return 'Format de numéro danois invalide';
  }
  return null;
}

String? validateSwedishPhoneNumber(String number) {
  if (number.length < 9 || number.length > 10) {
    return 'Le numéro suédois doit comporter 9 à 10 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8,9}$').hasMatch(number)) {
    return 'Format de numéro suédois invalide';
  }
  return null;
}

String? validateNorwegianPhoneNumber(String number) {
  if (number.length != 8) {
    return 'Le numéro norvégien doit comporter 8 chiffres';
  }
  if (!RegExp(r'^[2-9]\d{7}$').hasMatch(number)) {
    return 'Format de numéro norvégien invalide';
  }
  return null;
}

String? validatePolishPhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro polonais doit comporter 9 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro polonais invalide';
  }
  return null;
}

String? validatePortuguesePhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro portugais doit comporter 9 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro portugais invalide';
  }
  return null;
}

String? validateCzechPhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro tchèque doit comporter 9 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro tchèque invalide';
  }
  return null;
}

String? validateSlovakPhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro slovaque doit comporter 9 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro slovaque invalide';
  }
  return null;
}

String? validateHungarianPhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro hongrois doit comporter 9 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro hongrois invalide';
  }
  return null;
}

String? validateFinnishPhoneNumber(String number) {
  if (number.length < 8 || number.length > 12) {
    return 'Le numéro finlandais doit comporter 8 à 12 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{7,11}$').hasMatch(number)) {
    return 'Format de numéro finlandais invalide';
  }
  return null;
}

String? validateEstonianPhoneNumber(String number) {
  if (number.length < 7 || number.length > 8) {
    return 'Le numéro estonien doit comporter 7 à 8 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{6,7}$').hasMatch(number)) {
    return 'Format de numéro estonien invalide';
  }
  return null;
}

String? validateLatvianPhoneNumber(String number) {
  if (number.length != 8) {
    return 'Le numéro letton doit comporter 8 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{7}$').hasMatch(number)) {
    return 'Format de numéro letton invalide';
  }
  return null;
}

String? validateLithuanianPhoneNumber(String number) {
  if (number.length != 8) {
    return 'Le numéro lituanien doit comporter 8 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{7}$').hasMatch(number)) {
    return 'Format de numéro lituanien invalide';
  }
  return null;
}

// Asia-Pacific
String? validateJapanesePhoneNumber(String number) {
  if (number.length < 10 || number.length > 11) {
    return 'Le numéro japonais doit comporter 10 à 11 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{9,10}$').hasMatch(number)) {
    return 'Format de numéro japonais invalide';
  }
  return null;
}

String? validateKoreanPhoneNumber(String number) {
  if (number.length < 10 || number.length > 11) {
    return 'Le numéro coréen doit comporter 10 à 11 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{9,10}$').hasMatch(number)) {
    return 'Format de numéro coréen invalide';
  }
  return null;
}

String? validateChinesePhoneNumber(String number) {
  if (number.length != 11) {
    return 'Le numéro chinois doit comporter 11 chiffres';
  }
  if (!RegExp(r'^1[3-9]\d{9}$').hasMatch(number)) {
    return 'Format de numéro chinois invalide';
  }
  return null;
}

String? validateIndianPhoneNumber(String number) {
  if (number.length != 10) {
    return 'Le numéro indien doit comporter 10 chiffres';
  }
  if (!RegExp(r'^[6-9]\d{9}$').hasMatch(number)) {
    return 'Format de numéro indien invalide';
  }
  return null;
}

String? validateAustralianPhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro australien doit comporter 9 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro australien invalide';
  }
  return null;
}

String? validateNewZealandPhoneNumber(String number) {
  if (number.length < 8 || number.length > 10) {
    return 'Le numéro néo-zélandais doit comporter 8 à 10 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{7,9}$').hasMatch(number)) {
    return 'Format de numéro néo-zélandais invalide';
  }
  return null;
}

String? validateSingaporePhoneNumber(String number) {
  if (number.length != 8) {
    return 'Le numéro de téléphone de Singapour doit contenir 8 chiffres';
  }
  if (!RegExp(r'^[6-9]\d{7}$').hasMatch(number)) {
    return 'Format de numéro de téléphone de Singapour invalide';
  }
  return null;
}

String? validateMalaysianPhoneNumber(String number) {
  if (number.length < 9 || number.length > 10) {
    return 'Le numéro de téléphone malaisien doit contenir 9 à 10 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8,9}$').hasMatch(number)) {
    return 'Format de numéro de téléphone malaisien invalide';
  }
  return null;
}

String? validateThaiPhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro de téléphone thaïlandais doit contenir 9 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro de téléphone thaïlandais invalide';
  }
  return null;
}

String? validateIndonesianPhoneNumber(String number) {
  if (number.length < 10 || number.length > 13) {
    return 'Le numéro de téléphone indonésien doit contenir entre 10 et 13 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{9,12}$').hasMatch(number)) {
    return 'Format de numéro de téléphone indonésien invalide';
  }
  return null;
}

String? validatePhilippinesPhoneNumber(String number) {
  if (number.length != 10) {
    return 'Le numéro de téléphone philippin doit contenir 10 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{9}$').hasMatch(number)) {
    return 'Format de numéro de téléphone philippin invalide';
  }
  return null;
}

String? validateVietnamesePhoneNumber(String number) {
  if (number.length < 9 || number.length > 10) {
    return 'Le numéro de téléphone vietnamien doit contenir 9 à 10 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8,9}$').hasMatch(number)) {
    return 'Format de numéro de téléphone vietnamien invalide';
  }
  return null;
}

String? validatePakistaniPhoneNumber(String number) {
  if (number.length != 10) {
    return 'Le numéro de téléphone pakistanais doit contenir 10 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{9}$').hasMatch(number)) {
    return 'Format de numéro de téléphone pakistanais invalide';
  }
  return null;
}

String? validateBangladeshiPhoneNumber(String number) {
  if (number.length != 10) {
    return 'Le numéro de téléphone bangladais doit contenir 10 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{9}$').hasMatch(number)) {
    return 'Format de numéro de téléphone bangladais invalide';
  }
  return null;
}

String? validateSriLankanPhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro de téléphone sri-lankais doit contenir 9 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro de téléphone sri-lankais invalide';
  }
  return null;
}

// Middle East & Africa
String? validateUAEPhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro de téléphone des Émirats arabes unis doit contenir 9 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro de téléphone des Émirats arabes unis invalide';
  }
  return null;
}

String? validateSaudiPhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro de téléphone saoudien doit contenir 9 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro de téléphone saoudien invalide';
  }
  return null;
}

String? validateKuwaitPhoneNumber(String number) {
  if (number.length != 8) {
    return 'Le numéro de téléphone du Koweït doit contenir 8 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{7}$').hasMatch(number)) {
    return 'Format de numéro de téléphone du Koweït invalide';
  }
  return null;
}

String? validateQatarPhoneNumber(String number) {
  if (number.length != 8) {
    return 'Le numéro de téléphone du Qatar doit contenir 8 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{7}$').hasMatch(number)) {
    return 'Format de numéro de téléphone du Qatar invalide';
  }
  return null;
}

String? validateBahrainPhoneNumber(String number) {
  if (number.length != 8) {
    return 'Le numéro de téléphone de Bahreïn doit contenir 8 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{7}$').hasMatch(number)) {
    return 'Format de numéro de téléphone de Bahreïn invalide';
  }
  return null;
}

String? validateOmanPhoneNumber(String number) {
  if (number.length != 8) {
    return 'Le numéro de téléphone d’Oman doit contenir 8 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{7}$').hasMatch(number)) {
    return 'Format de numéro de téléphone d’Oman invalide';
  }
  return null;
}

String? validateJordanianPhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro de téléphone jordanien doit contenir 9 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro de téléphone jordanien invalide';
  }
  return null;
}

String? validateLebanesePhoneNumber(String number) {
  if (number.length != 8) {
    return 'Le numéro de téléphone libanais doit contenir 8 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{7}$').hasMatch(number)) {
    return 'Format de numéro de téléphone libanais invalide';
  }
  return null;
}

String? validateIsraeliPhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro de téléphone israélien doit contenir 9 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro de téléphone israélien invalide';
  }
  return null;
}

String? validateTurkishPhoneNumber(String number) {
  if (number.length != 10) {
    return 'Le numéro de téléphone turc doit contenir 10 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{9}$').hasMatch(number)) {
    return 'Format de numéro de téléphone turc invalide';
  }
  return null;
}

String? validateIranianPhoneNumber(String number) {
  if (number.length != 10) {
    return 'Le numéro de téléphone iranien doit contenir 10 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{9}$').hasMatch(number)) {
    return 'Format de numéro de téléphone iranien invalide';
  }
  return null;
}

String? validateEgyptianPhoneNumber(String number) {
  if (number.length != 10) {
    return 'Le numéro de téléphone égyptien doit contenir 10 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{9}$').hasMatch(number)) {
    return 'Format de numéro de téléphone égyptien invalide';
  }
  return null;
}

String? validateSouthAfricanPhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro de téléphone sud-africain doit contenir 9 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro de téléphone sud-africain invalide';
  }
  return null;
}

String? validateNigerianPhoneNumber(String number) {
  if (number.length != 11) {
    return 'Le numéro de téléphone nigérian doit contenir 11 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{10}$').hasMatch(number)) {
    return 'Format de numéro de téléphone nigérian invalide';
  }
  return null;
}

String? validateKenyanPhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro de téléphone kényan doit contenir 9 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro de téléphone kényan invalide';
  }
  return null;
}

String? validateGhanaianPhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro de téléphone ghanéen doit contenir 9 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro de téléphone ghanéen invalide';
  }
  return null;
}

String? validateMoroccanPhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro de téléphone marocain doit contenir 9 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro de téléphone marocain invalide';
  }
  return null;
}

String? validateTunisianPhoneNumber(String number) {
  if (number.length != 8) {
    return 'Le numéro de téléphone tunisien doit contenir 8 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{7}$').hasMatch(number)) {
    return 'Format de numéro de téléphone tunisien invalide';
  }
  return null;
}

String? validateAlgerianPhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro de téléphone algérien doit contenir 9 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro de téléphone algérien invalide';
  }
  return null;
}

// Latin America
String? validateMexicanPhoneNumber(String number) {
  if (number.length != 10) {
    return 'Le numéro de téléphone mexicain doit contenir 10 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{9}$').hasMatch(number)) {
    return 'Format de numéro de téléphone mexicain invalide';
  }
  return null;
}

String? validateBrazilianPhoneNumber(String number) {
  if (number.length != 11) {
    return 'Le numéro de téléphone brésilien doit contenir 11 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{10}$').hasMatch(number)) {
    return 'Format de numéro de téléphone brésilien invalide';
  }
  return null;
}

String? validateArgentinePhoneNumber(String number) {
  if (number.length < 10 || number.length > 11) {
    return 'Le numéro de téléphone argentin doit contenir entre 10 et 11 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{9,10}$').hasMatch(number)) {
    return 'Format de numéro de téléphone argentin invalide';
  }
  return null;
}

String? validateChileanPhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro de téléphone chilien doit contenir 9 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro de téléphone chilien invalide';
  }
  return null;
}

String? validateColombianPhoneNumber(String number) {
  if (number.length != 10) {
    return 'Le numéro de téléphone colombien doit contenir 10 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{9}$').hasMatch(number)) {
    return 'Format de numéro de téléphone colombien invalide';
  }
  return null;
}

String? validatePeruvianPhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro de téléphone péruvien doit contenir 9 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro de téléphone péruvien invalide';
  }
  return null;
}

String? validateVenezuelanPhoneNumber(String number) {
  if (number.length != 10) {
    return 'Le numéro de téléphone vénézuélien doit contenir 10 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{9}$').hasMatch(number)) {
    return 'Format de numéro de téléphone vénézuélien invalide';
  }
  return null;
}

String? validateEcuadorianPhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro de téléphone équatorien doit contenir 9 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro de téléphone équatorien invalide';
  }
  return null;
}

String? validateUruguayanPhoneNumber(String number) {
  if (number.length != 8) {
    return 'Le numéro de téléphone uruguayen doit contenir 8 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{7}$').hasMatch(number)) {
    return 'Format de numéro de téléphone uruguayen invalide';
  }
  return null;
}

String? validateParaguayanPhoneNumber(String number) {
  if (number.length != 9) {
    return 'Le numéro de téléphone paraguayen doit contenir 9 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{8}$').hasMatch(number)) {
    return 'Format de numéro de téléphone paraguayen invalide';
  }
  return null;
}

String? validateBolivianPhoneNumber(String number) {
  if (number.length != 8) {
    return 'Le numéro de téléphone bolivien doit contenir 8 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{7}$').hasMatch(number)) {
    return 'Format de numéro de téléphone bolivien invalide';
  }
  return null;
}

// Océanie
String? validateFijianPhoneNumber(String number) {
  if (number.length != 7) {
    return 'Le numéro de téléphone fidjien doit contenir 7 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{6}$').hasMatch(number)) {
    return 'Format de numéro de téléphone fidjien invalide';
  }
  return null;
}

String? validateSamoanPhoneNumber(String number) {
  if (number.length < 5 || number.length > 7) {
    return 'Le numéro de téléphone samoan doit contenir entre 5 et 7 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{4,6}$').hasMatch(number)) {
    return 'Format de numéro de téléphone samoan invalide';
  }
  return null;
}

String? validateTonganPhoneNumber(String number) {
  if (number.length < 5 || number.length > 7) {
    return 'Le numéro de téléphone tongien doit contenir entre 5 et 7 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{4,6}$').hasMatch(number)) {
    return 'Format de numéro de téléphone tongien invalide';
  }
  return null;
}

// Validation générique pour codes pays inconnus
String? validateGenericPhoneNumber(String number) {
  if (number.length < 7 || number.length > 15) {
    return 'Le numéro de téléphone doit contenir entre 7 et 15 chiffres';
  }
  if (!RegExp(r'^[1-9]\d{6,14}$').hasMatch(number)) {
    return 'Format de numéro de téléphone invalide';
  }
  return null;
}
