#!/bin/bash

# MarketMindAI - SEO & Performance Verification Script
# This script verifies all SEO and performance optimizations

echo "=========================================="
echo "MarketMindAI - SEO & Performance Check"
echo "=========================================="
echo ""

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Base URL - Update this if needed
BASE_URL="http://localhost:3000"

echo "Testing URL: $BASE_URL"
echo ""

# Function to check if a file exists via HTTP
check_file() {
    local url=$1
    local name=$2
    
    response=$(curl -s -o /dev/null -w "%{http_code}" "$url")
    
    if [ "$response" = "200" ]; then
        echo -e "${GREEN}✓${NC} $name - OK (HTTP $response)"
        return 0
    else
        echo -e "${RED}✗${NC} $name - FAILED (HTTP $response)"
        return 1
    fi
}

# Function to check file content
check_content() {
    local url=$1
    local name=$2
    local search_term=$3
    
    content=$(curl -s "$url")
    
    if echo "$content" | grep -q "$search_term"; then
        echo -e "${GREEN}✓${NC} $name - Contains '$search_term'"
        return 0
    else
        echo -e "${RED}✗${NC} $name - Missing '$search_term'"
        return 1
    fi
}

echo "=== 1. Favicon Files ==="
check_file "$BASE_URL/favicon.ico" "favicon.ico"
check_file "$BASE_URL/favicon-16x16.png" "favicon-16x16.png"
check_file "$BASE_URL/favicon-32x32.png" "favicon-32x32.png"
check_file "$BASE_URL/apple-touch-icon.png" "apple-touch-icon.png"
check_file "$BASE_URL/android-chrome-192x192.png" "android-chrome-192x192.png"
check_file "$BASE_URL/android-chrome-512x512.png" "android-chrome-512x512.png"
check_file "$BASE_URL/og-image.png" "og-image.png"
echo ""

echo "=== 2. PWA & Configuration Files ==="
check_file "$BASE_URL/manifest.json" "manifest.json"
check_file "$BASE_URL/browserconfig.xml" "browserconfig.xml"
check_file "$BASE_URL/robots.txt" "robots.txt"
check_content "$BASE_URL/manifest.json" "Manifest JSON" "MarketMindAI"
echo ""

echo "=== 3. SEO Meta Tags (Homepage) ==="
check_content "$BASE_URL/" "Homepage Title" "Best AI Tools Directory 2025"
check_content "$BASE_URL/" "Meta Description" "Compare AI platforms"
check_content "$BASE_URL/" "Open Graph" "og:title"
check_content "$BASE_URL/" "Twitter Card" "twitter:card"
check_content "$BASE_URL/" "Canonical URL" "canonical"
echo ""

echo "=== 4. Structured Data ==="
check_content "$BASE_URL/" "Schema.org JSON-LD" "application/ld+json"
check_content "$BASE_URL/" "Organization Schema" "@type.*Organization"
check_content "$BASE_URL/" "WebSite Schema" "@type.*WebSite"
echo ""

echo "=== 5. Performance Headers ==="
echo -e "${YELLOW}Note: Headers check requires server to be deployed${NC}"
echo ""

echo "=== 6. Keywords Check ==="
check_content "$BASE_URL/" "Target Keywords" "AI tools comparison"
check_content "$BASE_URL/" "SEO Keywords" "AI marketplace"
echo ""

echo "=== 7. Sitemap ==="
check_file "$BASE_URL/sitemap-index.xml" "sitemap-index.xml"
echo ""

echo "=== 8. Accessibility ==="
check_content "$BASE_URL/" "Viewport Meta" "viewport"
check_content "$BASE_URL/" "Lang Attribute" 'lang="en"'
echo ""

echo "=========================================="
echo "Check Complete!"
echo "=========================================="
echo ""
echo "Next Steps:"
echo "1. Deploy to production"
echo "2. Test with Google PageSpeed Insights: https://pagespeed.web.dev/"
echo "3. Validate structured data: https://search.google.com/test/rich-results"
echo "4. Test Open Graph: https://developers.facebook.com/tools/debug/"
echo "5. Validate Twitter Cards: https://cards-dev.twitter.com/validator"
echo ""
echo "For detailed optimization report, see: /app/SEO_PERFORMANCE_OPTIMIZATION.md"
