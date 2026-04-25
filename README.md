# unifiedCXR

`unifiedCXR` is a chest X-ray analysis web application that screens uploaded images for:

- Pneumonia
- Tuberculosis
- Cardiomegaly

It includes a Python backend for model inference and a frontend dashboard for image upload and results display.

## Project Structure

```text
medical scan project/
|-- backend/
|   |-- app.py
|   |-- requirements.txt
|   |-- utils.py
|   `-- models/
|       |-- vgg_unfrozen.h5
|       |-- tb_detector.h5
|       `-- efficientnet_cardiomegaly.h5
|-- frontend/
|   |-- index.html
|   |-- styles.css
|   `-- script.js
|-- test dataset/
|   |-- normal xray.jpg
|   |-- pneumonia affected.jpeg
|   |-- TB_P_dataset.jpg
|   |-- cardiomegaly_4.png
|   `-- CHNCXR_0360_1.png
|-- run.txt
`-- README.md
```

## Features

- Upload chest X-ray images in `JPG`, `JPEG`, or `PNG`
- AI-based screening for 3 diseases at the same time
- Confidence-based prediction results
- Health-check endpoint for backend verification
- Simple frontend for demonstration and testing

## Requirements

- Windows
- Python `3.11`
- Internet connection during first dependency install

## Installation

Open PowerShell and run:

```powershell
cd /d "E:\medical scan project\backend"
py -3.11 -m pip install --user -r requirements.txt
```

## Run the Backend

```powershell
cd /d "E:\medical scan project\backend"
py -3.11 app.py
```

Backend will run at:

```text
http://127.0.0.1:5500/
```

Health check:

```text
http://127.0.0.1:5500/health
```

## Run the Frontend

Open another PowerShell window and run:

```powershell
cd /d "E:\medical scan project\frontend"
py -3.11 -m http.server 8000
```

Then open:

```text
http://127.0.0.1:8000/
```

## How to Use

1. Start the backend server.
2. Start the frontend server.
3. Open `http://127.0.0.1:8000/` in your browser.
4. Upload a chest X-ray image.
5. Click `Start Comprehensive Analysis`.
6. Review the prediction results for all three diseases.

## API Endpoint

### `POST /predict`

Upload an image file using form-data:

- key: `file`
- value: image file

### `GET /health`

Returns backend status and model-loading state.

## Notes

- This project is intended for educational and research/demo purposes.
- It should not replace professional medical diagnosis.
- The backend is configured to load all available models automatically at startup.

## Author
-Shila Mitra
Developed as a medical scan analysis project using deep learning and a web-based interface.
