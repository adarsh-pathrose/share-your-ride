import datetime
from django.shortcuts import render
from django.shortcuts import render, redirect
from .models import *
from .form import PaymentForm,UserAccountForm
from django.contrib.auth import logout
from .DB import DbConnection

dbobj=DbConnection(host="localhost",user="root",passwd="",database="syride",port=3306)
#<signin>
def signup(request):
    return render(request,'signup.html')

def signupaction(request):
    username=request.POST['txtusername']
    password=request.POST['txtpassword']
    firstname=request.POST['txtfirstname']
    lastname=request.POST['txtlastname']
    address=request.POST['txtaddress']
    mobile=request.POST['txtmobile']
    email2=request.POST['txtemail']
    status=0
    role=request.POST['rol']
    useraccount=UserAccount.objects.create(username=username,password=password,role=role,firstname=firstname,lastname=lastname,address=address,mobile=mobile,email=email2,status=status)
    try:
        useraccount.save()
        return redirect(login)
    except:
        errmsg='User Registration Failed'
        return render(request,'signup.html',{'errmsg':errmsg})
#<signin>  

#<login> 
def home(request):
    role=request.session['role']
    username=request.session['username']
    if role=='admin':
        return render(request,'adminhome.html',{'username': username})
    elif role=='vehicle':
        return render(request,'vehiclehome.html',{'username': username})
    else:
        return render(request,'userhome.html',{'username': username})
    
def login(request):
    form=UserAccountForm()
    return render(request,'login.html',{'form':form})

def loginaction(request):
    username=request.POST["username"]
    password=request.POST["password"]
    record=UserAccount.objects.filter(username=username,password=password,status=1)
    if record.count()>0:
        record=UserAccount.objects.get(username=username,password=password)
        request.session['username'] = record.username
        request.session['role']=record.role
        if record.role=="admin":
            return render(request,'adminhome.html',{'username': username})
            
        elif record.role=="vehicle":
            return render(request,'vehiclehome.html',{'username':username})
        else:
            return render(request,'userhome.html',{'username':username})
    else:
        form=UserAccountForm()
        return render(request,'login.html',{'errmsg':'Invlid username or password, or your account is not activated','form':form})

def editlogin(request,username):
    login = UserAccount.objects.get(username=username)
    return render(request,'editlogin.html', {'login':login})

def updatelogin(request, username):
    login = UserAccount.objects.get(username=username)
    username=request.session['username']
    firstname=request.POST['firstname']
    lastname=request.POST['lastname']
    mobile=request.POST['mobile']    
    login.firstname=firstname
    login.lastname=lastname    
    login.mobile=mobile    
    login.save()
    logins= UserAccount.objects.all()
    return render(request,'editusers.html', {'logins':logins,'username':username})
    
    
    
def deletelogin(request, username):
    login = UserAccount.objects.get(username=username)
    login.delete()
    logins=UserAccount.objects.all()
    return render(request,'adminhome.html',{'logins':logins,'username':username})
#<login> 

#<editprofile>
def editprofile(request):
    username=request.session['username']
    login = UserAccount.objects.get(username=username)
    return render(request,'editprofile.html', {'login':login,'username':username})

def updateprofile(request):
    username=request.session['username']
    firstname=request.POST['txtfirstname']
    lastname=request.POST['txtlastname']
    address=request.POST['txtaddress']
    mobile=request.POST['txtmobile']
    email=request.POST['txtemail']
    sql="update useraccount set firstname=%s, lastname=%s, address=%s, email=%s, mobile=%s where username=%s"
    val=(firstname,lastname,address,email,mobile,username,)
    try:
        dbobj.executenonquery(sql,val)
        return redirect(home)
    except:
        errmsg='Update Failed'
        username=request.session['username']
        login = UserAccount.objects.get(username=username)
        return render(request,'editprofile.html', {'login':login,'errmsg':errmsg,'username':username})
        
def custom_logout(request):
    logout(request)
    return redirect('login')

def changepassword(request):
    username=request.session['username']
    return render(request,'changepassword.html',{'username':username})

