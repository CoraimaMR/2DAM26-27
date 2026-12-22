from odoo import models, fields

class Sprint(models.Model):
    _name = 'scrum.sprint'
    _description = 'Sprint'

    nombre = fields.Char(
        string='Nombre',
        required=True,
    )
    
    fecha_inicio = fields.Date(
        string='Fecha Inicio',
    )

    fecha_fin = fields.Date(
        string='Fecha Fin',
    )

    estado = fields.Selection([
        ('planned', 'Planificado'),
        ('todo', 'Iniciado'),
        ('in_progress', 'En progreso'),
        ('completed', 'Completado')
    ], default='planned', string='Estado')

    proyecto_id = fields.Many2one(
        'scrum.proyecto',
        string='Proyecto',
    )

    historia_ids = fields.One2many(
        'scrum.historia',
        'sprint_id',
        string='Historias',
    )
