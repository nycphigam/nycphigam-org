from django.contrib import admin
from django.urls import path
from django.views.generic import TemplateView

from views import index

urlpatterns = [
#    path(r'admin', admin.site.urls),
    path(r'', index, name='index'),
    path(r'pig', TemplateView.as_view(template_name='pig-dinner.html'), name='pig-dinner'),
    path(r'pig/songs', TemplateView.as_view(template_name='pig-dinner-songs.html'), name='pig-dinner-songs'),
    path(r'dues', TemplateView.as_view(template_name='dues.html'), name='dues'),
    path(r'treasurer-vacancy', TemplateView.as_view(template_name='treasurer-vacancy.html'), name='treasurer-vacancy'),
]
