from odoo import api, fields, models
from odoo.exceptions import ValidationError, UserError


class Sprint(models.Model):
    _name = 'scrum.sprint'
    _description = 'Sprint Scrum'
    _rec_name = 'nombre'

    nombre = fields.Char(required=True)
    fecha_inicio = fields.Date(required=True)
    fecha_fin = fields.Date(required=True)
    estado = fields.Selection([
        ('planificado', 'Planificado'),
        ('activo', 'Activo'),
        ('cerrado', 'Cerrado'),
    ], default='planificado', required=True)
    proyecto_id = fields.Many2one('scrum.proyecto', required=True, ondelete='cascade')
    historia_ids = fields.One2many('scrum.historia', 'sprint_id', string='Historias')

    @api.constrains('fecha_inicio', 'fecha_fin', 'proyecto_id')
    def _check_fechas(self):
        for sprint in self:
            if sprint.fecha_fin < sprint.fecha_inicio:
                raise ValidationError('La fecha de fin del sprint no puede ser anterior al inicio.')
            proyecto = sprint.proyecto_id
            if proyecto and (sprint.fecha_inicio < proyecto.fecha_inicio or
                             sprint.fecha_fin > proyecto.fecha_fin):
                raise ValidationError('El sprint debe estar dentro del intervalo del proyecto.')

    def action_iniciar(self):
        for sprint in self:
            if sprint.estado != 'planificado':
                raise UserError('Solo se puede iniciar un sprint planificado.')
            sprint.estado = 'activo'

    def action_cerrar(self):
        for sprint in self:
            if sprint.estado != 'activo':
                raise UserError('Solo se puede cerrar un sprint activo.')
            sprint.estado = 'cerrado'
