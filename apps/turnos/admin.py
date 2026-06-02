from django.contrib import admin
from django.contrib.admin.helpers import Fieldline
from import_export import resources
from import_export.fields import Field
from import_export.admin import ImportExportModelAdmin

from rangefilter.filters import DateRangeFilter, DateTimeRangeFilter

from .models import *

class TicketEsperaResource(resources.ModelResource):
    agencia = Field()

    class Meta:
        model = Ticketespera
        fields = ('fecha','ticket_asignado','hora_solicitud','hora_llamado','tipo_servicio','sigla_ticket','hora_inicioatencion','hora_finatencion')
        export_order = ('agencia','fecha','ticket_asignado','hora_solicitud','hora_llamado','tipo_servicio','sigla_ticket','hora_inicioatencion','hora_finatencion')

    def dehydrate_agencia(self, ticket):
        return '"OFICINA CENTRAL"'

class TicketesperaAdmin(ImportExportModelAdmin):
    resource_class = TicketEsperaResource
    list_filter = (
        ('fecha', DateRangeFilter),
    )

admin.site.register(Ticketespera,TicketesperaAdmin)
admin.site.register(Area)
admin.site.register(Servicio)
admin.site.register(Publicidad)
admin.site.register(Prioridad)
admin.site.register(Tipocliente)
admin.site.register(Estados)
