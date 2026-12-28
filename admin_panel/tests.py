from django.contrib.auth import get_user_model
from django.test import TestCase
from django.urls import reverse
from rest_framework.test import APITestCase


class ResetAdminPasswordViewTests(TestCase):
    def setUp(self):
        user_model = get_user_model()
        self.admin = user_model.objects.create_user(
            username='admin_actor',
            password='Original-Admin-Password-58!',
            user_type='admin',
        )
        self.target_admin = user_model.objects.create_user(
            username='admin_target',
            password='Original-Target-Password-29!',
            user_type='admin',
        )
        self.client.force_login(self.admin)
        self.url = reverse(
            'admin_panel:reset_admin_password',
            args=[self.target_admin.pk],
        )

    def test_admin_can_change_another_admin_password(self):
        new_password = 'New-Strong-Admin-Password-826!'

        response = self.client.post(self.url, {
            'new_password1': new_password,
            'new_password2': new_password,
        })

        self.assertRedirects(response, reverse('admin_panel:manage_users'))
        self.target_admin.refresh_from_db()
        self.assertTrue(self.target_admin.check_password(new_password))

    def test_mismatched_passwords_do_not_change_target_password(self):
        response = self.client.post(self.url, {
            'new_password1': 'New-Strong-Admin-Password-826!',
            'new_password2': 'Different-Password-904!',
        })

        self.assertEqual(response.status_code, 200)
        self.target_admin.refresh_from_db()
        self.assertTrue(
            self.target_admin.check_password('Original-Target-Password-29!')
        )

    def test_non_admin_account_cannot_be_targeted(self):
        patient = get_user_model().objects.create_user(
            username='patient_target',
            password='Original-Patient-Password-82!',
            user_type='patient',
        )
        url = reverse('admin_panel:reset_admin_password', args=[patient.pk])

        response = self.client.get(url)

        self.assertEqual(response.status_code, 404)

    def test_admin_dashboard_includes_shared_site_navigation(self):
        response = self.client.get(reverse('admin_panel:dashboard'))

        self.assertContains(response, 'تسجيل الخروج')
        self.assertContains(response, self.admin.username)
        self.assertContains(response, reverse('core:home'))


class AdminPasswordApiTests(APITestCase):
    def setUp(self):
        user_model = get_user_model()
        self.admin = user_model.objects.create_user(
            username='api_admin',
            password='Original-Admin-Password-58!',
            user_type='admin',
        )
        self.target_admin = user_model.objects.create_user(
            username='api_target',
            password='Original-Target-Password-29!',
            user_type='admin',
        )
        self.client.force_authenticate(user=self.admin)

    def test_admin_can_list_admins_and_reset_their_password(self):
        response = self.client.get(reverse('admin_list_admin_users'))

        self.assertEqual(response.status_code, 200)
        self.assertEqual(
            [item['username'] for item in response.data['admins']],
            ['api_admin', 'api_target'],
        )

        new_password = 'New-Strong-Admin-Password-826!'
        response = self.client.post(
            reverse('admin_reset_admin_password', args=[self.target_admin.pk]),
            {
                'new_password1': new_password,
                'new_password2': new_password,
            },
            format='json',
        )

        self.assertEqual(response.status_code, 200)
        self.target_admin.refresh_from_db()
        self.assertTrue(self.target_admin.check_password(new_password))

    def test_api_rejects_non_admin_targets(self):
        patient = get_user_model().objects.create_user(
            username='api_patient',
            password='Original-Patient-Password-82!',
            user_type='patient',
        )

        response = self.client.post(
            reverse('admin_reset_admin_password', args=[patient.pk]),
            {
                'new_password1': 'New-Strong-Admin-Password-826!',
                'new_password2': 'New-Strong-Admin-Password-826!',
            },
            format='json',
        )

        self.assertEqual(response.status_code, 404)

    def test_api_rejects_password_mismatch(self):
        response = self.client.post(
            reverse('admin_reset_admin_password', args=[self.target_admin.pk]),
            {
                'new_password1': 'New-Strong-Admin-Password-826!',
                'new_password2': 'Different-Password-904!',
            },
            format='json',
        )

        self.assertEqual(response.status_code, 400)
        self.target_admin.refresh_from_db()
        self.assertTrue(
            self.target_admin.check_password('Original-Target-Password-29!')
        )

    def test_non_admin_cannot_use_admin_password_api(self):
        patient = get_user_model().objects.create_user(
            username='api_patient',
            password='Original-Patient-Password-82!',
            user_type='patient',
        )
        self.client.force_authenticate(user=patient)

        response = self.client.get(reverse('admin_list_admin_users'))

        self.assertEqual(response.status_code, 403)
