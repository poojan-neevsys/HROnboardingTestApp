# Publish

Written by nCode for this change. Every step names the Microsoft page it follows.

## Create the SharePoint lists

nCode could not create the lists itself (access denied (HTTP 403) on POST /sites/neevsys.sharepoint.com,ae2a8b6c-d0a6-43d4-8fc6-23098830ecdc,47789801-063c-498d-bc94-7971ba06fbe1/lists/6d3c007c-918e-47d9-b55b-d2c3d8ea9b31/columns: ncode-id needs Sites.Selected with write on the site). Someone who can manage lists on the site runs, from the repository root:

```powershell
./sharepoint/create-lists.ps1 -SiteUrl https://neevsys.sharepoint.com/sites/nAccelerateDemo
```

The script reads `sharepoint/lists.json`, skips lists and columns that already exist, and prints what it did. It needs the Microsoft Graph PowerShell SDK and signs in as you (see the top of the script).

## Publish the canvas app

The packed app is `canvas/dist/app.msapp`. pac says an app packed from SourceCode files must be checked by opening it for edit in Power Apps Studio once, so a person always does these steps.

1. Import it: in Power Apps go to Apps > Import app > From file (.msapp), or in Studio use File > Open > Browse (https://learn.microsoft.com/en-us/power-apps/maker/canvas-apps/export-import-single-app). Microsoft documents no step that updates an existing app from a file, so an import may create a new app; remove the older copy yourself if you do not need it.
2. Allow the connections when Studio asks.
3. Open the App checker (the icon at the top right of Studio) and fix what it reports (https://learn.microsoft.com/en-us/power-apps/maker/canvas-apps/accessibility-checker).
4. Save, then Publish (https://learn.microsoft.com/en-us/power-apps/maker/canvas-apps/save-publish-app).
5. Share the app with the Neevsys users who need it (https://learn.microsoft.com/en-us/power-apps/maker/canvas-apps/share-app).
6. Give those users access to the SharePoint site or lists too: a shared app only works when its users can use its data sources (same page).
