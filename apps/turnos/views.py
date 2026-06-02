import json
from django import http
from django.db import connection
from django.db.models.aggregates import Count
from django.http import response
from django.urls.base import reverse_lazy
from django.http.response import HttpResponseRedirect, JsonResponse
from django.shortcuts import redirect, render
from django.views.decorators.csrf import csrf_exempt
from django.contrib.auth.decorators import login_required, user_passes_test
from datetime import date, datetime
from .models import *

from collections import namedtuple

"""Función que carga el template del dispensador de tickets"""
def dispensador(request):
    return render(request, 'dispensador/index.html',{
        'canal_name':'cpa_comarapa'
    })

"""Función que carga el template del panel de los usuarios
al mismo tiempo esta función realiza las consultas a la base de datos 
para obtener las cantidades totales de cada servicio por tipo de cliente"""
@login_required
@csrf_exempt
def cliente(request):
    data = {}
    data['canal_name'] = 'cpa_comarapa'
    area = request.user.usuario_area.area_descripcion
    print(area)
    def dictfetchall(cursor):
        columns = [col[0] for col in cursor.description]
        return [
            dict(zip(columns, row))
            for row in cursor.fetchall()
        ]
    fecha_actual = date.today()
    if area == "CAJAS":
        script="select count(*) as cantidad, tipo_Cliente, Tipo_Servicio, ifnull(min(hora_solicitud), '0') as hora_solicitud from ticketespera where Estado_Actual = 1 and fecha = '"+str(fecha_actual)+"' group by Tipo_Servicio, tipo_Cliente"
        with connection.cursor() as cursor:
            cursor.execute(script)
            result = dictfetchall(cursor)
            print(len(result))
            data['cant_normal_fraccionamiento'] = '0'
            data['tiempo_normal_frac_caja'] = '00-00-00'
            data['cant_normal_caja'] = '0'
            data['tiempo_normal_caja'] = '00-00-00'
            data['cant_teredad_caja'] = '0'
            data['tiempo_teredad_caja'] = '00-00-00'
            data['cant_embarazada_caja'] = '0'
            data['tiempo_embarazada_caja'] = '00-00-00'
            data['cant_discapacidad_caja'] = '0'
            data['tiempo_discapacidad_caja'] = '00-00-00'
            cantidad = len(result)
            cont = 0
            while cantidad > cont:
                if result[cont]['tipo_Cliente'] == 3 and result[cont]['Tipo_Servicio'] == 3:
                    data['cant_normal_fraccionamiento'] = result[cont]['cantidad']
                    data['tiempo_normal_frac_caja'] = result[cont]['hora_solicitud']
                    print("fraccionamiento " + str(result[cont]['cantidad']))
                
                if result[cont]['tipo_Cliente'] == 3 and result[cont]['Tipo_Servicio'] == 1:
                    data['cant_normal_caja'] = result[cont]['cantidad']
                    data['tiempo_normal_caja'] = result[cont]['hora_solicitud']
                    print("normal " + str(result[cont]['cantidad']))
               
                if  result[cont]['tipo_Cliente'] == 0 and result[cont]['Tipo_Servicio'] == 1:
                    data['cant_teredad_caja'] = result[cont]['cantidad']
                    data['tiempo_teredad_caja'] = result[cont]['hora_solicitud']
                    print("teredad " + str(result[cont]['cantidad']))
               
                if result[cont]['tipo_Cliente'] == 1 and result[cont]['Tipo_Servicio'] == 1:
                    data['cant_embarazada_caja'] = result[cont]['cantidad']
                    data['tiempo_embarazada_caja'] = result[cont]['hora_solicitud']
                    print("embarazada " + str(result[cont]['cantidad']))
               
                if result[cont]['tipo_Cliente'] == 2 and result[cont]['Tipo_Servicio'] == 1:
                    data['cant_discapacidad_caja'] = result[cont]['cantidad']
                    data['tiempo_discapacidad_caja'] = result[cont]['hora_solicitud']
                    print("embarazada " + str(result[cont]['cantidad']))
               
                cont = cont + 1
    elif area == "PLATAFORMA":
        script="select count(*) as cantidad, tipo_Cliente, Tipo_Servicio, ifnull(min(hora_solicitud), '0') as hora_solicitud from ticketespera where Estado_Actual = 1 and fecha = '"+str(fecha_actual)+"' group by Tipo_Servicio, tipo_Cliente"
        with connection.cursor() as cursor:
            cursor.execute(script)
            result = dictfetchall(cursor)
            print(len(result))
            data['cant_normal_plataforma'] = '0'
            data['tiempo_normal_pltf'] = '00-00-00'
            data['cant_teredad_plataforma'] = '0'
            data['tiempo_teredad_pltf'] = '00-00-00'
            data['cant_embarazada_plataforma'] = '0'
            data['tiempo_embarazada_pltf'] = '00-00-00'
            data['cant_discapacidad_plataforma'] = '0'
            data['tiempo_discapacidad_pltf'] = '00-00-00'
            cantidad = len(result)
            cont = 0
            while cantidad > cont:
                if result[cont]['tipo_Cliente'] == 3 and result[cont]['Tipo_Servicio'] == 2:
                    data['cant_normal_plataforma'] = result[cont]['cantidad']
                    data['tiempo_normal_pltf'] = result[cont]['hora_solicitud']
                    print("normal " + str(result[cont]['cantidad']))
               
                if  result[cont]['tipo_Cliente'] == 0 and result[cont]['Tipo_Servicio'] == 2:
                    data['cant_teredad_plataforma'] = result[cont]['cantidad']
                    data['tiempo_teredad_pltf'] = result[cont]['hora_solicitud']
                    print("teredad " + str(result[cont]['cantidad']))
               
                if result[cont]['tipo_Cliente'] == 1 and result[cont]['Tipo_Servicio'] == 2:
                    data['cant_embarazada_plataforma'] = result[cont]['cantidad']
                    data['tiempo_embarazada_pltf'] = result[cont]['hora_solicitud']
                    print("embarazada " + str(result[cont]['cantidad']))
               
                if result[cont]['tipo_Cliente'] == 2 and result[cont]['Tipo_Servicio'] == 2:
                    data['cant_discapacidad_plataforma'] = result[cont]['cantidad']
                    data['tiempo_discapacidad_pltf'] = result[cont]['hora_solicitud']
                    print("embarazada " + str(result[cont]['cantidad']))
               
                cont = cont + 1
    elif request.user.is_staff:
        return HttpResponseRedirect("/reporte/")
    return render(request, 'cliente/index.html', data)

