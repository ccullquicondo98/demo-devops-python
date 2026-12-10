from django.urls import reverse
from rest_framework.test import APITestCase

from .models import User


class TestUserView(APITestCase):
    def setUp(self):
        self.user = User.objects.create(name='Test1', dni='09876543210')
        self.url = reverse("users-list")
        self.data = {'name': 'Test2', 'dni': '09876543211'}

    def test_post(self):
        response = self.client.post(self.url, self.data, format='json')
        self.assertEqual(response.status_code, 201)
        self.assertEqual(response.data["name"], "Test2")
        self.assertEqual(response.data["dni"], "09876543211")
        self.assertIsNotNone(response.data["id"])
        self.assertEqual(User.objects.count(), 2)

    def test_get_list(self):
        response = self.client.get(self.url)
        self.assertEqual(response.status_code, 200)
        self.assertEqual(len(response.data), 1)
        self.assertEqual(response.data[0]["dni"], "09876543210")
        self.assertEqual(response.data[0]["name"], "Test1")

    def test_get(self):
        response = self.client.get(f"{self.url}{self.user.pk}/")
        self.assertEqual(response.status_code, 200)
        self.assertEqual(response.data,{"id": self.user.pk, "name": "Test1", "dni": "09876543210",},)