# 🛠️ NekoPlant Development Guide

This document provides comprehensive technical information for developers working on the NekoPlant project.

## 🏗️ Architecture Overview

### System Components

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Flutter App   │    │  Streamlit Web  │    │  ML Model      │
│   (Mobile)      │    │   App           │    │  (TensorFlow)  │
└─────────────────┘    └─────────────────┘    └─────────────────┘
         │                       │                       │
         │                       │                       │
         ▼                       ▼                       ▼
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│ TensorFlow Lite │    │   Python        │    │   Keras Model  │
│   Interpreter   │    │   Backend       │    │   (.keras)      │
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

### Data Flow

1. **Image Input**: User uploads/takes photo
2. **Preprocessing**: Image resized to 128x128x3, normalized
3. **Model Inference**: TensorFlow model processes image
4. **Post-processing**: Results converted to probabilities
5. **Output**: Disease classification with confidence scores

## 🔧 Development Environment Setup

### Prerequisites

- **Python**: 3.8+ (recommended: 3.11)
- **Flutter**: 3.16.0+
- **Node.js**: 18+ (for some development tools)
- **Git**: Latest version

### Required Tools

```bash
# Python packages
pip install -r requirements.txt

# Flutter packages
cd nekoplant
flutter pub get

# Development tools
pip install black flake8 pytest
pip install jupyter notebook
```

### IDE Configuration

#### VS Code Extensions
- Python
- Flutter
- Dart
- TensorFlow Snippets
- GitLens

#### PyCharm/IntelliJ
- Python plugin
- Flutter plugin
- TensorFlow plugin

## 📱 Flutter Mobile App Development

### Project Structure

```
nekoplant/lib/
├── main.dart                 # App entry point
├── gemini.dart              # AI service integration
├── services/                # Business logic
│   └── prediction_service.dart
└── widgets/                 # Reusable UI components
```

### Key Components

#### 1. Main App (`main.dart`)
- App initialization and routing
- Theme configuration
- Navigation setup

#### 2. Prediction Service (`prediction_service.dart`)
- TensorFlow Lite model loading
- Image preprocessing
- Model inference
- Result processing

#### 3. UI Components
- `SplashScreen`: App launch screen
- `MainScreen`: Home screen with scan button
- `PredictionScreen`: Disease prediction results
- `AboutUsPage`: Project information
- `ChatPage`: AI chatbot interface

### Adding New Features

#### 1. Create New Screen
```dart
class NewFeatureScreen extends StatefulWidget {
  @override
  _NewFeatureScreenState createState() => _NewFeatureScreenState();
}

class _NewFeatureScreenState extends State<NewFeatureScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('New Feature')),
      body: // Your UI here
    );
  }
}
```

#### 2. Add Navigation
```dart
ListTile(
  leading: Icon(Icons.new_feature),
  title: Text('New Feature'),
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => NewFeatureScreen()),
    );
  },
),
```

### Testing

```bash
# Run Flutter tests
cd nekoplant
flutter test

# Run specific test file
flutter test test/widget_test.dart

# Run with coverage
flutter test --coverage
```

## 🌐 Streamlit Web App Development

### Project Structure

```
├── main.py                 # Main Streamlit application
├── requirements.txt        # Python dependencies
├── trained_model.keras    # Trained model
└── assets/                # Static assets
    └── home_page.jpeg
```

### Key Functions

#### 1. Model Prediction
```python
def model_prediction(test_image):
    model = tf.keras.models.load_model('trained_model.keras')
    image = tf.keras.preprocessing.image.load_img(
        test_image, target_size=(128,128)
    )
    input_arr = tf.keras.preprocessing.image.img_to_array(image)
    input_arr = np.array([input_arr])
    prediction = model.predict(input_arr)
    result_index = np.argmax(prediction)
    return result_index
```

