const sharp = require('sharp');
const fs = require('fs');
const path = require('path');

const inputPath = '/app/frontend/src/assets/favicons/marketmind-logo.png';
const outputDir = '/app/frontend/src/assets/favicons';
const publicDir = '/app/frontend/public';

// Ensure directories exist
if (!fs.existsSync(outputDir)) {
  fs.mkdirSync(outputDir, { recursive: true });
}
if (!fs.existsSync(publicDir)) {
  fs.mkdirSync(publicDir, { recursive: true });
}

async function generateFavicons() {
  try {
    console.log('Starting favicon generation...');
    
    // Generate favicon.ico (32x32)
    await sharp(inputPath)
      .resize(32, 32)
      .toFile(path.join(outputDir, 'favicon-32x32.png'));
    console.log('✓ Generated favicon-32x32.png');
    
    // Generate favicon.ico (16x16)
    await sharp(inputPath)
      .resize(16, 16)
      .toFile(path.join(outputDir, 'favicon-16x16.png'));
    console.log('✓ Generated favicon-16x16.png');
    
    // Generate main favicon.png
    await sharp(inputPath)
      .resize(192, 192)
      .toFile(path.join(outputDir, 'favicon.png'));
    console.log('✓ Generated favicon.png');
    
    // Generate Apple Touch Icon (180x180)
    await sharp(inputPath)
      .resize(180, 180)
      .toFile(path.join(outputDir, 'apple-touch-icon.png'));
    console.log('✓ Generated apple-touch-icon.png');
    
    // Generate Android/Chrome icons
    await sharp(inputPath)
      .resize(192, 192)
      .toFile(path.join(outputDir, 'android-chrome-192x192.png'));
    console.log('✓ Generated android-chrome-192x192.png');
    
    await sharp(inputPath)
      .resize(512, 512)
      .toFile(path.join(outputDir, 'android-chrome-512x512.png'));
    console.log('✓ Generated android-chrome-512x512.png');
    
    // Generate Safari Pinned Tab (SVG alternative - using PNG)
    await sharp(inputPath)
      .resize(150, 150)
      .toFile(path.join(outputDir, 'safari-pinned-tab.png'));
    console.log('✓ Generated safari-pinned-tab.png');
    
    // Generate MS Tile
    await sharp(inputPath)
      .resize(144, 144)
      .toFile(path.join(outputDir, 'mstile-144x144.png'));
    console.log('✓ Generated mstile-144x144.png');
    
    await sharp(inputPath)
      .resize(150, 150)
      .toFile(path.join(outputDir, 'mstile-150x150.png'));
    console.log('✓ Generated mstile-150x150.png');
    
    // Generate OG Image (Open Graph)
    await sharp(inputPath)
      .resize(1200, 630, {
        fit: 'contain',
        background: { r: 255, g: 255, b: 255, alpha: 1 }
      })
      .toFile(path.join(outputDir, 'og-image.png'));
    console.log('✓ Generated og-image.png');
    
    // Copy main favicon to public directory
    await sharp(inputPath)
      .resize(32, 32)
      .toFile(path.join(publicDir, 'favicon.ico'));
    console.log('✓ Generated public/favicon.ico');
    
    console.log('\n✅ All favicons generated successfully!');
  } catch (error) {
    console.error('❌ Error generating favicons:', error);
    process.exit(1);
  }
}

generateFavicons();
