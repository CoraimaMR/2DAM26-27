from odoo import fields, models


class Tarea(models.Model):
    _name = 'scrum.tarea'
    _description = 'Tarea Scrum'
    _rec_name = 'nombre'

    nombre = fields.Char(required=True)
    descripcion = fields.Text()
    estado = fields.Selection([
        ('pendiente', 'Pendiente'),
        ('progreso', 'En progreso'),
        ('finalizada', 'Finalizada')
    ], default='pendiente', required=True)
    historia_id = fields.Many2one('scrum.historia', required=True, ondelete='cascade')
    responsable_id = fields.Many2one('res.users', string='Responsable')
