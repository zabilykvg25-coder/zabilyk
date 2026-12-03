from django.urls import path
from .views import LabListView, LabDetailView

urlpatterns = [
    path('', LabListView.as_view(), name='labs-list'),
    path('subject/<slug:slug>/', LabListView.as_view(), name='labs-by-subject'),
    path('<int:pk>-<slug:slug>/', LabDetailView.as_view(), name='lab-detail'),
]