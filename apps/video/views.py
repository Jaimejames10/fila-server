from apps.turnos.models import Publicidad
from django.shortcuts import render
from django.views.generic import ListView

from .models import Video

class VideoIndex(ListView):
    model = Video
    template_name = 'pantalla/index.html'

    def get_context_data(self, **kwargs):
        context = super().get_context_data(**kwargs)
        texto = Publicidad.objects.get(publicidad_codigo = 'SERVIDOR')
        context['canal_name'] = 'cpa_comarapa'
        context['texto_cotizacion'] = texto.publicidad_descripcion
        return context
        