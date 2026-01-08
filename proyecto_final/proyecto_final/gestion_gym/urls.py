# gestion_gym/urls.py
from django.urls import path
from . import views # Importamos las vistas que creamos

urlpatterns = [
    # Ruta completa: /gym/registrar/
    path('registrar/', views.registro_socio_api, name='api_registrar_socio'),
    # Ruta completa: /gym/registrar-instructor/
    path('registrar-instructor/', views.registro_instructor_api, name='api_registrar_instructor'),
    path('login/', views.login_socio_api, name='api_login_socio'),
    ###
    path('instructores/', views.lista_instructores_api, name='api_lista_instructores'),
    path('asignar-instructor/', views.asignar_instructor_api, name='api_asignar_instructor'),
    #
    path('quien-soy/', views.quien_soy, name='quien_soy'), # <--- Agrega esta línea
    path('logout/', views.logout_api, name='logout_api'), # Aprovecha para agregar el logout
    #
    path('planes/', views.lista_planes_api, name='lista_planes'),
    path('planes/agregar/', views.agregar_plan_api, name='agregar_plan'),
    path('planes/eliminar/<int:plan_id>/', views.eliminar_plan_api, name='eliminar_plan'),
    path('asignar-plan/', views.asignar_plan_api, name='api_asignar_plan'),
    path('info-plan/', views.obtener_info_plan, name='info_plan'),
    path('lista-socios-admin/', views.lista_socios_admin_api, name='lista_socios_admin'),
    #
    path('acreditar-pago/<int:socio_id>/', views.acreditar_pago_api, name='acreditar_pago'),
    #
    path('buscar-socio/', views.buscar_socio_asistencia, name='buscar_socio'),
    path('registrar-entrada/', views.registrar_asistencia_api, name='registrar_entrada'),

]
