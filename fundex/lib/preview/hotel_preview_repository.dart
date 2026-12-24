import '../features/host_miles/domain/entities/host_miles_models.dart';
import '../features/host_miles/domain/repositories/host_miles_repository.dart';
import '../features/hotel_booking/domain/entities/hotel_models.dart';
import '../features/hotel_booking/domain/repositories/hotel_booking_repository.dart';

enum HotelPreviewPage { home, search, results, empty, quota, error, detail }

const previewHotelAssets = [
  'assets/images/hotel-booking-ui/hotelbg.jpg',
  'assets/images/home_service_chalet.png',
  'assets/images/hotel-booking-ui/hotel-bg.png',
];

String previewHotelImage(int index) => 'https://hotel-preview.invalid/$index';

class PreviewMiles implements HostMilesRepository {
  static const tier = HostMilesTier(
    currentTier: 'BRONZE',
    maxRooms: 3,
    currentBookingRooms: 1,
    leadTimeMonths: 5,
  );
  @override
  Future<HostMilesTier> fetchTier() async => tier;
  @override
  Future<HostMilesAccount> fetchAccount() async =>
      const HostMilesAccount(availablePoints: 86000);
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('Read-only preview');
}

class PreviewHotels implements HotelBookingRepository {
  PreviewHotels(this.page, this.filters);
  final HotelPreviewPage page;
  final List<HotelBuildingFilter> filters;
  bool _firstSearch = true;
  static const _samples = [
    ('京都・嵐山', 'kyoto', '1', 12500, 2, 0),
    ('白馬・みそら野', 'nagano', '2', 18000, 1, 1),
    ('京都・祇園', 'kyoto', '2', 9500, 3, 2),
    ('大阪・心斎橋', 'osaka', '1', 11000, 4, 0),
  ];

  @override
  Future<List<HotelBuildingFilter>> fetchBuildingFilters({
    required String languageCode,
  }) async => filters;

  HotelSummary _hotel(int index, HotelSearchCriteria criteria) {
    final (address, area, code, miles, stock, image) = _samples[index];
    return HotelSummary(
      id: '${index + 1}',
      name: 'STELLAVIA $address',
      address: address,
      area: area,
      imageUrl: previewHotelImage(image),
      latitude: null,
      longitude: null,
      startingPoints: miles * criteria.nights,
      lowestPrice: null,
      beforeDiscountPrice: null,
      discount: null,
      discountName: '',
      bookingType: 0,
      buildingCode: code,
      bookingTypeLabel: '',
      buildingType: filters.firstWhere((f) => f.code == code).name,
      isBookable: true,
      remainingRooms: stock,
      stayBenefitParticipate: true,
      tags: [],
    );
  }

  @override
  Future<HotelSearchResult> searchHotels({
    required HotelSearchCriteria criteria,
    required String languageCode,
    int page = 1,
    int limit = 20,
  }) async {
    if (_firstSearch) {
      _firstSearch = false;
      if (this.page == HotelPreviewPage.error) {
        throw StateError('Preview search failure');
      }
    }
    final hotels = List.generate(_samples.length, (i) => _hotel(i, criteria))
        .where(
          (hotel) =>
              (criteria.area.isEmpty || criteria.area == hotel.area) &&
              ((criteria.buildingCode ?? '').isEmpty ||
                  hotel.buildingCode == criteria.buildingCode) &&
              criteria.roomCount <= hotel.remainingRooms! &&
              criteria.occupancy <= criteria.roomCount * 3 &&
              criteria.kids <= criteria.roomCount * 2,
        )
        .toList();
    if (criteria.priceSort != HotelPriceSort.none) {
      final direction = criteria.priceSort == HotelPriceSort.ascending ? 1 : -1;
      hotels.sort(
        (a, b) => direction * a.startingPoints!.compareTo(b.startingPoints!),
      );
    }
    return HotelSearchResult(
      hotels: hotels.skip((page - 1) * limit).take(limit).toList(),
      totalCount: hotels.length,
    );
  }

  @override
  Future<HotelDetail> fetchHotelDetail({
    required String hotelId,
    required HotelSearchCriteria criteria,
    required String languageCode,
  }) async {
    final hotel = _hotel(int.parse(hotelId) - 1, criteria);
    final images = [
      HotelDetailImage(url: hotel.imageUrl, description: hotel.name),
    ];
    return HotelDetail(
      id: hotel.id,
      name: hotel.name,
      address: hotel.address,
      description: hotel.buildingType,
      latitude: null,
      longitude: null,
      bookingType: 0,
      buildingTypeStr: hotel.buildingType,
      isBookable: true,
      entirePrice: null,
      checkInMessage: '',
      checkInTime: '15:00',
      checkOutTime: '11:00',
      detailText: '',
      surroundingText: '',
      travelText: '',
      checkInGuide: '',
      ruleText: '',
      refundPolicyText: '',
      telNo: '',
      facilities: [],
      images: images,
      tags: [],
      roomPlans: [
        for (final i in [0, 1])
          HotelRoomPlan(
            id: '${i + 1}',
            name: i == 0 ? 'Standard Twin' : 'Deluxe Suite',
            pointsRequired: hotel.startingPoints! + i * 3500 * criteria.nights,
            price: null,
            beforeDiscountPrice: null,
            discount: null,
            discountName: '',
            occupancy: 2 + i,
            adultCapacity: 2 + i,
            childCapacity: 1 + i,
            baseOccupancy: 2,
            roomSize: i == 0 ? '28' : '42',
            bedroomCount: 1,
            bathroomCount: 1,
            remainingRooms: hotel.remainingRooms,
            minimumStayNights: 1,
            description: '',
            facilityCategories: [],
            images: images,
            beds: const [
              HotelRoomBed(name: 'Single', quantity: 2, width: '110'),
            ],
          ),
      ],
    );
  }

  @override
  Future<HotelAssignOccupancyResult> assignOccupancy({
    required String hotelId,
    required HotelSearchCriteria criteria,
    required List<HotelSelectedRoom> selectedRooms,
    required String languageCode,
  }) async {
    final count = selectedRooms.fold<int>(0, (n, s) => n + s.quantity);
    return HotelAssignOccupancyResult(
      price: null,
      message: '',
      roomTypeExtraGuestPrices: [],
      roomTypeCustNums: [
        for (final (i, room)
            in selectedRooms
                .expand((s) => List.filled(s.quantity, s.room))
                .indexed)
          HotelRoomOccupancyAssignment(
            roomTypeId: room.id,
            occupancy:
                criteria.occupancy ~/ count +
                (i < criteria.occupancy % count ? 1 : 0),
          ),
      ],
    );
  }

  @override
  Future<HotelBookingQuote> quoteBookingPrice(
    HotelBookingQuoteRequest request,
  ) async => HotelBookingQuote(
    pointsRequired: request.selectedRooms.fold<num>(
      0,
      (n, s) => n + s.room.pointsRequired! * s.quantity,
    ),
    quotedPrice: null,
    originalPrice: null,
    roomPriceElements: [],
  );

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('Read-only preview');
}
