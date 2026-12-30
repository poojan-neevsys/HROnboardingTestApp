# Publish

Written by nCode for this change. Every step names the Microsoft page it follows.

## Verify in Studio

Play the app in Power Apps Studio and check each of these:

- Open a candidate as HR with different combinations of unfinished sections and confirm the first unfinished section opens; confirm Checklist opens when the earlier sections are finished, and that Accounts and MD still open Payroll and Checklist respectively.
- Complete each section’s required data in turn and confirm its button text and accessible label show “(done)”, including Checklist only when all five tasks are done.

## Connect these SharePoint lists in Studio

This change uses lists the app is not connected to. After importing the app, open Data > Add data > SharePoint, choose the site and add each one. Until then the formulas that use them show errors:

- AuditEvents
- AppRoles
- AppUserSettings
- AppChoices
- Requisitions
- OfferLetterTemplates
- OfferDocuments

## Publish the canvas app

nCode packs the app in every build to check it, but does not commit the .msapp (`canvas/dist/` is build output). Make it from this branch with pac 2.16.1: `pac canvas pack --sources canvas/src --msapp app.msapp` (https://learn.microsoft.com/en-us/power-platform/developer/cli/reference/canvas). pac says an app packed from SourceCode files must be checked by opening it for edit in Power Apps Studio once, so a person always does these steps.

1. Import it: in Power Apps go to Apps > Import app > From file (.msapp), or in Studio use File > Open > Browse (https://learn.microsoft.com/en-us/power-apps/maker/canvas-apps/export-import-single-app). Microsoft documents no step that updates an existing app from a file, so an import may create a new app; remove the older copy yourself if you do not need it.
2. Allow the connections when Studio asks. If this file has a section "Connect these SharePoint lists in Studio" or "Connect these connectors and flows in Studio", do that now.
3. Open the App checker (the icon at the top right of Studio) and fix what it reports (https://learn.microsoft.com/en-us/power-apps/maker/canvas-apps/accessibility-checker).
4. Save, then Publish (https://learn.microsoft.com/en-us/power-apps/maker/canvas-apps/save-publish-app).
5. Share the app with the Neevsys users who need it (https://learn.microsoft.com/en-us/power-apps/maker/canvas-apps/share-app).
6. Give those users access to the SharePoint site or lists too: a shared app only works when its users can use its data sources (same page).
