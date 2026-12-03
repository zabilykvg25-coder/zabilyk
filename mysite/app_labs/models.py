from django.db import models
from django.urls import reverse
from django.utils import timezone


class Subject(models.Model):
    title = models.CharField('Дисципліна', max_length=200)
    slug = models.SlugField('Слаг', unique=True)
    teacher = models.CharField('Викладач', max_length=150, blank=True)

    class Meta:
        ordering = ['title']
        verbose_name = 'Дисципліна'
        verbose_name_plural = 'Дисципліни'

    def __str__(self):
        return self.title

    def get_absolute_url(self):
        return reverse('labs-by-subject', kwargs={'slug': self.slug})


class LabWork(models.Model):
    class Status(models.TextChoices):
        NOT_STARTED = 'not_started', 'Не розпочато'
        IN_PROGRESS = 'in_progress', 'У процесі'
        DONE = 'done', 'Виконано'
        GRADED = 'graded', 'Зараховано'

    subject = models.ForeignKey(
        Subject,
        on_delete=models.CASCADE,
        related_name='labs',
        verbose_name='Дисципліна',
    )
    number = models.PositiveIntegerField('Номер лабораторної')
    title = models.CharField('Тема роботи', max_length=250)
    slug = models.SlugField('Слаг', max_length=250)
    description = models.TextField('Короткий опис / нотатки', blank=True)
    repo_url = models.URLField('Посилання на GitHub / звіт', blank=True)
    status = models.CharField(
        'Статус',
        max_length=20,
        choices=Status.choices,
        default=Status.IN_PROGRESS,
    )
    grade = models.CharField('Оцінка / бал', max_length=30, blank=True)
    updated_at = models.DateTimeField('Оновлено', default=timezone.now)

    class Meta:
        ordering = ['subject', 'number']
        unique_together = ('subject', 'number')
        verbose_name = 'Лабораторна робота'
        verbose_name_plural = 'Лабораторні роботи'

    def __str__(self):
        return f'ЛР №{self.number}. {self.title}'

    def get_absolute_url(self):
        return reverse('lab-detail', kwargs={'pk': self.pk, 'slug': self.slug})
