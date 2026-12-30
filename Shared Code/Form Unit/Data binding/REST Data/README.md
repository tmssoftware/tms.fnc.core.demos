# TMS FNC Core - REST Data

[Core demos](../../../../README.md) / [Data binding](../../../../README.md#data-binding) / REST Data

A grid on a REST service: TTMSFNCDataSet and TTMSFNCDataSetRESTLink load the records without blocking the form, with paging, a filter, a sign-in and a button that stops the load. The filter goes to a REST service as it is typed (`category=Lighting`) and to an XData service as `$filter`. The sign-in takes the name of a secret, never its value: the link asks for the value and keeps it in the credential store of the system.

At start the address is `http://localhost:8095/v1` and nothing is loaded: type the address of your service and click Load. The demo expects `GET <address>/products?page=1&pageSize=20` to answer `{"data": [...], "total": 40}`.

## Controls

`TTMSFNCDataLinkREST`, `TTMSFNCDataSet`

## Same family: Data binding

- [Data Binding](../../../../FMX/Data%20binding/Data%20Binding/README.md)
- [DataLink CSV and JSON](../DataLink%20CSV%20and%20JSON/README.md)
- DataNavigator (UI Pack demos)
- [DataSet Custom DataLink](../../../../FMX/Data%20binding/DataSet%20Custom%20DataLink/README.md)
- [Filter Rules (grid)](../../../../FMX/Data%20binding/Filter%20Rules%20%28grid%29/README.md)
- [Filter Rules (panel)](../../../../FMX/Data%20binding/Filter%20Rules%20%28panel%29/README.md)
- Mobile Field Service (UI Pack demos)
- Orders Data Form (UI Pack demos)
- Project Board (UI Pack demos)
- XData Board (UI Pack demos)

## Also see

- Input Forms (UI Pack demos) (Input and editing)
- TreeView Database Adapter (UI Pack demos) (Lists, trees and boards)

Frameworks: FMX, VCL
