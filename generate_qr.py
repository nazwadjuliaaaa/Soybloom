import qrcode
from PIL import Image

# URL website Soybloom
url = "https://nazwadjuliaaaa.github.io/Soybloom/"

# Create QR code
qr = qrcode.QRCode(
    version=1,
    error_correction=qrcode.constants.ERROR_CORRECT_H,
    box_size=10,
    border=4,
)
qr.add_data(url)
qr.make(fit=True)

# Create image with dark brown and cream colors to match Soybloom branding
img = qr.make_image(fill_color="#5D3A29", back_color="#FFFCF5")

# Save the QR code
output_path = "assets/images/qr_code_functional.png"
img.save(output_path)
print(f"QR Code saved to: {output_path}")
print(f"URL encoded: {url}")
