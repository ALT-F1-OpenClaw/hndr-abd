@AbapCatalog.sqlViewName: 'ZVI_CONTR_ITEM'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Contract Item - Interface View'
@VDM.viewType: #BASIC

define view ZI_ContractItem
  as select from ekpo
  association [1..1] to ZI_Contract as _Contract on $projection.PurchaseContract = _Contract.PurchaseContract
{
  key ebeln                     as PurchaseContract,
  key ebelp                     as ContractItem,
      matnr                     as Material,
      txz01                     as ShortText,
      menge                     as OrderQuantity,
      meins                     as OrderUnit,
      
      @Semantics.amount.currencyCode: 'Currency'
      netpr                     as NetPrice,
      waers                     as Currency,
      
      @Semantics.amount.currencyCode: 'Currency'
      netwr                     as NetValue,
      
      matkl                     as MaterialGroup,
      werks                     as Plant,
      lgort                     as StorageLocation,
      loekz                     as DeletionIndicator,
      
      /* Association */
      _Contract
}
