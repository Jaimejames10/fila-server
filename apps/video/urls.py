from apps.video.models import Video
from os import name, path
from django.urls import path
from .views import VideoIndex

urlpatterns = [
    path('pantalla/',VideoIndex.as_view(),name='VideoPantalla'),
]