#### 2. Streamlit Pages
- **Home**: Welcome page with project overview
- **About**: Dataset and project information
- **Disease Recognition**: Main functionality for image analysis

### Adding New Features

#### 1. New Page
```python
elif(app_mode=="New Feature"):
    st.header("New Feature")
    st.markdown("""
    Your new feature content here.
    """)
```

#### 2. New Functionality
```python
def new_function():
    # Your new function logic
    pass

# Use in Streamlit
if st.button("Run New Function"):
    result = new_function()
    st.write(f"Result: {result}")
```

### Testing

```bash
# Run Streamlit app
streamlit run main.py

# Test specific functions
python -m pytest tests/

# Lint code
flake8 main.py
black main.py
```

## 🤖 Machine Learning Model

### Model Architecture

The model is a Convolutional Neural Network (CNN) with the following structure:

```
Input: 128x128x3 RGB image
├── Conv2D (32 filters, 3x3)
├── Conv2D (32 filters, 3x3)
├── MaxPooling2D (2x2)
├── Conv2D (64 filters, 3x3)
├── Conv2D (64 filters, 3x3)
├── MaxPooling2D (2x2)
├── Conv2D (128 filters, 3x3)
├── Conv2D (128 filters, 3x3)
├── MaxPooling2D (2x2)
├── Conv2D (256 filters, 3x3)
├── Conv2D (256 filters, 3x3)
├── MaxPooling2D (2x2)
├── Flatten
├── Dense (512, ReLU)
├── Dropout (0.5)
├── Dense (38, Softmax)
Output: 38-class probabilities
```

### Model Training

#### 1. Data Preparation
```python
# Load and preprocess images
train_datagen = ImageDataGenerator(
    rescale=1./255,
    rotation_range=20,
    width_shift_range=0.2,
    height_shift_range=0.2,
    shear_range=0.2,
    zoom_range=0.2,
    horizontal_flip=True,
    fill_mode='nearest'
)
```

#### 2. Model Compilation
```python
model.compile(
    optimizer='adam',
    loss='categorical_crossentropy',
    metrics=['accuracy']
)
```

#### 3. Training
```python
history = model.fit(
    train_generator,
    epochs=50,
    validation_data=validation_generator,
    callbacks=[early_stopping, model_checkpoint]
)
```

### Model Conversion

#### 1. To TensorFlow Lite
```python
converter = tf.lite.TFLiteConverter.from_keras_model(model)
tflite_model = converter.convert()

with open('model.tflite', 'wb') as f:
    f.write(tflite_model)
```

#### 2. To Mobile Format
```python
# Optimize for mobile
converter.optimizations = [tf.lite.Optimize.DEFAULT]
converter.target_spec.supported_types = [tf.float16]
```

## 📊 Data Management

### Dataset Structure

```
dataset/
├── train/                 # Training images
│   ├── Apple___Apple_scab/
│   ├── Apple___Black_rot/
│   └── ...
├── validation/            # Validation images
└── test/                 # Test images
```

### Data Augmentation

```python
# Implemented augmentations
- Random rotation (±20°)
- Width/height shift (±20%)
- Shear transformation (±20%)
- Zoom (±20%)
- Horizontal flip
- Brightness adjustment
```

### Data Validation

```python
def validate_image(image_path):
    """Validate image format and size"""
    try:
        img = Image.open(image_path)
        if img.mode != 'RGB':
            img = img.convert('RGB')
        return img.size == (128, 128)
    except Exception as e:
        print(f"Error validating {image_path}: {e}")
        return False
```

## 🧪 Testing Strategy

### Unit Tests

#### 1. Model Tests
```python
def test_model_prediction():
    """Test model prediction function"""
    # Create test image
    test_image = create_test_image()
    
    # Run prediction
    result = model_prediction(test_image)
    
    # Assertions
    assert isinstance(result, int)
    assert 0 <= result < 38
```