def updatepassword(request):
    password=request.POST['password']
    newpassword=request.POST['newpassword']
    confirmpassword=request.POST['confirmpassword']
    username=request.session['username']
    login = UserAccount.objects.get(username=username)
    r=login.role
    sql="select password from useraccount where username=%s"
    val=(username,)
    p=getstring(sql,val)
    if p==password:
        if newpassword==confirmpassword:
            sql="update useraccount set password=%s where username=%s"
            val=(newpassword,username)
            if dbobj.executenonquery(sql,val):
                errmsg='Password changed successfully'
                return render(request,'changepassword.html',{'errmsg':errmsg,'username':username})
            else:
                errmsg='Unable to change password at this time'
                return render(request,'changepassword.html',{'errmsg':errmsg,'username':username})
        else:
            errmsg='New Password and Confirm Password must be the same'
            return render(request,'changepassword.html',{'errmsg':errmsg,'username':username})
    else:
        errmsg='Invalid Current Password'
        return render(request,'changepassword.html',{'errmsg':errmsg,'username':username})
    
def getstring(sql,val):
    d=dbobj.selectrecords(sql,val)
    print(sql)
    s=""
    for row in d:
        s=row[0]
    print("password:"+str(s))
    return s

def validateuser(request):
    logins=UserAccount.objects.filter(status=0)
    username=request.session['username']
    return render(request,'validateuser.html',{'logins':logins,'username':username})
#<editprofile>

#<admin page>
def approveuser(request,username):
    sql="update useraccount set status=1 where username=%s"
    print(username)
    val=(username,)
    dbobj.executenonquery(sql,val)
    return redirect (validateuser)
    
def rejectuser(request,username):
    sql="delete from useraccount where username=%s"
    val=(username,)
    dbobj.executenonquery(sql,val)
    return redirect (validateuser)

def editusers(request):
    logins=UserAccount.objects.all()
    username=request.session['username']
    return render(request,'editusers.html',{'logins':logins,'username':username})
#<admin page>


#<vehicle owner page>
def addv(request):
    usr = request.session['username']
    username=usr
    return render(request,'addvehicle.html', {'usr': usr,'username':username})

def addaction(request):   
    username=request.session['username']
    vtype=request.POST['vtype']
    vname=request.POST['vname']
    vnum=request.POST['vnum']
    snum=request.POST['seatnum']
    source=request.POST['source']
    destin=request.POST['destin']
    td=request.POST['tdate']
    jt=request.POST['jtime']
    date=datetime.datetime.today()
    date_string = date.strftime("%Y-%m-%d")
    status=0
    if(td>=date_string):
        tdate=date_string
        vehicle=Vehicle.objects.create(username=username,vtype=vtype,vname=vname,vnumber=vnum,seatnum=snum,source=source,destin=destin,tdate=tdate,jtime=jt,status=status)
        vehicle.save()
        errmsg='vehicle added succesfully'
    else:
         errmsg=' not vehicle added '
    v1=Vehicle.objects.filter(username=request.session['username'])
    return render(request,'viewvehicle.html',{'errmsg':errmsg ,'v1':v1,'username':username})

def viewvehicle(request):
    v1=Vehicle.objects.filter(username=request.session['username'])
    username=request.session['username']
    return render(request,'viewvehicle.html',{'v1':v1,'username':username})

def editvehicle(request,vid):
    v1 = Vehicle.objects.get(vid=vid)
    username=request.session['username']
    return render(request,'editvehicle.html', {'v1':v1,'username':username})

def updatevehicle(request, vid):
    v1 = Vehicle.objects.get(vid=vid)
    username=request.session['username']
    vtype=request.POST['vtype']
    vname=request.POST['vname']
    vnumber=request.POST['vnumber']
    seatnum=request.POST['seatnum']    
    source=request.POST['source'] 
    destin=request.POST['destin']   
    tdate=request.POST['tdate'] 
    jt=request.POST['jtime']   
   # time = jt.strftime("%H:%M:%S")   
    v1.username=username
    v1.vtype=vtype
    v1.vname=vname    
    v1.vnumber=vnumber 
    v1.seatnum=seatnum  
    v1.source=source    
    v1.destin=destin   
    v1.tdate=tdate
    v1.jtime=jt
    v1.save()
    v1= Vehicle.objects.filter(username=request.session['username'])
    return render(request,'viewvehicle.html', {'v1':v1,'username':username})