"""Función que verifica si el servicio solicitado ya ha solicitado durante el día"""
def existe_servicio(servicio, tipocliente):
    cont = Ticket.objects.filter(ticketfecha=date.today(), ticketestado=True, ticketservicio=servicio,tickettipocliente=tipocliente).count()
    if int(cont) <= 0:
        return False
    else:
        return True

"""Función que devuelve la sigla del ticket que se mostrará al usuario y cliente"""
def devuelveSiglaServicio(servicio, tipocliente):
    strsigla = ''
    obj_servicio = Servicio.objects.get(id_servicio = servicio)
    obj_cliente = Tipocliente.objects.get(tipocliente_nivel = tipocliente)

    strsigla = obj_servicio.servicio_sigla + obj_cliente.tipocliente_sigla
    return strsigla

"""Seccion de codigo que registra un nuevo ticket
desde el template de 'dispensador/index.html'"""
@csrf_exempt
def create_ticket(request):
    data = {}
    #Verifica si existe el servicio del dia
    try:
        if not existe_servicio(request.POST['int_servicio'],request.POST['int_tipocliente']):
            ticket = Ticket()
            ticket.ticketfecha = date.today()
            ticket.ticketinicial = 0
            ticket.ticketultimo = 1
            ticket.ticketusuario = 'ADM'
            ticket.tickethora = datetime.now().strftime('%H:%M:%S')
            ticket.ticketestado = 1
            ticket.ticketservicio = request.POST['int_servicio']
            ticket.tickettipocliente = request.POST['int_tipocliente']
            ticket.save()
        else:
            ticket = Ticket.objects.get(ticketservicio=request.POST['int_servicio'],tickettipocliente=request.POST['int_tipocliente'],ticketfecha = date.today(),ticketestado = True)
            ticket.ticketultimo = int(ticket.ticketultimo) + 1
            ticket.save()

        ticket_espera = Ticketespera()
        ticket_espera.fecha = date.today()
        ticket_espera.hora_solicitud = datetime.now().strftime('%H:%M:%S')
        ticket_espera.ticket_asignado = ticket.ticketultimo
        ticket_espera.estado_actual = 1
        ticket_espera.tipo_servicio = ticket.ticketservicio
        ticket_espera.prioridad_atencion = request.POST['int_tipocliente']
        ticket_espera.tipo_cliente = request.POST['int_tipocliente']
        ticket_espera.sigla_ticket = devuelveSiglaServicio(request.POST['int_servicio'],request.POST['int_tipocliente'])
        ticket_espera.save()

        nombre_institucion = Publicidad.objects.get(publicidad_codigo = 'NOMBRE')
        nombre_agencia = Publicidad.objects.get(publicidad_codigo = 'AGENCIA')
        informacion_ticket = Publicidad.objects.get(publicidad_codigo = 'TICKET')

        mensaje = 'Solicitud Completada con exito'
        response = JsonResponse({
            'mensaje':mensaje,
            'ticket_dato':"{}-{}".format(ticket_espera.sigla_ticket,ticket_espera.ticket_asignado),
            'informacion_ticket': informacion_ticket.publicidad_descripcion,
            'nombre_institucion': nombre_institucion.publicidad_descripcion,
            'fecha_solicitud':"{} - {}".format(ticket_espera.fecha,ticket_espera.hora_solicitud),
            'nombre_agencia': nombre_agencia.publicidad_descripcion,
            })
        response.status_code = 201
        return response
    except Exception as e:
        data = str(e)
        print(data)
    return redirect('dispensador')

