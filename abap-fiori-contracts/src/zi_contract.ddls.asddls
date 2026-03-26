@AbapCatalog.sqlViewName: 'ZVI_CONTRACT'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Contract Header - Interface View'
@VDM.viewType: #BASIC

define view ZI_Contract
  as select from ekko
  association [0..*] to ZI_ContractItem as _Item on $projection.PurchaseContract = _Item.PurchaseContract
{
      @ObjectModel.text.element: ['PurchaseContractDesc']
  key ebeln                     as PurchaseContract,
      bsart                     as DocumentType,
      bstyp                     as DocumentCategory,
      lifnr                     as Vendor,
      ekorg                     as PurchasingOrganization,
      ekgrp                     as PurchasingGroup,
      
      @Semantics.amount.currencyCode: 'Currency'
      rlwrt                     as TargetValue,
      waers                     as Currency,
      
      kdatb                     as ValidityStart,
      kdate                     as ValidityEnd,
      
      @ObjectModel.text.element: ['StatusDescription']
      frgke                     as ReleaseIndicator,
      frgzu                     as ReleaseStatus,
      
      loekz                     as DeletionIndicator,
      ernam                     as CreatedBy,
      aedat                     as LastChanged,
      
      /* Description from text table */
      cast( '' as abap.char(40) ) as PurchaseContractDesc,
      cast( '' as abap.char(20) ) as StatusDescription,
      
      /* Association */
      _Item
}
where
  bstyp = 'K'  -- Contract documents only
