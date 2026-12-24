# TMS FNC Core - AI Menu Studio

[Core demos](../../../../README.md) / [AI](../../../../README.md#ai) / AI Menu Studio

A restaurant designs its menu card with the AI service (TTMSFNCAIService) and the AI interaction controls: ask for a change in your own words, review the plan in TTMSFNCAIPlanView, hold TTMSFNCAIPreviewLens to see it on the card, apply it or one step at a time, undo it in one go; a vague request gets TTMSFNCAIChoiceCards first; the style fields are TTMSFNCAIPromptEdit (a value or a phrase); TTMSFNCAIDropZone takes a CSV of dishes, an image or a text.

No key and no network: the service talks to an OpenAI-compatible model whose answers the demo writes itself (TDemoModel, the Transport of the service). Set Service.DefaultProfile to a real provider to use a real model. FMX and VCL: AI is not available in TMS WEB Core applications.

## Controls

`TTMSFNCAIPromptEdit`, `TTMSFNCAIChoiceCards`, `TTMSFNCAIDropZone`, `TTMSFNCAIPlanView`, `TTMSFNCAIPreviewLens`, `TTMSFNCJSONReader`, `TTMSFNCAIService`

## Same family: AI

- AI Companion (UI Pack demos)
- AI Data Desk (UI Pack demos)

## Also see

- Ask the Grid (UI Pack demos) (DataGrid)

Frameworks: FMX, VCL
