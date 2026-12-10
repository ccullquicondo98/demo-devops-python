from django.contrib import admin
from django.urls import include, path

from api.health import health, readiness

urlpatterns = [
    path('admin/', admin.site.urls),
    path('api/', include('api.urls')),
    path('health/', health, name='health'),
    path('ready/', readiness, name='readiness'),
]
