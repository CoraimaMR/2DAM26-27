{
    'name': 'SCRUM Manager',
    'version': '19.0.1.1.0',
    'category': 'Project',
    'summary': 'Gestión de proyectos, sprints, historias y tareas Scrum',
    'depends': ['base'],
    'data': [
        'security/ir.model.access.csv',
        'views/proyecto_views.xml',
        'views/sprint_views.xml',
        'views/historia_views.xml',
        'views/tarea_views.xml',
    ],
    'installable': True,
    'application': True,
    'license': 'LGPL-3',
}