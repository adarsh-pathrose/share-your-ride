"""project URL Configuration

The `urlpatterns` list routes URLs to views. For more information please see:
    https://docs.djangoproject.com/en/4.1/topics/http/urls/
Examples:
Function views
    1. Add an import:  from my_app import views
    2. Add a URL to urlpatterns:  path('', views.home, name='home')
Class-based views
    1. Add an import:  from other_app.views import Home
    2. Add a URL to urlpatterns:  path('', Home.as_view(), name='home')
Including another URLconf
    1. Import the include() function: from django.urls import include, path
    2. Add a URL to urlpatterns:  path('blog/', include('blog.urls'))
"""
from django.contrib import admin
from django.urls import URLPattern,path
from myapp import views
from django.conf import settings
from django.conf.urls.static import static

if settings.DEBUG:
    URLPattern =static(settings.MEDIA_URL,
                       document_root=settings.MEDIA_ROOT)
    
urlpatterns = [
    path('home',views.home,name='home'),
    path('approveuser/home',views.home,name='home2'),
    path('signup',views.signup,name='signup'),
    path('signupaction',views.signupaction,name='signupaction'),
    path('',views.login,name='login'),
    path('loginaction',views.loginaction,name='loginaction'),
    path('logout',views.custom_logout,name='custom_logout'),
    path('approveuser/logout',views.custom_logout,name='custom_logout1'),
    path('editlogin/<str:username>',views.editlogin,name='editlogin'),
    path('updatelogin/<str:username>',views.updatelogin,name='updatelogin'),
    path('deletelogin/<str:username>',views.deletelogin,name='deletelogin'),
    path('editprofile',views.editprofile,name='editprofile'),
    path('updateprofile',views.updateprofile,name='updateprofile'),
    path('changepassword',views.changepassword,name='changepassword'),
    path('updatepassword',views.updatepassword,name='updatepassword'),
    path('validateuser',views.validateuser,name='validateuser'),
    path('approveuser/<str:username>',views.approveuser,name='approveuser'),
    path('rejectuser/<str:username>',views.rejectuser,name='rejectuser'),
    path('editusers',views.editusers,name='editusers'),
    
    #vehicle owner viewing and viehicle
    path('addv',views.addv,name='addv'),
    path('addaction',views.addaction,name='addaction'),
    path('viewvehicle',views.viewvehicle,name='viewvehicle'),
    path('editvehicle/<int:vid>',views.editvehicle,name='editvehicle'),
    path('updatevehicle/<int:vid>',views.updatevehicle,name='updatevehicle'),
    path('deletevehicle/<int:vid>',views.deletevehicle,name='deletevehicle'),
    
    #viewing and booking by user
    path('viewv',views.viewv,name='viewv'),
    path('search',views.search,name='search'),
    path('bookv/<int:vid>',views.bookv,name='bookv'),
    path('addbooking',views.addbooking,name='addbooking'),
    path('vbooking',views.vbooking,name="vbooking"),
    path('viewbook',views.viewbook,name="viewbook"),
    path('contact/<int:bid>',views.contact,name='contact'),
    
    
    #add payment details
    path('pay/<int:bid>',views.pay,name='pay'),
    path('payadd',views.payadd,name='payadd'),
    path('paybill/<int:bid>',views.paybill,name='paybill'),
    path('payment/<int:pid>',views.payment,name='payment'),
    path('payaction/<int:pid>',views.payaction,name='payaction'),
    path('payavail',views.payavail,name='payavail'),
    path('images/<int:pid>',views.images,name='images'),
    
    path('vpay',views.vpay,name='vpay'),
    path('paysucces/<int:pid>',views.paysucces,name='paysucces'),
    
    
    #admin operation like views
    path('viewvehicle2',views.viewvehicle2,name='viewvehicle2'),
    path('viewbooking2',views.viewbooking2,name='viewbooking2'),
    path('viewpay',views.viewpay,name='viewpay'),
    
    path('infodetail',views.infodetail,name='infodetail'),
    path('infodetail2',views.infodetail2,name='infodetail2'),
    
    path('vpayimage',views.vpayimage,name='vpayimage'),
   
]





urlpatterns = urlpatterns+static(settings.MEDIA_URL, document_root=settings.MEDIA_ROOT)