#### 2. Service Tests
```python
def test_prediction_service():
    """Test prediction service"""
    service = PredictionService()
    
    # Test image loading
    assert service.load_model() is not None
    
    # Test prediction
    result = service.predict(test_image)
    assert 'disease' in result
    assert 'confidence' in result
```

### Integration Tests

#### 1. End-to-End Tests
```python
def test_complete_workflow():
    """Test complete image upload to prediction workflow"""
    # Upload image
    # Process image
    # Get prediction
    # Verify result format
```

#### 2. API Tests
```python
def test_api_endpoints():
    """Test API endpoints if applicable"""
    # Test image upload
    # Test prediction endpoint
    # Test error handling
```

## 🚀 Deployment

### Mobile App Deployment

#### 1. Android
```bash
# Build APK
flutter build apk --release

# Build App Bundle
flutter build appbundle --release
```

#### 2. iOS
```bash
# Build for iOS
flutter build ios --release

# Archive in Xcode
# Product → Archive
```

### Web App Deployment

#### 1. Streamlit Cloud
```bash
# Deploy to Streamlit Cloud
# Connect GitHub repository
# Set requirements.txt
# Deploy automatically
```

#### 2. Heroku
```bash
# Create Procfile
echo "web: streamlit run main.py" > Procfile

# Deploy
git push heroku main
```

#### 3. Docker
```dockerfile
FROM python:3.11-slim

WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt

COPY . .
EXPOSE 8501

CMD ["streamlit", "run", "main.py", "--server.port=8501"]
```

## 🔍 Performance Optimization

### Mobile App

#### 1. Model Optimization
- Use TensorFlow Lite quantization
- Implement model caching
- Optimize image preprocessing

#### 2. UI Performance
- Use `const` constructors
- Implement lazy loading
- Optimize image rendering

### Web App

#### 1. Streamlit Optimization
- Use `@st.cache_data` for expensive operations
- Implement session state management
- Optimize image processing

#### 2. Model Serving
- Model caching
- Batch processing
- Async operations

## 🐛 Debugging

### Common Issues

#### 1. Model Loading Errors
```python
# Check model path
print(f"Model path: {os.path.abspath('trained_model.keras')}")

# Verify model file exists
assert os.path.exists('trained_model.keras'), "Model file not found"
```

#### 2. Image Processing Issues
```python
# Debug image loading
print(f"Image shape: {image.shape}")
print(f"Image dtype: {image.dtype}")
print(f"Image range: {image.min()} - {image.max()}")
```

#### 3. Flutter Issues
```dart
// Debug model loading
print('Loading model...');
try {
  _interpreter = await Interpreter.fromAsset('assets/model.tflite');
  print('Model loaded successfully');
} catch (e) {
  print('Error loading model: $e');
}
```

### Debug Tools

#### 1. Python Debugging
```python
import pdb; pdb.set_trace()  # Breakpoint
import logging

logging.basicConfig(level=logging.DEBUG)
logger = logging.getLogger(__name__)
```

#### 2. Flutter Debugging
```dart
// Debug prints
print('Debug: $variable');

// Flutter Inspector
// Use Flutter DevTools for UI debugging
```

## 📚 Additional Resources

### Documentation
- [TensorFlow Documentation](https://tensorflow.org/docs)
- [Flutter Documentation](https://flutter.dev/docs)
- [Streamlit Documentation](https://docs.streamlit.io)

### Tutorials
- [TensorFlow Image Classification](https://tensorflow.org/tutorials/images/classification)
- [Flutter App Development](https://flutter.dev/docs/get-started)
- [Streamlit App Building](https://docs.streamlit.io/library/get-started)

### Community
- [TensorFlow Forum](https://discuss.tensorflow.org)
- [Flutter Community](https://flutter.dev/community)
- [Streamlit Community](https://discuss.streamlit.io)

---

**Happy Coding! 🚀**

For questions or support, please refer to the main README.md or create an issue in the repository. 