import '../models/home_model.dart';

class HomeRepository {
  Future<HomeModel> fetchHome() async {
    await Future.delayed(const Duration(seconds: 1));
    return HomeModel(message: 'Welcome to MVVM + Cubit Home');
  }
}
