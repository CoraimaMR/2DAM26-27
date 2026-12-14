package com.example.brujuladigital

import android.Manifest
import android.content.pm.PackageManager
import android.os.Bundle
import android.widget.Button
import android.widget.TextView
import androidx.activity.result.contract.ActivityResultContracts
import androidx.core.content.ContextCompat
import androidx.fragment.app.FragmentActivity
import com.google.android.gms.location.*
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


/**
 * Pantalla encargada de mostrar un mapa y obtener
 * la ubicación puntual del dispositivo.
 *
 * FragmentActivity:
 * Actividad de AndroidX que proporciona soporte para
 * fragmentos y otras funcionalidades de AndroidX.
 *
 * OnMapReadyCallback:
 * Interfaz de MapLibre que permite recibir una notificación
 * cuando el mapa está preparado para utilizarse.
 *
 * Utilizamos:
 *
 * - OpenStreetMap: datos geográficos.
 * - OpenFreeMap: proveedor de mapas vectoriales.
 * - MapLibre: representación gráfica del mapa.
 * - Google Play Services: obtención de la ubicación.
 *
 * No necesitamos una API Key ni un método de pago
 * para utilizar esta configuración cartográfica.
 */
class MapaActivity : FragmentActivity(), OnMapReadyCallback {
    private lateinit var txtUbicacion: TextView
    private lateinit var btnActualizarUbicacion: Button
    private lateinit var cliente: FusedLocationProviderClient
    private lateinit var mapView: MapView
    private var mapa: MapLibreMap? = null
    private var estiloCargado = false
    private var marcador: Marker? = null
    private var ultimaUbicacion: LatLng? = null
    private var cancelacion: CancellationTokenSource? = null

    private val solicitarPermisos = registerForActivityResult(
        ActivityResultContracts.RequestMultiplePermissions()
    ) { permisos ->
        if (
            permisos[Manifest.permission.ACCESS_FINE_LOCATION] == true ||
            permisos[Manifest.permission.ACCESS_COARSE_LOCATION] == true
        ) {
            obtenerUbicacion()
        } else {
            txtUbicacion.text = "Permiso denegado. Puedes volver a solicitarlo o revisar Ajustes."
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        MapLibre.getInstance(this)
        setContentView(R.layout.activity_mapa)
        txtUbicacion = findViewById(R.id.txtUbicacion)
        btnActualizarUbicacion = findViewById(R.id.btnActualizarUbicacion)
        cliente = LocationServices.getFusedLocationProviderClient(this)
        mapView = findViewById(R.id.mapView)
        mapView.onCreate(savedInstanceState)
        mapView.getMapAsync(this)
        btnActualizarUbicacion.setOnClickListener {
            comprobarPermisos()
        }
        comprobarPermisos()
    }

    override fun onMapReady(mapaRecibido: MapLibreMap) {
        mapa = mapaRecibido
        estiloCargado = false
        val urlEstilo = "https://tiles.openfreemap.org/styles/liberty"
        mapaRecibido.setStyle(
            Style.Builder().fromUri(urlEstilo)
        ) {
            estiloCargado = true
            if (ultimaUbicacion == null) {
                val posicionInicial = LatLng(39.8379, -5.6742)
                mapaRecibido.moveCamera(
                    CameraUpdateFactory.newLatLngZoom(
                        posicionInicial,
                        13.0
                    )
                )
            }
            mostrarUbicacionEnMapa()
        }
    }

    private fun tienePermiso(permiso: String): Boolean {
        return ContextCompat.checkSelfPermission(this, permiso
        ) == PackageManager.PERMISSION_GRANTED
    }

    private fun comprobarPermisos() {
        val precisa = tienePermiso(Manifest.permission.ACCESS_FINE_LOCATION)
        val aproximada = tienePermiso(Manifest.permission.ACCESS_COARSE_LOCATION)
        if (precisa || aproximada) {
            obtenerUbicacion()
        } else {
            solicitarPermisos.launch(
                arrayOf(
                    Manifest.permission.ACCESS_FINE_LOCATION,
                    Manifest.permission.ACCESS_COARSE_LOCATION
                )
            )
        }
    }

    private fun obtenerUbicacion() {
        val precisa = tienePermiso(Manifest.permission.ACCESS_FINE_LOCATION)
        val aproximada = tienePermiso(Manifest.permission.ACCESS_COARSE_LOCATION)
        if (!precisa && !aproximada) {
            return
        }
        cancelacion?.cancel()
        val token = CancellationTokenSource()
        cancelacion = token
        txtUbicacion.text = "Buscando ubicación..."
        val solicitud = CurrentLocationRequest.Builder()
            .setPriority(
                if (precisa) {
                    Priority.PRIORITY_HIGH_ACCURACY
                } else {
                    Priority.PRIORITY_BALANCED_POWER_ACCURACY
                }
            )
            .setMaxUpdateAgeMillis(0)
            .setDurationMillis(20000)
            .build()

        try {
            cliente.getCurrentLocation(
                solicitud,
                token.token
            )
                .addOnSuccessListener(this) { ubicacion ->
                    if (cancelacion !== token) {
                        return@addOnSuccessListener
                    }
                    if (ubicacion != null) {
                        val latitud = ubicacion.latitude
                        val longitud = ubicacion.longitude
                        val precision = ubicacion.accuracy
                        txtUbicacion.text = "Latitud: $latitud\n" + "Longitud: $longitud\n" + "Precisión: ${precision.toInt()} m"
                        ultimaUbicacion = LatLng(latitud, longitud)
                        mostrarUbicacionEnMapa()
                    } else {
                        txtUbicacion.text = "Ubicación no disponible. Activa la ubicación y vuelve a intentarlo."
                    }
                }
                .addOnFailureListener(this) { error ->
                    if (cancelacion === token) {
                        txtUbicacion.text = "Error: ${error.message}"
                    }
                }
        } catch (error: SecurityException) {
            txtUbicacion.text = "No hay permiso de ubicación."
        }
    }

    private fun mostrarUbicacionEnMapa() {
        val mapaActual = mapa ?: return
        if (!estiloCargado) {
            return
        }
        val posicion = ultimaUbicacion ?: return
        marcador?.let {
            mapaActual.removeMarker(it)
        }
        marcador = mapaActual.addMarker(
            MarkerOptions()
                .position(posicion)
                .title("Mi ubicación")
        )
        mapaActual.animateCamera(
            CameraUpdateFactory.newLatLngZoom(
                posicion,
                16.0
            )
        )
    }

    override fun onStart() {
        super.onStart()
        mapView.onStart()
    }

    override fun onResume() {
        super.onResume()
        mapView.onResume()
    }

    override fun onPause() {
        mapView.onPause()
        super.onPause()
    }

    override fun onStop() {
        cancelacion?.cancel()
        cancelacion = null
        mapView.onStop()
        super.onStop()
    }

    override fun onLowMemory() {
        super.onLowMemory()
        mapView.onLowMemory()
    }

    override fun onSaveInstanceState(outState: Bundle) {
        super.onSaveInstanceState(outState)
        mapView.onSaveInstanceState(outState)
    }

    override fun onDestroy() {
        mapView.onDestroy()
        super.onDestroy()
    }
}