def deletevehicle(request,vid):
    v1 = Vehicle.objects.get(vid=vid)
    v1.delete()
    v1=Vehicle.objects.filter(username=request.session['username'])
    username=request.session['username']
    return render(request,'viewvehicle.html',{'v1':v1,'username':username})
#<vehicle owner page>

#<passenger page>
def viewv(request):
    s1 = Vehicle.objects.values('source').distinct()
    s2 = Vehicle.objects.values( 'destin').distinct()
    v1=Vehicle.objects.filter(status=0)

    username=request.session['username']
    return render(request,'vvehicle.html', {'v1':v1, 's1': s1, 's2':s2,'username':username})

def search(request):
    s=request.POST['source']
    d=request.POST['destin']
    s1 = Vehicle.objects.values('source').distinct()
    s2 = Vehicle.objects.values( 'destin').distinct()
    rec = Vehicle.objects.filter(source=s, destin=d) 
    username=request.session['username']   
    if rec.count() > 0:
        v1=Vehicle.objects.filter(tdate__gte=datetime.date.today(), source=s, destin=d,status=0)
        return render(request,'vvehicle.html', {'v1':v1, 's1': s1, 's2':s2,'username':username})
    else:
        errmsg="NO vehicle are avaliable in this source or destinaton right now"
        return render(request,'vvehicle.html', {'errmsg':errmsg, 's1': s1, 's2':s2,'username':username})

def bookv(request,vid):
    v1 = Vehicle.objects.get(vid=vid)
    un=request.session['username']
    username=un
    return render(request,'booking.html', {'v1':v1,'un':un,'username':username})



def addbooking(request):   
    username=request.session['username']
    vid=request.POST['vid']
    viowner=request.POST['viowner']
    vname=request.POST['vname']
    vnum=request.POST['vnum']
    snum=request.POST['seatnum'] 
    source=request.POST['source']
    destin=request.POST['destin']
    tdate=request.POST['tdate']
    waitp=request.POST['wplace']
    sneed=request.POST['sneed']
    status=0
    if sneed > snum :
       errmsg='booking cannot be added became seat full or not available'
    else:
       booking=Booking.objects.create(vid=vid,username=username,viowner=viowner,vname=vname,vnumber=vnum,seatnum=snum,source=source,destin=destin,tdate=tdate,waitp=waitp,sneed=sneed,status=status)
       booking.save()
       errmsg='booking added'
       vc=booking.vid
       vb=Vehicle.objects.get(vid=vc)
       vb.status=1
       
       n2=int(sneed)
       vb.seatnum=-n2
       vb.save()   
    b=Booking.objects.filter(username=request.session['username'])
    return render( request,'viewbook.html',{'b':b,'errmsg':errmsg,'username':username})

def viewbook(request):
    b=Booking.objects.filter(username=request.session['username'])
    v3=Vehicle.objects.all()#filter(status=0)
    username=request.session['username']
    return render( request,'viewbook.html',{'b':b,'v3':v3,'username':username})  

def contact(request,bid):
    b=Booking.objects.get(bid=bid)
    v=b.vid
    ve=Vehicle.objects.get(vid=v)
    u=ve.username
    us=UserAccount.objects.get(username=u)
    username=request.session['username']
    return render(request,'contact.html',{'us':us,'username':username})
    
#<passenger page> 
 
#<vehicle owner page>  
def vbooking(request):
    b=Booking.objects.filter(status=0,viowner=request.session['username'] )
    username=request.session['username']
    return render( request,'vbooking.html',{'b':b,'username':username})

def pay(request,bid):
    usr = Booking.objects.get(bid=bid)
    username=request.session['username']
    return render(request,'addpay.html', {'usr': usr,'username':username})
  
