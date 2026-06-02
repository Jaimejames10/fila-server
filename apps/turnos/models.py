from django.db import models

class Area(models.Model):
    id_area = models.AutoField(primary_key=True)
    area_descripcion = models.CharField('Descripción',max_length=45,blank=False,null=False)
    area_servicio = models.IntegerField('Servicio', blank=False,null=False)
    area_estado = models.CharField('Estado',max_length=1,blank=False,null=False)
    area_display = models.CharField('Display',max_length=5,blank=False,null=False)

    def __str__(self):
        return self.area_descripcion

    class Meta:
        verbose_name = 'area'
        verbose_name_plural = 'areas'
        db_table = 'area'

class Display(models.Model):
    id_display = models.AutoField(primary_key=True)  # Field name made lowercase.
    display_opcion = models.CharField('Opción',max_length=10,blank=True,null=True)
    display_estado = models.CharField('Estado',max_length=1,blank=False,null=False)

    class Meta:
        verbose_name = 'display'
        verbose_name_plural = 'displays'
        db_table = 'display'


class Estados(models.Model):
    id_estado = models.AutoField(primary_key=True)
    estado_codigo = models.CharField(db_column='estado_Codigo', max_length=1)  # Field name made lowercase.
    estado_descripcion = models.CharField(db_column='estado_Descripcion', max_length=45)  # Field name made lowercase.
    estado_estado = models.CharField(db_column='estado_Estado', max_length=1)  # Field name made lowercase.

    def __str__(self):
        return self.estado_descripcion

    class Meta:
        db_table = 'estados'


class Loginout(models.Model):
    loginfecha = models.DateField('Fecha de Registro',db_column='loginFecha')  # Field name made lowercase.
    loginusuario = models.CharField(db_column='loginUsuario', max_length=10)  # Field name made lowercase.
    loginingreso = models.TimeField(db_column='loginIngreso')  # Field name made lowercase.
    loginsalida = models.TimeField(db_column='loginSalida')  # Field name made lowercase.
    loginservicio = models.CharField(db_column='loginServicio', max_length=2)  # Field name made lowercase.
    loginid = models.AutoField(db_column='loginID', primary_key=True)  # Field name made lowercase.

    class Meta:
        
        db_table = 'loginout'


class Prioridad(models.Model):
    id_prioridad = models.AutoField(db_column='id_Prioridad', primary_key=True)  # Field name made lowercase.
    prioridad_descripcion = models.CharField(db_column='prioridad_Descripcion', max_length=45)  # Field name made lowercase.
    prioridad_nivel = models.PositiveIntegerField(db_column='prioridad_Nivel')  # Field name made lowercase.
    prioridad_estado = models.CharField(db_column='prioridad_Estado', max_length=1)  # Field name made lowercase.

    def __str__(self):
        return self.prioridad_descripcion

    class Meta:
        db_table = 'prioridad'


class Publicidad(models.Model):
    id_publicidad = models.AutoField(db_column='id_Publicidad', primary_key=True)  # Field name made lowercase.
    publicidad_codigo = models.CharField(db_column='publicidad_Codigo', max_length=10)  # Field name made lowercase.
    publicidad_descripcion = models.CharField(db_column='publicidad_Descripcion', max_length=999)  # Field name made lowercase.

    def __str__(self):
        return self.publicidad_codigo

    class Meta:
        
        db_table = 'publicidad'


class Servicio(models.Model):
    id_servicio = models.AutoField(db_column='id_Servicio', primary_key=True)  # Field name made lowercase.
    servicio_descripcion = models.CharField(db_column='servicio_Descripcion', max_length=45)  # Field name made lowercase.
    servicio_fecha = models.DateTimeField(db_column='servicio_Fecha')  # Field name made lowercase.
    servicio_estado = models.CharField(db_column='servicio_Estado', max_length=1)  # Field name made lowercase.
    servicio_sigla = models.CharField(db_column='servicio_Sigla', max_length=2)  # Field name made lowercase.
    servicio_prioridad = models.IntegerField(db_column='servicio_Prioridad')  # Field name made lowercase.

    def __str__(self):
        return self.servicio_descripcion

    class Meta:
        db_table = 'servicio'


