@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection View for Booking'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZPB_C_BOOKINGTP as projection on ZPB_R_BOOKINGTP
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
    
    /* Associations */
    _Travel : redirected to parent ZPB_C_TRAVELTP
}