def payadd(request):
    bid=request.POST['bid']
    uname=request.POST['username'] 
    viowner=request.POST['viowner']
    vname=request.POST['vname'] 
    vnumber=request.POST['vnumber']
    amount=request.POST['amou']
    status=0
    pay=Pay.objects.create(bid=bid,uname=uname,viowner=viowner,vname=vname,vnumber=vnumber,amount=amount,status=status)
    pay.save()
    errmsg='succesfull bill added'
    p=pay.bid
    bo=Booking.objects.get(bid=p)
    bo.status=1
    bo.save()
    b=Booking.objects.filter(status=0,viowner=request.session['username'])
    username=request.session['username']
    return render(request,'vbooking.html',{'b':b,'errmsg':errmsg,'username':username})
#<vehicle owner page> 

#<passenger page> 
def paybill(request,bid):
    v=Pay.objects.get(bid=bid)
    vy=v.pid
    v5=Pay.objects.get(pid=vy)
    username=request.session['username']
    return render(request,'viewpay.html',{'v5':v5,'username':username})

def payment(request,pid):
    v5=Pay.objects.get(pid=pid)
    username=request.session['username']
    return render(request,'payment.html',{'v5':v5,'username':username})

def payaction(request,pid):
    meth=request.POST['meth']  
    if(meth=='direct'):
        pay=Pay.objects.get(pid=pid)
        pay.status=1
        pay.save()      
        py=Pay.objects.get(pid=pid)
        p2=py.bid
        s1=Booking.objects.get(bid=p2)
        s1.status=2
        s1.save()  
        return redirect(home)
    else:
        user=Pay.objects.get(pid=pid)
        bid=user.bid
        veh=Booking.objects.get(bid=bid)
        vid=veh.vid
        vu=Vehicle.objects.get(vid=vid)
        username=vu.username
        py=Pay.objects.get(pid=pid)
        p2=py.bid
        s1=Booking.objects.get(bid=p2)
        s1.status=2
        s1.save()
        v5=UserAccount.objects.get(username=username)
        return render(request,'payment.html',{'v5':v5,'py':py,'username':username})
    
def images(request,pid):
    p=Pay.objects.get(pid=pid)
    if request.method == 'POST':
        p.image=request.FILES['image']
        try:
            p.status=1
            p.save()
            return redirect('payavail')
        except:
            form=PaymentForm()  
            username=request.session['username']
            return render(request, 'pay1.html', {'form':form,'p':p,'username':username})
    else:  
        form=PaymentForm()  
        username=request.session['username']
        return render(request, 'pay1.html', {'form':form,'p':p,'username':username})
#<passenger page>     
    
#<vehicle owner page>   
def vpay(request):
    v5=Pay.objects.filter(status=1,viowner=request.session['username'])
    username=request.session['username']
    return render(request,'vpay.html',{'v5':v5,'username':username})
        
def paysucces(request,pid):
    pay=Pay.objects.get(pid=pid)
    pay.status=2
    pay.save()
    o=pay.viowner
    v5=Pay.objects.filter(status=1,viowner=o)
    username=request.session['username']
    return render (request,'vpay.html',{'v5':v5,'username':username})
#<vehicle owner page> 
  
#<passenger page>   
def payavail(request):
    b=Booking.objects.filter(status=1,username=request.session['username'])
    username=request.session['username']
    return render(request,'payavail.html',{'b':b,'username':username})
#<passenger page>    
    
    
#admin page
def viewvehicle2(request):
    v1=Vehicle.objects.all()
    username=request.session['username']
    return render(request,'admin/viewvehicle.html',{'v1':v1,'username':username})   

def viewbooking2(request):
    b=Booking.objects.all()
    username=request.session['username']
    return render(request,'admin/viewbooking.html',{'b':b,'username':username})

def viewpay(request):
    v5=Pay.objects.all()
    username=request.session['username']
    return render(request,'admin/viewpay2.html',{'v5':v5,"username":username})
#admin page

#passenage page
def infodetail(request):
    username=request.session['username']
    return render(request,'infodetail.html',{'username':username})
#passenage page

#vehicle owner page
def infodetail2(request):
    username=request.session['username']
    return render(request,'infodetail2.html',{'username':username})

def vpayimage(request):
    v5=Pay.objects.filter(status=1,viowner=request.session['username'])
    print(v5.count())
    username=request.session['username']
    return render(request,'viewimage.html',{'v5':v5,"username":username})

#vehicle owner page
