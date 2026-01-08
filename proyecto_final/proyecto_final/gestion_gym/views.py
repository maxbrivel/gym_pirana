import json
from django.http import JsonResponse
from django.views.decorators.csrf import csrf_exempt # Solo si quieres omitir seguridad temporalmente
from django.contrib.auth.models import User
from .models import Socio
from .models import Instructor
from django.contrib.auth import authenticate, login
from django.contrib.auth.decorators import login_required
from django.contrib.auth import logout
from .models import Plan
from django.shortcuts import get_object_or_404
from django.utils import timezone
from datetime import timedelta




@csrf_exempt
def registro_socio_api(request):
    if request.method == "POST":
        try:
            # 1. Leer el JSON que enviaste desde JS
            data = json.loads(request.body)
            
            # 2. Crear el Usuario de Django (base para el login)
            # Nota: Usamos una contraseña genérica o podrías pedirla en el HTML
            nuevo_usuario = User.objects.create_user(
                username=data['username'],
                password=data['password'],
            )

            # 3. Crear el Socio vinculado a ese usuario
            nuevo_socio = Socio.objects.create(
                user=nuevo_usuario,
                nacimiento=data['nacimiento'],
                peso=data['peso'],
                altura=data['altura'],
                direccion=data['direccion'],
                telefono=data['telefono']
            )

            return JsonResponse({"mensaje": "Socio creado con éxito"}, status=201)
        
        except Exception as e:
            return JsonResponse({"error": str(e)}, status=400)
            
    return JsonResponse({"error": "Método no permitido"}, status=405)



@csrf_exempt
def registro_instructor_api(request):
    if request.method == "POST":
        try:
            # 1. Cargamos los datos que vienen del Fetch (JSON)
            data = json.loads(request.body)
            
            # 2. Creamos el registro usando los nombres de los campos de tu modelo
            nuevo_instructor = Instructor.objects.create(
                nombre=data.get('nombre'),
                nacimiento=data.get('nacimiento') if data.get('nacimiento') else None,
                direccion=data.get('direccion', ''),
                descripcion=data.get('descripcion', '')
            )
            
            # 3. Respuesta de éxito
            return JsonResponse({
                "mensaje": f"Instructor {nuevo_instructor.nombre} registrado correctamente con ID {nuevo_instructor.id}"
            }, status=201)

        except Exception as e:
            # 4. Respuesta en caso de error (ej. falta un campo obligatorio o formato de fecha mal)
            return JsonResponse({
                "error": f"No se pudo registrar: {str(e)}"
            }, status=400)
            
    # Si intentan entrar por GET, mandamos error
    return JsonResponse({"error": "Método no permitido"}, status=405)


@csrf_exempt
def login_socio_api(request):
    if request.method == "POST":
        try:
            data = json.loads(request.body)
            username = data.get('username')
            password = data.get('password')

            # 1. Verificar credenciales
            user = authenticate(request, username=username, password=password)

            if user is not None:
                # 2. Iniciar la sesión en el servidor
                login(request, user)
                return JsonResponse({"mensaje": "Bienvenido al Gym", "usuario": user.username}, status=200)
            else:
                return JsonResponse({"error": "Usuario o contraseña incorrectos"}, status=401)
        except Exception as e:
            return JsonResponse({"error": str(e)}, status=400)
            
    return JsonResponse({"error": "Método no permitido"}, status=405)




# 1. Vista para obtener todos los instructores (JSON)
def lista_instructores_api(request):
    instructores = Instructor.objects.all().values('id', 'nombre', 'descripcion')
    return JsonResponse(list(instructores), safe=False)

# 2. Vista para asignar o cambiar el instructor al socio actual
@csrf_exempt
@login_required # Solo socios logueados pueden hacer esto
def asignar_instructor_api(request):
    if request.method == "POST":
        try:
            data = json.loads(request.body)
            instructor_id = data.get('instructor_id')
            
            # Obtenemos el socio vinculado al usuario logueado
            socio = Socio.objects.get(user=request.user)
            # Buscamos el instructor en la BD
            instructor = Instructor.objects.get(id=instructor_id)
            
            # Asignamos y guardamos (esto actualiza el campo en XAMPP)
            socio.instructor = instructor
            socio.save()
            
            return JsonResponse({"mensaje": f"Ahora tu entrenador es {instructor.nombre}"})
        except Exception as e:
            return JsonResponse({"error": str(e)}, status=400)
    
# gestion_gym/views.py
def quien_soy(request):
    if request.user.is_authenticated:
        try:
            socio = Socio.objects.get(user=request.user)
            return JsonResponse({
                "is_logged_in": True,
                "id_socio": socio.id, # Enviamos el ID real de la tabla Socio
                "username": request.user.username,
                "nombre": request.user.first_name,
                "instructor": socio.instructor.nombre if socio.instructor else "Sin instructor asignado"
            })
        except Socio.DoesNotExist:
            return JsonResponse({"is_logged_in": False})
    return JsonResponse({"is_logged_in": False})

# Cierra la sesión
@csrf_exempt
def logout_api(request):
    logout(request)
    return JsonResponse({"mensaje": "Sesión cerrada correctamente"})


# Listar todos los planes
def lista_planes_api(request):
    planes = list(Plan.objects.all().values('id', 'tipo', 'precio', 'periodo', 'descripcion'))
    return JsonResponse(planes, safe=False)

