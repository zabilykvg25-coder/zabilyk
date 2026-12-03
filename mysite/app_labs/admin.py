from django.contrib import admin
from .models import Subject, LabWork


@admin.register(Subject)
class SubjectAdmin(admin.ModelAdmin):
    list_display = ('title', 'teacher', 'slug')
    prepopulated_fields = {'slug': ('title',)}
    search_fields = ('title', 'teacher')


@admin.register(LabWork)
class LabWorkAdmin(admin.ModelAdmin):
    list_display = ('number', 'title', 'subject', 'status', 'grade', 'updated_at')
    list_filter = ('status', 'subject')
    search_fields = ('title', 'description')
    prepopulated_fields = {'slug': ('title',)}
    ordering = ('subject', 'number')
