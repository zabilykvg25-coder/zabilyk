from django.contrib import admin
from django.urls import path, include

urlpatterns = [
    path('admin/', admin.site.urls),
    path('labs/', include('app_labs.urls')),
    path('', include('app_blog.urls')),  # Підключає маршрути з нашого app_blog
]