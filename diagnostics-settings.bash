#!/bin/bash

echo "=== SETTINGS DIAGNOSTIC ==="
echo ""

echo "1. Checking file locations..."
if [ -f "resources/settings/settings.xml" ]; then
    echo "✓ resources/settings/settings.xml exists"
    ls -lh resources/settings/settings.xml
else
    echo "✗ resources/settings/settings.xml NOT FOUND"
    echo ""
    echo "Current resources structure:"
    find resources/ -type f 2>/dev/null || echo "No resources directory!"
    exit 1
fi

echo ""
echo "2. Checking manifest.xml..."
if [ -f "manifest.xml" ]; then
    echo "✓ manifest.xml exists"
    echo "   Application type:"
    grep 'type=' manifest.xml | head -1
else
    echo "✗ manifest.xml NOT FOUND"
    exit 1
fi

echo ""
echo "3. Checking monkey.jungle..."
if [ -f "monkey.jungle" ]; then
    echo "✓ monkey.jungle exists"
    cat monkey.jungle
else
    echo "✗ monkey.jungle NOT FOUND"
    exit 1
fi

echo ""
echo "4. Validating settings.xml syntax..."
if command -v xmllint &> /dev/null; then
    if xmllint --noout resources/settings/settings.xml 2>&1; then
        echo "✓ settings.xml is valid XML"
    else
        echo "✗ settings.xml has XML syntax errors!"
        echo "Errors:"
        xmllint resources/settings/settings.xml 2>&1 | head -10
        exit 1
    fi
else
    echo "⚠ xmllint not installed, skipping validation"
    echo "  Install with: sudo apt-get install libxml2-utils"
fi

echo ""
echo "5. Checking first few lines of settings.xml..."
head -10 resources/settings/settings.xml

echo ""
echo "6. Attempting build..."
rm -rf bin/ build/
monkeyc -o build/Watch01.prg -f monkey.jungle -y ~/.Garmin/developer_key -d fr165 -w 2>&1 | tee build.log

echo ""
echo "7. Checking build output for settings references..."
if grep -i settings build.log; then
    echo "✓ Settings mentioned in build output"
else
    echo "✗ No settings references in build output"
fi

echo ""
echo "8. Checking compiled .prg file..."
if [ -f "build/Watch01.prg" ]; then
    echo "✓ Build succeeded, checking contents..."
    if unzip -l build/Watch01.prg | grep -i settings; then
        echo "✓ Settings found in .prg file!"
    else
        echo "✗ Settings NOT found in .prg file"
        echo ""
        echo "Files in .prg:"
        unzip -l build/Watch01.prg | grep resources/
    fi
else
    echo "✗ Build failed - no .prg file created"
fi

echo ""
echo "=== DIAGNOSTIC COMPLETE ==="