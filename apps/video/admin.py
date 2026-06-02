from django.contrib import admin
from .models import Video

# Fix for django-jet AttributeError: 'ModelAdmin' object has no attribute 'search_help_text'
# This attribute exists in Django 4.0+, but some versions of django-jet try to access it in 3.2.
if not hasattr(admin.ModelAdmin, 'search_help_text'):
    admin.ModelAdmin.search_help_text = None

class VideoAdmin(admin.ModelAdmin):
    list_display = ('id_videoPK', 'ruta', 'descripcion', 'estado')
    list_filter = ('estado',)
    search_fields = ('descripcion', 'ruta')

admin.site.register(Video, VideoAdmin)
