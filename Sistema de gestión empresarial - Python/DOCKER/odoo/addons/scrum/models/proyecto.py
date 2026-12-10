from odoo import models, fields

class Proyecto(models.Model):
  _nombre = 'scrum.proyecto'
  _descripcion = 'Proyecto SCRUM'

  nombre = fields.Char (
    string = 'Nombre',
    required = True,
  )

  descripcion = fields.Text (
    string = 'Descripcion',
  )

  fecha_inicio = fields.Date()
  fecha_fin = fields.Date()
  sprint_ids = fields.One2any('scrum.sprint', 'proyecto_id')