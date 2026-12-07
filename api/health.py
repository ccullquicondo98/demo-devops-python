from django.http import JsonResponse
from django.db import connection


def health(request):
    return JsonResponse({
        'status': 'healthy'
    })


def readiness(request):
    try:
        with connection.cursor() as cursor:
            cursor.execute('SELECT 1')
            cursor.fetchone()

        return JsonResponse({
            'status': 'ready',
            'database': 'connected'
        })

    except Exception:
        return JsonResponse(
            {
                'status': 'not_ready',
                'database': 'disconnected'
            },
            status=503
        )