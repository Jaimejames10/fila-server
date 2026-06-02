from django import forms
from django.contrib import admin
from django.contrib.auth.admin import UserAdmin
from django.core.exceptions import ValidationError
from django.db.models import fields
from .models import Usuario

class UserCreationForm(forms.ModelForm):
    password1 = forms.CharField(label='Contraseña', widget=forms.PasswordInput)
    password2 = forms.CharField(label='Confirmar Contraseña', widget=forms.PasswordInput)

    class Meta:
        model = Usuario
        exclude =['date_joined']
        fields = ('username','first_name','usuario_area')

    def clean_password2(self):
        # Check that the two password entries match
        password1 = self.cleaned_data.get("password1")
        password2 = self.cleaned_data.get("password2")
        if password1 and password2 and password1 != password2:
            raise ValidationError("Passwords don't match")
        return password2

    def save(self, commit=True):
        # Save the provided password in hashed format
        user = super().save(commit=False)
        user.set_password(self.cleaned_data["password1"])
        if commit:
            user.save()
        return user

class UserAdminConfig(UserAdmin):
    add_form = UserCreationForm

    add_fieldsets = (
        ('Información de Usuario',{'fields':('username','usuario_area','password1','password2',)}),
    )

admin.site.register(Usuario,UserAdminConfig)

admin.site.site_header = "Sistema Web para la Gestión de Turnos COMARAPA R.L."
admin.site.site_title = "Comarapa R.L."
admin.site.index_title = "Bienvenidos al portal de administración"
