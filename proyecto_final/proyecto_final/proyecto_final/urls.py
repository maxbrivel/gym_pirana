# proyecto_final/urls.py
from django.contrib import admin
from django.urls import path, include # Importante incluir 'include'

urlpatterns = [
    path('admin/', admin.site.urls),
    
    # Aquí le decimos: "Cualquier ruta que empiece con gym/ 
    # búscala dentro de la app gestion_gym"
    path('gym/', include('gestion_gym.urls')), 
]