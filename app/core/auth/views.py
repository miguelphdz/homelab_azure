from django.core.checks import messages
from django.shortcuts import redirect, render
from django.contrib.auth import authenticate, login
from app.core.auth.models import CustomUser
from django.contrib.auth.decorators import login_required

# Create your views here.
def register(request):

    if request.method == 'POST':
        # Handle form submission and user registration logic here
        username = request.POST.get('username')
        email = request.POST.get('email')
        full_name = request.POST.get('full_name')
        password = request.POST.get('psw')  
        confirm_password = request.POST.get('psw-repeat')

        email_exists = CustomUser.objects.filter(email=email).exists()
        if email_exists:
            # Handle the case where the email is already in use
            return redirect('register')  # Redirect to the registration page with an error message
        username_exists = CustomUser.objects.filter(username=username).exists()
        if username_exists:
            # Handle the case where the username is already in use
            return redirect('register')  # Redirect to the registration page with an error message
        if password != confirm_password:
            # Handle the case where passwords do not match
            return redirect('register')  # Redirect to the registration page with an error message

        CustomUser.objects.create_user(
            username=username, 
            email=email, 
            full_name=full_name, 
            password=password).save()

        
        return redirect('index')  # Redirect to the login page after successful registration
    
    return render(request, 'register.html')

def login(request):
    if request.method == 'POST':
        username = request.POST.get('username')
        password = request.POST.get('password')

        if not username or not password:
            # Handle the case where username or password is missing
            return redirect('login')  # Redirect to the login page with an error message

        user= authenticate(request, username=username, password=password)
        if user is not None:
            login(request, user)
            messages.success(request, 'SUCCESS.')
            return redirect('index')  # Redirect to the index page after successful login
        else:
            # Handle the case where authentication fails
            messages.error(request, 'Invalid username or password.')
            return redirect('login')  # Redirect to the login page with an error message

@login_required
def index(request):
    return render(request, 'index.html')

@login_required
def logout(request):
    # Perform logout logic here
    logout(request)  # Log out the user
    return redirect('login')  # Redirect to the login page after logout