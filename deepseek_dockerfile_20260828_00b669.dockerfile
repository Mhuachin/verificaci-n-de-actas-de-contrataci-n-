# Usamos una imagen base de Python con soporte para sistema operativo
FROM python:3.10-slim

# Instalamos Tesseract OCR y Poppler (necesarios para el OCR y lectura de PDFs)
RUN apt-get update && apt-get install -y \
    tesseract-ocr \
    tesseract-ocr-spa \
    poppler-utils \
    && rm -rf /var/lib/apt/lists/*

# Configuramos el directorio de trabajo
WORKDIR /app

# Copiamos los requisitos y los instalamos
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copiamos todo el código
COPY . .

# Exponemos el puerto que usará la nube (Render usa el 10000 por defecto)
EXPOSE 10000

# Comando para correr en producción con Gunicorn
CMD ["gunicorn", "-w", "4", "-b", "0.0.0.0:10000", "app:app"]