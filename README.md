# 🌿 NekoPlant - Plant Disease Recognition System

[![Flutter](https://img.shields.io/badge/Flutter-3.16.0-blue.svg)](https://flutter.dev/)
[![Python](https://img.shields.io/badge/Python-3.8+-green.svg)](https://python.org/)
[![TensorFlow](https://img.shields.io/badge/TensorFlow-2.15.0-orange.svg)](https://tensorflow.org/)
[![Streamlit](https://img.shields.io/badge/Streamlit-1.31.1-red.svg)](https://streamlit.io/)

NekoPlant is a comprehensive plant disease recognition system that combines the power of machine learning with user-friendly interfaces. The project includes both a **Flutter mobile application** and a **Streamlit web application** for plant disease detection and diagnosis.

## 🌟 Features

### Mobile App (Flutter)
- **Plant Disease Detection**: Upload images or take photos to identify plant diseases
- **Real-time Analysis**: Get instant predictions using TensorFlow Lite models
- **Comprehensive Disease Database**: Supports 38 different plant disease categories
- **Treatment Recommendations**: Detailed advice for managing identified diseases
- **User-friendly Interface**: Intuitive design with smooth navigation
- **Offline Capability**: Works without internet connection
- **Multi-platform Support**: Android and iOS compatible

### Web Application (Streamlit)
- **Web-based Interface**: Access from any browser
- **Image Upload**: Drag and drop or select images for analysis
- **Detailed Results**: View predictions with confidence scores
- **Responsive Design**: Works on desktop and mobile devices

### Supported Plants and Diseases
- **Apple**: Scab, Black Rot, Cedar Apple Rust, Healthy
- **Blueberry**: Healthy
- **Cherry**: Powdery Mildew, Healthy
- **Corn (Maize)**: Cercospora Leaf Spot, Common Rust, Northern Leaf Blight, Healthy
- **Grape**: Black Rot, Esca, Leaf Blight, Healthy
- **Orange**: Haunglongbing (Citrus Greening)
- **Peach**: Bacterial Spot, Healthy
- **Pepper**: Bacterial Spot, Healthy
- **Potato**: Early Blight, Late Blight, Healthy
- **Strawberry**: Leaf Scorch, Healthy
- **Tomato**: Multiple diseases including Early Blight, Late Blight, Mosaic Virus, and more

## 🚀 Quick Start

### Prerequisites
- Python 3.8 or higher
- Flutter SDK 3.16.0 or higher
- Android Studio / Xcode (for mobile development)
- Git

### Installation

#### 1. Clone the Repository
```bash
git clone https://github.com/yourusername/NekoPlant.git
cd NekoPlant
```

#### 2. Web Application Setup
```bash
# Create virtual environment
python -m venv venv

# Activate virtual environment
# On Windows:
venv\Scripts\activate
# On macOS/Linux:
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Run the Streamlit app
streamlit run main.py
```

#### 3. Mobile Application Setup
```bash
cd nekoplant

# Install Flutter dependencies
flutter pub get

# Run on connected device or emulator
flutter run
```

## 📱 Mobile App Usage

1. **Launch the App**: Open NekoPlant on your device
2. **Scan Plant**: Tap the "Scan Plant" button
3. **Choose Image Source**: Select from gallery or take a new photo
4. **View Results**: Get disease predictions with confidence scores
5. **Read Recommendations**: Access treatment advice for identified diseases
6. **Additional Features**: Use the chatbot for plant care questions

## 🌐 Web App Usage

1. **Access the App**: Open your browser and navigate to the Streamlit app
2. **Select Page**: Choose from Home, About, or Disease Recognition
3. **Upload Image**: Select an image file for analysis
4. **Get Predictions**: View the disease recognition results
5. **Explore Information**: Learn about the dataset and project details

## 🏗️ Project Structure

```
NekoPlant/
├── main.py                          # Streamlit web application
├── requirements.txt                 # Python dependencies
├── trained_model.keras             # Trained TensorFlow model
├── home_page.jpeg                  # Home page image
├── test/                           # Test images for validation
├── nekoplant/                      # Flutter mobile application
│   ├── lib/                        # Dart source code
│   │   ├── main.dart              # Main app entry point
│   │   ├── gemini.dart            # AI integration service
│   │   └── services/              # Business logic services
│   │       └── prediction_service.dart
│   ├── assets/                     # App assets
│   │   ├── model.tflite           # TensorFlow Lite model
│   │   ├── class_names.txt        # Disease class labels
│   │   ├── neko_plant_logo.png    # App logo
│   │   └── plant_background.jpg   # Background image
│   ├── android/                    # Android-specific files
│   ├── ios/                        # iOS-specific files
│   └── pubspec.yaml               # Flutter dependencies
├── test_plant_disease.ipynb        # Model testing notebook
├── train_plant_disease.ipynb       # Model training notebook
└── README.md                       # Project documentation
```

## 🔧 Technical Details

### Machine Learning Model
- **Architecture**: Convolutional Neural Network (CNN)
- **Framework**: TensorFlow 2.15.0
- **Input Size**: 128x128x3 RGB images
- **Output**: 38-class classification
- **Model Format**: Keras (.keras) and TensorFlow Lite (.tflite)

### Technologies Used
- **Backend**: Python, TensorFlow, Streamlit
- **Mobile**: Flutter, Dart, TensorFlow Lite
- **Image Processing**: OpenCV, PIL
- **Data Analysis**: NumPy, Pandas, Matplotlib

### Performance
- **Accuracy**: High accuracy on plant disease classification
- **Speed**: Real-time predictions on mobile devices
- **Memory**: Optimized for mobile deployment

## 📊 Dataset Information

The model is trained on a comprehensive dataset with:
- **Training Set**: 70,295 images
- **Validation Set**: 17,572 images
- **Test Set**: 33 images
- **Classes**: 38 different plant disease categories
- **Augmentation**: Offline data augmentation for improved generalization

## 🤝 Contributing

We welcome contributions! Please feel free to submit issues, feature requests, or pull requests.

### Development Setup
1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Plant disease dataset contributors
- TensorFlow and Flutter communities
- Open-source contributors and maintainers

## 📞 Contact

- **Project Link**: [https://github.com/yourusername/NekoPlant](https://github.com/yourusername/NekoPlant)
- **Email**: bcs23090033@student.uts.edu.my
- **Issues**: [GitHub Issues](https://github.com/yourusername/NekoPlant/issues)

## 🔄 Updates

- **v1.0.0**: Initial release with basic disease recognition
- **v1.1.0**: Added mobile app with Flutter
- **v1.2.0**: Enhanced UI and added treatment recommendations
- **v1.3.0**: Added chatbot functionality and improved accuracy

---

**Made with ❤️ for healthier plants and a greener world! 🌱**

*NekoPlant - Helping Plants Thrive, One Leaf at a Time*