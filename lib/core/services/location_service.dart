class LocationService {
  const LocationService();

  Future<bool> requestPermission() async {
    return true;
  }

  Future<String> getCurrentLocation() async {
    return 'Unknown location';
  }
}
