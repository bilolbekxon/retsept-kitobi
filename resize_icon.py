from PIL import Image
import os

# Paths
input_path = r"C:\Users\bilol\OneDrive\Desktop\apk\assets\app-icon.png"
output_path = r"C:\Users\bilol\OneDrive\Desktop\apk\assets\app-icon-512.png"
backup_path = r"C:\Users\bilol\OneDrive\Desktop\apk\assets\app-icon-backup.png"

try:
    # Open the image
    img = Image.open(input_path)
    print(f"✅ Original size: {img.size}")
    
    # Create backup
    img.save(backup_path)
    print(f"💾 Backup saved: {backup_path}")
    
    # Resize to 512x512 with high quality
    img_resized = img.resize((512, 512), Image.Resampling.LANCZOS)
    print(f"✅ Resized to: {img_resized.size}")
    
    # Save the resized image
    img_resized.save(output_path, 'PNG', quality=100)
    print(f"💾 Saved 512x512 version: {output_path}")
    
    # Replace original with resized
    img_resized.save(input_path, 'PNG', quality=100)
    print(f"✅ Original replaced with 512x512 version!")
    
    print("\n🎉 SUCCESS! Icon resized to 512x512!")
    
except Exception as e:
    print(f"❌ Error: {e}")
    print("\nPillow kutubxonasi o'rnatilmagan bo'lishi mumkin.")
    print("O'rnatish uchun: pip install Pillow")