# Agregar un nuevo plan
@csrf_exempt
def agregar_plan_api(request):
    if request.method == "POST":
        data = json.loads(request.body)
        nuevo_plan = Plan.objects.create(
            tipo=data.get('tipo'),
            precio=data.get('precio'),
            periodo=data.get('periodo'),
            descripcion=data.get('descripcion') # Asegúrate de incluirlo aquí
        )
        return JsonResponse({"mensaje": f"Plan {nuevo_plan.tipo} creado con éxito"}, status=201)

# Eliminar un plan
# En gestion_gym/views.py
@csrf_exempt
def eliminar_plan_api(request, plan_id):
    if request.method == "POST": # O DELETE
        # Usamos el nombre corregido aquí
        plan = get_object_or_404(Plan, id=plan_id) 
        nombre_plan = plan.tipo
        plan.delete()
        return JsonResponse({"mensaje": f"Plan {nombre_plan} eliminado correctamente"})


@csrf_exempt
@login_required # Importante: El socio debe estar logueado
def asignar_plan_api(request):
    if request.method == "POST":
        try:
            data = json.loads(request.body)
            plan_id = data.get('plan_id')
            
            # Buscamos al socio vinculado al usuario que tiene la sesión iniciada
            socio = Socio.objects.get(user=request.user)
            # Buscamos el plan en la base de datos
            nuevo_plan = Plan.objects.get(id=plan_id)
            
            # Actualizamos el campo 'plan' del socio y guardamos
            socio.plan = nuevo_plan
            socio.save()
            
            return JsonResponse({
                "mensaje": f"Has contratado el plan {nuevo_plan.tipo} con éxito."
            }, status=200)
            
        except Plan.DoesNotExist:
            return JsonResponse({"error": "El plan seleccionado no existe"}, status=404)
        except Exception as e:
            return JsonResponse({"error": str(e)}, status=400)
        


@csrf_exempt
@login_required
def asignar_plan_api(request):
    if request.method == "POST":
        data = json.loads(request.body)
        plan_id = data.get('plan_id')
        
        socio = Socio.objects.get(user=request.user)
        plan_elegido = Plan.objects.get(id=plan_id)
        
        socio.plan = plan_elegido
        socio.fecha_inicio_plan = timezone.now().date() # Guardamos la fecha de hoy
        socio.save()
        
        return JsonResponse({"mensaje": f"Plan {plan_elegido.tipo} asignado hoy."})
    
def obtener_info_plan(request):
    if request.user.is_authenticated:
        socio = Socio.objects.get(user=request.user)
        
        if socio.plan and socio.fecha_inicio_plan:
            # Calculamos fecha de fin
            dias = 365 if "Anual" in socio.plan.tipo else 30
            fecha_vencimiento = socio.fecha_inicio_plan + timedelta(days=dias)
            
            hoy = timezone.now().date()
            
            # --- Lógica de Auto-Bloqueo ---
            if hoy > fecha_vencimiento and socio.pago_acreditado == 1:
                socio.pago_acreditado = 0
                socio.save() # Guardamos el cambio en XAMPP automáticamente
            
            return JsonResponse({
                "plan": socio.plan.tipo,
                "vence": fecha_vencimiento,
                "esta_vencido": hoy > fecha_vencimiento,
                "pago_acreditado": socio.pago_acreditado, # Enviamos el status al HTML
                "dias_restantes": max(0, (fecha_vencimiento - hoy).days)
            })
            
    return JsonResponse({"error": "No hay datos"}, status=404)

@csrf_exempt
def acreditar_pago_api(request, socio_id):
    if request.method == "POST":
        # Solo el admin debería poder hacer esto (opcional: user.is_staff)
        socio = get_object_or_404(Socio, id=socio_id)
        socio.pago_acreditado = 1
        socio.fecha_inicio_plan = timezone.now().date() # Al pagar, renovamos su fecha de inicio
        socio.save()
        return JsonResponse({"mensaje": f"Pago acreditado para {socio.user.username}"})
    

def lista_socios_admin_api(request):
    # Obtenemos todos los socios
    socios = Socio.objects.all()
    data = []
    for s in socios:
        data.append({
            "id": s.id,
            "username": s.user.username,
            "plan": s.plan.tipo if s.plan else "Sin Plan",
            "pago_acreditado": s.pago_acreditado,
            "vencimiento": s.fecha_inicio_plan # Opcional: podrías calcular el fin aquí también
        })
    return JsonResponse(data, safe=False)

from django.db.models import Q

# Vista para buscar socios
def buscar_socio_asistencia(request):
    query = request.GET.get('q', '')
    socios = Socio.objects.filter(
        Q(user__username__icontains=query) | Q(id__icontains=query)
    )
    data = [{
        "id": s.id,
        "username": s.user.username,
        "pago_acreditado": s.pago_acreditado,
        "plan": s.plan.tipo if s.plan else "Sin Plan"
    } for s in socios]
    return JsonResponse(data, safe=False)

# Vista para registrar la entrada
@csrf_exempt
def registrar_asistencia_api(request):
    if request.method == "POST":
        socio_id = json.loads(request.body).get('socio_id')
        socio = get_object_or_404(Socio, id=socio_id)
        
        # Validar si puede pasar
        if socio.pago_acreditado == 0:
            return JsonResponse({"error": "Acceso Denegado: Pago no acreditado"}, status=403)
        
        # Aquí crearías el objeto Asistencia (si ya creaste el modelo)
        # Asistencia.objects.create(socio=socio)
        
        return JsonResponse({"mensaje": f"Bienvenido, {socio.user.username}. Entrada registrada."})
    

