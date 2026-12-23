from odoo import api, fields, models
from odoo.exceptions import ValidationError


class Proyecto(models.Model):
    _name = 'scrum.proyecto'
    _description = 'Proyecto Scrum'
    _rec_name = 'nombre'

    nombre = fields.Char(required=True)
    descripcion = fields.Text()
    fecha_inicio = fields.Date(string='Fecha de inicio', required=True)
    fecha_fin = fields.Date(string='Fecha de fin', required=True)
    sprint_ids = fields.One2many('scrum.sprint', 'proyecto_id', string='Sprints')
    total_sprints = fields.Integer(compute='_compute_total_sprints', string='Total sprints')

    @api.depends('sprint_ids')
    def _compute_total_sprints(self):
        for proyecto in self:
            proyecto.total_sprints = len(proyecto.sprint_ids)

    @api.constrains('fecha_inicio', 'fecha_fin')
    def _check_fechas(self):
        for proyecto in self:
            if proyecto.fecha_inicio and proyecto.fecha_fin and proyecto.fecha_fin < proyecto.fecha_inicio:
                raise ValidationError('La fecha de fin del proyecto no puede ser anterior al inicio.')

    @api.constrains('fecha_inicio', 'fecha_fin')
    def _check_sprints_en_rango(self):
        for proyecto in self:
            for sprint in proyecto.sprint_ids:
                if sprint.fecha_inicio and sprint.fecha_inicio < proyecto.fecha_inicio:
                    raise ValidationError('Hay sprints que comienzan antes que el proyecto.')
                if sprint.fecha_fin and sprint.fecha_fin > proyecto.fecha_fin:
                    raise ValidationError('Hay sprints que terminan después del proyecto.')