class Ticket(models.Model):
    ticketid = models.AutoField(db_column='ticketId', primary_key=True)  # Field name made lowercase.
    ticketfecha = models.DateField(db_column='ticketFecha')  # Field name made lowercase.
    ticketinicial = models.CharField(db_column='ticketInicial', max_length=5)  # Field name made lowercase.
    ticketultimo = models.CharField(db_column='ticketUltimo', max_length=5)  # Field name made lowercase.
    ticketusuario = models.CharField(db_column='ticketUsuario', max_length=45)  # Field name made lowercase.
    tickethora = models.TimeField(db_column='ticketHora')  # Field name made lowercase.
    ticketestado = models.IntegerField(db_column='ticketEstado')  # Field name made lowercase.
    ticketservicio = models.PositiveIntegerField(db_column='ticketServicio')  # Field name made lowercase.
    tickettipocliente = models.PositiveIntegerField(db_column='ticketTipoCliente')  # Field name made lowercase.

    class Meta:
        
        db_table = 'ticket'
        unique_together = (('ticketid', 'ticketservicio', 'tickettipocliente'),)


class Ticketespera(models.Model):
    tabla_id = models.AutoField(primary_key=True)
    fecha = models.DateField(db_column='Fecha', default='0000-00-00')  # Field name made lowercase.
    hora_solicitud = models.CharField(db_column='Hora_Solicitud', max_length=8, default='00:00:00')  # Field name made lowercase.
    hora_llamado = models.CharField(db_column='Hora_Llamado', max_length=8, default='00:00:00')  # Field name made lowercase.
    ticket_asignado = models.PositiveIntegerField(db_column='Ticket_Asignado', default=0)  # Field name made lowercase.
    estado_actual = models.PositiveIntegerField(db_column='Estado_Actual',default=0)  # Field name made lowercase.
    tipo_servicio = models.PositiveIntegerField(db_column='Tipo_Servicio',default=0)  # Field name made lowercase.
    usuario_codigo = models.CharField(db_column='usuario_Codigo', max_length=10,default='')  # Field name made lowercase.
    prioridad_atencion = models.IntegerField(db_column='prioridad_Atencion',default=0)  # Field name made lowercase.
    hora_finatencion = models.CharField(db_column='hora_FinAtencion', max_length=8,default='00:00:00')  # Field name made lowercase.
    hora_inicioatencion = models.CharField(db_column='hora_InicioAtencion', max_length=8, default='00:00:00')  # Field name made lowercase.
    ticket_derivado = models.CharField(max_length=1,default='')
    servicio_derivado = models.PositiveIntegerField(db_column='servicio_Derivado',default=0)  # Field name made lowercase.
    nombre_socio = models.CharField(db_column='nombre_Socio', max_length=65,default='')  # Field name made lowercase.
    tipo_cliente = models.PositiveIntegerField(db_column='tipo_Cliente',default=0)  # Field name made lowercase.
    sigla_ticket = models.CharField(max_length=3, default='')
    caja_origen = models.CharField(max_length=3,default='')
    operador_origen = models.CharField(max_length=10,default='')

    def __str__(self):
        return str(self.fecha)

    class Meta:
        ordering = ['tabla_id']
        db_table = 'ticketespera'

class Tipocliente(models.Model):
    id_tipocliente = models.AutoField(db_column='id_TipoCliente', primary_key=True)  # Field name made lowercase.
    tipocliente_descripcion = models.CharField(db_column='tipoCliente_Descripcion', max_length=45)  # Field name made lowercase.
    tipocliente_nivel = models.PositiveIntegerField(db_column='tipoCliente_Nivel')  # Field name made lowercase.
    tipocliente_estado = models.CharField(db_column='tipoCliente_Estado', max_length=1)  # Field name made lowercase.
    tipocliente_sigla = models.CharField(db_column='tipoCliente_Sigla', max_length=2)  # Field name made lowercase.

    def __str__(self):
        return self.tipocliente_descripcion

    class Meta:
        db_table = 'tipocliente'


