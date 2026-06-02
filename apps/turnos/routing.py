from django.urls import re_path

from . import consumers

websocket_urlpatterns = [
    re_path(r'ws/dispensador/(?P<canal_name>\w+)/$', consumers.TurnoConsumerDispensador.as_asgi()),
    re_path(r'ws/cliente/(?P<canal_name>\w+)/$', consumers.TurnoConsumerCliente.as_asgi()),
]