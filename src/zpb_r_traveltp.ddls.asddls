@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Root View for Travel'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZPB_R_TRAVELTP as select from ZPB_I_TRAVEL
    composition [0..*] of ZPB_R_BOOKINGTP as _Bookings
{
    key TravelUuid,
    TravelId,
    AgencyId,
    CustomerId,
    BeginDate,
    EndDate,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    BookingFee,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    TotalPrice,
    CurrencyCode,
    Description,
    Status,
    CreatedBy,
    CreatedAt,
    LastChangedBy,
    LastChangedAt,
    
    // Associations
    _Bookings    
}
