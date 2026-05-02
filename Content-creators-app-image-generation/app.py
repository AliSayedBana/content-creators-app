from flask import Flask, render_template, request, jsonify, send_file
from PIL import Image, ImageDraw, ImageFont
import io

app = Flask(__name__)

def create_image_with_text(text):
    img = Image.new('RGB', (300, 300), color='blue')
    #هنا هتحط الموديل بتاعك وعندك الtext الي فوق دي هو الي انت واخده من اليوزر و الimg دي الصوره الي هترجع
    return img

@app.route('/')
def index():
    return render_template('index.html')

@app.route('/generate_image', methods=['POST'])
def generate_image():
    text = request.form.get('text')

    if not text:
        return render_template('index.html', error='Text is required')

    img = create_image_with_text(text)

    image_io = io.BytesIO()
    img.save(image_io, format='PNG')
    image_io.seek(0)

    return send_file(image_io, mimetype='image/png')

if __name__ == '__main__':
    app.run(debug=True)
