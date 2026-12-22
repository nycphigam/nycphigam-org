from django.test import SimpleTestCase
from django.urls import reverse

from views import GALLERY_CROP_POSITIONS, get_gallery_photos


class PageSmokeTests(SimpleTestCase):
    def test_home_page_loads(self):
        response = self.client.get(reverse('index'))

        self.assertEqual(response.status_code, 200)

    def test_treasurer_vacancy_page_loads(self):
        response = self.client.get(reverse('treasurer-vacancy'))

        self.assertEqual(response.status_code, 200)

    def test_gallery_crop_positions_are_rendered(self):
        response = self.client.get(reverse('index'))
        crop_positions = {photo['crop_position'] for photo in get_gallery_photos()}

        self.assertContains(response, 'object-position: center center;')
        self.assertTrue(set(GALLERY_CROP_POSITIONS.values()).issubset(crop_positions))
        for crop_position in crop_positions:
            self.assertContains(response, f'object-position: {crop_position};')
