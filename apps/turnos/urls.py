from django.urls import path
from . import views

urlpatterns = [
    path('dispensador/', views.dispensador, name='dispensador'),
    path('cliente/', views.cliente, name='cliente'),
    path('ticket/', views.create_ticket, name='nuevo_ticket'),
    path('cantidad/', views.cantidad_ticket, name='cant_ticket'),
    path('llamar_ticket/', views.llamar_ticket, name='llamar_ticket'),
    path('iniciar_atencion/', views.iniciar_atencion, name='inicar_atencion'),
    path('fin_atencion/', views.fin_atencion, name='fin_atencion'),
    path('rellamar/',views.rellamar,name="rellamar"),
    path('abandono',views.abandono,name="abandono"),
]
