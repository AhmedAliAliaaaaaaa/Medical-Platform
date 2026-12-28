from django.test import TestCase
from django.urls import reverse


class LoginPasswordVisibilityTests(TestCase):
    def test_login_page_has_accessible_password_visibility_toggle(self):
        response = self.client.get(reverse('accounts:login'))

        self.assertContains(response, 'id="password"')
        self.assertContains(response, 'id="togglePasswordVisibility"')
        self.assertContains(response, 'aria-pressed="false"')
