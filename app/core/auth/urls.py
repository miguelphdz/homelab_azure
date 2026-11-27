from auth.views import *
from django.urls import path

urlpatterns = [
    path('', register, name='register'),
    path('login/', login, name='login'),
    path('index/', index, name='index'),
    path('logout/', logout, name='logout'),
]