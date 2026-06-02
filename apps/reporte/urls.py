from django.urls import path
from .views import reporte_tiempo_caja, reporte

urlpatterns = [
    path('',reporte,name='reporte'),
    path('generar/',reporte_tiempo_caja,name='generar_reporte'),
]