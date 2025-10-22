@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'R-View for Booking'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZPB_R_BOOKINGTP as select from ZPB_I_BOOKING
    association to parent ZPB_R_TRAVELTP as _Travel on $projection.TravelUuid = _Travel.TravelUuid
{
    key BookingUuid,
    TravelUuid,
    BookingId,
    BookingDate,
    CarrierId,
    ConnectionId,
    FlightDate,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    FlightPrice,
    CurrencyCode,
    
    // Associations
    _Travel
}
