from django.test import TestCase
from django.urls import reverse


class PageSmokeTests(TestCase):
    def test_home_page_loads(self):
        response = self.client.get(reverse('index'))

        self.assertEqual(response.status_code, 200)

    def test_treasurer_vacancy_page_loads(self):
        response = self.client.get(reverse('treasurer-vacancy'))

        self.assertEqual(response.status_code, 200)
