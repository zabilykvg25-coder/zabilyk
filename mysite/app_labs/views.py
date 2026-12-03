from django.shortcuts import get_object_or_404
from django.views.generic import ListView, DetailView
from .models import Subject, LabWork


class LabListView(ListView):
    model = LabWork
    template_name = 'app_labs/labs_list.html'
    context_object_name = 'labs'

    def get_queryset(self):
        queryset = LabWork.objects.select_related('subject')
        subject_slug = self.kwargs.get('slug')
        if subject_slug:
            self.current_subject = get_object_or_404(Subject, slug=subject_slug)
            queryset = queryset.filter(subject=self.current_subject)
        else:
            self.current_subject = None

        status = self.request.GET.get('status')
        valid_statuses = {choice[0] for choice in LabWork.Status.choices}
        if status in valid_statuses:
            queryset = queryset.filter(status=status)

        return queryset

    def get_context_data(self, **kwargs):
        context = super().get_context_data(**kwargs)
        all_labs = LabWork.objects.all()
        total_count = all_labs.count()
        completed_count = all_labs.filter(
            status__in=[LabWork.Status.DONE, LabWork.Status.GRADED]
        ).count()
        progress_percent = int((completed_count / total_count) * 100) if total_count else 0

        context['subjects'] = Subject.objects.all()
        context['current_subject'] = self.current_subject
        context['current_status'] = self.request.GET.get('status', '')
        context['status_choices'] = LabWork.Status.choices
        context['total_count'] = total_count
        context['completed_count'] = completed_count
        context['progress_percent'] = progress_percent
        return context


class LabDetailView(DetailView):
    model = LabWork
    template_name = 'app_labs/lab_detail.html'
    context_object_name = 'lab'