""""Función que se encarga de actualizar las cantidades
de acuerdo al tipo de servicio y cliente que son llamados"""
@csrf_exempt
def cantidad_ticket(request):
    data = {}
    data['canal_name'] = 'cpa_comarapa'
    area = request.user.usuario_area.area_descripcion
    def namedtuplefetchall(cursor):
        desc = cursor.description
        nt_result = namedtuple('Result', [col[0] for col in desc])
        return [nt_result(*row) for row in cursor.fetchall()]
    def dictfetchall(cursor):
        columns = [col[0] for col in cursor.description]
        return [
            dict(zip(columns, row))
            for row in cursor.fetchall()
        ]
    fecha_actual = date.today()
    if area == "CAJAS":
        script="select count(*) as cantidad, tipo_Cliente, Tipo_Servicio, ifnull(min(hora_solicitud), '0') as hora_solicitud from ticketespera where Estado_Actual = 1 and fecha = '"+str(fecha_actual)+"' group by Tipo_Servicio, tipo_Cliente"
        with connection.cursor() as cursor:
            cursor.execute(script)
            result = dictfetchall(cursor)
            print(len(result))
            data['cant_normal_fraccionamiento'] = '0'
            data['tiempo_normal_frac_caja'] = '00-00-00'
            data['cant_normal_caja'] = '0'
            data['tiempo_normal_caja'] = '00-00-00'
            data['cant_teredad_caja'] = '0'
            data['tiempo_teredad_caja'] = '00-00-00'
            data['cant_embarazada_caja'] = '0'
            data['tiempo_embarazada_caja'] = '00-00-00'
            data['cant_discapacidad_caja'] = '0'
            data['tiempo_discapacidad_caja'] = '00-00-00'
            cantidad = len(result)
            cont = 0
            while cantidad > cont:
                if result[cont]['tipo_Cliente'] == 3 and result[cont]['Tipo_Servicio'] == 3:
                    data['cant_normal_fraccionamiento'] = result[cont]['cantidad']
                    data['tiempo_normal_frac_caja'] = result[cont]['hora_solicitud']
                    print("fraccionamiento " + str(result[cont]['cantidad']))
                
                if result[cont]['tipo_Cliente'] == 3 and result[cont]['Tipo_Servicio'] == 1:
                    data['cant_normal_caja'] = result[cont]['cantidad']
                    data['tiempo_normal_caja'] = result[cont]['hora_solicitud']
                    print("normal " + str(result[cont]['cantidad']))
               
                if  result[cont]['tipo_Cliente'] == 0 and result[cont]['Tipo_Servicio'] == 1:
                    data['cant_teredad_caja'] = result[cont]['cantidad']
                    data['tiempo_teredad_caja'] = result[cont]['hora_solicitud']
                    print("teredad " + str(result[cont]['cantidad']))
               
                if result[cont]['tipo_Cliente'] == 1 and result[cont]['Tipo_Servicio'] == 1:
                    data['cant_embarazada_caja'] = result[cont]['cantidad']
                    data['tiempo_embarazada_caja'] = result[cont]['hora_solicitud']
                    print("embarazada " + str(result[cont]['cantidad']))
               
                if result[cont]['tipo_Cliente'] == 2 and result[cont]['Tipo_Servicio'] == 1:
                    data['cant_discapacidad_caja'] = result[cont]['cantidad']
                    data['tiempo_discapacidad_caja'] = result[cont]['hora_solicitud']
                    print("embarazada " + str(result[cont]['cantidad']))
               
                cont = cont + 1
        
    elif area == "PLATAFORMA":
        script="select count(*) as cantidad, tipo_Cliente, Tipo_Servicio, ifnull(min(hora_solicitud), '0') as hora_solicitud from ticketespera where Estado_Actual = 1 and fecha = '"+str(fecha_actual)+"' group by Tipo_Servicio, tipo_Cliente"
        with connection.cursor() as cursor:
            cursor.execute(script)
            result = dictfetchall(cursor)
            print(len(result))
            data['cant_normal_plataforma'] = '0'
            data['tiempo_normal_pltf'] = '00-00-00'
            data['cant_teredad_plataforma'] = '0'
            data['tiempo_teredad_pltf'] = '00-00-00'
            data['cant_embarazada_plataforma'] = '0'
            data['tiempo_embarazada_pltf'] = '00-00-00'
            data['cant_discapacidad_plataforma'] = '0'
            data['tiempo_discapacidad_pltf'] = '00-00-00'
            cantidad = len(result)
            cont = 0
            while cantidad > cont:
                if result[cont]['tipo_Cliente'] == 3 and result[cont]['Tipo_Servicio'] == 2:
                    data['cant_normal_plataforma'] = result[cont]['cantidad']
                    data['tiempo_normal_pltf'] = result[cont]['hora_solicitud']
                    print("normal " + str(result[cont]['cantidad']))
               
                if  result[cont]['tipo_Cliente'] == 0 and result[cont]['Tipo_Servicio'] == 2:
                    data['cant_teredad_plataforma'] = result[cont]['cantidad']
                    data['tiempo_teredad_pltf'] = result[cont]['hora_solicitud']
                    print("teredad " + str(result[cont]['cantidad']))
               
                if result[cont]['tipo_Cliente'] == 1 and result[cont]['Tipo_Servicio'] == 2:
                    data['cant_embarazada_plataforma'] = result[cont]['cantidad']
                    data['tiempo_embarazada_pltf'] = result[cont]['hora_solicitud']
                    print("embarazada " + str(result[cont]['cantidad']))
               
                if result[cont]['tipo_Cliente'] == 2 and result[cont]['Tipo_Servicio'] == 2:
                    data['cant_discapacidad_plataforma'] = result[cont]['cantidad']
                    data['tiempo_discapacidad_pltf'] = result[cont]['hora_solicitud']
                    print("embarazada " + str(result[cont]['cantidad']))
               
                cont = cont + 1

    return response.JsonResponse(data,safe=False)

