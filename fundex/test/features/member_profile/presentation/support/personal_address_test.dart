import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/member_profile/presentation/support/member_profile_postal_address.dart';

void main() {
  test('ordinary spaces in existing addresses do not create a building', () {
    expect(splitPersonalAddressDraft('新宿区 西新宿 1-2-3'), isNull);
    expect(personalAddressDraft('新宿区 西新宿 1-2-3', ' '), '新宿区 西新宿 1-2-3');
  });
  test('draft keeps street and unit including internal spaces', () {
    final saved = personalAddressDraft('新宿区 西新宿 1-2-3', '新宿ビル 102');
    expect(splitPersonalAddressDraft(saved), (
      street: '新宿区 西新宿 1-2-3',
      building: '新宿ビル 102',
    ));
  });
  test('a building alone does not fill the required street', () {
    final saved = personalAddressDraft('', '本館 201');
    expect(splitPersonalAddressDraft(saved), (street: '', building: '本館 201'));
  });
}
