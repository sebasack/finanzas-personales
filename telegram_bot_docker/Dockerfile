# Usa una imagen base de Python
FROM python:3.11-slim

# Establece el directorio de trabajo en /app
WORKDIR /app


# Instala las dependencias necesarias
#RUN pip install pyTelegramBotAPI


RUN pip install --no-cache-dir python-telegram-bot python-dotenv


# Copia los archivos de la aplicación en el contenedor
COPY . /app

# Comando para ejecutar el bot
CMD ["python","-u", "finanzas_personales.py"]



# REINICIAR CON
#  docker compose restart telegram-bot
