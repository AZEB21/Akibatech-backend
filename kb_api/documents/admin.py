from django.contrib import admin
from .models import Category,Tag ,Document

# Register your models here.
@admin.register(Document)
class DocumentAdmin(admin.ModelAdmin):

    list_display = (
        'title',
        'author',
        'category',
        'is_published',
        'views',
        'created_at',
    )

    list_filter = (
        'is_published',
        'category',
        'created_at',
    )

    search_fields = (
        'title',
        'body',
        'author__username',
    )

    ordering = ('-created_at',)
@admin.register(Category)
class CategoryAdmin(admin.ModelAdmin):

    list_display = (
        'name',
        'created_at',
    )

    search_fields = (
        'name',
        'description',
    )

    ordering = ('name',)

@admin.register(Tag)
class TagAdmin(admin.ModelAdmin):

    list_display = ('name',)

    search_fields = ('name',)

    ordering = ('name',)