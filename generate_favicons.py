#!/usr/bin/env python3
from PIL import Image
import os

input_path = '/app/frontend/src/assets/favicons/marketmind-logo.png'
output_dir = '/app/frontend/src/assets/favicons'
public_dir = '/app/frontend/public'

# Ensure directories exist
os.makedirs(output_dir, exist_ok=True)
os.makedirs(public_dir, exist_ok=True)

def generate_favicons():
    try:
        print('Starting favicon generation...')
        
        # Load the original image
        img = Image.open(input_path)
        
        # Convert RGBA to RGB for ICO format
        if img.mode == 'RGBA':
            rgb_img = Image.new('RGB', img.size, (255, 255, 255))
            rgb_img.paste(img, mask=img.split()[3])
        else:
            rgb_img = img.convert('RGB')
        
        # Generate favicon.ico (16x16 and 32x32 combined)
        icon_sizes = [(16, 16), (32, 32)]
        icons = []
        for size in icon_sizes:
            icon = rgb_img.copy()
            icon.thumbnail(size, Image.Resampling.LANCZOS)
            icons.append(icon)
        
        icons[0].save(
            os.path.join(output_dir, 'favicon.ico'),
            format='ICO',
            sizes=icon_sizes
        )
        print('✓ Generated favicon.ico')
        
        # Generate individual PNG favicons
        sizes = {
            'favicon-16x16.png': (16, 16),
            'favicon-32x32.png': (32, 32),
            'favicon.png': (192, 192),
            'apple-touch-icon.png': (180, 180),
            'android-chrome-192x192.png': (192, 192),
            'android-chrome-512x512.png': (512, 512),
            'safari-pinned-tab.png': (150, 150),
            'mstile-144x144.png': (144, 144),
            'mstile-150x150.png': (150, 150),
        }
        
        for filename, size in sizes.items():
            resized = img.copy()
            resized.thumbnail(size, Image.Resampling.LANCZOS)
            
            # Create a new image with the exact size (in case aspect ratio differs)
            new_img = Image.new('RGBA', size, (255, 255, 255, 0))
            
            # Calculate position to center the image
            x = (size[0] - resized.size[0]) // 2
            y = (size[1] - resized.size[1]) // 2
            
            new_img.paste(resized, (x, y))
            new_img.save(os.path.join(output_dir, filename), 'PNG')
            print(f'✓ Generated {filename}')
        
        # Generate OG Image (Open Graph) - 1200x630
        og_img = Image.new('RGB', (1200, 630), (255, 255, 255))
        logo_copy = img.copy()
        logo_copy.thumbnail((800, 400), Image.Resampling.LANCZOS)
        
        # Center the logo
        x = (1200 - logo_copy.size[0]) // 2
        y = (630 - logo_copy.size[1]) // 2
        
        if logo_copy.mode == 'RGBA':
            og_img.paste(logo_copy, (x, y), logo_copy)
        else:
            og_img.paste(logo_copy, (x, y))
        
        og_img.save(os.path.join(output_dir, 'og-image.png'), 'PNG')
        print('✓ Generated og-image.png')
        
        # Copy favicon.ico to public directory
        icons[0].save(
            os.path.join(public_dir, 'favicon.ico'),
            format='ICO',
            sizes=[(32, 32)]
        )
        print('✓ Generated public/favicon.ico')
        
        print('\n✅ All favicons generated successfully!')
        
    except Exception as e:
        print(f'❌ Error generating favicons: {e}')
        import traceback
        traceback.print_exc()
        exit(1)

if __name__ == '__main__':
    generate_favicons()
