import 'package:equatable/equatable.dart';
import '../models/home_model.dart';

enum HomeStatus { initial, loading, success, failure }
class HomeState extends Equatable {
  final HomeStatus status;
  final HomeModel? data;
  final String? error;
  final String qrText; // إضافة هذا الحقل

  const HomeState({
    this.status = HomeStatus.initial, 
    this.data, 
    this.error,
    this.qrText = '', // قيمة افتراضية فارغة
  }); 

  HomeState copyWith({
    HomeStatus? status, 
    HomeModel? data, 
    String? error,
    String? qrText,
  }) {
    return HomeState(
      status: status ?? this.status,
      data: data ?? this.data,
      error: error ?? this.error,
      qrText: qrText ?? this.qrText,
    );
  }

  @override
  List<Object?> get props => [status, data, error, qrText];
}