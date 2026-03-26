# ABAP Fiori Contracts Reader

Read and display SAP contracts via a Fiori Elements app backed by an ABAP RAP OData v4 service.

## Architecture

```
┌─────────────────────────────────────────────────────────────────────┐
│                        End User (Browser)                          │
└──────────────────────────────┬──────────────────────────────────────┘
                               │
                               ▼
┌─────────────────────────────────────────────────────────────────────┐
│                     SAP Fiori Launchpad                             │
│                  (UI5 / Fiori Elements)                             │
│                                                                     │
│  ┌───────────────────┐  ┌───────────────────┐  ┌────────────────┐  │
│  │   List Report      │  │  Object Page      │  │  Overview Page │  │
│  │   (Contracts)      │  │  (Contract Detail) │  │  (Dashboard)  │  │
│  │                    │  │                    │  │               │  │
│  │  • Contract ID     │  │  • Header data     │  │  • KPIs       │  │
│  │  • Vendor          │  │  • Items / Lines   │  │  • Charts     │  │
│  │  • Validity dates  │  │  • Conditions      │  │  • Filters    │  │
│  │  • Status          │  │  • Texts / Notes   │  │               │  │
│  │  • Net value       │  │  • Attachments     │  │               │  │
│  └───────────────────┘  └───────────────────┘  └────────────────┘  │
│                                                                     │
└──────────────────────────────┬──────────────────────────────────────┘
                               │ OData v4
                               │ /sap/opu/odata4/sap/zcontract_v4/
                               ▼
┌─────────────────────────────────────────────────────────────────────┐
│                    SAP BTP / S/4HANA Backend                        │
│                                                                     │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │              ABAP RAP (RESTful ABAP Programming)            │   │
│  │                                                              │   │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────────┐  │   │
│  │  │  CDS View     │  │  Behavior    │  │  Service         │  │   │
│  │  │  Entity       │  │  Definition  │  │  Definition      │  │   │
│  │  │               │  │  (BDEF)      │  │  + Binding       │  │   │
│  │  │  ZI_Contract  │  │              │  │                  │  │   │
│  │  │  ZI_ContrItem │  │  Read-only   │  │  ZUI_CONTRACT    │  │   │
│  │  │  ZC_Contract  │  │  (query)     │  │  _O4 (OData v4)  │  │   │
│  │  │  ZC_ContrItem │  │              │  │                  │  │   │
│  │  └──────┬───────┘  └──────────────┘  └──────────────────┘  │   │
│  │         │                                                    │   │
│  └─────────┼────────────────────────────────────────────────────┘   │
│            │                                                         │
│            ▼                                                         │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │                   Database Layer                             │   │
│  │                                                              │   │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────────┐  │   │
│  │  │  EKKO         │  │  EKPO         │  │  EKBE            │  │   │
│  │  │  (PO Header)  │  │  (PO Items)   │  │  (PO History)    │  │   │
│  │  └──────────────┘  └──────────────┘  └──────────────────┘  │   │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────────┐  │   │
│  │  │  EKAB         │  │  EKON         │  │  STXH / STXL    │  │   │
│  │  │  (Releases)   │  │  (Conditions) │  │  (Texts)         │  │   │
│  │  └──────────────┘  └──────────────┘  └──────────────────┘  │   │
│  │                                                              │   │
│  └──────────────────────────────────────────────────────────────┘   │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

## Data Flow

```
User clicks "Contracts" tile
         │
         ▼
Fiori List Report ──GET──► OData v4 Service
                              │
                              ▼
                     CDS Projection View
                     ZC_CONTRACT
                              │
                              ▼
                     CDS Interface View
                     ZI_CONTRACT
                              │
                              ▼
                     ┌────────┴────────┐
                     │                 │
                  EKKO              EKPO
              (Contracts)         (Items)
                     │                 │
                     ▼                 ▼
              Filter: doc_type    Join on EBELN
              = 'MK' (contract)
```

## Project Structure

```
abap-fiori-contracts/
├── src/                                    # ABAP backend
│   ├── zi_contract.ddls.asddls            # CDS Interface View — Contract Header
│   ├── zi_contract_item.ddls.asddls       # CDS Interface View — Contract Items
│   ├── zc_contract.ddls.asddls            # CDS Projection View — Contract Header
│   ├── zc_contract_item.ddls.asddls       # CDS Projection View — Contract Items
│   ├── zc_contract.bdef.asbdef            # Behavior Definition (read-only)
│   ├── zsrvd_contract.srvd.srvdsrv        # Service Definition
│   └── zsrvb_contract_o4.srvb.srvbsrv     # Service Binding (OData v4)
├── webapp/                                 # Fiori Elements frontend
│   ├── manifest.json                       # App descriptor
│   ├── Component.js                        # UI5 Component
│   ├── index.html                          # Standalone launch
│   ├── controller/
│   │   └── App.controller.js
│   ├── view/
│   │   └── App.view.xml
│   ├── model/
│   │   └── models.js
│   └── i18n/
│       └── i18n.properties
├── package.json                            # UI5 tooling
└── README.md
```

## SAP Tables Used

| Table | Description | Key Fields |
|-------|-------------|------------|
| `EKKO` | Purchasing Document Header | EBELN, BSTYP, BSART, LIFNR |
| `EKPO` | Purchasing Document Items | EBELN, EBELP, MATNR, MENGE |
| `EKBE` | Purchase Order History | EBELN, EBELP, BEWTP |
| `EKAB` | Release Documentation | EBELN, FRGCO |
| `EKON` | Conditions (Purchasing) | EBELN, EBELP, KSCHL |
| `STXH/STXL` | Text Headers/Lines | TDOBJECT, TDNAME |

## Contract Types (BSART)

| Code | Description |
|------|-------------|
| `MK` | Quantity Contract |
| `WK` | Value Contract |
| `LP` | Scheduling Agreement |

## Author

Abdelkrim BOUJRAF — [ALT-F1 SRL](https://www.alt-f1.be), Brussels 🇧🇪 🇲🇦
