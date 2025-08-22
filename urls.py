from django.contrib import admin
from django.urls import path
from django.views.generic import TemplateView

urlpatterns = [
#    path(r'admin', admin.site.urls),
    path(r'', TemplateView.as_view(template_name='index.html'), name='index'),
    path(r'pig', TemplateView.as_view(template_name='pig-dinner.html'), name='pig-dinner'),
]
