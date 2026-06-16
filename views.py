import os
from pathlib import Path

from django.conf import settings
from django.shortcuts import render

GALLERY_DIR = Path(settings.BASE_DIR) / 'static' / 'photos' / 'gallery'
PHOTO_EXTENSIONS = {'.jpg', '.jpeg', '.png', '.webp'}


def get_gallery_photos():
    photos = []
    if not GALLERY_DIR.is_dir():
        return photos
    for event_dir in sorted(GALLERY_DIR.iterdir()):
        if not event_dir.is_dir():
            continue
        parts = event_dir.name.split('_', 1)
        date = parts[0] if len(parts) > 0 else ''
        event = parts[1].replace('-', ' ') if len(parts) > 1 else ''
        for photo in sorted(event_dir.iterdir()):
            if photo.suffix.lower() in PHOTO_EXTENSIONS:
                relative = f'photos/gallery/{event_dir.name}/{photo.name}'
                photos.append({'path': relative, 'event': event, 'date': date})
    return photos


def index(request):
    return render(request, 'index.html', {'gallery_photos': get_gallery_photos()})
