from django.db import models
from django.contrib.auth.models import AbstractBaseUser, BaseUserManager, PermissionsMixin
from django.db.models.deletion import CASCADE
from django.utils import timezone

from ..turnos.models import Area

"""No modificar esta sección de código sin previo análisis y supervición"""

class UsuarioManager(BaseUserManager):
    
    def create_user(self,username,first_name,last_name,email,password=None,**other_fields):
        user = self.model(
            username = username,
            first_name = first_name,
            last_name = last_name,
            email = email,
            **other_fields
        )
        user.set_password(password)
        user.save()
        return user
    
    def create_superuser(self,username,first_name,last_name,email,password=None,**other_fields):
        other_fields.setdefault('is_staff',True)
        other_fields.setdefault('is_superuser',True)
        other_fields.setdefault('is_active',True)

        return self.create_user(username,first_name,last_name,email,password,**other_fields)

class Usuario(AbstractBaseUser,PermissionsMixin):
    id_usuarioPK = models.AutoField(primary_key=True)  # Field name made lowercase.
    username = models.CharField('Código de Usuario',unique=True,max_length=5)
    first_name = models.CharField('Nombre del Usuario',max_length=45, blank=True, null=True)
    last_name = models.CharField('Apellido del Usuario',max_length=45, blank=True, null=True)
    email = models.EmailField('Correo Electrónico',max_length=254,blank=True,null=False)
    usuario_area = models.ForeignKey(Area,on_delete=CASCADE,null=True)
    date_joined = models.DateTimeField(default = timezone.now)
    is_active = models.BooleanField(default=True)
    is_staff = models.BooleanField(default=False)
    objects = UsuarioManager()

    USERNAME_FIELD = 'username'
    REQUIRED_FIELDS = ['first_name','last_name','email']

    def __str__(self):
        return self.username

    class Meta:
        db_table = 'tb_usuarios'
