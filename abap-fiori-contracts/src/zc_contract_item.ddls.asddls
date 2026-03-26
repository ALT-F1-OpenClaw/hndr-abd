@AbapCatalog.sqlViewName: 'ZVC_CONTR_ITEM'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Contract Item - Projection View'
@VDM.viewType: #CONSUMPTION
@Metadata.allowExtensions: true

@UI.headerInfo: {
  typeName: 'Contract Item',
  typeNamePlural: 'Contract Items',
  title: { type: #STANDARD, value: 'ContractItem' },
  description: { type: #STANDARD, value: 'ShortText' }
}

define view entity ZC_ContractItem
  provider contract transactional_query
  as projection on ZI_ContractItem
{
      @UI.lineItem: [{ position: 10 }]
      @UI.identification: [{ position: 10 }]
  key PurchaseContract,
  
      @UI.lineItem: [{ position: 20 }]
      @UI.identification: [{ position: 20 }]
  key ContractItem,
  
      @UI.lineItem: [{ position: 30 }]
      @UI.identification: [{ position: 30 }]
      Material,
      
      @UI.lineItem: [{ position: 40, importance: #HIGH }]
      @UI.identification: [{ position: 40 }]
      ShortText,
      
      @UI.lineItem: [{ position: 50 }]
      @UI.identification: [{ position: 50 }]
      OrderQuantity,
      OrderUnit,
      
      @UI.lineItem: [{ position: 60 }]
      @UI.identification: [{ position: 60 }]
      @Semantics.amount.currencyCode: 'Currency'
      NetPrice,
      
      @UI.lineItem: [{ position: 70, importance: #HIGH }]
      @UI.identification: [{ position: 70 }]
      @Semantics.amount.currencyCode: 'Currency'
      NetValue,
      Currency,
      
      MaterialGroup,
      Plant,
      StorageLocation,
      DeletionIndicator,
      
      /* Association to parent */
      _Contract : redirected to parent ZC_Contract
}
