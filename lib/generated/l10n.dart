// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class Localized {
  Localized();

  static Localized? _current;

  static Localized get current {
    assert(
      _current != null,
      'No instance of Localized was loaded. Try to initialize the Localized delegate before accessing Localized.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<Localized> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = Localized();
      Localized._current = instance;

      return instance;
    });
  }

  static Localized of(BuildContext context) {
    final instance = Localized.maybeOf(context);
    assert(
      instance != null,
      'No instance of Localized present in the widget tree. Did you add Localized.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static Localized? maybeOf(BuildContext context) {
    return Localizations.of<Localized>(context, Localized);
  }

  /// `English`
  String get language {
    return Intl.message(
      'English',
      name: 'language',
      desc: 'The current Language',
      args: [],
    );
  }

  /// `Streamline your operation`
  String get streamline_your_operation {
    return Intl.message(
      'Streamline your operation',
      name: 'streamline_your_operation',
      desc: '',
      args: [],
    );
  }

  /// `KEEP YOUR`
  String get splash_before {
    return Intl.message('KEEP YOUR', name: 'splash_before', desc: '', args: []);
  }

  /// `AT YOUR FINGERTIPS`
  String get splash_after {
    return Intl.message(
      'AT YOUR FINGERTIPS',
      name: 'splash_after',
      desc: '',
      args: [],
    );
  }

  /// `Login to your Servini account`
  String get login_screen_title {
    return Intl.message(
      'Login to your Servini account',
      name: 'login_screen_title',
      desc: '',
      args: [],
    );
  }

  /// `Enter your credentials to access your account`
  String get login_enter_credential {
    return Intl.message(
      'Enter your credentials to access your account',
      name: 'login_enter_credential',
      desc: '',
      args: [],
    );
  }

  /// `Continue with Apple`
  String get apple_login {
    return Intl.message(
      'Continue with Apple',
      name: 'apple_login',
      desc: '',
      args: [],
    );
  }

  /// `Continue with Google`
  String get google_login {
    return Intl.message(
      'Continue with Google',
      name: 'google_login',
      desc: '',
      args: [],
    );
  }

  /// `Continue with Facebook`
  String get facebook_login {
    return Intl.message(
      'Continue with Facebook',
      name: 'facebook_login',
      desc: '',
      args: [],
    );
  }

  /// `Continue with Email`
  String get email_login {
    return Intl.message(
      'Continue with Email',
      name: 'email_login',
      desc: '',
      args: [],
    );
  }

  /// `OR`
  String get or {
    return Intl.message('OR', name: 'or', desc: '', args: []);
  }

  /// `Don't have an account? `
  String get dont_have_account {
    return Intl.message(
      'Don\'t have an account? ',
      name: 'dont_have_account',
      desc: '',
      args: [],
    );
  }

  /// `Create one easily`
  String get create_account {
    return Intl.message(
      'Create one easily',
      name: 'create_account',
      desc: '',
      args: [],
    );
  }

  /// `By continuing, you agree to our Privacy Policy and our Terms of Use.`
  String get privacy_terms {
    return Intl.message(
      'By continuing, you agree to our Privacy Policy and our Terms of Use.',
      name: 'privacy_terms',
      desc: '',
      args: [],
    );
  }

  /// `Centralize your {place}`
  String centralize_text(Object place) {
    return Intl.message(
      'Centralize your $place',
      name: 'centralize_text',
      desc: 'Text encouraging users to centralize their business type',
      args: [place],
    );
  }

  /// `Manage all your reservations, orders, and payments in one place.\nSimplify your daily operations and keep your business at your fingertips.`
  String get centralize_description {
    return Intl.message(
      'Manage all your reservations, orders, and payments in one place.\nSimplify your daily operations and keep your business at your fingertips.',
      name: 'centralize_description',
      desc: 'Description text under the centralize business headline',
      args: [],
    );
  }

  /// `Login with Email`
  String get login_with_email {
    return Intl.message(
      'Login with Email',
      name: 'login_with_email',
      desc: '',
      args: [],
    );
  }

  /// `Email Address`
  String get email_address {
    return Intl.message(
      'Email Address',
      name: 'email_address',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Forgot Password?`
  String get forgot_password {
    return Intl.message(
      'Forgot Password?',
      name: 'forgot_password',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login {
    return Intl.message('Login', name: 'login', desc: '', args: []);
  }

  /// `Sign up here`
  String get sign_up_here {
    return Intl.message(
      'Sign up here',
      name: 'sign_up_here',
      desc: '',
      args: [],
    );
  }

  /// `Or login with`
  String get or_login_with {
    return Intl.message(
      'Or login with',
      name: 'or_login_with',
      desc: '',
      args: [],
    );
  }

  /// `Create your Servini account`
  String get sign_up_screen_title {
    return Intl.message(
      'Create your Servini account',
      name: 'sign_up_screen_title',
      desc: '',
      args: [],
    );
  }

  /// `Sign up with Google`
  String get signup_google {
    return Intl.message(
      'Sign up with Google',
      name: 'signup_google',
      desc: '',
      args: [],
    );
  }

  /// `Sign up with Apple`
  String get signup_apple {
    return Intl.message(
      'Sign up with Apple',
      name: 'signup_apple',
      desc: '',
      args: [],
    );
  }

  /// `Sign up with Facebook`
  String get signup_facebook {
    return Intl.message(
      'Sign up with Facebook',
      name: 'signup_facebook',
      desc: '',
      args: [],
    );
  }

  /// `First name`
  String get name {
    return Intl.message('First name', name: 'name', desc: '', args: []);
  }

  /// `Country`
  String get country {
    return Intl.message('Country', name: 'country', desc: '', args: []);
  }

  /// `Phone Number`
  String get phone_number {
    return Intl.message(
      'Phone Number',
      name: 'phone_number',
      desc: '',
      args: [],
    );
  }

  /// `Date of Birth`
  String get date_of_birth {
    return Intl.message(
      'Date of Birth',
      name: 'date_of_birth',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get confirm_password {
    return Intl.message(
      'Confirm Password',
      name: 'confirm_password',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up`
  String get sign_up {
    return Intl.message('Sign Up', name: 'sign_up', desc: '', args: []);
  }

  /// `Already have an account? `
  String get already_have_account {
    return Intl.message(
      'Already have an account? ',
      name: 'already_have_account',
      desc: '',
      args: [],
    );
  }

  /// `Login here`
  String get login_here {
    return Intl.message('Login here', name: 'login_here', desc: '', args: []);
  }

  /// `Thank you for creating an account with us!`
  String get sign_up_succes_title {
    return Intl.message(
      'Thank you for creating an account with us!',
      name: 'sign_up_succes_title',
      desc: '',
      args: [],
    );
  }

  /// `Your account is currently being processed. Please allow up to 24 hours for confirmation. Once your account is verified, we will notify you via email.\n\nIf you do not receive a confirmation after 24 hours, feel free to contact our support team.`
  String get account_processing {
    return Intl.message(
      'Your account is currently being processed. Please allow up to 24 hours for confirmation. Once your account is verified, we will notify you via email.\n\nIf you do not receive a confirmation after 24 hours, feel free to contact our support team.',
      name: 'account_processing',
      desc: '',
      args: [],
    );
  }

  /// `We appreciate your patience!`
  String get thank_you_patience {
    return Intl.message(
      'We appreciate your patience!',
      name: 'thank_you_patience',
      desc: '',
      args: [],
    );
  }

  /// `Servini team congratulates you!`
  String get congratulations_servini {
    return Intl.message(
      'Servini team congratulates you!',
      name: 'congratulations_servini',
      desc: '',
      args: [],
    );
  }

  /// `For creating your account on Servini app!\nWelcome aboard! We're excited to have you join us and support your business with our user-friendly platform.`
  String get welcome_servini {
    return Intl.message(
      'For creating your account on Servini app!\nWelcome aboard! We\'re excited to have you join us and support your business with our user-friendly platform.',
      name: 'welcome_servini',
      desc: '',
      args: [],
    );
  }

  /// `Get Started`
  String get get_started {
    return Intl.message('Get Started', name: 'get_started', desc: '', args: []);
  }

  /// `How many business locations do you operate?`
  String get business_locations_question {
    return Intl.message(
      'How many business locations do you operate?',
      name: 'business_locations_question',
      desc: '',
      args: [],
    );
  }

  /// `Single business location`
  String get single_location {
    return Intl.message(
      'Single business location',
      name: 'single_location',
      desc: '',
      args: [],
    );
  }

  /// `Multiple business locations`
  String get multiple_locations {
    return Intl.message(
      'Multiple business locations',
      name: 'multiple_locations',
      desc: '',
      args: [],
    );
  }

  /// `Previous`
  String get previous {
    return Intl.message('Previous', name: 'previous', desc: '', args: []);
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
  }

  /// `Save, Next`
  String get save_next {
    return Intl.message('Save, Next', name: 'save_next', desc: '', args: []);
  }

  /// `Choose your business type`
  String get choose_your_business_type {
    return Intl.message(
      'Choose your business type',
      name: 'choose_your_business_type',
      desc: '',
      args: [],
    );
  }

  /// `Food & Beverage`
  String get food_and_beverage {
    return Intl.message(
      'Food & Beverage',
      name: 'food_and_beverage',
      desc: '',
      args: [],
    );
  }

  /// `Retail`
  String get retail {
    return Intl.message('Retail', name: 'retail', desc: '', args: []);
  }

  /// `Beauty & Wellness`
  String get beauty_and_wellness {
    return Intl.message(
      'Beauty & Wellness',
      name: 'beauty_and_wellness',
      desc: '',
      args: [],
    );
  }

  /// `Sports`
  String get sports {
    return Intl.message('Sports', name: 'sports', desc: '', args: []);
  }

  /// `Products`
  String get products {
    return Intl.message('Products', name: 'products', desc: '', args: []);
  }

  /// `Choose your business category`
  String get choose_business_category {
    return Intl.message(
      'Choose your business category',
      name: 'choose_business_category',
      desc: '',
      args: [],
    );
  }

  /// `Bar/ Club / Lounge`
  String get bar_club_lounge {
    return Intl.message(
      'Bar/ Club / Lounge',
      name: 'bar_club_lounge',
      desc: '',
      args: [],
    );
  }

  /// `Bakery`
  String get bakery {
    return Intl.message('Bakery', name: 'bakery', desc: '', args: []);
  }

  /// `Coffee/ Tea Shop`
  String get coffee_tea_shop {
    return Intl.message(
      'Coffee/ Tea Shop',
      name: 'coffee_tea_shop',
      desc: '',
      args: [],
    );
  }

  /// `Fast Food`
  String get fast_food {
    return Intl.message('Fast Food', name: 'fast_food', desc: '', args: []);
  }

  /// `Food Truck`
  String get food_truck {
    return Intl.message('Food Truck', name: 'food_truck', desc: '', args: []);
  }

  /// `Grocery Store`
  String get grocery_store {
    return Intl.message(
      'Grocery Store',
      name: 'grocery_store',
      desc: '',
      args: [],
    );
  }

  /// `Other`
  String get other {
    return Intl.message('Other', name: 'other', desc: '', args: []);
  }

  /// `Restaurant`
  String get restaurant {
    return Intl.message('Restaurant', name: 'restaurant', desc: '', args: []);
  }

  /// `Now, check the features you need for your business`
  String get check_business_features {
    return Intl.message(
      'Now, check the features you need for your business',
      name: 'check_business_features',
      desc: '',
      args: [],
    );
  }

  /// `POS System`
  String get pos_system {
    return Intl.message('POS System', name: 'pos_system', desc: '', args: []);
  }

  /// `Online Orders`
  String get online_orders {
    return Intl.message(
      'Online Orders',
      name: 'online_orders',
      desc: '',
      args: [],
    );
  }

  /// `KDS System`
  String get kds_system {
    return Intl.message('KDS System', name: 'kds_system', desc: '', args: []);
  }

  /// `Reservations`
  String get reservations {
    return Intl.message(
      'Reservations',
      name: 'reservations',
      desc: '',
      args: [],
    );
  }

  /// `Loyalty Program`
  String get loyalty_program {
    return Intl.message(
      'Loyalty Program',
      name: 'loyalty_program',
      desc: '',
      args: [],
    );
  }

  /// `CRM`
  String get crm {
    return Intl.message('CRM', name: 'crm', desc: '', args: []);
  }

  /// `SRM`
  String get srm {
    return Intl.message('SRM', name: 'srm', desc: '', args: []);
  }

  /// `HR`
  String get hr {
    return Intl.message('HR', name: 'hr', desc: '', args: []);
  }

  /// `Take Away`
  String get take_away {
    return Intl.message('Take Away', name: 'take_away', desc: '', args: []);
  }

  /// `Delivery`
  String get delivery {
    return Intl.message('Delivery', name: 'delivery', desc: '', args: []);
  }

  /// `Tell us your business information`
  String get tell_us_business_info {
    return Intl.message(
      'Tell us your business information',
      name: 'tell_us_business_info',
      desc: '',
      args: [],
    );
  }

  /// `Business Name`
  String get business_name {
    return Intl.message(
      'Business Name',
      name: 'business_name',
      desc: '',
      args: [],
    );
  }

  /// `Business Address (Business {index})`
  String business_address_business(Object index) {
    return Intl.message(
      'Business Address (Business $index)',
      name: 'business_address_business',
      desc:
          'Address for each business location, use {index} for the location number',
      args: [index],
    );
  }

  /// `City (Business {index})`
  String city_business(Object index) {
    return Intl.message(
      'City (Business $index)',
      name: 'city_business',
      desc: 'City for each business location',
      args: [index],
    );
  }

  /// `State / Province (Business {index})`
  String state_province_business(Object index) {
    return Intl.message(
      'State / Province (Business $index)',
      name: 'state_province_business',
      desc: 'State or province for each business location',
      args: [index],
    );
  }

  /// `Zip / Postal Code (Business {index})`
  String zip_postal_code_business(Object index) {
    return Intl.message(
      'Zip / Postal Code (Business $index)',
      name: 'zip_postal_code_business',
      desc: 'Zip or postal code for each business location',
      args: [index],
    );
  }

  /// `Business Phone Number (Business {index})`
  String business_phone_number_business(Object index) {
    return Intl.message(
      'Business Phone Number (Business $index)',
      name: 'business_phone_number_business',
      desc: 'Phone number for each business location',
      args: [index],
    );
  }

  /// `Business License`
  String get business_license {
    return Intl.message(
      'Business License',
      name: 'business_license',
      desc: '',
      args: [],
    );
  }

  /// `Upload License`
  String get upload_license {
    return Intl.message(
      'Upload License',
      name: 'upload_license',
      desc: '',
      args: [],
    );
  }

  /// `RNE`
  String get rne {
    return Intl.message('RNE', name: 'rne', desc: '', args: []);
  }

  /// `Upload RNE`
  String get upload_rne {
    return Intl.message('Upload RNE', name: 'upload_rne', desc: '', args: []);
  }

  /// `Head Office (Business {index})`
  String head_office_business(Object index) {
    return Intl.message(
      'Head Office (Business $index)',
      name: 'head_office_business',
      desc:
          'Head office for each business location, use {index} for the location number',
      args: [index],
    );
  }

  /// `Tax ID`
  String get tax_id {
    return Intl.message('Tax ID', name: 'tax_id', desc: '', args: []);
  }

  /// `Company Name`
  String get company_name {
    return Intl.message(
      'Company Name',
      name: 'company_name',
      desc: '',
      args: [],
    );
  }

  /// `Number of Employees (Business {index})`
  String number_of_employees_business(Object index) {
    return Intl.message(
      'Number of Employees (Business $index)',
      name: 'number_of_employees_business',
      desc:
          'Number of employees for each business location, use {index} to show the business number',
      args: [index],
    );
  }

  /// `Social Media`
  String get social_media {
    return Intl.message(
      'Social Media',
      name: 'social_media',
      desc: '',
      args: [],
    );
  }

  /// `Copy your Facebook link here`
  String get facebook_link_placeholder {
    return Intl.message(
      'Copy your Facebook link here',
      name: 'facebook_link_placeholder',
      desc: '',
      args: [],
    );
  }

  /// `Copy your Instagram link here`
  String get instagram_link_placeholder {
    return Intl.message(
      'Copy your Instagram link here',
      name: 'instagram_link_placeholder',
      desc: '',
      args: [],
    );
  }

  /// `Copy your TikTok link here`
  String get tiktok_link_placeholder {
    return Intl.message(
      'Copy your TikTok link here',
      name: 'tiktok_link_placeholder',
      desc: '',
      args: [],
    );
  }

  /// `Copy your YouTube link here`
  String get youtube_link_placeholder {
    return Intl.message(
      'Copy your YouTube link here',
      name: 'youtube_link_placeholder',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get search {
    return Intl.message('Search', name: 'search', desc: '', args: []);
  }

  /// `Dashboard`
  String get dashboard {
    return Intl.message('Dashboard', name: 'dashboard', desc: '', args: []);
  }

  /// `Table Management`
  String get table_management {
    return Intl.message(
      'Table Management',
      name: 'table_management',
      desc: '',
      args: [],
    );
  }

  /// `Store`
  String get store {
    return Intl.message('Store', name: 'store', desc: '', args: []);
  }

  /// `POS`
  String get pos {
    return Intl.message('POS', name: 'pos', desc: '', args: []);
  }

  /// `KDS`
  String get kds {
    return Intl.message('KDS', name: 'kds', desc: '', args: []);
  }

  /// `Orders`
  String get orders {
    return Intl.message('Orders', name: 'orders', desc: '', args: []);
  }

  /// `Stock`
  String get stock {
    return Intl.message('Stock', name: 'stock', desc: '', args: []);
  }

  /// `Catalog`
  String get catalog {
    return Intl.message('Catalog', name: 'catalog', desc: '', args: []);
  }

  /// `Online Menu`
  String get online_menu {
    return Intl.message('Online Menu', name: 'online_menu', desc: '', args: []);
  }

  /// `Shift`
  String get shift {
    return Intl.message('Shift', name: 'shift', desc: '', args: []);
  }

  /// `Reports`
  String get reports {
    return Intl.message('Reports', name: 'reports', desc: '', args: []);
  }

  /// `Accounting`
  String get accounting {
    return Intl.message('Accounting', name: 'accounting', desc: '', args: []);
  }

  /// `Notifications`
  String get notifications {
    return Intl.message(
      'Notifications',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `Settings`
  String get settings {
    return Intl.message('Settings', name: 'settings', desc: '', args: []);
  }

  /// `Support`
  String get support {
    return Intl.message('Support', name: 'support', desc: '', args: []);
  }

  /// `Logout`
  String get logout {
    return Intl.message('Logout', name: 'logout', desc: '', args: []);
  }

  /// `Hi`
  String get hi {
    return Intl.message('Hi', name: 'hi', desc: '', args: []);
  }

  /// `Filter your data by`
  String get filter_data_by {
    return Intl.message(
      'Filter your data by',
      name: 'filter_data_by',
      desc: '',
      args: [],
    );
  }

  /// `Daily`
  String get daily {
    return Intl.message('Daily', name: 'daily', desc: '', args: []);
  }

  /// `Weekly`
  String get weekly {
    return Intl.message('Weekly', name: 'weekly', desc: '', args: []);
  }

  /// `Monthly`
  String get monthly {
    return Intl.message('Monthly', name: 'monthly', desc: '', args: []);
  }

  /// `Yearly`
  String get yearly {
    return Intl.message('Yearly', name: 'yearly', desc: '', args: []);
  }

  /// `{period} Revenue`
  String revenue_period(String period) {
    return Intl.message(
      '$period Revenue',
      name: 'revenue_period',
      desc: 'Label for revenue based on selected period',
      args: [period],
    );
  }

  /// `{period} Sales`
  String sales_period(String period) {
    return Intl.message(
      '$period Sales',
      name: 'sales_period',
      desc: 'Label for sales based on selected period',
      args: [period],
    );
  }

  /// `{period} Expenses`
  String expenses_period(String period) {
    return Intl.message(
      '$period Expenses',
      name: 'expenses_period',
      desc: 'Label for expenses based on selected period',
      args: [period],
    );
  }

  /// `Equipment`
  String get equipment {
    return Intl.message('Equipment', name: 'equipment', desc: '', args: []);
  }

  /// `Location`
  String get location {
    return Intl.message('Location', name: 'location', desc: '', args: []);
  }

  /// `Sales`
  String get sales {
    return Intl.message('Sales', name: 'sales', desc: '', args: []);
  }

  /// `Gross Profit`
  String get gross_profit {
    return Intl.message(
      'Gross Profit',
      name: 'gross_profit',
      desc: '',
      args: [],
    );
  }

  /// `Returns`
  String get returns {
    return Intl.message('Returns', name: 'returns', desc: '', args: []);
  }

  /// `Total Customers`
  String get total_customers {
    return Intl.message(
      'Total Customers',
      name: 'total_customers',
      desc: '',
      args: [],
    );
  }

  /// `Satisfaction`
  String get satisfaction {
    return Intl.message(
      'Satisfaction',
      name: 'satisfaction',
      desc: '',
      args: [],
    );
  }

  /// `Average Response Time`
  String get average_response_time {
    return Intl.message(
      'Average Response Time',
      name: 'average_response_time',
      desc: '',
      args: [],
    );
  }

  /// `Since`
  String get since {
    return Intl.message('Since', name: 'since', desc: '', args: []);
  }

  /// `Stock Alerts`
  String get stock_alerts {
    return Intl.message(
      'Stock Alerts',
      name: 'stock_alerts',
      desc: '',
      args: [],
    );
  }

  /// `See More`
  String get see_more {
    return Intl.message('See More', name: 'see_more', desc: '', args: []);
  }

  /// `Sales Mapping by Location`
  String get sales_mapping_by_location {
    return Intl.message(
      'Sales Mapping by Location',
      name: 'sales_mapping_by_location',
      desc: '',
      args: [],
    );
  }

  /// `View Report`
  String get view_report {
    return Intl.message('View Report', name: 'view_report', desc: '', args: []);
  }

  /// `Top 10 Best Selling Products`
  String get top_10_best_selling_products {
    return Intl.message(
      'Top 10 Best Selling Products',
      name: 'top_10_best_selling_products',
      desc: '',
      args: [],
    );
  }

  /// `Filter Order`
  String get filter_order {
    return Intl.message(
      'Filter Order',
      name: 'filter_order',
      desc: '',
      args: [],
    );
  }

  /// `Order ID`
  String get order_id {
    return Intl.message('Order ID', name: 'order_id', desc: '', args: []);
  }

  /// `Date & Time`
  String get date_time {
    return Intl.message('Date & Time', name: 'date_time', desc: '', args: []);
  }

  /// `Product Name`
  String get product_name {
    return Intl.message(
      'Product Name',
      name: 'product_name',
      desc: '',
      args: [],
    );
  }

  /// `Price`
  String get price {
    return Intl.message('Price', name: 'price', desc: '', args: []);
  }

  /// `Employee`
  String get employee {
    return Intl.message('Employee', name: 'employee', desc: '', args: []);
  }

  /// `Total Sales`
  String get total_sales {
    return Intl.message('Total Sales', name: 'total_sales', desc: '', args: []);
  }

  /// `Status`
  String get status {
    return Intl.message('Status', name: 'status', desc: '', args: []);
  }

  /// `Please enter a phone number`
  String get please_enter_a_phone_number {
    return Intl.message(
      'Please enter a phone number',
      name: 'please_enter_a_phone_number',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid phone number`
  String get please_enter_a_valid_phone_number {
    return Intl.message(
      'Please enter a valid phone number',
      name: 'please_enter_a_valid_phone_number',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a password`
  String get please_enter_a_password {
    return Intl.message(
      'Please enter a password',
      name: 'please_enter_a_password',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 8 characters with letters, numbers, and special characters`
  String get password_must_be_at_least {
    return Intl.message(
      'Password must be at least 8 characters with letters, numbers, and special characters',
      name: 'password_must_be_at_least',
      desc: '',
      args: [],
    );
  }

  /// `Please confirm the password`
  String get please_confirm_the_password {
    return Intl.message(
      'Please confirm the password',
      name: 'please_confirm_the_password',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get passwords_do_not_match {
    return Intl.message(
      'Passwords do not match',
      name: 'passwords_do_not_match',
      desc: '',
      args: [],
    );
  }

  /// `Please enter an email address`
  String get please_enter_an_email_address {
    return Intl.message(
      'Please enter an email address',
      name: 'please_enter_an_email_address',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid email address`
  String get please_enter_a_valid_email_address {
    return Intl.message(
      'Please enter a valid email address',
      name: 'please_enter_a_valid_email_address',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a first and last name`
  String get please_enter_a_first_and_last_name {
    return Intl.message(
      'Please enter a first and last name',
      name: 'please_enter_a_first_and_last_name',
      desc: '',
      args: [],
    );
  }

  /// `Name can only contain alphabetic characters`
  String get name_can_only_contain_alphabetic_characters {
    return Intl.message(
      'Name can only contain alphabetic characters',
      name: 'name_can_only_contain_alphabetic_characters',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a zip code`
  String get please_enter_a_zip_code {
    return Intl.message(
      'Please enter a zip code',
      name: 'please_enter_a_zip_code',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid zip code`
  String get please_enter_a_valid_zip_code {
    return Intl.message(
      'Please enter a valid zip code',
      name: 'please_enter_a_valid_zip_code',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get confirm {
    return Intl.message('Confirm', name: 'confirm', desc: '', args: []);
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Congratulation`
  String get congratulations {
    return Intl.message(
      'Congratulation',
      name: 'congratulations',
      desc: '',
      args: [],
    );
  }

  /// `Please fill in the required field`
  String get please_fill_in_the_required_field {
    return Intl.message(
      'Please fill in the required field',
      name: 'please_fill_in_the_required_field',
      desc: '',
      args: [],
    );
  }

  /// `Close`
  String get close {
    return Intl.message('Close', name: 'close', desc: '', args: []);
  }

  /// `Servini Resource Planning`
  String get app_description {
    return Intl.message(
      'Servini Resource Planning',
      name: 'app_description',
      desc: '',
      args: [],
    );
  }

  /// `Streamline Your Business, Simplify Your Success`
  String get app_slogan {
    return Intl.message(
      'Streamline Your Business, Simplify Your Success',
      name: 'app_slogan',
      desc: '',
      args: [],
    );
  }

  /// `Work smarter, automate for efficiency, and open up new revenue\n streams on the software and hardware platform millions of\n businesses trust.`
  String get app_marketing_slogan {
    return Intl.message(
      'Work smarter, automate for efficiency, and open up new revenue\n streams on the software and hardware platform millions of\n businesses trust.',
      name: 'app_marketing_slogan',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get continue_text {
    return Intl.message('Continue', name: 'continue_text', desc: '', args: []);
  }

  /// `Servini ERP`
  String get app_title {
    return Intl.message('Servini ERP', name: 'app_title', desc: '', args: []);
  }

  /// `Sign in with {provider}`
  String sign_in_with(Object provider) {
    return Intl.message(
      'Sign in with $provider',
      name: 'sign_in_with',
      desc: '',
      args: [provider],
    );
  }

  /// `Or log in with email`
  String get or_login_with_email {
    return Intl.message(
      'Or log in with email',
      name: 'or_login_with_email',
      desc: '',
      args: [],
    );
  }

  /// `Or`
  String get or_text {
    return Intl.message('Or', name: 'or_text', desc: '', args: []);
  }

  /// `Don’t have account?`
  String get dont_have_an_account {
    return Intl.message(
      'Don’t have account?',
      name: 'dont_have_an_account',
      desc: '',
      args: [],
    );
  }

  /// `Create one easly`
  String get create_one_easily {
    return Intl.message(
      'Create one easly',
      name: 'create_one_easily',
      desc: '',
      args: [],
    );
  }

  /// `By continuing, you accept our Privacy Policy\nand our Terms of Use.`
  String get accept_privacy_terms {
    return Intl.message(
      'By continuing, you accept our Privacy Policy\nand our Terms of Use.',
      name: 'accept_privacy_terms',
      desc: '',
      args: [],
    );
  }

  /// `Centralize`
  String get centralize {
    return Intl.message('Centralize', name: 'centralize', desc: '', args: []);
  }

  /// `Your`
  String get your {
    return Intl.message('Your', name: 'your', desc: '', args: []);
  }

  /// `Keep me signed in`
  String get keep_me_signed_in {
    return Intl.message(
      'Keep me signed in',
      name: 'keep_me_signed_in',
      desc: '',
      args: [],
    );
  }

  /// `Or log in with`
  String get or_log_in_with {
    return Intl.message(
      'Or log in with',
      name: 'or_log_in_with',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your email to reset the password`
  String get enter_email_to_reset_password {
    return Intl.message(
      'Please enter your email to reset the password',
      name: 'enter_email_to_reset_password',
      desc: '',
      args: [],
    );
  }

  /// `Send email`
  String get send_email {
    return Intl.message('Send email', name: 'send_email', desc: '', args: []);
  }

  /// `Back to log in`
  String get back_to_login {
    return Intl.message(
      'Back to log in',
      name: 'back_to_login',
      desc: '',
      args: [],
    );
  }

  /// `Check your email`
  String get check_ur_email {
    return Intl.message(
      'Check your email',
      name: 'check_ur_email',
      desc: '',
      args: [],
    );
  }

  /// `Verify Code`
  String get verify_code {
    return Intl.message('Verify Code', name: 'verify_code', desc: '', args: []);
  }

  /// `Haven’t got the email yet?`
  String get email_not_received {
    return Intl.message(
      'Haven’t got the email yet?',
      name: 'email_not_received',
      desc: '',
      args: [],
    );
  }

  /// `Resend email`
  String get resend_email {
    return Intl.message(
      'Resend email',
      name: 'resend_email',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with`
  String get sign_in_with_text {
    return Intl.message(
      'Sign in with',
      name: 'sign_in_with_text',
      desc: '',
      args: [],
    );
  }

  /// `To sign up enter your personal information`
  String get signup_enter_personal_info {
    return Intl.message(
      'To sign up enter your personal information',
      name: 'signup_enter_personal_info',
      desc: '',
      args: [],
    );
  }

  /// `Last Name`
  String get last_name {
    return Intl.message('Last Name', name: 'last_name', desc: '', args: []);
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
  }

  /// `Choose your date of birth`
  String get signup_choose_dob {
    return Intl.message(
      'Choose your date of birth',
      name: 'signup_choose_dob',
      desc: '',
      args: [],
    );
  }

  /// `Confirm your Password`
  String get confirm_your_password {
    return Intl.message(
      'Confirm your Password',
      name: 'confirm_your_password',
      desc: '',
      args: [],
    );
  }

  /// `Already have account!`
  String get already_have_an_account {
    return Intl.message(
      'Already have account!',
      name: 'already_have_an_account',
      desc: '',
      args: [],
    );
  }

  /// `Sign in here`
  String get sign_in_here {
    return Intl.message(
      'Sign in here',
      name: 'sign_in_here',
      desc: '',
      args: [],
    );
  }

  /// `Or create a new account`
  String get or_create_new_account {
    return Intl.message(
      'Or create a new account',
      name: 'or_create_new_account',
      desc: '',
      args: [],
    );
  }

  /// `We sent a reset link to {user_email} enter 5 digit code that mentioned in the email`
  String reset_password_code_instruction(Object user_email) {
    return Intl.message(
      'We sent a reset link to $user_email enter 5 digit code that mentioned in the email',
      name: 'reset_password_code_instruction',
      desc: '',
      args: [user_email],
    );
  }

  /// `Set a new password`
  String get set_new_password {
    return Intl.message(
      'Set a new password',
      name: 'set_new_password',
      desc: '',
      args: [],
    );
  }

  /// `Create a new password. Ensure it differs fromprevious ones for security`
  String get create_new_password_instruction {
    return Intl.message(
      'Create a new password. Ensure it differs fromprevious ones for security',
      name: 'create_new_password_instruction',
      desc: '',
      args: [],
    );
  }

  /// `New passwsord`
  String get new_password {
    return Intl.message(
      'New passwsord',
      name: 'new_password',
      desc: '',
      args: [],
    );
  }

  /// `Update Password`
  String get udpate_password {
    return Intl.message(
      'Update Password',
      name: 'udpate_password',
      desc: '',
      args: [],
    );
  }

  /// `YOUR PASSWORD MUST CONTAIN`
  String get your_password_must_contain {
    return Intl.message(
      'YOUR PASSWORD MUST CONTAIN',
      name: 'your_password_must_contain',
      desc: '',
      args: [],
    );
  }

  /// `Between 8 and 20 characters`
  String get password_length_requirement {
    return Intl.message(
      'Between 8 and 20 characters',
      name: 'password_length_requirement',
      desc: '',
      args: [],
    );
  }

  /// `1 upper case letter`
  String get password_uppercase_requirement {
    return Intl.message(
      '1 upper case letter',
      name: 'password_uppercase_requirement',
      desc: '',
      args: [],
    );
  }

  /// `1 or more numbers`
  String get password_number_requirement {
    return Intl.message(
      '1 or more numbers',
      name: 'password_number_requirement',
      desc: '',
      args: [],
    );
  }

  /// `1 or more special characters`
  String get password_special_character_requirement {
    return Intl.message(
      '1 or more special characters',
      name: 'password_special_character_requirement',
      desc: '',
      args: [],
    );
  }

  /// `Passwords match`
  String get passwords_match {
    return Intl.message(
      'Passwords match',
      name: 'passwords_match',
      desc: '',
      args: [],
    );
  }

  /// `Your email must contain:`
  String get your_email_must_contain {
    return Intl.message(
      'Your email must contain:',
      name: 'your_email_must_contain',
      desc: '',
      args: [],
    );
  }

  /// `Your last name must include:`
  String get your_last_name_must_include {
    return Intl.message(
      'Your last name must include:',
      name: 'your_last_name_must_include',
      desc: '',
      args: [],
    );
  }

  /// `At least {minLengthRequired} characters`
  String at_least_min_length_characters(Object minLengthRequired) {
    return Intl.message(
      'At least $minLengthRequired characters',
      name: 'at_least_min_length_characters',
      desc: '',
      args: [minLengthRequired],
    );
  }

  /// `Your first name must include:`
  String get your_first_name_must_include {
    return Intl.message(
      'Your first name must include:',
      name: 'your_first_name_must_include',
      desc: '',
      args: [],
    );
  }

  /// `The email address must contain @`
  String get email_must_contain_at_rule {
    return Intl.message(
      'The email address must contain @',
      name: 'email_must_contain_at_rule',
      desc: '',
      args: [],
    );
  }

  /// `The email address must contain .`
  String get email_must_contain_dot_rule {
    return Intl.message(
      'The email address must contain .',
      name: 'email_must_contain_dot_rule',
      desc: '',
      args: [],
    );
  }

  /// `Valid email format`
  String get invalid_email_format {
    return Intl.message(
      'Valid email format',
      name: 'invalid_email_format',
      desc: '',
      args: [],
    );
  }

  /// `Your phone number must be:`
  String get your_phone_number_must_be {
    return Intl.message(
      'Your phone number must be:',
      name: 'your_phone_number_must_be',
      desc: '',
      args: [],
    );
  }

  /// `Valid format for`
  String get valid_format_for {
    return Intl.message(
      'Valid format for',
      name: 'valid_format_for',
      desc: '',
      args: [],
    );
  }

  /// `Staff for {zoneName}`
  String staff_for(Object zoneName) {
    return Intl.message(
      'Staff for $zoneName',
      name: 'staff_for',
      desc: '',
      args: [zoneName],
    );
  }

  /// `Add Staff`
  String get add_staff {
    return Intl.message('Add Staff', name: 'add_staff', desc: '', args: []);
  }

  /// `Hide staff`
  String get hide_staff {
    return Intl.message('Hide staff', name: 'hide_staff', desc: '', args: []);
  }

  /// `Change cover`
  String get change_cover {
    return Intl.message(
      'Change cover',
      name: 'change_cover',
      desc: '',
      args: [],
    );
  }

  /// `Profil details`
  String get profile_details {
    return Intl.message(
      'Profil details',
      name: 'profile_details',
      desc: '',
      args: [],
    );
  }

  /// `Basic`
  String get basic {
    return Intl.message('Basic', name: 'basic', desc: '', args: []);
  }

  /// `Hours`
  String get hours {
    return Intl.message('Hours', name: 'hours', desc: '', args: []);
  }

  /// `Locations`
  String get locations {
    return Intl.message('Locations', name: 'locations', desc: '', args: []);
  }

  /// `Business Category`
  String get business_category {
    return Intl.message(
      'Business Category',
      name: 'business_category',
      desc: '',
      args: [],
    );
  }

  /// `Business Description`
  String get business_description {
    return Intl.message(
      'Business Description',
      name: 'business_description',
      desc: '',
      args: [],
    );
  }

  /// `Business Email adress`
  String get business_email_address {
    return Intl.message(
      'Business Email adress',
      name: 'business_email_address',
      desc: '',
      args: [],
    );
  }

  /// `Business Adress`
  String get business_address {
    return Intl.message(
      'Business Adress',
      name: 'business_address',
      desc: '',
      args: [],
    );
  }

  /// `Business City`
  String get business_city {
    return Intl.message(
      'Business City',
      name: 'business_city',
      desc: '',
      args: [],
    );
  }

  /// `Business State/Contry`
  String get business_state {
    return Intl.message(
      'Business State/Contry',
      name: 'business_state',
      desc: '',
      args: [],
    );
  }

  /// `Business Zip code`
  String get business_zip_code {
    return Intl.message(
      'Business Zip code',
      name: 'business_zip_code',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get save {
    return Intl.message('Save', name: 'save', desc: '', args: []);
  }

  /// `Add carré`
  String get add_zone {
    return Intl.message('Add carré', name: 'add_zone', desc: '', args: []);
  }

  /// `carré image Upload`
  String get zone_image_upload {
    return Intl.message(
      'carré image Upload',
      name: 'zone_image_upload',
      desc: '',
      args: [],
    );
  }

  /// `Drag an image here, upload or browse image library to replace the image.`
  String get image_upload_instruction {
    return Intl.message(
      'Drag an image here, upload or browse image library to replace the image.',
      name: 'image_upload_instruction',
      desc: '',
      args: [],
    );
  }

  /// `Choose File`
  String get choose_file {
    return Intl.message('Choose File', name: 'choose_file', desc: '', args: []);
  }

  /// `No File Chosen`
  String get no_file_chosen {
    return Intl.message(
      'No File Chosen',
      name: 'no_file_chosen',
      desc: '',
      args: [],
    );
  }

  /// `Select Role`
  String get select_role {
    return Intl.message('Select Role', name: 'select_role', desc: '', args: []);
  }

  /// `Select waiters and runners who can manage this carré`
  String get carre_staff_selection {
    return Intl.message(
      'Select waiters and runners who can manage this carré',
      name: 'carre_staff_selection',
      desc: '',
      args: [],
    );
  }

  /// `Carré name`
  String get zone_name {
    return Intl.message('Carré name', name: 'zone_name', desc: '', args: []);
  }

  /// `Carré description (Optional)`
  String get zone_description {
    return Intl.message(
      'Carré description (Optional)',
      name: 'zone_description',
      desc: '',
      args: [],
    );
  }

  /// `(e.g., “Outdoor seating with heaters”)`
  String get example_seating_option {
    return Intl.message(
      '(e.g., “Outdoor seating with heaters”)',
      name: 'example_seating_option',
      desc: '',
      args: [],
    );
  }

  /// `Carré tags`
  String get zone_tags {
    return Intl.message('Carré tags', name: 'zone_tags', desc: '', args: []);
  }

  /// `(e.g., Indoor, Outdoor, No Kids, Quiet Zone, etc.)`
  String get zone_example_options {
    return Intl.message(
      '(e.g., Indoor, Outdoor, No Kids, Quiet Zone, etc.)',
      name: 'zone_example_options',
      desc: '',
      args: [],
    );
  }

  /// `Enter a symbol`
  String get zone_enter_symbol {
    return Intl.message(
      'Enter a symbol',
      name: 'zone_enter_symbol',
      desc: '',
      args: [],
    );
  }

  /// `Carrés list`
  String get zones_list {
    return Intl.message('Carrés list', name: 'zones_list', desc: '', args: []);
  }

  /// `Apply number of chairs to all tables`
  String get apply_number_of_chairs_to_all_tables {
    return Intl.message(
      'Apply number of chairs to all tables',
      name: 'apply_number_of_chairs_to_all_tables',
      desc: '',
      args: [],
    );
  }

  /// `Delete`
  String get delete {
    return Intl.message('Delete', name: 'delete', desc: '', args: []);
  }

  /// `Select to delete`
  String get select_to_delete {
    return Intl.message(
      'Select to delete',
      name: 'select_to_delete',
      desc: '',
      args: [],
    );
  }

  /// `Edit`
  String get edit {
    return Intl.message('Edit', name: 'edit', desc: '', args: []);
  }

  /// `Terminé`
  String get done {
    return Intl.message('Terminé', name: 'done', desc: '', args: []);
  }

  /// `From`
  String get from {
    return Intl.message('From', name: 'from', desc: '', args: []);
  }

  /// `To`
  String get to {
    return Intl.message('To', name: 'to', desc: '', args: []);
  }

  /// `All days`
  String get all_days {
    return Intl.message('All days', name: 'all_days', desc: '', args: []);
  }

  /// `Hours per day`
  String get hours_per_day {
    return Intl.message(
      'Hours per day',
      name: 'hours_per_day',
      desc: '',
      args: [],
    );
  }

  /// `General hours`
  String get general_hours {
    return Intl.message(
      'General hours',
      name: 'general_hours',
      desc: '',
      args: [],
    );
  }

  /// `How many shifts per day`
  String get number_of_shifts_per_day {
    return Intl.message(
      'How many shifts per day',
      name: 'number_of_shifts_per_day',
      desc: '',
      args: [],
    );
  }

  /// `Day`
  String get day {
    return Intl.message('Day', name: 'day', desc: '', args: []);
  }

  /// `Image`
  String get image {
    return Intl.message('Image', name: 'image', desc: '', args: []);
  }

  /// `Description`
  String get description {
    return Intl.message('Description', name: 'description', desc: '', args: []);
  }

  /// `Tags`
  String get tags {
    return Intl.message('Tags', name: 'tags', desc: '', args: []);
  }

  /// `Associated roles`
  String get associated_roles {
    return Intl.message(
      'Associated roles',
      name: 'associated_roles',
      desc: '',
      args: [],
    );
  }

  /// `Assigned employees`
  String get associated_employees {
    return Intl.message(
      'Assigned employees',
      name: 'associated_employees',
      desc: '',
      args: [],
    );
  }

  /// `Tables`
  String get tables {
    return Intl.message('Tables', name: 'tables', desc: '', args: []);
  }

  /// `Action`
  String get action {
    return Intl.message('Action', name: 'action', desc: '', args: []);
  }

  /// `Menu`
  String get menu {
    return Intl.message('Menu', name: 'menu', desc: '', args: []);
  }

  /// `Good morning`
  String get good_morning {
    return Intl.message(
      'Good morning',
      name: 'good_morning',
      desc: '',
      args: [],
    );
  }

  /// `Account Active!`
  String get account_active {
    return Intl.message(
      'Account Active!',
      name: 'account_active',
      desc: '',
      args: [],
    );
  }

  /// `See less`
  String get see_less {
    return Intl.message('See less', name: 'see_less', desc: '', args: []);
  }

  /// `Help and assistance`
  String get help_and_assistance {
    return Intl.message(
      'Help and assistance',
      name: 'help_and_assistance',
      desc: '',
      args: [],
    );
  }

  /// `Language`
  String get language_option {
    return Intl.message(
      'Language',
      name: 'language_option',
      desc: '',
      args: [],
    );
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `Dark mode`
  String get dark_mode {
    return Intl.message('Dark mode', name: 'dark_mode', desc: '', args: []);
  }

  /// `Settings and confidentiality`
  String get settings_and_confidentiality {
    return Intl.message(
      'Settings and confidentiality',
      name: 'settings_and_confidentiality',
      desc: '',
      args: [],
    );
  }

  /// `Log out`
  String get log_out {
    return Intl.message('Log out', name: 'log_out', desc: '', args: []);
  }

  /// `Search here...`
  String get search_here {
    return Intl.message(
      'Search here...',
      name: 'search_here',
      desc: '',
      args: [],
    );
  }

  /// `Staff profiles`
  String get staff_profiles {
    return Intl.message(
      'Staff profiles',
      name: 'staff_profiles',
      desc: '',
      args: [],
    );
  }

  /// `Add new department`
  String get add_new_department {
    return Intl.message(
      'Add new department',
      name: 'add_new_department',
      desc: '',
      args: [],
    );
  }

  /// `Department name`
  String get department_name {
    return Intl.message(
      'Department name',
      name: 'department_name',
      desc: '',
      args: [],
    );
  }

  /// `Parent department`
  String get parent_department {
    return Intl.message(
      'Parent department',
      name: 'parent_department',
      desc: '',
      args: [],
    );
  }

  /// `Manager`
  String get manager {
    return Intl.message('Manager', name: 'manager', desc: '', args: []);
  }

  /// `Add`
  String get add {
    return Intl.message('Add', name: 'add', desc: '', args: []);
  }

  /// `Organize your SRP services, staff AND ROLES by departments `
  String get organize_services_by_department {
    return Intl.message(
      'Organize your SRP services, staff AND ROLES by departments ',
      name: 'organize_services_by_department',
      desc: '',
      args: [],
    );
  }

  /// `HR sub-department`
  String get hr_sub_department {
    return Intl.message(
      'HR sub-department',
      name: 'hr_sub_department',
      desc: '',
      args: [],
    );
  }

  /// `Add new staff`
  String get add_new_staff {
    return Intl.message(
      'Add new staff',
      name: 'add_new_staff',
      desc: '',
      args: [],
    );
  }

  /// `Number of staff:`
  String get staff_number {
    return Intl.message(
      'Number of staff:',
      name: 'staff_number',
      desc: '',
      args: [],
    );
  }

  /// `Note`
  String get note {
    return Intl.message('Note', name: 'note', desc: '', args: []);
  }

  /// `Address`
  String get address {
    return Intl.message('Address', name: 'address', desc: '', args: []);
  }

  /// `Comments`
  String get comments {
    return Intl.message('Comments', name: 'comments', desc: '', args: []);
  }

  /// `Personal informations`
  String get personal_informations {
    return Intl.message(
      'Personal informations',
      name: 'personal_informations',
      desc: '',
      args: [],
    );
  }

  /// `CNSS registration number (optional)`
  String get matricule_cnss_optional {
    return Intl.message(
      'CNSS registration number (optional)',
      name: 'matricule_cnss_optional',
      desc: '',
      args: [],
    );
  }

  /// `Experience`
  String get experience {
    return Intl.message('Experience', name: 'experience', desc: '', args: []);
  }

  /// `GROSS SALARY (for permanent staff)`
  String get gross_salary_permanent_staff {
    return Intl.message(
      'GROSS SALARY (for permanent staff)',
      name: 'gross_salary_permanent_staff',
      desc: '',
      args: [],
    );
  }

  /// `Hourly rate (for seasonal staff)`
  String get hourly_rate_seasonal_staff {
    return Intl.message(
      'Hourly rate (for seasonal staff)',
      name: 'hourly_rate_seasonal_staff',
      desc: '',
      args: [],
    );
  }

  /// `Department / Subdepartment`
  String get department_subdepartment {
    return Intl.message(
      'Department / Subdepartment',
      name: 'department_subdepartment',
      desc: '',
      args: [],
    );
  }

  /// `Does this staff work for a zone / carré (only for restaurant)?`
  String get staff_works_for_zone_restaurant {
    return Intl.message(
      'Does this staff work for a zone / carré (only for restaurant)?',
      name: 'staff_works_for_zone_restaurant',
      desc: '',
      args: [],
    );
  }

  /// `Yes`
  String get yes {
    return Intl.message('Yes', name: 'yes', desc: '', args: []);
  }

  /// `No`
  String get no {
    return Intl.message('No', name: 'no', desc: '', args: []);
  }

  /// `Select the carré`
  String get select_carre {
    return Intl.message(
      'Select the carré',
      name: 'select_carre',
      desc: '',
      args: [],
    );
  }

  /// `Staff presence`
  String get staff_preserence {
    return Intl.message(
      'Staff presence',
      name: 'staff_preserence',
      desc: '',
      args: [],
    );
  }

  /// `Roles`
  String get roles {
    return Intl.message('Roles', name: 'roles', desc: '', args: []);
  }

  /// `General config`
  String get general_config {
    return Intl.message(
      'General config',
      name: 'general_config',
      desc: '',
      args: [],
    );
  }

  /// `Payment methods`
  String get payment_methods {
    return Intl.message(
      'Payment methods',
      name: 'payment_methods',
      desc: '',
      args: [],
    );
  }

  /// `Currencies`
  String get currencies {
    return Intl.message('Currencies', name: 'currencies', desc: '', args: []);
  }

  /// `Taxes`
  String get taxes {
    return Intl.message('Taxes', name: 'taxes', desc: '', args: []);
  }

  /// `Mode name`
  String get mode_name {
    return Intl.message('Mode name', name: 'mode_name', desc: '', args: []);
  }

  /// `Visual icon`
  String get visual_icon {
    return Intl.message('Visual icon', name: 'visual_icon', desc: '', args: []);
  }

  /// `Active`
  String get active {
    return Intl.message('Active', name: 'active', desc: '', args: []);
  }

  /// `Currency`
  String get currency {
    return Intl.message('Currency', name: 'currency', desc: '', args: []);
  }

  /// `Conversion rate`
  String get conversion_rate {
    return Intl.message(
      'Conversion rate',
      name: 'conversion_rate',
      desc: '',
      args: [],
    );
  }

  /// `Tax name`
  String get tax_name {
    return Intl.message('Tax name', name: 'tax_name', desc: '', args: []);
  }

  /// `Rate`
  String get rate {
    return Intl.message('Rate', name: 'rate', desc: '', args: []);
  }

  /// `Choose your principal currency (local for accountancy)`
  String get choose_principal_currency {
    return Intl.message(
      'Choose your principal currency (local for accountancy)',
      name: 'choose_principal_currency',
      desc: '',
      args: [],
    );
  }

  /// `Do you want to display items in secondary currency in addition to the main currency?`
  String get display_secondary_currency_question {
    return Intl.message(
      'Do you want to display items in secondary currency in addition to the main currency?',
      name: 'display_secondary_currency_question',
      desc: '',
      args: [],
    );
  }

  /// `Rate type`
  String get rate_type {
    return Intl.message('Rate type', name: 'rate_type', desc: '', args: []);
  }

  /// `Manual`
  String get manual {
    return Intl.message('Manual', name: 'manual', desc: '', args: []);
  }

  /// `Auto`
  String get auto {
    return Intl.message('Auto', name: 'auto', desc: '', args: []);
  }

  /// `Cash`
  String get cash {
    return Intl.message('Cash', name: 'cash', desc: '', args: []);
  }

  /// `Credit card (TPE)`
  String get credit_card_tpe {
    return Intl.message(
      'Credit card (TPE)',
      name: 'credit_card_tpe',
      desc: '',
      args: [],
    );
  }

  /// `Online payment`
  String get online_payment {
    return Intl.message(
      'Online payment',
      name: 'online_payment',
      desc: '',
      args: [],
    );
  }

  /// `Restaurant tickets`
  String get restaurant_tickets {
    return Intl.message(
      'Restaurant tickets',
      name: 'restaurant_tickets',
      desc: '',
      args: [],
    );
  }

  /// `Tunisian dinar`
  String get tunisian_dinar {
    return Intl.message(
      'Tunisian dinar',
      name: 'tunisian_dinar',
      desc: '',
      args: [],
    );
  }

  /// `Select`
  String get pos_select {
    return Intl.message('Select', name: 'pos_select', desc: '', args: []);
  }

  /// `Order`
  String get pos_order {
    return Intl.message('Order', name: 'pos_order', desc: '', args: []);
  }

  /// `Payment`
  String get pos_payment {
    return Intl.message('Payment', name: 'pos_payment', desc: '', args: []);
  }

  /// `Assist`
  String get pos_assist {
    return Intl.message('Assist', name: 'pos_assist', desc: '', args: []);
  }

  /// `Quick Order`
  String get pos_quick_order {
    return Intl.message(
      'Quick Order',
      name: 'pos_quick_order',
      desc: '',
      args: [],
    );
  }

  /// `Refund`
  String get pos_refund {
    return Intl.message('Refund', name: 'pos_refund', desc: '', args: []);
  }

  /// `Balance`
  String get pos_balance {
    return Intl.message('Balance', name: 'pos_balance', desc: '', args: []);
  }

  /// `Transfer`
  String get pos_transfer {
    return Intl.message('Transfer', name: 'pos_transfer', desc: '', args: []);
  }

  /// `No table selected`
  String get pos_no_table_selected {
    return Intl.message(
      'No table selected',
      name: 'pos_no_table_selected',
      desc: '',
      args: [],
    );
  }

  /// `No orders yet`
  String get pos_no_orders_yet {
    return Intl.message(
      'No orders yet',
      name: 'pos_no_orders_yet',
      desc: '',
      args: [],
    );
  }

  /// `Total`
  String get pos_total {
    return Intl.message('Total', name: 'pos_total', desc: '', args: []);
  }

  /// `Subtotal`
  String get pos_subtotal {
    return Intl.message('Subtotal', name: 'pos_subtotal', desc: '', args: []);
  }

  /// `Tax`
  String get pos_tax {
    return Intl.message('Tax', name: 'pos_tax', desc: '', args: []);
  }

  /// `Tip`
  String get pos_tip {
    return Intl.message('Tip', name: 'pos_tip', desc: '', args: []);
  }

  /// `Discount`
  String get pos_discount {
    return Intl.message('Discount', name: 'pos_discount', desc: '', args: []);
  }

  /// `Cash`
  String get pos_cash {
    return Intl.message('Cash', name: 'pos_cash', desc: '', args: []);
  }

  /// `Card`
  String get pos_card {
    return Intl.message('Card', name: 'pos_card', desc: '', args: []);
  }

  /// `Debit`
  String get pos_debit {
    return Intl.message('Debit', name: 'pos_debit', desc: '', args: []);
  }

  /// `Offer`
  String get pos_offer {
    return Intl.message('Offer', name: 'pos_offer', desc: '', args: []);
  }

  /// `Confirm`
  String get pos_confirm {
    return Intl.message('Confirm', name: 'pos_confirm', desc: '', args: []);
  }

  /// `Cancel`
  String get pos_cancel {
    return Intl.message('Cancel', name: 'pos_cancel', desc: '', args: []);
  }

  /// `Next`
  String get pos_next {
    return Intl.message('Next', name: 'pos_next', desc: '', args: []);
  }

  /// `Pay`
  String get pos_pay {
    return Intl.message('Pay', name: 'pos_pay', desc: '', args: []);
  }

  /// `Dine In`
  String get pos_dine_in {
    return Intl.message('Dine In', name: 'pos_dine_in', desc: '', args: []);
  }

  /// `Takeaway`
  String get pos_takeaway {
    return Intl.message('Takeaway', name: 'pos_takeaway', desc: '', args: []);
  }

  /// `Delivery`
  String get pos_delivery {
    return Intl.message('Delivery', name: 'pos_delivery', desc: '', args: []);
  }

  /// `Add Tips`
  String get pos_add_tips {
    return Intl.message('Add Tips', name: 'pos_add_tips', desc: '', args: []);
  }

  /// `Add Discount`
  String get pos_add_discount {
    return Intl.message(
      'Add Discount',
      name: 'pos_add_discount',
      desc: '',
      args: [],
    );
  }

  /// `Payment Type`
  String get pos_payment_type {
    return Intl.message(
      'Payment Type',
      name: 'pos_payment_type',
      desc: '',
      args: [],
    );
  }

  /// `Payment Method`
  String get pos_payment_method {
    return Intl.message(
      'Payment Method',
      name: 'pos_payment_method',
      desc: '',
      args: [],
    );
  }

  /// `Split Payment`
  String get pos_split_payment {
    return Intl.message(
      'Split Payment',
      name: 'pos_split_payment',
      desc: '',
      args: [],
    );
  }

  /// `Per Person`
  String get pos_per_person {
    return Intl.message(
      'Per Person',
      name: 'pos_per_person',
      desc: '',
      args: [],
    );
  }

  /// `Per Article`
  String get pos_per_article {
    return Intl.message(
      'Per Article',
      name: 'pos_per_article',
      desc: '',
      args: [],
    );
  }

  /// `Refund Method`
  String get pos_refund_method {
    return Intl.message(
      'Refund Method',
      name: 'pos_refund_method',
      desc: '',
      args: [],
    );
  }

  /// `Refund Reason`
  String get pos_refund_reason {
    return Intl.message(
      'Refund Reason',
      name: 'pos_refund_reason',
      desc: '',
      args: [],
    );
  }

  /// `Order Type`
  String get pos_order_type {
    return Intl.message(
      'Order Type',
      name: 'pos_order_type',
      desc: '',
      args: [],
    );
  }

  /// `Choose Order Type`
  String get pos_choose_order_type {
    return Intl.message(
      'Choose Order Type',
      name: 'pos_choose_order_type',
      desc: '',
      args: [],
    );
  }

  /// `Categories`
  String get pos_categories {
    return Intl.message(
      'Categories',
      name: 'pos_categories',
      desc: '',
      args: [],
    );
  }

  /// `Search items...`
  String get pos_search_items {
    return Intl.message(
      'Search items...',
      name: 'pos_search_items',
      desc: '',
      args: [],
    );
  }

  /// `No items available`
  String get pos_no_items_available {
    return Intl.message(
      'No items available',
      name: 'pos_no_items_available',
      desc: '',
      args: [],
    );
  }

  /// `Operator`
  String get pos_operator {
    return Intl.message('Operator', name: 'pos_operator', desc: '', args: []);
  }

  /// `Date`
  String get pos_date {
    return Intl.message('Date', name: 'pos_date', desc: '', args: []);
  }

  /// `Receipt N°`
  String get pos_receipt_number {
    return Intl.message(
      'Receipt N°',
      name: 'pos_receipt_number',
      desc: '',
      args: [],
    );
  }

  /// `Total Ticket`
  String get pos_total_ticket {
    return Intl.message(
      'Total Ticket',
      name: 'pos_total_ticket',
      desc: '',
      args: [],
    );
  }

  /// `Payment`
  String get pos_payment_section {
    return Intl.message(
      'Payment',
      name: 'pos_payment_section',
      desc: '',
      args: [],
    );
  }

  /// `Total items`
  String get pos_total_items {
    return Intl.message(
      'Total items',
      name: 'pos_total_items',
      desc: '',
      args: [],
    );
  }

  /// `Discount items`
  String get pos_discount_items {
    return Intl.message(
      'Discount items',
      name: 'pos_discount_items',
      desc: '',
      args: [],
    );
  }

  /// `Sub Total`
  String get pos_sub_total {
    return Intl.message('Sub Total', name: 'pos_sub_total', desc: '', args: []);
  }

  /// `Total Tax`
  String get pos_total_tax {
    return Intl.message('Total Tax', name: 'pos_total_tax', desc: '', args: []);
  }

  /// `Total Due`
  String get pos_total_due {
    return Intl.message('Total Due', name: 'pos_total_due', desc: '', args: []);
  }

  /// `Select All`
  String get pos_select_all {
    return Intl.message(
      'Select All',
      name: 'pos_select_all',
      desc: '',
      args: [],
    );
  }

  /// `New Orders`
  String get pos_new_orders {
    return Intl.message(
      'New Orders',
      name: 'pos_new_orders',
      desc: '',
      args: [],
    );
  }

  /// `Accepted`
  String get pos_accepted {
    return Intl.message('Accepted', name: 'pos_accepted', desc: '', args: []);
  }

  /// `Being Prepared`
  String get pos_being_prepared {
    return Intl.message(
      'Being Prepared',
      name: 'pos_being_prepared',
      desc: '',
      args: [],
    );
  }

  /// `Ready`
  String get pos_ready {
    return Intl.message('Ready', name: 'pos_ready', desc: '', args: []);
  }

  /// `Paid`
  String get pos_paid {
    return Intl.message('Paid', name: 'pos_paid', desc: '', args: []);
  }

  /// `Canceled`
  String get pos_canceled {
    return Intl.message('Canceled', name: 'pos_canceled', desc: '', args: []);
  }

  /// `Assist Requests`
  String get pos_assist_requests {
    return Intl.message(
      'Assist Requests',
      name: 'pos_assist_requests',
      desc: '',
      args: [],
    );
  }

  /// `List of Transactions`
  String get transaction_list_title {
    return Intl.message(
      'List of Transactions',
      name: 'transaction_list_title',
      desc: '',
      args: [],
    );
  }

  /// `From`
  String get from_date {
    return Intl.message('From', name: 'from_date', desc: '', args: []);
  }

  /// `To`
  String get to_date {
    return Intl.message('To', name: 'to_date', desc: '', args: []);
  }

  /// `Filter by`
  String get filter_by {
    return Intl.message('Filter by', name: 'filter_by', desc: '', args: []);
  }

  /// `All`
  String get all {
    return Intl.message('All', name: 'all', desc: '', args: []);
  }

  /// `Dine In`
  String get dine_in {
    return Intl.message('Dine In', name: 'dine_in', desc: '', args: []);
  }

  /// `Quick Order`
  String get quick_order {
    return Intl.message('Quick Order', name: 'quick_order', desc: '', args: []);
  }

  /// `Cancellation`
  String get cancellation {
    return Intl.message(
      'Cancellation',
      name: 'cancellation',
      desc: '',
      args: [],
    );
  }

  /// `Zone 1`
  String get zone_1 {
    return Intl.message('Zone 1', name: 'zone_1', desc: '', args: []);
  }

  /// `Zone 2`
  String get zone_2 {
    return Intl.message('Zone 2', name: 'zone_2', desc: '', args: []);
  }

  /// `Return`
  String get retour {
    return Intl.message('Return', name: 'retour', desc: '', args: []);
  }

  /// `Print`
  String get print {
    return Intl.message('Print', name: 'print', desc: '', args: []);
  }

  /// `Generate invoice`
  String get generate_invoice {
    return Intl.message(
      'Generate invoice',
      name: 'generate_invoice',
      desc: '',
      args: [],
    );
  }

  /// `Cancel ticket`
  String get cancel_ticket {
    return Intl.message(
      'Cancel ticket',
      name: 'cancel_ticket',
      desc: '',
      args: [],
    );
  }

  /// `Error: {message}`
  String error_message(String message) {
    return Intl.message(
      'Error: $message',
      name: 'error_message',
      desc: 'Error message with dynamic content',
      args: [message],
    );
  }

  /// `Total {amount}`
  String total_amount(String amount) {
    return Intl.message(
      'Total $amount',
      name: 'total_amount',
      desc: 'Total amount label with dynamic value',
      args: [amount],
    );
  }

  /// `Transaction details`
  String get transaction_details_title {
    return Intl.message(
      'Transaction details',
      name: 'transaction_details_title',
      desc: '',
      args: [],
    );
  }

  /// `Transaction ID`
  String get transaction_id {
    return Intl.message(
      'Transaction ID',
      name: 'transaction_id',
      desc: '',
      args: [],
    );
  }

  /// `Server / Cashier`
  String get server_cashier {
    return Intl.message(
      'Server / Cashier',
      name: 'server_cashier',
      desc: '',
      args: [],
    );
  }

  /// `Table / Type`
  String get table_type {
    return Intl.message('Table / Type', name: 'table_type', desc: '', args: []);
  }

  /// `Client`
  String get client {
    return Intl.message('Client', name: 'client', desc: '', args: []);
  }

  /// `List of ordered items`
  String get ordered_items_list {
    return Intl.message(
      'List of ordered items',
      name: 'ordered_items_list',
      desc: '',
      args: [],
    );
  }

  /// `Item`
  String get item {
    return Intl.message('Item', name: 'item', desc: '', args: []);
  }

  /// `QTY`
  String get quantity {
    return Intl.message('QTY', name: 'quantity', desc: '', args: []);
  }

  /// `Price (TND)`
  String get price_tnd {
    return Intl.message('Price (TND)', name: 'price_tnd', desc: '', args: []);
  }

  /// `VAT (%)`
  String get vat_percent {
    return Intl.message('VAT (%)', name: 'vat_percent', desc: '', args: []);
  }

  /// `Total Line`
  String get total_line {
    return Intl.message('Total Line', name: 'total_line', desc: '', args: []);
  }

  /// `Payment Method:`
  String get payment_method {
    return Intl.message(
      'Payment Method:',
      name: 'payment_method',
      desc: '',
      args: [],
    );
  }

  /// `Mode`
  String get mode {
    return Intl.message('Mode', name: 'mode', desc: '', args: []);
  }

  /// `Amount (TND)`
  String get amount_tnd {
    return Intl.message('Amount (TND)', name: 'amount_tnd', desc: '', args: []);
  }

  /// `Cost Summary:`
  String get cost_summary {
    return Intl.message(
      'Cost Summary:',
      name: 'cost_summary',
      desc: '',
      args: [],
    );
  }

  /// `Basic price`
  String get basic_price {
    return Intl.message('Basic price', name: 'basic_price', desc: '', args: []);
  }

  /// `Discount`
  String get discount {
    return Intl.message('Discount', name: 'discount', desc: '', args: []);
  }

  /// `VAT`
  String get vat {
    return Intl.message('VAT', name: 'vat', desc: '', args: []);
  }

  /// `Total Excluded VAT (HT)`
  String get total_excluded_vat {
    return Intl.message(
      'Total Excluded VAT (HT)',
      name: 'total_excluded_vat',
      desc: '',
      args: [],
    );
  }

  /// `Total Included VAT (TTC)`
  String get total_included_vat {
    return Intl.message(
      'Total Included VAT (TTC)',
      name: 'total_included_vat',
      desc: '',
      args: [],
    );
  }

  /// `Print duplicate`
  String get print_duplicate {
    return Intl.message(
      'Print duplicate',
      name: 'print_duplicate',
      desc: '',
      args: [],
    );
  }

  /// `Card`
  String get card {
    return Intl.message('Card', name: 'card', desc: '', args: []);
  }

  /// `Online`
  String get online {
    return Intl.message('Online', name: 'online', desc: '', args: []);
  }

  /// `Paid`
  String get paid {
    return Intl.message('Paid', name: 'paid', desc: '', args: []);
  }

  /// `Pending`
  String get pending {
    return Intl.message('Pending', name: 'pending', desc: '', args: []);
  }

  /// `Cancelled`
  String get cancelled {
    return Intl.message('Cancelled', name: 'cancelled', desc: '', args: []);
  }

  /// `Add catalogue`
  String get add_catalog {
    return Intl.message(
      'Add catalogue',
      name: 'add_catalog',
      desc: '',
      args: [],
    );
  }

  /// `Created by`
  String get created_by {
    return Intl.message('Created by', name: 'created_by', desc: '', args: []);
  }

  /// `Items`
  String get items {
    return Intl.message('Items', name: 'items', desc: '', args: []);
  }

  /// `Open`
  String get open {
    return Intl.message('Open', name: 'open', desc: '', args: []);
  }

  /// `Choose a name`
  String get choose_name {
    return Intl.message(
      'Choose a name',
      name: 'choose_name',
      desc: '',
      args: [],
    );
  }

  /// `If you want to add it from the ERP, yuou can create it here`
  String get create_from_erp_message {
    return Intl.message(
      'If you want to add it from the ERP, yuou can create it here',
      name: 'create_from_erp_message',
      desc: '',
      args: [],
    );
  }

  /// `Create a new catalogue`
  String get create_new_catalog {
    return Intl.message(
      'Create a new catalogue',
      name: 'create_new_catalog',
      desc: '',
      args: [],
    );
  }

  /// `If you have a CSV-ready file, you can import here`
  String get import_csv_info {
    return Intl.message(
      'If you have a CSV-ready file, you can import here',
      name: 'import_csv_info',
      desc: '',
      args: [],
    );
  }

  /// `Import CSV File`
  String get import_csv_file {
    return Intl.message(
      'Import CSV File',
      name: 'import_csv_file',
      desc: '',
      args: [],
    );
  }

  /// `Add new category`
  String get add_new_category {
    return Intl.message(
      'Add new category',
      name: 'add_new_category',
      desc: '',
      args: [],
    );
  }

  /// `Category`
  String get category {
    return Intl.message('Category', name: 'category', desc: '', args: []);
  }

  /// `Sub Category`
  String get sub_categroy {
    return Intl.message(
      'Sub Category',
      name: 'sub_categroy',
      desc: '',
      args: [],
    );
  }

  /// `Extra`
  String get extra {
    return Intl.message('Extra', name: 'extra', desc: '', args: []);
  }

  /// `Category details`
  String get category_details {
    return Intl.message(
      'Category details',
      name: 'category_details',
      desc: '',
      args: [],
    );
  }

  /// `Inactive`
  String get inactive {
    return Intl.message('Inactive', name: 'inactive', desc: '', args: []);
  }

  /// `Item Name`
  String get item_name {
    return Intl.message('Item Name', name: 'item_name', desc: '', args: []);
  }

  /// `Choices`
  String get choices {
    return Intl.message('Choices', name: 'choices', desc: '', args: []);
  }

  /// `SKU`
  String get sku {
    return Intl.message('SKU', name: 'sku', desc: '', args: []);
  }

  /// `Type Choice`
  String get type_choice {
    return Intl.message('Type Choice', name: 'type_choice', desc: '', args: []);
  }

  /// `Extra name`
  String get extra_name {
    return Intl.message('Extra name', name: 'extra_name', desc: '', args: []);
  }

  /// `Price TTC`
  String get price_ttc {
    return Intl.message('Price TTC', name: 'price_ttc', desc: '', args: []);
  }

  /// `Tax`
  String get tax {
    return Intl.message('Tax', name: 'tax', desc: '', args: []);
  }

  /// `Create`
  String get create {
    return Intl.message('Create', name: 'create', desc: '', args: []);
  }

  /// `Create a new category`
  String get create_new_category {
    return Intl.message(
      'Create a new category',
      name: 'create_new_category',
      desc: '',
      args: [],
    );
  }

  /// `Item details`
  String get item_details {
    return Intl.message(
      'Item details',
      name: 'item_details',
      desc: '',
      args: [],
    );
  }

  /// `Size`
  String get size {
    return Intl.message('Size', name: 'size', desc: '', args: []);
  }

  /// `Add choice`
  String get add_choice {
    return Intl.message('Add choice', name: 'add_choice', desc: '', args: []);
  }

  /// `Menu name`
  String get menu_name {
    return Intl.message('Menu name', name: 'menu_name', desc: '', args: []);
  }

  /// `Total items`
  String get total_items {
    return Intl.message('Total items', name: 'total_items', desc: '', args: []);
  }

  /// `Create new menu`
  String get create_new_menu {
    return Intl.message(
      'Create new menu',
      name: 'create_new_menu',
      desc: '',
      args: [],
    );
  }

  /// `Category client`
  String get category_client {
    return Intl.message(
      'Category client',
      name: 'category_client',
      desc: '',
      args: [],
    );
  }

  /// `Category name`
  String get category_name {
    return Intl.message(
      'Category name',
      name: 'category_name',
      desc: '',
      args: [],
    );
  }

  /// `Parent category`
  String get parent_category {
    return Intl.message(
      'Parent category',
      name: 'parent_category',
      desc: '',
      args: [],
    );
  }

  /// `Parent category client`
  String get parent_category_client {
    return Intl.message(
      'Parent category client',
      name: 'parent_category_client',
      desc: '',
      args: [],
    );
  }

  /// `Configuration`
  String get configuration {
    return Intl.message(
      'Configuration',
      name: 'configuration',
      desc: '',
      args: [],
    );
  }

  /// `Table of departments`
  String get table_of_departments {
    return Intl.message(
      'Table of departments',
      name: 'table_of_departments',
      desc: '',
      args: [],
    );
  }

  /// `Create new department`
  String get create_new_department {
    return Intl.message(
      'Create new department',
      name: 'create_new_department',
      desc: '',
      args: [],
    );
  }

  /// `Department description (optional)`
  String get department_description {
    return Intl.message(
      'Department description (optional)',
      name: 'department_description',
      desc: '',
      args: [],
    );
  }

  /// `Select the chef of this department`
  String get department_chief {
    return Intl.message(
      'Select the chef of this department',
      name: 'department_chief',
      desc: '',
      args: [],
    );
  }

  /// `Choose the chef specialist categories (optional)`
  String get choose_chef_specialist_categories_optional {
    return Intl.message(
      'Choose the chef specialist categories (optional)',
      name: 'choose_chef_specialist_categories_optional',
      desc: '',
      args: [],
    );
  }

  /// `Edit department`
  String get edit_department {
    return Intl.message(
      'Edit department',
      name: 'edit_department',
      desc: '',
      args: [],
    );
  }

  /// `Departments`
  String get departments {
    return Intl.message('Departments', name: 'departments', desc: '', args: []);
  }

  /// `Organize your KDS chefs interface by departments\nto streamline and expedite your clients' orders.`
  String get organize_kds_chefs_by_departments_description {
    return Intl.message(
      'Organize your KDS chefs interface by departments\nto streamline and expedite your clients\' orders.',
      name: 'organize_kds_chefs_by_departments_description',
      desc: '',
      args: [],
    );
  }

  /// `Advanced mode`
  String get advanced_mode {
    return Intl.message(
      'Advanced mode',
      name: 'advanced_mode',
      desc: '',
      args: [],
    );
  }

  /// `New orders`
  String get new_orders {
    return Intl.message('New orders', name: 'new_orders', desc: '', args: []);
  }

  /// `Priority to serve`
  String get priority_to_serve {
    return Intl.message(
      'Priority to serve',
      name: 'priority_to_serve',
      desc: '',
      args: [],
    );
  }

  /// `All orders`
  String get all_orders {
    return Intl.message('All orders', name: 'all_orders', desc: '', args: []);
  }

  /// `Ready to serve`
  String get ready_to_serve {
    return Intl.message(
      'Ready to serve',
      name: 'ready_to_serve',
      desc: '',
      args: [],
    );
  }

  /// `No technical sheets available`
  String get no_technical_sheets_available {
    return Intl.message(
      'No technical sheets available',
      name: 'no_technical_sheets_available',
      desc: '',
      args: [],
    );
  }

  /// `technical sheet available`
  String get technical_sheet_singular {
    return Intl.message(
      'technical sheet available',
      name: 'technical_sheet_singular',
      desc: '',
      args: [],
    );
  }

  /// `technical sheets available`
  String get technical_sheets_plural {
    return Intl.message(
      'technical sheets available',
      name: 'technical_sheets_plural',
      desc: '',
      args: [],
    );
  }

  /// `Technical Sheet`
  String get technical_sheet {
    return Intl.message(
      'Technical Sheet',
      name: 'technical_sheet',
      desc: '',
      args: [],
    );
  }

  /// `Articles`
  String get articles {
    return Intl.message('Articles', name: 'articles', desc: '', args: []);
  }

  /// `Order`
  String get order {
    return Intl.message('Order', name: 'order', desc: '', args: []);
  }

  /// `filter`
  String get filter {
    return Intl.message('filter', name: 'filter', desc: '', args: []);
  }

  /// `Stats`
  String get quick_stats {
    return Intl.message('Stats', name: 'quick_stats', desc: '', args: []);
  }

  /// `Configure`
  String get configure {
    return Intl.message('Configure', name: 'configure', desc: '', args: []);
  }

  /// `All Reservations`
  String get all_reservations {
    return Intl.message(
      'All Reservations',
      name: 'all_reservations',
      desc: '',
      args: [],
    );
  }

  /// `Add Reservations`
  String get add_reservations {
    return Intl.message(
      'Add Reservations',
      name: 'add_reservations',
      desc: '',
      args: [],
    );
  }

  /// `Total`
  String get total {
    return Intl.message('Total', name: 'total', desc: '', args: []);
  }

  /// `Pending`
  String get Pending {
    return Intl.message('Pending', name: 'Pending', desc: '', args: []);
  }

  /// `Clients`
  String get Clients {
    return Intl.message('Clients', name: 'Clients', desc: '', args: []);
  }

  /// `Returning`
  String get Returning {
    return Intl.message('Returning', name: 'Returning', desc: '', args: []);
  }

  /// `Accepted`
  String get accepted {
    return Intl.message('Accepted', name: 'accepted', desc: '', args: []);
  }

  /// `Accepted Paid`
  String get accepted_paid {
    return Intl.message(
      'Accepted Paid',
      name: 'accepted_paid',
      desc: '',
      args: [],
    );
  }

  /// `Awaiting Payment`
  String get awaiting_payment {
    return Intl.message(
      'Awaiting Payment',
      name: 'awaiting_payment',
      desc: '',
      args: [],
    );
  }

  /// `Wait List`
  String get wait_list {
    return Intl.message('Wait List', name: 'wait_list', desc: '', args: []);
  }

  /// `Checked In`
  String get checked_in {
    return Intl.message('Checked In', name: 'checked_in', desc: '', args: []);
  }

  /// `Full`
  String get full {
    return Intl.message('Full', name: 'full', desc: '', args: []);
  }

  /// `Refused`
  String get refused {
    return Intl.message('Refused', name: 'refused', desc: '', args: []);
  }

  /// `No Show`
  String get no_show {
    return Intl.message('No Show', name: 'no_show', desc: '', args: []);
  }

  /// `Statistic`
  String get statistic {
    return Intl.message('Statistic', name: 'statistic', desc: '', args: []);
  }

  /// `Feedback`
  String get feedback {
    return Intl.message('Feedback', name: 'feedback', desc: '', args: []);
  }

  /// `NPS Survey`
  String get nps_survey {
    return Intl.message('NPS Survey', name: 'nps_survey', desc: '', args: []);
  }

  /// `Customers`
  String get customers {
    return Intl.message('Customers', name: 'customers', desc: '', args: []);
  }

  /// `Fidelity`
  String get fidelity {
    return Intl.message('Fidelity', name: 'fidelity', desc: '', args: []);
  }

  /// `Returning`
  String get returning {
    return Intl.message('Returning', name: 'returning', desc: '', args: []);
  }

  /// `Clients`
  String get clients {
    return Intl.message('Clients', name: 'clients', desc: '', args: []);
  }

  /// `Add reservation`
  String get add_reservation {
    return Intl.message(
      'Add reservation',
      name: 'add_reservation',
      desc: '',
      args: [],
    );
  }

  /// `By Date`
  String get by_date {
    return Intl.message('By Date', name: 'by_date', desc: '', args: []);
  }

  /// `Reset`
  String get reset {
    return Intl.message('Reset', name: 'reset', desc: '', args: []);
  }

  /// `Select date`
  String get select_date {
    return Intl.message('Select date', name: 'select_date', desc: '', args: []);
  }

  /// `Date range`
  String get date_range {
    return Intl.message('Date range', name: 'date_range', desc: '', args: []);
  }

  /// `By Status`
  String get by_status {
    return Intl.message('By Status', name: 'by_status', desc: '', args: []);
  }

  /// `Add Book`
  String get add_book {
    return Intl.message('Add Book', name: 'add_book', desc: '', args: []);
  }

  /// `Client information`
  String get client_information {
    return Intl.message(
      'Client information',
      name: 'client_information',
      desc: '',
      args: [],
    );
  }

  /// `Booking information`
  String get booking_information {
    return Intl.message(
      'Booking information',
      name: 'booking_information',
      desc: '',
      args: [],
    );
  }

  /// `Sport type`
  String get sport_type {
    return Intl.message('Sport type', name: 'sport_type', desc: '', args: []);
  }

  /// `Selected terrain`
  String get selected_terrain {
    return Intl.message(
      'Selected terrain',
      name: 'selected_terrain',
      desc: '',
      args: [],
    );
  }

  /// `Add coach`
  String get add_coach {
    return Intl.message('Add coach', name: 'add_coach', desc: '', args: []);
  }

  /// `Equipment included`
  String get equipment_included {
    return Intl.message(
      'Equipment included',
      name: 'equipment_included',
      desc: '',
      args: [],
    );
  }

  /// `Enter email`
  String get enter_email {
    return Intl.message('Enter email', name: 'enter_email', desc: '', args: []);
  }

  /// `Mark as guest`
  String get mark_as_guest {
    return Intl.message(
      'Mark as guest',
      name: 'mark_as_guest',
      desc: '',
      args: [],
    );
  }

  /// `Client Name`
  String get client_name {
    return Intl.message('Client Name', name: 'client_name', desc: '', args: []);
  }

  /// `Pick a date`
  String get pick_date {
    return Intl.message('Pick a date', name: 'pick_date', desc: '', args: []);
  }

  /// `Pick a time`
  String get pick_time {
    return Intl.message('Pick a time', name: 'pick_time', desc: '', args: []);
  }

  /// `Table Number`
  String get table_number {
    return Intl.message(
      'Table Number',
      name: 'table_number',
      desc: '',
      args: [],
    );
  }

  /// `Number of Guests`
  String get number_of_guests {
    return Intl.message(
      'Number of Guests',
      name: 'number_of_guests',
      desc: '',
      args: [],
    );
  }

  /// `Team Building`
  String get team_building {
    return Intl.message(
      'Team Building',
      name: 'team_building',
      desc: '',
      args: [],
    );
  }

  /// `Select an occasion`
  String get select_an_occasion {
    return Intl.message(
      'Select an occasion',
      name: 'select_an_occasion',
      desc: '',
      args: [],
    );
  }

  /// `Consumer Profile`
  String get consumer_profile {
    return Intl.message(
      'Consumer Profile',
      name: 'consumer_profile',
      desc: '',
      args: [],
    );
  }

  /// `Select Area`
  String get select_area {
    return Intl.message('Select Area', name: 'select_area', desc: '', args: []);
  }

  /// `Add a special request`
  String get add_a_special_request {
    return Intl.message(
      'Add a special request',
      name: 'add_a_special_request',
      desc: '',
      args: [],
    );
  }

  /// `Without alcohol`
  String get without_alcohol {
    return Intl.message(
      'Without alcohol',
      name: 'without_alcohol',
      desc: '',
      args: [],
    );
  }

  /// `With alcohol`
  String get with_alcohol {
    return Intl.message(
      'With alcohol',
      name: 'with_alcohol',
      desc: '',
      args: [],
    );
  }

  /// `Moderate`
  String get moderate {
    return Intl.message('Moderate', name: 'moderate', desc: '', args: []);
  }

  /// `Main Room`
  String get main_room {
    return Intl.message('Main Room', name: 'main_room', desc: '', args: []);
  }

  /// `Open Space`
  String get open_space {
    return Intl.message('Open Space', name: 'open_space', desc: '', args: []);
  }

  /// `Please enter a valid date`
  String get please_enter_a_valid_date {
    return Intl.message(
      'Please enter a valid date',
      name: 'please_enter_a_valid_date',
      desc: '',
      args: [],
    );
  }

  /// `Family dinner`
  String get family_dinner {
    return Intl.message(
      'Family dinner',
      name: 'family_dinner',
      desc: '',
      args: [],
    );
  }

  /// `Romantic dinner`
  String get romantic_dinner {
    return Intl.message(
      'Romantic dinner',
      name: 'romantic_dinner',
      desc: '',
      args: [],
    );
  }

  /// `Birthday`
  String get birthday {
    return Intl.message('Birthday', name: 'birthday', desc: '', args: []);
  }

  /// `Your Reservation`
  String get your_reservation {
    return Intl.message(
      'Your Reservation',
      name: 'your_reservation',
      desc: '',
      args: [],
    );
  }

  /// `Is made successfully`
  String get is_made_successfully {
    return Intl.message(
      'Is made successfully',
      name: 'is_made_successfully',
      desc: '',
      args: [],
    );
  }

  /// `Ok`
  String get ok {
    return Intl.message('Ok', name: 'ok', desc: '', args: []);
  }

  /// `Show results`
  String get show_results {
    return Intl.message(
      'Show results',
      name: 'show_results',
      desc: '',
      args: [],
    );
  }

  /// `Select status`
  String get select_status {
    return Intl.message(
      'Select status',
      name: 'select_status',
      desc: '',
      args: [],
    );
  }

  /// `Select time`
  String get select_time {
    return Intl.message('Select time', name: 'select_time', desc: '', args: []);
  }

  /// `Reservation details`
  String get reservation_details {
    return Intl.message(
      'Reservation details',
      name: 'reservation_details',
      desc: '',
      args: [],
    );
  }

  /// `Date`
  String get date {
    return Intl.message('Date', name: 'date', desc: '', args: []);
  }

  /// `Time`
  String get time {
    return Intl.message('Time', name: 'time', desc: '', args: []);
  }

  /// `Area`
  String get area {
    return Intl.message('Area', name: 'area', desc: '', args: []);
  }

  /// `Occasion`
  String get occasion {
    return Intl.message('Occasion', name: 'occasion', desc: '', args: []);
  }

  /// `Special Request`
  String get special_request {
    return Intl.message(
      'Special Request',
      name: 'special_request',
      desc: '',
      args: [],
    );
  }

  /// `Participants`
  String get participants {
    return Intl.message(
      'Participants',
      name: 'participants',
      desc: '',
      args: [],
    );
  }

  /// `No participants`
  String get no_participants {
    return Intl.message(
      'No participants',
      name: 'no_participants',
      desc: '',
      args: [],
    );
  }

  /// `Guests`
  String get guests {
    return Intl.message('Guests', name: 'guests', desc: '', args: []);
  }

  /// `General Settings`
  String get general_settings {
    return Intl.message(
      'General Settings',
      name: 'general_settings',
      desc: '',
      args: [],
    );
  }

  /// `Table & Capacity Management`
  String get table_capacity_management {
    return Intl.message(
      'Table & Capacity Management',
      name: 'table_capacity_management',
      desc: '',
      args: [],
    );
  }

  /// `Time & Scheduling Rules`
  String get time_scheduling_rules {
    return Intl.message(
      'Time & Scheduling Rules',
      name: 'time_scheduling_rules',
      desc: '',
      args: [],
    );
  }

  /// `Cancellation & No-Show Policies`
  String get cancellation_no_show_policies {
    return Intl.message(
      'Cancellation & No-Show Policies',
      name: 'cancellation_no_show_policies',
      desc: '',
      args: [],
    );
  }

  /// `Notifications & Integration`
  String get notifications_integration {
    return Intl.message(
      'Notifications & Integration',
      name: 'notifications_integration',
      desc: '',
      args: [],
    );
  }

  /// `Advanced Features`
  String get advanced_features {
    return Intl.message(
      'Advanced Features',
      name: 'advanced_features',
      desc: '',
      args: [],
    );
  }

  /// `Last minute booking cutoff`
  String get last_minute_booking_cutoff {
    return Intl.message(
      'Last minute booking cutoff',
      name: 'last_minute_booking_cutoff',
      desc: '',
      args: [],
    );
  }

  /// `Enable/Disable reservation`
  String get enable_disable_reservations {
    return Intl.message(
      'Enable/Disable reservation',
      name: 'enable_disable_reservations',
      desc: '',
      args: [],
    );
  }

  /// `Reservation lead time`
  String get reservation_lead_time {
    return Intl.message(
      'Reservation lead time',
      name: 'reservation_lead_time',
      desc: '',
      args: [],
    );
  }

  /// `Minimum guests`
  String get min_guests {
    return Intl.message(
      'Minimum guests',
      name: 'min_guests',
      desc: '',
      args: [],
    );
  }

  /// `Maximum guests`
  String get max_guests {
    return Intl.message(
      'Maximum guests',
      name: 'max_guests',
      desc: '',
      args: [],
    );
  }

  /// `Add zones`
  String get add_zones {
    return Intl.message('Add zones', name: 'add_zones', desc: '', args: []);
  }

  /// `Select zone of reservation`
  String get select_zone_of_reservation {
    return Intl.message(
      'Select zone of reservation',
      name: 'select_zone_of_reservation',
      desc: '',
      args: [],
    );
  }

  /// `Manual table assgnment vs. Auto`
  String get manual_table_assignment_auto {
    return Intl.message(
      'Manual table assgnment vs. Auto',
      name: 'manual_table_assignment_auto',
      desc: '',
      args: [],
    );
  }

  /// `Select`
  String get select {
    return Intl.message('Select', name: 'select', desc: '', args: []);
  }

  /// `Maximum Daily Reservation per consumer`
  String get maximum_daily_reservation_per_consumer {
    return Intl.message(
      'Maximum Daily Reservation per consumer',
      name: 'maximum_daily_reservation_per_consumer',
      desc: '',
      args: [],
    );
  }

  /// `Add consumer profile`
  String get add_consumer_profile {
    return Intl.message(
      'Add consumer profile',
      name: 'add_consumer_profile',
      desc: '',
      args: [],
    );
  }

  /// `Add Area`
  String get add_area {
    return Intl.message('Add Area', name: 'add_area', desc: '', args: []);
  }

  /// `Consumer Special Requests Handling`
  String get consumer_special_requests_handling {
    return Intl.message(
      'Consumer Special Requests Handling',
      name: 'consumer_special_requests_handling',
      desc: '',
      args: [],
    );
  }

  /// `Auto-Blacklist for frequent no-shows`
  String get auto_blacklist_for_frequent_no_shows {
    return Intl.message(
      'Auto-Blacklist for frequent no-shows',
      name: 'auto_blacklist_for_frequent_no_shows',
      desc: '',
      args: [],
    );
  }

  /// `Auto block after no-shows`
  String get auto_block_after_no_shows {
    return Intl.message(
      'Auto block after no-shows',
      name: 'auto_block_after_no_shows',
      desc: '',
      args: [],
    );
  }

  /// `Reminder Notifications`
  String get reminder_notifications {
    return Intl.message(
      'Reminder Notifications',
      name: 'reminder_notifications',
      desc: '',
      args: [],
    );
  }

  /// `Reservation Modification Alerts for client`
  String get reservation_modification_alerts_for_client {
    return Intl.message(
      'Reservation Modification Alerts for client',
      name: 'reservation_modification_alerts_for_client',
      desc: '',
      args: [],
    );
  }

  /// `Event type`
  String get event_type {
    return Intl.message('Event type', name: 'event_type', desc: '', args: []);
  }

  /// `Event time`
  String get event_time {
    return Intl.message('Event time', name: 'event_time', desc: '', args: []);
  }

  /// `Event date`
  String get event_date {
    return Intl.message('Event date', name: 'event_date', desc: '', args: []);
  }

  /// `Price event (passe)`
  String get price_event_passe {
    return Intl.message(
      'Price event (passe)',
      name: 'price_event_passe',
      desc: '',
      args: [],
    );
  }

  /// `Price event`
  String get price_event {
    return Intl.message('Price event', name: 'price_event', desc: '', args: []);
  }

  /// `Consumable value`
  String get consumable_value {
    return Intl.message(
      'Consumable value',
      name: 'consumable_value',
      desc: '',
      args: [],
    );
  }

  /// `Add events release`
  String get add_events_release {
    return Intl.message(
      'Add events release',
      name: 'add_events_release',
      desc: '',
      args: [],
    );
  }

  /// `First release`
  String get first_release {
    return Intl.message(
      'First release',
      name: 'first_release',
      desc: '',
      args: [],
    );
  }

  /// `Add release`
  String get add_release {
    return Intl.message('Add release', name: 'add_release', desc: '', args: []);
  }

  /// `Wait list management`
  String get wait_list_management {
    return Intl.message(
      'Wait list management',
      name: 'wait_list_management',
      desc: '',
      args: [],
    );
  }

  /// `Auto fill wait lists spots`
  String get auto_fill_wait_lists_spots {
    return Intl.message(
      'Auto fill wait lists spots',
      name: 'auto_fill_wait_lists_spots',
      desc: '',
      args: [],
    );
  }

  /// `Maximum guests allowed`
  String get maximum_guests_allowed {
    return Intl.message(
      'Maximum guests allowed',
      name: 'maximum_guests_allowed',
      desc: '',
      args: [],
    );
  }

  /// `Event name`
  String get event_name {
    return Intl.message('Event name', name: 'event_name', desc: '', args: []);
  }

  /// `Force prepayment for special event`
  String get force_prepayment_for_special_event {
    return Intl.message(
      'Force prepayment for special event',
      name: 'force_prepayment_for_special_event',
      desc: '',
      args: [],
    );
  }

  /// `Prepayment for special event`
  String get prepayment_for_special_event {
    return Intl.message(
      'Prepayment for special event',
      name: 'prepayment_for_special_event',
      desc: '',
      args: [],
    );
  }

  /// `Time Selector`
  String get time_selector {
    return Intl.message(
      'Time Selector',
      name: 'time_selector',
      desc: '',
      args: [],
    );
  }

  /// `Last minute booking cutoff`
  String get last_minute_bboking_cutoff {
    return Intl.message(
      'Last minute booking cutoff',
      name: 'last_minute_bboking_cutoff',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a price`
  String get please_enter_a_price {
    return Intl.message(
      'Please enter a price',
      name: 'please_enter_a_price',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid price`
  String get please_enter_a_valid_price {
    return Intl.message(
      'Please enter a valid price',
      name: 'please_enter_a_valid_price',
      desc: '',
      args: [],
    );
  }

  /// `The price cannot be negative`
  String get the_price_cannot_be_negative {
    return Intl.message(
      'The price cannot be negative',
      name: 'the_price_cannot_be_negative',
      desc: '',
      args: [],
    );
  }

  /// `Today`
  String get today {
    return Intl.message('Today', name: 'today', desc: '', args: []);
  }

  /// `Yesterday`
  String get yesterday {
    return Intl.message('Yesterday', name: 'yesterday', desc: '', args: []);
  }

  /// `Tomorrow`
  String get tomorrow {
    return Intl.message('Tomorrow', name: 'tomorrow', desc: '', args: []);
  }

  /// `Rest`
  String get rest {
    return Intl.message('Rest', name: 'rest', desc: '', args: []);
  }

  /// `Avance`
  String get avance {
    return Intl.message('Avance', name: 'avance', desc: '', args: []);
  }

  /// `Start/End time`
  String get start_end_time {
    return Intl.message(
      'Start/End time',
      name: 'start_end_time',
      desc: '',
      args: [],
    );
  }

  /// `All dates`
  String get all_dates {
    return Intl.message('All dates', name: 'all_dates', desc: '', args: []);
  }

  /// `Custom`
  String get custom {
    return Intl.message('Custom', name: 'custom', desc: '', args: []);
  }

  /// `Week`
  String get week {
    return Intl.message('Week', name: 'week', desc: '', args: []);
  }

  /// `Two weeks`
  String get two_weeks {
    return Intl.message('Two weeks', name: 'two_weeks', desc: '', args: []);
  }

  /// `Month`
  String get month {
    return Intl.message('Month', name: 'month', desc: '', args: []);
  }

  /// `Start date`
  String get start_date {
    return Intl.message('Start date', name: 'start_date', desc: '', args: []);
  }

  /// `End date`
  String get end_date {
    return Intl.message('End date', name: 'end_date', desc: '', args: []);
  }

  /// `No reservations found`
  String get no_reservations_found {
    return Intl.message(
      'No reservations found',
      name: 'no_reservations_found',
      desc: '',
      args: [],
    );
  }

  /// `Changes saved`
  String get changes_saved {
    return Intl.message(
      'Changes saved',
      name: 'changes_saved',
      desc: '',
      args: [],
    );
  }

  /// `Enter participant name`
  String get enter_participant_name {
    return Intl.message(
      'Enter participant name',
      name: 'enter_participant_name',
      desc: '',
      args: [],
    );
  }

  /// `Participant name`
  String get participant_name {
    return Intl.message(
      'Participant name',
      name: 'participant_name',
      desc: '',
      args: [],
    );
  }

  /// `Edit reservation`
  String get edit_reservation {
    return Intl.message(
      'Edit reservation',
      name: 'edit_reservation',
      desc: '',
      args: [],
    );
  }

  /// `Client name required`
  String get client_name_required {
    return Intl.message(
      'Client name required',
      name: 'client_name_required',
      desc: '',
      args: [],
    );
  }

  /// `Bank transfer`
  String get bank_transfer {
    return Intl.message(
      'Bank transfer',
      name: 'bank_transfer',
      desc: '',
      args: [],
    );
  }

  /// `Enter bank transfer details`
  String get enter_bank_transfer {
    return Intl.message(
      'Enter bank transfer details',
      name: 'enter_bank_transfer',
      desc: '',
      args: [],
    );
  }

  /// `TPE`
  String get tpe {
    return Intl.message('TPE', name: 'tpe', desc: '', args: []);
  }

  /// `Cash payment`
  String get cash_payment {
    return Intl.message(
      'Cash payment',
      name: 'cash_payment',
      desc: '',
      args: [],
    );
  }

  /// `Pay advance with`
  String get pay_advance_with {
    return Intl.message(
      'Pay advance with',
      name: 'pay_advance_with',
      desc: '',
      args: [],
    );
  }

  /// `Payment information`
  String get payment_information {
    return Intl.message(
      'Payment information',
      name: 'payment_information',
      desc: '',
      args: [],
    );
  }

  /// `Add internal note`
  String get add_internal_note {
    return Intl.message(
      'Add internal note',
      name: 'add_internal_note',
      desc: '',
      args: [],
    );
  }

  /// `Type of service`
  String get type_of_service {
    return Intl.message(
      'Type of service',
      name: 'type_of_service',
      desc: '',
      args: [],
    );
  }

  /// `Service number`
  String get service_number {
    return Intl.message(
      'Service number',
      name: 'service_number',
      desc: '',
      args: [],
    );
  }

  /// `Select extras`
  String get select_extras {
    return Intl.message(
      'Select extras',
      name: 'select_extras',
      desc: '',
      args: [],
    );
  }

  /// `Choose staff`
  String get choose_staff {
    return Intl.message(
      'Choose staff',
      name: 'choose_staff',
      desc: '',
      args: [],
    );
  }

  /// `Pick a service`
  String get pick_service {
    return Intl.message(
      'Pick a service',
      name: 'pick_service',
      desc: '',
      args: [],
    );
  }

  /// `What types of services do you typically book?`
  String get What_types_of_services_do_you_typically_book {
    return Intl.message(
      'What types of services do you typically book?',
      name: 'What_types_of_services_do_you_typically_book',
      desc: '',
      args: [],
    );
  }

  /// `Service`
  String get service {
    return Intl.message('Service', name: 'service', desc: '', args: []);
  }

  /// `Pack`
  String get pack {
    return Intl.message('Pack', name: 'pack', desc: '', args: []);
  }

  /// `Book`
  String get book {
    return Intl.message('Book', name: 'book', desc: '', args: []);
  }

  /// `Add book for pack`
  String get add_book_for_pack {
    return Intl.message(
      'Add book for pack',
      name: 'add_book_for_pack',
      desc: '',
      args: [],
    );
  }

  /// `Cin number`
  String get cin_number {
    return Intl.message('Cin number', name: 'cin_number', desc: '', args: []);
  }

  /// `Cin`
  String get cin {
    return Intl.message('Cin', name: 'cin', desc: '', args: []);
  }

  /// `Phone number 1`
  String get phone_number_1 {
    return Intl.message(
      'Phone number 1',
      name: 'phone_number_1',
      desc: '',
      args: [],
    );
  }

  /// `Phone number 2`
  String get phone_number_2 {
    return Intl.message(
      'Phone number 2',
      name: 'phone_number_2',
      desc: '',
      args: [],
    );
  }

  /// `No zones available`
  String get no_zones_available {
    return Intl.message(
      'No zones available',
      name: 'no_zones_available',
      desc: '',
      args: [],
    );
  }

  /// `Update`
  String get update {
    return Intl.message('Update', name: 'update', desc: '', args: []);
  }

  /// `Edit zone`
  String get edit_zone {
    return Intl.message('Edit zone', name: 'edit_zone', desc: '', args: []);
  }

  /// `POS Registers Table`
  String get pos_registers_table {
    return Intl.message(
      'POS Registers Table',
      name: 'pos_registers_table',
      desc: '',
      args: [],
    );
  }

  /// `Number of Register`
  String get number_of_register {
    return Intl.message(
      'Number of Register',
      name: 'number_of_register',
      desc: '',
      args: [],
    );
  }

  /// `Register Name`
  String get register_name {
    return Intl.message(
      'Register Name',
      name: 'register_name',
      desc: '',
      args: [],
    );
  }

  /// `SSID`
  String get ssid {
    return Intl.message('SSID', name: 'ssid', desc: '', args: []);
  }

  /// `Allowed Payments`
  String get allowed_payments {
    return Intl.message(
      'Allowed Payments',
      name: 'allowed_payments',
      desc: '',
      args: [],
    );
  }

  /// `Cash Drawer`
  String get cash_drawer {
    return Intl.message('Cash Drawer', name: 'cash_drawer', desc: '', args: []);
  }

  /// `Payment method name cannot be empty`
  String get payment_method_name_cannot_be_empty {
    return Intl.message(
      'Payment method name cannot be empty',
      name: 'payment_method_name_cannot_be_empty',
      desc: '',
      args: [],
    );
  }

  /// `Uknown error occured`
  String get uknown_error_occured {
    return Intl.message(
      'Uknown error occured',
      name: 'uknown_error_occured',
      desc: '',
      args: [],
    );
  }

  /// `Update informations`
  String get update_informations {
    return Intl.message(
      'Update informations',
      name: 'update_informations',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong`
  String get something_went_wrong {
    return Intl.message(
      'Something went wrong',
      name: 'something_went_wrong',
      desc: '',
      args: [],
    );
  }

  /// `Purchases`
  String get purchases {
    return Intl.message('Purchases', name: 'purchases', desc: '', args: []);
  }

  /// `Financial`
  String get financial {
    return Intl.message('Financial', name: 'financial', desc: '', args: []);
  }

  /// `Customers and Loyalty`
  String get customers_and_loyalty {
    return Intl.message(
      'Customers and Loyalty',
      name: 'customers_and_loyalty',
      desc: '',
      args: [],
    );
  }

  /// `Sales Revenue Excl. Tax`
  String get sales_revenue_excl_tax {
    return Intl.message(
      'Sales Revenue Excl. Tax',
      name: 'sales_revenue_excl_tax',
      desc: '',
      args: [],
    );
  }

  /// `VAT Collected`
  String get vat_collected {
    return Intl.message(
      'VAT Collected',
      name: 'vat_collected',
      desc: '',
      args: [],
    );
  }

  /// `Occupancy Rate`
  String get occupancy_rate {
    return Intl.message(
      'Occupancy Rate',
      name: 'occupancy_rate',
      desc: '',
      args: [],
    );
  }

  /// `Wastage Ratio`
  String get wastage_ratio {
    return Intl.message(
      'Wastage Ratio',
      name: 'wastage_ratio',
      desc: '',
      args: [],
    );
  }

  /// `Gross Margin`
  String get gross_margin {
    return Intl.message(
      'Gross Margin',
      name: 'gross_margin',
      desc: '',
      args: [],
    );
  }

  /// `Gross Margin Rate`
  String get gross_margin_rate {
    return Intl.message(
      'Gross Margin Rate',
      name: 'gross_margin_rate',
      desc: '',
      args: [],
    );
  }

  /// `Total Number of Tickets`
  String get total_number_of_tickets {
    return Intl.message(
      'Total Number of Tickets',
      name: 'total_number_of_tickets',
      desc: '',
      args: [],
    );
  }

  /// `Average Ticket`
  String get average_ticket {
    return Intl.message(
      'Average Ticket',
      name: 'average_ticket',
      desc: '',
      args: [],
    );
  }

  /// `Return / Cancellation Rate`
  String get return_cancellation_rate {
    return Intl.message(
      'Return / Cancellation Rate',
      name: 'return_cancellation_rate',
      desc: '',
      args: [],
    );
  }

  /// `Overall Discount Rate`
  String get overall_discount_rate {
    return Intl.message(
      'Overall Discount Rate',
      name: 'overall_discount_rate',
      desc: '',
      args: [],
    );
  }

  /// `Sales Report 2024-2025`
  String get sales_report_2024_2025 {
    return Intl.message(
      'Sales Report 2024-2025',
      name: 'sales_report_2024_2025',
      desc: '',
      args: [],
    );
  }

  /// `Report Z`
  String get report_z {
    return Intl.message('Report Z', name: 'report_z', desc: '', args: []);
  }

  /// `Report X`
  String get report_x {
    return Intl.message('Report X', name: 'report_x', desc: '', args: []);
  }

  /// `Margin Rate by Article`
  String get margin_rate_by_article {
    return Intl.message(
      'Margin Rate by Article',
      name: 'margin_rate_by_article',
      desc: '',
      args: [],
    );
  }

  /// `Sales by Payment Method`
  String get sales_by_payment_method {
    return Intl.message(
      'Sales by Payment Method',
      name: 'sales_by_payment_method',
      desc: '',
      args: [],
    );
  }

  /// `Sales Performance by Employee`
  String get sales_performance_by_employee {
    return Intl.message(
      'Sales Performance by Employee',
      name: 'sales_performance_by_employee',
      desc: '',
      args: [],
    );
  }

  /// `Top 5 Products`
  String get top_5_products {
    return Intl.message(
      'Top 5 Products',
      name: 'top_5_products',
      desc: '',
      args: [],
    );
  }

  /// `Show report`
  String get show_report {
    return Intl.message('Show report', name: 'show_report', desc: '', args: []);
  }

  /// `By day`
  String get by_day {
    return Intl.message('By day', name: 'by_day', desc: '', args: []);
  }

  /// `By week`
  String get by_week {
    return Intl.message('By week', name: 'by_week', desc: '', args: []);
  }

  /// `Annual`
  String get annual {
    return Intl.message('Annual', name: 'annual', desc: '', args: []);
  }

  /// `Total des ventes (TND) by Article`
  String get total_sales_by_article {
    return Intl.message(
      'Total des ventes (TND) by Article',
      name: 'total_sales_by_article',
      desc: '',
      args: [],
    );
  }

  /// `Total des ventes (TND) by Employee`
  String get total_sales_by_employee {
    return Intl.message(
      'Total des ventes (TND) by Employee',
      name: 'total_sales_by_employee',
      desc: '',
      args: [],
    );
  }

  /// `Add new extra`
  String get add_new_extra {
    return Intl.message(
      'Add new extra',
      name: 'add_new_extra',
      desc: '',
      args: [],
    );
  }

  /// `Description (optional)`
  String get optional_description {
    return Intl.message(
      'Description (optional)',
      name: 'optional_description',
      desc: '',
      args: [],
    );
  }

  /// `Link`
  String get link {
    return Intl.message('Link', name: 'link', desc: '', args: []);
  }

  /// `Link to a datasheet or create one for this item`
  String get link_to_datasheet {
    return Intl.message(
      'Link to a datasheet or create one for this item',
      name: 'link_to_datasheet',
      desc: '',
      args: [],
    );
  }

  /// `Extra price`
  String get extra_price {
    return Intl.message('Extra price', name: 'extra_price', desc: '', args: []);
  }

  /// `Extra available`
  String get extra_available {
    return Intl.message(
      'Extra available',
      name: 'extra_available',
      desc: '',
      args: [],
    );
  }

  /// `Items will appear here once added`
  String get items_will_appear_here {
    return Intl.message(
      'Items will appear here once added',
      name: 'items_will_appear_here',
      desc: '',
      args: [],
    );
  }

  /// `Add item`
  String get add_item {
    return Intl.message('Add item', name: 'add_item', desc: '', args: []);
  }

  /// `Stock Management`
  String get stock_management {
    return Intl.message(
      'Stock Management',
      name: 'stock_management',
      desc: '',
      args: [],
    );
  }

  /// `Create datasheet item`
  String get create_datasheet_item {
    return Intl.message(
      'Create datasheet item',
      name: 'create_datasheet_item',
      desc: '',
      args: [],
    );
  }

  /// `Basic Information of the item`
  String get item_basic_informations {
    return Intl.message(
      'Basic Information of the item',
      name: 'item_basic_informations',
      desc: '',
      args: [],
    );
  }

  /// `Estimated cost`
  String get estimated_cost {
    return Intl.message(
      'Estimated cost',
      name: 'estimated_cost',
      desc: '',
      args: [],
    );
  }

  /// `Preparation time`
  String get preparation_time {
    return Intl.message(
      'Preparation time',
      name: 'preparation_time',
      desc: '',
      args: [],
    );
  }

  /// `Preparation step`
  String get preparation_steps {
    return Intl.message(
      'Preparation step',
      name: 'preparation_steps',
      desc: '',
      args: [],
    );
  }

  /// `Detailed preparation steps`
  String get preparation_steps_detail {
    return Intl.message(
      'Detailed preparation steps',
      name: 'preparation_steps_detail',
      desc: '',
      args: [],
    );
  }

  /// `Step description`
  String get step_description {
    return Intl.message(
      'Step description',
      name: 'step_description',
      desc: '',
      args: [],
    );
  }

  /// `Ingredient`
  String get ingredient {
    return Intl.message('Ingredient', name: 'ingredient', desc: '', args: []);
  }

  /// `Ingredients`
  String get ingredients {
    return Intl.message('Ingredients', name: 'ingredients', desc: '', args: []);
  }

  /// `Gross quantity`
  String get gross_quantity {
    return Intl.message(
      'Gross quantity',
      name: 'gross_quantity',
      desc: '',
      args: [],
    );
  }

  /// `Net quantity`
  String get net_quantity {
    return Intl.message(
      'Net quantity',
      name: 'net_quantity',
      desc: '',
      args: [],
    );
  }

  /// `Unit`
  String get unit {
    return Intl.message('Unit', name: 'unit', desc: '', args: []);
  }

  /// `Select ingredient/recipe`
  String get select_ingredient_recipe {
    return Intl.message(
      'Select ingredient/recipe',
      name: 'select_ingredient_recipe',
      desc: '',
      args: [],
    );
  }

  /// `13 min`
  String get time_prep_min {
    return Intl.message('13 min', name: 'time_prep_min', desc: '', args: []);
  }

  /// `15 min`
  String get time_prep_max {
    return Intl.message('15 min', name: 'time_prep_max', desc: '', args: []);
  }

  /// `Select item`
  String get select_item {
    return Intl.message('Select item', name: 'select_item', desc: '', args: []);
  }

  /// `Reminder notifications`
  String get beauty_reminder_notifications {
    return Intl.message(
      'Reminder notifications',
      name: 'beauty_reminder_notifications',
      desc: '',
      args: [],
    );
  }

  /// `1h reminder (push notification)`
  String get beauty_one_hour_reminder_push {
    return Intl.message(
      '1h reminder (push notification)',
      name: 'beauty_one_hour_reminder_push',
      desc: '',
      args: [],
    );
  }

  /// `Reminder message`
  String get beauty_reminder_message {
    return Intl.message(
      'Reminder message',
      name: 'beauty_reminder_message',
      desc: '',
      args: [],
    );
  }

  /// `Cancellation (push notification)`
  String get beauty_cancel_notification {
    return Intl.message(
      'Cancellation (push notification)',
      name: 'beauty_cancel_notification',
      desc: '',
      args: [],
    );
  }

  /// `Cancellation message`
  String get beauty_cancel_message {
    return Intl.message(
      'Cancellation message',
      name: 'beauty_cancel_message',
      desc: '',
      args: [],
    );
  }

  /// `VIP-only benefits`
  String get beauty_vip_benefits {
    return Intl.message(
      'VIP-only benefits',
      name: 'beauty_vip_benefits',
      desc: '',
      args: [],
    );
  }

  /// `Benefits details`
  String get beauty_vip_benefits_detail {
    return Intl.message(
      'Benefits details',
      name: 'beauty_vip_benefits_detail',
      desc: '',
      args: [],
    );
  }

  /// `Allow group reservations`
  String get beauty_allow_group_reservations {
    return Intl.message(
      'Allow group reservations',
      name: 'beauty_allow_group_reservations',
      desc: '',
      args: [],
    );
  }

  /// `Reservation modification time limit`
  String get beauty_modification_limit {
    return Intl.message(
      'Reservation modification time limit',
      name: 'beauty_modification_limit',
      desc: '',
      args: [],
    );
  }

  /// ` min`
  String get beauty_minutes_suffix {
    return Intl.message(
      ' min',
      name: 'beauty_minutes_suffix',
      desc: '',
      args: [],
    );
  }

  /// `Cancellation policy`
  String get beauty_cancellation_policy {
    return Intl.message(
      'Cancellation policy',
      name: 'beauty_cancellation_policy',
      desc: '',
      args: [],
    );
  }

  /// `Cancellation policy message`
  String get beauty_cancellation_policy_message {
    return Intl.message(
      'Cancellation policy message',
      name: 'beauty_cancellation_policy_message',
      desc: '',
      args: [],
    );
  }

  /// `Deposit required when booking`
  String get beauty_deposit_required {
    return Intl.message(
      'Deposit required when booking',
      name: 'beauty_deposit_required',
      desc: '',
      args: [],
    );
  }

  /// `Deposit percentage`
  String get beauty_deposit_percentage {
    return Intl.message(
      'Deposit percentage',
      name: 'beauty_deposit_percentage',
      desc: '',
      args: [],
    );
  }

  /// ` %`
  String get beauty_percent_suffix {
    return Intl.message(
      ' %',
      name: 'beauty_percent_suffix',
      desc: '',
      args: [],
    );
  }

  /// `Automatic refund in case of cancellation`
  String get beauty_auto_refund_on_cancel {
    return Intl.message(
      'Automatic refund in case of cancellation',
      name: 'beauty_auto_refund_on_cancel',
      desc: '',
      args: [],
    );
  }

  /// `Auto-blacklist for frequent no-shows`
  String get beauty_auto_blacklist_title {
    return Intl.message(
      'Auto-blacklist for frequent no-shows',
      name: 'beauty_auto_blacklist_title',
      desc: '',
      args: [],
    );
  }

  /// `Auto-block after {count} no-shows`
  String beauty_auto_block_after_count(int count) {
    return Intl.message(
      'Auto-block after $count no-shows',
      name: 'beauty_auto_block_after_count',
      desc: 'Shows after how many no-shows the auto-block applies',
      args: [count],
    );
  }

  /// `Auto-block`
  String get beauty_auto_block_toggle {
    return Intl.message(
      'Auto-block',
      name: 'beauty_auto_block_toggle',
      desc: '',
      args: [],
    );
  }

  /// `Client preferences & notifications`
  String get beauty_client_preferences_notifications {
    return Intl.message(
      'Client preferences & notifications',
      name: 'beauty_client_preferences_notifications',
      desc: '',
      args: [],
    );
  }

  /// `Rules & Slots`
  String get sport_rules_slots_title {
    return Intl.message(
      'Rules & Slots',
      name: 'sport_rules_slots_title',
      desc: '',
      args: [],
    );
  }

  /// `Delay & Policy`
  String get sport_delay_policy_title {
    return Intl.message(
      'Delay & Policy',
      name: 'sport_delay_policy_title',
      desc: '',
      args: [],
    );
  }

  /// `Notifications & Reminders`
  String get sport_notifications_reminders_title {
    return Intl.message(
      'Notifications & Reminders',
      name: 'sport_notifications_reminders_title',
      desc: '',
      args: [],
    );
  }

  /// `1. RULES & SLOTS`
  String get sport_sidebar_rules_slots {
    return Intl.message(
      '1. RULES & SLOTS',
      name: 'sport_sidebar_rules_slots',
      desc: '',
      args: [],
    );
  }

  /// `2. DELAY & POLICY`
  String get sport_sidebar_delay_policy {
    return Intl.message(
      '2. DELAY & POLICY',
      name: 'sport_sidebar_delay_policy',
      desc: '',
      args: [],
    );
  }

  /// `3. NOTIFICATIONS & REMINDERS`
  String get sport_sidebar_notifications_reminders {
    return Intl.message(
      '3. NOTIFICATIONS & REMINDERS',
      name: 'sport_sidebar_notifications_reminders',
      desc: '',
      args: [],
    );
  }

  /// `Default session duration`
  String get sport_default_session_duration_label {
    return Intl.message(
      'Default session duration',
      name: 'sport_default_session_duration_label',
      desc: '',
      args: [],
    );
  }

  /// `Minimum notice before booking`
  String get sport_min_advance_reservation_label {
    return Intl.message(
      'Minimum notice before booking',
      name: 'sport_min_advance_reservation_label',
      desc: '',
      args: [],
    );
  }

  /// `min`
  String get sport_minutes_suffix {
    return Intl.message(
      'min',
      name: 'sport_minutes_suffix',
      desc: '',
      args: [],
    );
  }

  /// `Allow shared booking`
  String get sport_shared_reservation_label {
    return Intl.message(
      'Allow shared booking',
      name: 'sport_shared_reservation_label',
      desc: '',
      args: [],
    );
  }

  /// `Allow consecutive slots`
  String get sport_consecutive_slots_label {
    return Intl.message(
      'Allow consecutive slots',
      name: 'sport_consecutive_slots_label',
      desc: '',
      args: [],
    );
  }

  /// `Max participants per booking`
  String get sport_max_participants_label {
    return Intl.message(
      'Max participants per booking',
      name: 'sport_max_participants_label',
      desc: '',
      args: [],
    );
  }

  /// `Buffer time between two sessions`
  String get sport_buffer_between_sessions_label {
    return Intl.message(
      'Buffer time between two sessions',
      name: 'sport_buffer_between_sessions_label',
      desc: '',
      args: [],
    );
  }

  /// `Deposit required when booking`
  String get sport_deposit_required_label {
    return Intl.message(
      'Deposit required when booking',
      name: 'sport_deposit_required_label',
      desc: '',
      args: [],
    );
  }

  /// `Deposit percentage`
  String get sport_deposit_percentage_label {
    return Intl.message(
      'Deposit percentage',
      name: 'sport_deposit_percentage_label',
      desc: '',
      args: [],
    );
  }

  /// `Automatic refund in case of cancellation`
  String get sport_auto_refund_label {
    return Intl.message(
      'Automatic refund in case of cancellation',
      name: 'sport_auto_refund_label',
      desc: '',
      args: [],
    );
  }

  /// `Confirmation mode`
  String get sport_confirmation_mode_label {
    return Intl.message(
      'Confirmation mode',
      name: 'sport_confirmation_mode_label',
      desc: '',
      args: [],
    );
  }

  /// `Auto-cancel after delay`
  String get sport_auto_cancel_after_delay_label {
    return Intl.message(
      'Auto-cancel after delay',
      name: 'sport_auto_cancel_after_delay_label',
      desc: '',
      args: [],
    );
  }

  /// `Custom confirmation message`
  String get sport_custom_confirmation_message_hint {
    return Intl.message(
      'Custom confirmation message',
      name: 'sport_custom_confirmation_message_hint',
      desc: '',
      args: [],
    );
  }

  /// `Automatic`
  String get sport_confirmation_mode_automatic {
    return Intl.message(
      'Automatic',
      name: 'sport_confirmation_mode_automatic',
      desc: '',
      args: [],
    );
  }

  /// `Manual`
  String get sport_confirmation_mode_manual {
    return Intl.message(
      'Manual',
      name: 'sport_confirmation_mode_manual',
      desc: '',
      args: [],
    );
  }

  /// `Confirmation`
  String get sport_notification_confirmation_title {
    return Intl.message(
      'Confirmation',
      name: 'sport_notification_confirmation_title',
      desc: '',
      args: [],
    );
  }

  /// `Custom confirmation message`
  String get sport_notification_confirmation_hint {
    return Intl.message(
      'Custom confirmation message',
      name: 'sport_notification_confirmation_hint',
      desc: '',
      args: [],
    );
  }

  /// `24h reminder`
  String get sport_notification_reminder24_title {
    return Intl.message(
      '24h reminder',
      name: 'sport_notification_reminder24_title',
      desc: '',
      args: [],
    );
  }

  /// `24h reminder message`
  String get sport_notification_reminder24_hint {
    return Intl.message(
      '24h reminder message',
      name: 'sport_notification_reminder24_hint',
      desc: '',
      args: [],
    );
  }

  /// `1h reminder`
  String get sport_notification_reminder1_title {
    return Intl.message(
      '1h reminder',
      name: 'sport_notification_reminder1_title',
      desc: '',
      args: [],
    );
  }

  /// `1h reminder message`
  String get sport_notification_reminder1_hint {
    return Intl.message(
      '1h reminder message',
      name: 'sport_notification_reminder1_hint',
      desc: '',
      args: [],
    );
  }

  /// `Cancellation`
  String get sport_notification_cancellation_title {
    return Intl.message(
      'Cancellation',
      name: 'sport_notification_cancellation_title',
      desc: '',
      args: [],
    );
  }

  /// `Cancellation message`
  String get sport_notification_cancellation_hint {
    return Intl.message(
      'Cancellation message',
      name: 'sport_notification_cancellation_hint',
      desc: '',
      args: [],
    );
  }

  /// `SMS`
  String get sport_notification_channel_sms {
    return Intl.message(
      'SMS',
      name: 'sport_notification_channel_sms',
      desc: '',
      args: [],
    );
  }

  /// `In-App`
  String get sport_notification_channel_in_app {
    return Intl.message(
      'In-App',
      name: 'sport_notification_channel_in_app',
      desc: '',
      args: [],
    );
  }

  /// `Push notification`
  String get sport_notification_channel_push {
    return Intl.message(
      'Push notification',
      name: 'sport_notification_channel_push',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<Localized> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
      Locale.fromSubtags(languageCode: 'fr'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<Localized> load(Locale locale) => Localized.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
