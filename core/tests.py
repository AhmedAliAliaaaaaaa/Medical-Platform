from django.test import TestCase
from django.urls import reverse
from django.utils import translation

from .models import ContactMessage


class VisitorAccessTests(TestCase):
    def test_guest_can_view_public_site_pages(self):
        for route_name in ('core:home', 'core:about', 'core:contact', 'core:faq'):
            with self.subTest(route=route_name):
                response = self.client.get(reverse(route_name))
                self.assertEqual(response.status_code, 200)
                if route_name == 'core:home':
                    self.assertContains(response, 'تصفح كزائر')

    def test_guest_can_view_english_services_page(self):
        with translation.override('en'):
            response = self.client.get(reverse('core:home'))

        self.assertEqual(response.status_code, 200)
        self.assertContains(response, 'Browse as guest')

    def test_guest_dashboards_are_empty_previews_and_actions_require_login(self):
        for route_name in ('patients:dashboard', 'doctors:dashboard'):
            with self.subTest(route=route_name):
                dashboard_url = reverse(route_name)
                response = self.client.get(dashboard_url)

                self.assertEqual(response.status_code, 200)
                self.assertContains(response, 'وضع الزائر')
                self.assertContains(response, reverse('accounts:login'))

                action_response = self.client.post(dashboard_url)
                self.assertEqual(action_response.status_code, 302)
                self.assertIn(reverse('accounts:login'), action_response['Location'])

    def test_guest_cannot_submit_contact_message(self):
        response = self.client.post(
            reverse('core:contact'),
            {
                'name': 'Visitor',
                'email': 'visitor@example.com',
                'subject': 'Question',
                'message': 'Private health details',
            },
        )

        self.assertEqual(response.status_code, 302)
        self.assertIn(reverse('accounts:login'), response['Location'])
        self.assertEqual(ContactMessage.objects.count(), 0)

    def test_guest_cannot_access_patient_cases_or_submit_translation(self):
        create_case_response = self.client.get(reverse('patients:new_case'))
        cases_response = self.client.get('/api/patient/cases/')
        translation_response = self.client.post(
            '/api/utils/translate/',
            {'text': 'Private health details', 'target_lang': 'en'},
            content_type='application/json',
        )

        self.assertEqual(create_case_response.status_code, 302)
        self.assertIn(reverse('accounts:login'), create_case_response['Location'])
        self.assertEqual(cases_response.status_code, 401)
        self.assertEqual(translation_response.status_code, 401)

    def test_guest_cannot_submit_web_medical_translation(self):
        response = self.client.post(
            reverse('patients:instant_translation'),
            {'text': 'Private health details', 'target_language': 'en'},
            content_type='application/json',
        )

        self.assertEqual(response.status_code, 302)
        self.assertIn(reverse('accounts:login'), response['Location'])
