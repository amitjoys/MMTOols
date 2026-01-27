# Bulk Upload Feature - User Guide

## Overview
The Bulk Upload feature allows Super Admins to upload multiple tools at once using a CSV file, significantly speeding up the process of adding tools to the platform.

## Access
- **URL:** `/admin/bulk-upload`
- **Permission Required:** Super Admin only
- **Location:** Admin sidebar under "Tools" section

## Step-by-Step Guide

### 1. Download the CSV Template
1. Click the **"Download CSV Template"** button (green button at top right)
2. The template will download as `tools-bulk-upload-template.csv`
3. Open the template in Excel, Google Sheets, or any spreadsheet software

### 2. Fill in the Template

#### Required Fields:
- **name** - Tool name (e.g., "Example Tool")
- **description** - Detailed description of the tool

#### Optional Fields:
- **short_description** - Brief summary (max 200 chars)
- **url** - Tool website URL
- **logo_url** - Direct link to tool logo image
- **pricing_type** - Options: `free`, `freemium`, `paid`
- **features** - List separated by semicolons (e.g., "Feature 1;Feature 2;Feature 3")
- **pros** - Advantages separated by semicolons (e.g., "Pro 1;Pro 2")
- **cons** - Disadvantages separated by semicolons (e.g., "Con 1;Con 2")
- **is_active** - `true` or `false` (default: true)

#### Extended Fields (Optional):
- **linkedin_url** - Company LinkedIn profile
- **company_funding** - JSON format: `{"amount": "10M", "round": "Series A", "date": "2023-01-01"}`
- **company_news** - Recent news about the company
- **company_location** - Company headquarters location
- **company_founders** - JSON format: `[{"name": "John Doe", "role": "CEO"}]`
- **about** - Detailed company information
- **started_on** - Company founding date (YYYY-MM-DD)
- **logo_thumbnail_url** - Thumbnail version of logo

### 3. Format Guidelines

#### For Features, Pros, and Cons:
```
Feature 1;Feature 2;Feature 3
```
Use semicolon (;) as separator, NOT commas

#### For JSON Fields (company_funding, company_founders):
```json
{"amount": "10M", "round": "Series A", "date": "2023-01-01"}
```
Must be valid JSON format, wrapped in single quotes in CSV

#### For URLs:
- Must include protocol: `https://example.com` ✅
- Without protocol: `example.com` ❌

### 4. Upload the CSV File

1. Navigate to `/admin/bulk-upload`
2. Click **"Upload a file"** or drag and drop your CSV file
3. File must be:
   - In CSV format (`.csv` extension)
   - Maximum 10MB in size
4. Click **"Upload & Process"** button

### 5. Review Results

After upload, you'll see one of three result types:

#### ✅ Full Success
- All tools created successfully
- List of created tool names displayed
- Green success message

#### ⚠️ Partial Success
- Some tools created, some failed
- List of successful tools shown
- List of errors for failed rows
- Yellow warning message

#### ❌ Full Failure
- No tools created
- Complete error list displayed
- Red error message

### 6. After Upload

- Click **"Upload Another File"** to upload more tools
- Click **"View Tools"** to see all tools in the admin panel
- Failed rows can be fixed and re-uploaded

## Example CSV Format

```csv
name,description,short_description,url,pricing_type,features,pros,cons,is_active
AI Tool Pro,"Complete AI solution for businesses","Best AI tool in market",https://aitool.com,freemium,"AI Analysis;Auto Reports;Cloud Sync","Easy to use;Fast processing","Limited free tier;Expensive",true
Design Studio,"Professional design software","Create stunning designs",https://designstudio.com,paid,"Templates;Collaboration;Export Options","Professional quality;Great support","Steep learning curve",true
```

## Tips for Success

1. **Test with Small Batch First**
   - Upload 5-10 tools first to verify format
   - Then upload larger batches

2. **Check Required Fields**
   - Ensure `name` and `description` are always filled
   - Empty required fields will cause errors

3. **Validate URLs**
   - Test URLs before uploading
   - Ensure images are accessible

4. **Use Proper Encoding**
   - Save CSV as UTF-8 encoding
   - Avoid special characters that might break CSV format

5. **Backup Data**
   - Keep a copy of your CSV file
   - Track which batches have been uploaded

## Common Errors and Solutions

### Error: "File must be CSV format"
**Solution:** Ensure file has `.csv` extension, not `.xlsx` or `.xls`

### Error: "File size exceeds 10MB limit"
**Solution:** Split your CSV into smaller files

### Error: "Row X: Missing required field 'name'"
**Solution:** Check row X in your CSV, ensure name field is filled

### Error: "Row X: Invalid pricing_type"
**Solution:** pricing_type must be exactly: `free`, `freemium`, or `paid`

### Error: "Row X: Invalid JSON format"
**Solution:** Check JSON fields (company_funding, company_founders) for proper syntax

## Backend Endpoint

The bulk upload uses this backend endpoint:
```
POST /api/superadmin/tools/bulk-upload
Authorization: Bearer {token}
Content-Type: multipart/form-data
```

## CSV Template Endpoint

Template is fetched from:
```
GET /api/superadmin/tools/csv-template
Authorization: Bearer {token}
```

## Support

If you encounter issues:
1. Check the error messages carefully
2. Verify your CSV format matches the template
3. Test with a small sample first
4. Check backend logs for detailed error information

---

**Note:** This feature is only available to Super Admin users. Regular admins and users cannot access bulk upload functionality.
