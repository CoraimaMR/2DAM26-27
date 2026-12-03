package com.example.brujuladigital

import android.Manifest
import android.os.Bundle
import android.widget.TextView
import androidx.activity.result.contract.ActivityResultContracts
import androidx.fragment.app.FragmentActivity
import com.google.android.gms.location.FusedLocationProviderClient
import com.google.android.gms.location.LocationServices
import com.google.android.gms.tasks.CancellationTokenSource
import org.maplibre.android.MapLibre
import org.maplibre.android.maps.MapView
import org.maplibre.android.maps.MapLibreMap
import org.maplibre.android.maps.Style
import org.maplibre.android.maps.OnMapReadyCallback
import org.maplibre.android.geometry.LatLng
import org.maplibre.android.camera.CameraUpdateFactory
import org.maplibre.android.annotations.MarkerOptions
import org.maplibre.android.annotations.Marker

class MapaActivity : FragmentActivity(), OnMapReadyCallback {
    private lateinit var txtUbicacion: TextView
    private lateinit var cliente: FusedLocationProviderClient
    private lateinit var mapView: MapView
    private var mapa: MapLibreMap? = null
    private var estiloCargado = false
    private var marcador: Marker? = null
    private var ultimaUbicacion: LatLng? = null
    private var cancelaccion: CancellationTokenSource? = null

    private val solicitarPermisos = registerForActivityResult(
        ActivityResultContracts.RequestMultiplePermissions()) {
            permisos ->
        if(permisos[Manifest.permission.ACCESS_FINE_LOCATION] == true ||
            permisos[Manifest.permission.ACCESS_COARSE_LOCATION] == true ){
            obtenerUbicacion()
        } else {
            txtUbicacion.text = "Permiso denegado, debes de activar los permisos de localización"
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_mapa)

        txtUbicacion = findViewById(R.id.txtUbicacion)
        cliente = LocationServices.getFusedLocationProviderClient(this)
        mapView = findViewById(R.id.mapView)
        mapView.onCreate(savedInstanceState)
        mapView.getMapAsync(this)
    }

    override fun onMapReady(mapaRecibido: MapLibreMap) {
        mapa = mapaRecibido
        estiloCargado = false
        val urlEstilo = "https://tiles.openfreemap.org/styles/liberty"
        mapaRecibido.setStyle(
            Style.Builder().fromUri(urlEstilo)
        ) {
            estiloCargado = true
            val posicionInicial = LatLng (
                39.8379,
                -5.6742
            )
            mapaRecibido.moveCamera(
                CameraUpdateFactory.newLatLngZoom(
                    posicionInicial,
                    13.0
                )
            )
        }
    }
}