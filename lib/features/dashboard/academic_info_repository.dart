import 'academic_info_model.dart';

class AcademicInfoRepository {
  AcademicInfoRepository();

  Future<AcademicInfoModel> fetchAcademicInfo() async {
    // Return a dummy AcademicInfoModel since the real endpoint is removed.
    final dummyData = {'cgpa': 0.0};
    final data = dummyData as Map<String, dynamic>;
    return AcademicInfoModel.fromJson(data);
  }
}