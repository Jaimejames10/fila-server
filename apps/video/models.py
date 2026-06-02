from apps.turnos.views import devuelveSiglaServicio
from django.db import models

class Video(models.Model):
    id_videoPK = models.AutoField(primary_key=True)
    ruta = models.FileField('Ruta del Video', upload_to='video', blank=False, null=False)
    descripcion = models.TextField('Descripción', blank=True, null=True)
    estado = models.CharField('Estado', max_length=1, default='A')

    def __str__(self):
        return str(self.ruta)
    
    class Meta:
        ordering = ['-id_videoPK']
        db_table = 'tb_video'

