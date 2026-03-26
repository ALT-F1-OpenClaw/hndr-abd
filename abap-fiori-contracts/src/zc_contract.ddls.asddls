@AbapCatalog.sqlViewName: 'ZVC_CONTRACT'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Contract Header - Projection View'
@VDM.viewType: #CONSUMPTION
@Metadata.allowExtensions: true

@UI.headerInfo: {
  typeName: 'Contract',
  typeNamePlural: 'Contracts',
  title: { type: #STANDARD, value: 'PurchaseContract' },
  description: { type: #STANDARD, value: 'Vendor' }
}

@Search.searchable: true

define view entity ZC_Contract
  provider contract transactional_query
  as projection on ZI_Contract
{
      @UI.facet: [
        { id: 'GeneralInfo', purpose: #STANDARD, type: #IDENTIFICATION_REFERENCE, label: 'General Information', position: 10 },
        { id: 'Items', purpose: #STANDARD, type: #LINEITEM_REFERENCE, label: 'Contract Items', position: 20, targetElement: '_Item' }
      ]
      
      @UI.lineItem: [{ position: 10, importance: #HIGH }]
      @UI.identification: [{ position: 10 }]
      @UI.selectionField: [{ position: 10 }]
      @Search.defaultSearchElement: true
  key PurchaseContract,
  
      @UI.lineItem: [{ position: 20 }]
      @UI.identification: [{ position: 20 }]
      @UI.selectionField: [{ position: 20 }]
      DocumentType,
      
      DocumentCategory,
      
      @UI.lineItem: [{ position: 30, importance: #HIGH }]
      @UI.identification: [{ position: 30 }]
      @UI.selectionField: [{ position: 30 }]
      @Search.defaultSearchElement: true
      Vendor,
      
      @UI.lineItem: [{ position: 40 }]
      @UI.identification: [{ position: 40 }]
      PurchasingOrganization,
      
      PurchasingGroup,
      
      @UI.lineItem: [{ position: 50, importance: #HIGH }]
      @UI.identification: [{ position: 50 }]
      @Semantics.amount.currencyCode: 'Currency'
      TargetValue,
      Currency,
      
      @UI.lineItem: [{ position: 60 }]
      @UI.identification: [{ position: 60 }]
      ValidityStart,
      
      @UI.lineItem: [{ position: 70 }]
      @UI.identification: [{ position: 70 }]
      @UI.selectionField: [{ position: 40 }]
      ValidityEnd,
      
      @UI.lineItem: [{ position: 80, criticality: 'StatusCriticality' }]
      @UI.identification: [{ position: 80 }]
      ReleaseIndicator,
      
      ReleaseStatus,
      DeletionIndicator,
      CreatedBy,
      LastChanged,
      
      /* Composition */
      _Item : redirected to composition child ZC_ContractItem
}
