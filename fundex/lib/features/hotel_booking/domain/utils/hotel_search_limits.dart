/// A search needs at least one room even when the member can only browse.
int hotelSearchRoomLimit(int? remainingBookingRooms) =>
    (remainingBookingRooms ?? 10).clamp(1, 10);

const hotelSearchGuestLimit = 20;
