class LocationData {
  static const Map<String, List<String>> citiesByState = {
    'Tamil Nadu': ['Chennai', 'Coimbatore', 'Madurai', 'Trichy', 'Salem', 'Tirunelveli'],
    'Kerala': ['Kochi', 'Trivandrum', 'Kozhikode', 'Thrissur'],
    'Karnataka': ['Bangalore', 'Mysore', 'Mangalore'],
    'Andhra Pradesh': ['Visakhapatnam', 'Vijayawada', 'Tirupati'],
    'Maharashtra': ['Mumbai', 'Pune', 'Nagpur'],
    'Goa': ['Panaji', 'Margao'],
  };


  // static List<String> get states => citiesByState.keys.toList();

  List<String> states(){
    return  citiesByState.keys.toList();
  }

  static List<String> citiesOf(String? state) =>
      state == null ? [] : (citiesByState[state] ?? []);
}