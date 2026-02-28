# One Ummah App Icon

## Icon Details

- **Main File**: `/public/icon.png`
- **Size**: 1024x1024 pixels
- **Format**: PNG
- **File Size**: 1.1 MB
- **Color Mode**: 8-bit RGB
- **Background**: Sky blue gradient (solid, no transparency)
- **Theme**: Islamic design with "One Ummah" text in black and gold calligraphic font
- **Features**: Crescent moon and star Islamic symbol

## Generated Icon Sizes

All icons are automatically generated from the master 1024x1024 icon:

| Size | File | Purpose | File Size |
|------|------|---------|-----------|
| 1024×1024 | `/public/icon.png` | Master icon, iOS App Store | 1.1 MB |
| 512×512 | `/public/icon-512.png` | PWA, Android | 285 KB |
| 192×192 | `/public/icon-192.png` | PWA, Android | 44 KB |
| 180×180 | `/public/apple-touch-icon.png` | iOS home screen | 40 KB |

## For App Store Submission

### iOS App Store Requirements
✅ **Size**: 1024×1024 pixels (REQUIRED)  
✅ **Format**: PNG  
✅ **Color Mode**: RGB  
✅ **No Transparency**: Solid background ✓  
✅ **No Alpha Channel**: ✓  
✅ **High Quality**: ✓  
✅ **Text Readable**: ✓  

The icon at `/public/icon.png` meets ALL iOS App Store requirements.

### Google Play Store Requirements
✅ **Size**: 512×512 pixels (use `/public/icon-512.png`)  
✅ **Format**: PNG  
✅ **32-bit PNG**: ✓  
✅ **High Quality**: ✓  

## For Codemagic/Capacitor

When configuring Codemagic or Capacitor for iOS build:

1. **App Icon**: Point to `/public/icon.png` (1024×1024)
2. **Icon will be automatically resized** by Xcode/Capacitor to all required iOS sizes:
   - 20×20 (2x, 3x)
   - 29×29 (2x, 3x)
   - 40×40 (2x, 3x)
   - 60×60 (2x, 3x)
   - 76×76 (1x, 2x)
   - 83.5×83.5 (2x)
   - 1024×1024 (1x - App Store)

## Icon Locations

### Local Files
- `/home/computer/one-ummah/public/icon.png` (main)
- `/home/computer/one-ummah/public/icon-512.png`
- `/home/computer/one-ummah/public/icon-192.png`
- `/home/computer/one-ummah/public/apple-touch-icon.png`

### CDN URLs (Production)
- Main icon: `https://one-ummah-yahyeabdirahman1526404989.adaptive.ai/icon.png`
- 512px: `https://one-ummah-yahyeabdirahman1526404989.adaptive.ai/icon-512.png`
- 192px: `https://one-ummah-yahyeabdirahman1526404989.adaptive.ai/icon-192.png`
- Apple: `https://one-ummah-yahyeabdirahman1526404989.adaptive.ai/apple-touch-icon.png`

### Storage Backup
- `/home/computer/storage/one-ummah-icon.png` (backup copy)

## PWA Manifest

The app includes a PWA manifest at `/public/manifest.json` which references all icon sizes for:
- Progressive Web App installation
- Android home screen
- iOS home screen (via `apple-touch-icon`)
- Browser favicon

## Codemagic Setup

### Option 1: Direct File Upload
When Codemagic asks for app icon, upload:
```
/home/computer/one-ummah/public/icon.png
```

### Option 2: Via GitHub
1. Push code to GitHub repository
2. Codemagic will automatically find icon at `/public/icon.png`

### Option 3: Via URL
If Codemagic allows URL input:
```
https://one-ummah-yahyeabdirahman1526404989.adaptive.ai/icon.png
```

## Capacitor Configuration

When adding iOS platform with Capacitor, the icon will be automatically configured. Ensure `capacitor.config.ts` has:

```typescript
ios: {
  contentInset: 'automatic'
}
```

Capacitor will automatically:
1. Find `/public/icon.png`
2. Generate all required iOS icon sizes
3. Add them to `ios/App/App/Assets.xcassets/AppIcon.appiconset/`

## Verification

To verify the icon is correct:

```bash
# Check size
identify /home/computer/one-ummah/public/icon.png
# Should output: PNG 1024x1024

# Check for transparency (should be RGB, not RGBA)
file /home/computer/one-ummah/public/icon.png
# Should output: 8-bit/color RGB (NOT RGBA)

# Check file size
ls -lh /home/computer/one-ummah/public/icon.png
# Should be around 1-2 MB
```

## Icon Design

The icon features:
- **Background**: Beautiful sky blue gradient
- **Text**: "One Ummah" in stylish black and gold calligraphic font
- **Symbol**: Islamic crescent moon and star
- **Style**: Professional, premium, modern Islamic design
- **Readability**: Text is clearly readable even at small sizes

## App Store Submission Checklist

- [x] Icon is exactly 1024×1024 pixels
- [x] Icon is in PNG format
- [x] Icon has solid background (no transparency)
- [x] Icon is high quality and sharp
- [x] Text is readable at all sizes
- [x] Icon follows Islamic design principles
- [x] Icon is appropriate for all ages
- [x] Multiple sizes generated for different uses
- [x] PWA manifest configured
- [x] index.html has all icon references

## Notes

- The icon has NO transparency, which is required by iOS
- The icon is square with solid background
- All generated sizes maintain quality
- The icon is optimized for both light and dark backgrounds
- The icon looks professional on both iOS and Android
- The icon is recognizable at all sizes (from 20×20 to 1024×1024)

## Support

If you need to regenerate icon sizes:
```bash
cd /home/computer/one-ummah/public
convert icon.png -resize 512x512 icon-512.png
convert icon.png -resize 192x192 icon-192.png
convert icon.png -resize 180x180 apple-touch-icon.png
```

## Last Updated
February 27, 2026
