from django.http import response
from django.contrib.auth.decorators import login_required
from django.shortcuts import render
from django.views.decorators.csrf import csrf_exempt
from django.db import connection
import pandas as pd

from django.http.response import HttpResponse, JsonResponse, StreamingHttpResponse
from ..turnos.models import Ticketespera
@login_required
def reporte(request):
    if request.user.is_staff:
        return render(request,'reporte/index.html')
    else:
        raise PermissionError
@login_required
def reporte_tiempo_caja(request):
    fecha_desde = request.POST['fecha_desde']
    fecha_hasta = request.POST['fecha_hasta']
    try:
        response = HttpResponse(content_type='text/plain')
        response['Content-Disposition'] = 'attachment; filename="reporte_tiempocaja.txt"'
        with connection.cursor() as cursor:
            script = "select 'ICCCM' CODENVIO, '"+fecha_hasta+"' FECHACORTE, '10' CODPAF, t.Fecha FECHAATENCION, 'OF. CENTRAL' DESCRIPCIONPAF, COUNT(*) TOTALFICHASCAJA, (select count(*) from ticketespera t1 where t1.Fecha = t.Fecha and t1.estado_actual in (0)) TOTALFICHASSINNULOS, (select count(*) from ticketespera t1 where t1.Fecha = t.Fecha and SEC_TO_TIME(TIMESTAMPDIFF(SECOND, STR_TO_DATE(t1.hora_solicitud,'%H:%i:%s'), STR_TO_DATE(t1.hora_llamado, '%H:%i:%s')))> '00:29:59') TOTALFICHASMAYOR30 from ticketespera t where t.fecha between '"+fecha_desde+"' and '"+fecha_hasta+"' group by t.Fecha"
            cursor.execute(script)
            columns = [desc[0] for desc in cursor.description]
            data = cursor.fetchall()
            df = pd.DataFrame(list(data),columns=columns)

            df.to_csv(response,index=False,sep=',')
    except Exception as e:
        print(str(e))

    return response