class Tmpdetalleoperador(models.Model):
    fecha = models.DateField()
    usuario = models.CharField(max_length=10)
    servicio = models.CharField(max_length=45)
    ticket = models.PositiveIntegerField()
    hora_solicitud = models.CharField(db_column='hora_Solicitud', max_length=10, blank=True, null=True)  # Field name made lowercase.
    hora_llamado = models.CharField(db_column='hora_Llamado', max_length=10, blank=True, null=True)  # Field name made lowercase.
    tiempo_espera = models.CharField(db_column='tiempo_Espera', max_length=10, blank=True, null=True)  # Field name made lowercase.
    hora_finalizacion = models.CharField(db_column='hora_Finalizacion', max_length=10, blank=True, null=True)  # Field name made lowercase.
    tiempo_atencion = models.CharField(db_column='tiempo_Atencion', max_length=10, blank=True, null=True)  # Field name made lowercase.
    segundos_espera = models.PositiveIntegerField(db_column='segundos_Espera')  # Field name made lowercase.
    segundos_atencion = models.PositiveIntegerField()
    fecha_desde = models.DateField()
    fecha_hasta = models.DateField(db_column='fecha_Hasta')  # Field name made lowercase.

    class Meta:
        
        db_table = 'tmpdetalleoperador'


class Tmpestadisticausuario(models.Model):
    fecha = models.DateField()
    usuario = models.CharField(max_length=25)
    hora_solicitud = models.CharField(max_length=10)
    hora_atencion = models.CharField(db_column='hora_Atencion', max_length=10)  # Field name made lowercase.
    tiempo_espera = models.CharField(db_column='tiempo_Espera', max_length=10)  # Field name made lowercase.
    hora_finatencion = models.CharField(db_column='hora_finAtencion', max_length=10)  # Field name made lowercase.
    tiempo_atencion = models.CharField(db_column='tiempo_Atencion', max_length=10)  # Field name made lowercase.

    class Meta:
        
        db_table = 'tmpestadisticausuario'


class Tmpgraficos(models.Model):
    fecha_desde = models.DateField(db_column='fecha_Desde')  # Field name made lowercase.
    fecha_hasta = models.DateField(db_column='fecha_Hasta')  # Field name made lowercase.
    codigo_usuario = models.CharField(db_column='codigo_Usuario', max_length=25)  # Field name made lowercase.
    estado_ticket = models.CharField(db_column='estado_Ticket', max_length=25)  # Field name made lowercase.
    servicio_ticket = models.CharField(db_column='servicio_Ticket', max_length=25)  # Field name made lowercase.
    cantidad_ticket = models.PositiveIntegerField(db_column='cantidad_Ticket')  # Field name made lowercase.
    fecha_ticket = models.DateField(db_column='fecha_Ticket')  # Field name made lowercase.

    class Meta:
        
        db_table = 'tmpgraficos'


class Tmpreporteresumen(models.Model):
    idservicio = models.IntegerField(db_column='idServicio', blank=True, null=True)  # Field name made lowercase.
    fecha = models.DateField(blank=True, null=True)
    serviciodescripcion = models.CharField(db_column='servicioDescripcion', max_length=45, blank=True, null=True)  # Field name made lowercase.
    estado_actual = models.CharField(db_column='estado_Actual', max_length=40, blank=True, null=True)  # Field name made lowercase.
    total = models.IntegerField(blank=True, null=True)

    class Meta:
        
        db_table = 'tmpreporteresumen'


class Tmpresumenoperador(models.Model):
    fecha = models.CharField(max_length=10)
    usuario_codigo = models.CharField(db_column='usuario_Codigo', max_length=20)  # Field name made lowercase.
    servicio_descripcion = models.CharField(db_column='servicio_Descripcion', max_length=20)  # Field name made lowercase.
    estado_descripcion = models.CharField(db_column='estado_Descripcion', max_length=20)  # Field name made lowercase.
    total_atenciones = models.PositiveIntegerField(db_column='total_Atenciones')  # Field name made lowercase.

    class Meta:
        
        db_table = 'tmpresumenoperador'