"""Función que se encarga de registrar y enviar información
del ticket al ser llamado por el usuario"""
@login_required
@csrf_exempt
def llamar_ticket(request):
    data = {}
    try:
        datos = Ticketespera.objects.filter(fecha=date.today(), tipo_servicio=request.POST['servicio'], estado_actual = 1, tipo_cliente = request.POST['tipocliente']).order_by('hora_solicitud')[0]
        datos.estado_actual = 4
        datos.hora_llamado = datetime.now().strftime('%H:%M:%S')
        datos.usuario_codigo = request.POST['codigousuario']
        id = datos.tabla_id
        datos.save()
        
        data['datos'] = "{}-{}".format(datos.sigla_ticket,datos.ticket_asignado)
        data['codigo'] = datos.usuario_codigo
        data['id_ticket'] = id
        data['canal_name'] = 'cpa_comarapa'
        data['action'] = request.POST['action']
        
        return response.JsonResponse(data,safe=False)
    except Exception as e:
        data['error'] = "error"
        data['info_error'] = "No existen clientes en cola con este servicio"
    return JsonResponse(data,safe=False)

@login_required
@csrf_exempt
def iniciar_atencion(request):
    data = {}
    try:
        ticket_asignadoid = request.POST['id_ticket']
        ticket = Ticketespera.objects.get(fecha=date.today(),tabla_id = ticket_asignadoid)
        ticket.hora_inicioatencion = datetime.now().strftime('%H:%M:%S')
        ticket.save()
    except Exception as e:
        data = str(e)
        print(str(e))
    return JsonResponse(data,safe=False)

@login_required
@csrf_exempt
def fin_atencion(request):
    data = {}
    try:
        ticket_asignadoid = request.POST['id_ticket']
        ticket = Ticketespera.objects.get(fecha=date.today(), tabla_id=ticket_asignadoid)
        ticket.hora_finatencion = datetime.now().strftime('%H:%M:%S')
        ticket.estado_actual = 0
        ticket.save()
    except Exception as e:
        data = str(e)
        print(str(e))
    return JsonResponse(data,safe=False)

@login_required
@csrf_exempt
def rellamar(request):
    data = {}
    try:
        nro_ticket = request.POST['id_ticket']
        ticket = Ticketespera.objects.get(fecha=date.today(),tabla_id=nro_ticket)
    except Exception as e:
        data = str(e)
    return JsonResponse({
        'dato':"{}-{}".format(ticket.sigla_ticket,ticket.ticket_asignado),
        'id_ticket':nro_ticket,
    })

@login_required
@csrf_exempt
def abandono(request):
    data = {}
    try:
        nro_ticket = request.POST['id_ticket']
        ticket = Ticketespera.objects.get(fecha=date.today(),tabla_id=nro_ticket)
        ticket.estado_actual = 3
        ticket.save()
    except Exception as e:
        print(str(e))
    return JsonResponse(data)

