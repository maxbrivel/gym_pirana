from django.db import models
from django.contrib.auth.models import User # Para el login

class Instructor(models.Model):
    nombre = models.CharField(max_length=100)
    nacimiento = models.DateField(null=True, blank=True)
    direccion = models.CharField(max_length=255, null=True, blank=True)
    descripcion = models.TextField(null=True, blank=True)

    def __str__(self):
        return self.nombre

class Plan(models.Model):
    tipo = models.CharField(max_length=50) # Ej: Mensual, Anual
    precio = models.DecimalField(max_digits=10, decimal_places=2)
    periodo = models.CharField(max_length=50)
    descripcion = models.TextField(max_length=255, blank=True, null=True)

    def __str__(self):
        return self.tipo

class Socio(models.Model):
    # Conectamos con el User de Django para que tenga usuario y contraseña
    user = models.OneToOneField(User, on_delete=models.CASCADE) 
    nacimiento = models.DateField()
    peso = models.DecimalField(max_digits=5, decimal_places=2)
    altura = models.DecimalField(max_digits=3, decimal_places=2)
    direccion = models.CharField(max_length=255)
    telefono = models.CharField(max_length=20)
    fecha_inscripcion = models.DateField(auto_now_add=True)
    fecha_inicio_plan = models.DateField(null=True, blank=True) # <-- Agrega esto
    # Las llaves foráneas (Foreign Keys)
    plan = models.ForeignKey(Plan, on_delete=models.SET_NULL, null=True)
    instructor = models.ForeignKey(Instructor, on_delete=models.SET_NULL, null=True)

    pago_acreditado = models.IntegerField(default=0) 

    def __str__(self):
        return f"{self.user.username} - Pagado: {self.pago_acreditado}"

class Asistencia(models.Model):
    fecha_hora = models.DateTimeField(auto_now_add=True)
    socio = models.ForeignKey(Socio, on_delete=models.CASCADE)

    def __str__(self):
        return f"{self.socio.user.username} - {self.fecha_hora}"