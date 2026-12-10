from django.db import DatabaseError, connection
from django.http import JsonResponse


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

    except DatabaseError:
        return JsonResponse(
            {
                'status': 'not_ready',
                'database': 'disconnected'
            },
            status=503
        )