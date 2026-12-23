from odoo import fields, models


class Historia(models.Model):
    _name = 'scrum.historia'
    _description = 'Historia de usuario'
    _rec_name = 'titulo'

    titulo = fields.Char(required=True)
    descripcion = fields.Text()
    prioridad = fields.Selection([
        ('baja', 'Baja'), ('media', 'Media'), ('alta', 'Alta')
    ], default='media', required=True)
    sprint_id = fields.Many2one('scrum.sprint', required=True, ondelete='cascade')
    tarea_ids = fields.One2many('scrum.tarea', 'historia_id', string='Tareas')
