from django.db import models

class UserAccount(models.Model):
    username=models.CharField(max_length=50,primary_key=True)
    password=models.CharField(max_length=50)
    role=models.CharField(max_length=50,default='user',blank=True)
    firstname=models.CharField(max_length=50)
    lastname=models.CharField(max_length=50)
    address=models.CharField(max_length=50,blank=True)
    mobile=models.CharField(max_length=50)
    email=models.EmailField(default='')
    status=models.IntegerField(default=0,blank=True)
    class Meta:
        db_table="useraccount"


class Vehicle(models.Model):
    vid=models.AutoField(primary_key=True)
    vtype=models.CharField(max_length=50,default='')
    username=models.CharField(max_length=50)
    vname=models.CharField(max_length=50)
    vnumber=models.CharField(max_length=9)
    seatnum=models.IntegerField()
    source=models.CharField(max_length=50)
    destin=models.CharField(max_length=50)
    tdate=models.DateField()
    jtime=models.TimeField(max_length=50, default='00:00')
    status=models.IntegerField(default=0,blank=True)
    class Meta:
        db_table="vehicle"
        
class Booking(models.Model):
    bid=models.AutoField(primary_key=True)
    vid=models.IntegerField()
    username=models.CharField(max_length=50)
    viowner=models.CharField(max_length=50,blank=True)
    vname=models.CharField(max_length=50)
    vnumber=models.CharField(max_length=9)
    seatnum=models.IntegerField()
    source=models.CharField(max_length=50)
    destin=models.CharField(max_length=50)
    tdate=models.DateField()
    waitp=models.CharField(max_length=50)
    sneed=models.IntegerField(default=0)
    status=models.IntegerField(default=0,blank=True)
    class Meta:
        db_table="booking"
        
class Pay(models.Model):
    pid=models.AutoField(primary_key=True)
    bid=models.IntegerField(default=0, blank=True)
    uname=models.CharField(max_length=50)
    amount=models.IntegerField()
    viowner=models.CharField(max_length=50,blank=True)
    vname=models.CharField(max_length=50,default='')
    vnumber=models.CharField(max_length=9,default='')
    image=models.ImageField(upload_to='images/',default='')
    status=models.IntegerField(default=0,blank=True)
    class Meta:
        db_table="payment"