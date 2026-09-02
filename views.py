import os
from pathlib import Path

from django.conf import settings
from django.shortcuts import render

GALLERY_DIR = Path(settings.BASE_DIR) / 'static' / 'photos' / 'gallery'
PHOTO_EXTENSIONS = {'.jpg', '.jpeg', '.png', '.webp'}
# Keys use source filenames because optimized WebP filenames are derived at runtime.
GALLERY_CROP_POSITIONS = {
    '2024-11_Pig-Dinner-2024/022.jpg': 'center 38%',
    '2025-11_Pig-Dinner-2025/048.jpg': 'center 34%',
    '2025-11_Pig-Dinner-2025/051.jpg': 'center top',
    '2025-11_Pig-Dinner-2025/053.jpg': 'center 32%',
}


def get_gallery_photos():
    photos = []
    if not GALLERY_DIR.is_dir():
        return photos
    for event_dir in sorted(GALLERY_DIR.iterdir()):
        if not event_dir.is_dir():
            continue
        parts = event_dir.name.split('_', 1)
        date = parts[0]
        event = parts[1].replace('-', ' ') if len(parts) > 1 else ''
        for photo in sorted(event_dir.iterdir()):
            if photo.suffix.lower() in PHOTO_EXTENSIONS and not photo.stem.endswith('.optimized'):
                optimized = photo.with_name(f'{photo.stem}.optimized.webp')
                if not optimized.is_file():
                    optimized = photo
                relative = f'photos/gallery/{event_dir.name}/{optimized.name}'
                source_relative = f'{event_dir.name}/{photo.name}'
                crop_position = GALLERY_CROP_POSITIONS.get(source_relative, 'center center')
                photos.append({
                    'path': relative,
                    'event': event,
                    'date': date,
                    'crop_position': crop_position,
                })
    return photos


def index(request):
    return render(request, 'index.html', {'gallery_photos': get_gallery_photos()})
