FROM python:3.9-slim

# Set the working directory in the container
WORKDIR /app

# Install Tkinter and X11 dependencies for the GUI application
RUN apt-get update && apt-get install -y \
    python3-tk \
    tk-dev \
    libx11-6 \
    libxext-dev \
    libxrender-dev \
    libxinerama-dev \
    libxi-dev \
    libxrandr-dev \
    libxcursor-dev \
    libxtst-dev \
    && rm -rf /var/lib/apt/lists/*

# Copy the current directory contents into the container at /app
COPY . /app

# Set environment variable for display, can be overridden when running
ENV DISPLAY=:0

# Command to run the application
CMD ["python", "main.py"]
