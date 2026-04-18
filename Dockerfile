# Use Flutter image
FROM cirrusci/flutter:stable

# Enable web
RUN flutter config --enable-web

# Set working directory
WORKDIR /app

# Copy project
COPY . .

# Get dependencies
RUN flutter pub get

# Build web app
RUN flutter build web --release

# Serve with nginx
FROM nginx:alpine
COPY --from=0 /app/build/web /usr/share/nginx/html

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]