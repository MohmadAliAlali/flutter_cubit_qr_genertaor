import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';

import 'home_state.dart';
import '../repository/home_repository.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepository repository;

  HomeCubit(this.repository) : super(const HomeState());
  final TextEditingController qrController = TextEditingController();
  Future<void> fetchHome() async {
    emit(state.copyWith(status: HomeStatus.loading));
    try {
      final data = await repository.fetchHome();
      emit(state.copyWith(status: HomeStatus.success, data: data));
    } catch (e) {
      emit(state.copyWith(status: HomeStatus.failure, error: e.toString()));
    }
  }

  void updateQrText() {
    // نحدث الحالة بالقيمة الموجودة حالياً في الكنترولر
    emit(state.copyWith(qrText: qrController.text));
  }
}
