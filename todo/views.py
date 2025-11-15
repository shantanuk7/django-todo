from django.shortcuts import render, redirect
from .models import Todo


def index(request):
    if request.method == 'POST':
        text = request.POST.get('text', '').strip()

        if text:
            Todo.objects.create(text=text)
        return redirect('/')

    items = Todo.objects.order_by('-created')
    return render(request, 'todo/index.html', {'items': items})


def toggle(request, id):
    item = Todo.objects.get(id=id)
    item.done = not item.done
    item.save()
    return redirect('/')


def delete(request, id):
    Todo.objects.filter(id=id).delete()
    return redirect('/')
