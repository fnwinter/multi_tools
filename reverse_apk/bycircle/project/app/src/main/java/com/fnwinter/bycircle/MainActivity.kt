package com.fnwinter.bycircle

import android.Manifest
import android.annotation.SuppressLint
import android.content.pm.PackageManager
import android.graphics.Paint
import android.location.Location
import android.location.LocationListener
import android.location.LocationManager
import android.os.Bundle
import android.os.Looper
import android.provider.OpenableColumns
import android.view.ViewGroup
import android.widget.FrameLayout
import android.widget.Toast
import androidx.activity.ComponentActivity
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clipToBounds
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalLifecycleOwner
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.viewinterop.AndroidView
import androidx.core.content.ContextCompat
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.LifecycleEventObserver
import com.fnwinter.bycircle.ble.BleController
import com.fnwinter.bycircle.ble.ConnectionState
import com.fnwinter.bycircle.ble.ScannedDevice
import com.fnwinter.bycircle.gpx.GpxData
import com.fnwinter.bycircle.gpx.GpxParser
import com.fnwinter.bycircle.ui.theme.BycircleTheme
import org.osmdroid.config.Configuration
import org.osmdroid.tileprovider.tilesource.TileSourceFactory
import org.osmdroid.util.BoundingBox
import org.osmdroid.util.GeoPoint
import org.osmdroid.views.CustomZoomButtonsController
import org.osmdroid.views.MapView
import org.osmdroid.views.overlay.Marker
import org.osmdroid.views.overlay.Overlay
import org.osmdroid.views.overlay.Polyline
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.io.File

/** GPS refresh period for the current-location marker. */
private const val LOCATION_INTERVAL_MS = 60_000L
private const val DEFAULT_ZOOM = 16.0
private val DEFAULT_CENTER = GeoPoint(37.5665, 126.9780) // Seoul, until the first fix

private val LOCATION_PERMISSIONS = arrayOf(
    Manifest.permission.ACCESS_FINE_LOCATION,
    Manifest.permission.ACCESS_COARSE_LOCATION,
)

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContent {
            BycircleTheme {
                Scaffold(modifier = Modifier.fillMaxSize()) { innerPadding ->
                    BikeControlScreen(modifier = Modifier.padding(innerPadding))
                }
            }
        }
    }

    override fun onDestroy() {
        super.onDestroy()
        controllerHolder?.disconnect()
    }

    companion object {
        // Kept so the activity can tear the connection down in onDestroy.
        var controllerHolder: BleController? = null
    }
}

@Composable
private fun BikeControlScreen(modifier: Modifier = Modifier) {
    val context = LocalContext.current
    val controller = remember {
        BleController(context).also { MainActivity.controllerHolder = it }
    }

    var permissionsGranted by remember { mutableStateOf(controller.hasAllPermissions()) }
    val permissionLauncher = rememberLauncherForActivityResult(
        ActivityResultContracts.RequestMultiplePermissions()
    ) { result ->
        permissionsGranted = result.values.all { it }
    }

    val state = controller.connectionState
    val ready = state == ConnectionState.READY

    Column(modifier = modifier.fillMaxSize()) {
        Column(modifier = Modifier.padding(horizontal = 16.dp, vertical = 8.dp)) {
            StatusBar(state = state, device = controller.connectedDevice)
            Spacer(Modifier.height(8.dp))

            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                Button(
                    onClick = {
                        if (!permissionsGranted) {
                            permissionLauncher.launch(controller.requiredPermissions())
                        } else if (controller.isScanning) {
                            controller.stopScan()
                        } else {
                            controller.startScan()
                        }
                    },
                    modifier = Modifier.weight(1f),
                ) {
                    Text(if (controller.isScanning) "검색 중지" else "장치 찾기")
                }
                OutlinedButton(
                    onClick = { controller.disconnect() },
                    enabled = state != ConnectionState.DISCONNECTED,
                    modifier = Modifier.weight(1f),
                ) {
                    Text("연결 해제")
                }
            }

            if (!permissionsGranted) {
                Spacer(Modifier.height(4.dp))
                Text(
                    "블루투스 권한이 필요합니다. '장치 찾기'를 눌러 허용해 주세요.",
                    color = MaterialTheme.colorScheme.error,
                    fontSize = 13.sp,
                )
            }
            if (!controller.isBluetoothReady) {
                Spacer(Modifier.height(4.dp))
                Text(
                    "블루투스가 꺼져 있습니다. 설정에서 켜 주세요.",
                    color = MaterialTheme.colorScheme.error,
                    fontSize = 13.sp,
                )
            }

            Spacer(Modifier.height(8.dp))
            val device = controller.connectedDevice ?: controller.scanResults.firstOrNull()
            DeviceLine(
                device = device,
                connected = controller.connectedDevice != null,
                scanning = controller.isScanning,
                onClick = { device?.let(controller::connect) },
            )

            Spacer(Modifier.height(8.dp))
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.spacedBy(12.dp),
            ) {
                ControlColumn(
                    title = "변속",
                    value = "${controller.currentGear ?: "?"} / ${controller.gearCount ?: "?"}",
                    topLabel = "기어 올리기",
                    onTop = controller::gearUp,
                    bottomLabel = "기어 내리기",
                    onBottom = controller::gearDown,
                    enabled = ready,
                    modifier = Modifier.weight(1f),
                )
                ControlColumn(
                    title = "미세 조정",
                    value = controller.fineTuneMm?.let { "%+.2f mm".format(it) } ?: "-",
                    topLabel = "+",
                    onTop = controller::fineTuneAdd,
                    bottomLabel = "−",
                    onBottom = controller::fineTuneSub,
                    enabled = ready,
                    modifier = Modifier.weight(1f),
                )
            }
        }

        OsmMapView(
            modifier = Modifier
                .fillMaxWidth()
                .weight(1f),
        )
    }
}

/** Title, then a button / current value / button stack. */
@Composable
private fun ControlColumn(
    title: String,
    value: String,
    topLabel: String,
    onTop: () -> Unit,
    bottomLabel: String,
    onBottom: () -> Unit,
    enabled: Boolean,
    modifier: Modifier = Modifier,
) {
    Column(modifier = modifier, horizontalAlignment = Alignment.CenterHorizontally) {
        Text(title, fontWeight = FontWeight.SemiBold, fontSize = 14.sp)
        Spacer(Modifier.height(4.dp))
        Button(
            onClick = onTop,
            enabled = enabled,
            modifier = Modifier
                .fillMaxWidth()
                .height(56.dp),
        ) {
            Text(topLabel, fontSize = 16.sp)
        }
        Text(
            value,
            fontSize = 22.sp,
            fontWeight = FontWeight.Bold,
            modifier = Modifier.padding(vertical = 4.dp),
        )
        Button(
            onClick = onBottom,
            enabled = enabled,
            modifier = Modifier
                .fillMaxWidth()
                .height(56.dp),
        ) {
            Text(bottomLabel, fontSize = 16.sp)
        }
    }
}

/** OpenStreetMap (osmdroid) with a current-location marker refreshed every [LOCATION_INTERVAL_MS]. */
@SuppressLint("MissingPermission")
@Composable
private fun OsmMapView(modifier: Modifier = Modifier) {
    val context = LocalContext.current
    val lifecycleOwner = LocalLifecycleOwner.current
    fun granted(permission: String) =
        ContextCompat.checkSelfPermission(context, permission) == PackageManager.PERMISSION_GRANTED

    var locationGranted by remember { mutableStateOf(LOCATION_PERMISSIONS.any(::granted)) }
    val locationLauncher = rememberLauncherForActivityResult(
        ActivityResultContracts.RequestMultiplePermissions()
    ) { result ->
        locationGranted = result.values.any { it }
    }
    LaunchedEffect(Unit) {
        if (!locationGranted) locationLauncher.launch(LOCATION_PERMISSIONS)
    }

    val mapView = remember {
        Configuration.getInstance().apply {
            // OSM tile servers reject requests without an identifying User-Agent.
            userAgentValue = context.packageName
            // Keep tiles in app-private storage so no storage permission is needed.
            osmdroidBasePath = File(context.filesDir, "osmdroid")
            osmdroidTileCache = File(context.cacheDir, "osmdroid/tiles")
        }
        MapView(context).apply {
            setTileSource(TileSourceFactory.MAPNIK)
            setMultiTouchControls(true)
            zoomController.setVisibility(CustomZoomButtonsController.Visibility.SHOW_AND_FADEOUT)
            controller.setZoom(DEFAULT_ZOOM)
            controller.setCenter(DEFAULT_CENTER)
        }
    }
    val marker = remember {
        Marker(mapView).apply {
            setAnchor(Marker.ANCHOR_CENTER, Marker.ANCHOR_BOTTOM)
            title = "현재 위치"
        }
    }

    DisposableEffect(lifecycleOwner) {
        val observer = LifecycleEventObserver { _, event ->
            when (event) {
                Lifecycle.Event.ON_RESUME -> mapView.onResume()
                Lifecycle.Event.ON_PAUSE -> mapView.onPause()
                else -> Unit
            }
        }
        lifecycleOwner.lifecycle.addObserver(observer)
        onDispose {
            lifecycleOwner.lifecycle.removeObserver(observer)
            mapView.onDetach()
        }
    }

    DisposableEffect(locationGranted) {
        val locationManager = context.getSystemService(LocationManager::class.java)
        if (!locationGranted || locationManager == null) return@DisposableEffect onDispose {}

        fun show(location: Location) {
            val point = GeoPoint(location.latitude, location.longitude)
            marker.position = point
            if (marker !in mapView.overlays) mapView.overlays.add(marker)
            mapView.controller.animateTo(point)
            mapView.invalidate()
        }

        // GPS needs the fine permission; fall back to network location otherwise.
        val provider = when {
            granted(Manifest.permission.ACCESS_FINE_LOCATION) &&
                locationManager.isProviderEnabled(LocationManager.GPS_PROVIDER) ->
                LocationManager.GPS_PROVIDER
            locationManager.isProviderEnabled(LocationManager.NETWORK_PROVIDER) ->
                LocationManager.NETWORK_PROVIDER
            else -> null
        }

        // Show the last known fix immediately rather than waiting for the first update.
        listOfNotNull(provider, LocationManager.NETWORK_PROVIDER)
            .mapNotNull { runCatching { locationManager.getLastKnownLocation(it) }.getOrNull() }
            .maxByOrNull { it.time }
            ?.let(::show)

        // Implemented as an object (not a lambda): before API 30 these callbacks are abstract.
        val listener = object : LocationListener {
            override fun onLocationChanged(location: Location) = show(location)
            override fun onProviderEnabled(provider: String) = Unit
            override fun onProviderDisabled(provider: String) = Unit
            @Deprecated("Deprecated in Java")
            override fun onStatusChanged(provider: String?, status: Int, extras: Bundle?) = Unit
        }
        provider?.let {
            locationManager.requestLocationUpdates(
                it, LOCATION_INTERVAL_MS, 0f, listener, Looper.getMainLooper()
            )
        }
        onDispose { locationManager.removeUpdates(listener) }
    }

    // Overlays drawn for the loaded GPX file, kept so the next load or "지우기" can remove them.
    val gpxOverlays = remember { mutableListOf<Overlay>() }
    var gpxStatus by remember { mutableStateOf<String?>(null) }
    val scope = rememberCoroutineScope()

    fun clearGpx() {
        mapView.overlays.removeAll(gpxOverlays)
        gpxOverlays.clear()
        gpxStatus = null
        mapView.invalidate()
    }

    fun showGpx(gpx: GpxData) {
        clearGpx()
        gpx.lines.forEach { points ->
            gpxOverlays += Polyline(mapView).apply {
                setPoints(points)
                outlinePaint.color = android.graphics.Color.rgb(0xE5, 0x39, 0x35)
                outlinePaint.strokeWidth = 10f
                outlinePaint.strokeCap = Paint.Cap.ROUND
                outlinePaint.strokeJoin = Paint.Join.ROUND
            }
        }
        gpx.waypoints.forEach { wpt ->
            gpxOverlays += Marker(mapView).apply {
                position = wpt.point
                setAnchor(Marker.ANCHOR_CENTER, Marker.ANCHOR_BOTTOM)
                title = wpt.name
            }
        }
        // Below the current-location marker so it stays visible on top of the track.
        mapView.overlays.addAll(0, gpxOverlays)

        val points = gpx.allPoints
        // zoomToBoundingBox needs the view laid out; post() runs after layout.
        mapView.post {
            if (points.size == 1) {
                mapView.controller.setCenter(points[0])
            } else {
                mapView.zoomToBoundingBox(BoundingBox.fromGeoPoints(points), true, 64)
            }
        }
        mapView.invalidate()
    }

    val gpxLauncher = rememberLauncherForActivityResult(
        ActivityResultContracts.OpenDocument()
    ) { uri ->
        if (uri == null) return@rememberLauncherForActivityResult
        val fileName = context.contentResolver
            .query(uri, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)
            ?.use { if (it.moveToFirst()) it.getString(0) else null }
            ?: uri.lastPathSegment
        scope.launch {
            val result = withContext(Dispatchers.IO) {
                runCatching {
                    context.contentResolver.openInputStream(uri)!!.use(GpxParser::parse)
                }
            }
            result
                .onSuccess { gpx ->
                    if (gpx.isEmpty) {
                        Toast.makeText(context, "GPX에 위치 정보가 없습니다.", Toast.LENGTH_SHORT).show()
                    } else {
                        showGpx(gpx)
                        gpxStatus = "$fileName · ${gpx.lines.sumOf { it.size }}개 지점" +
                            if (gpx.waypoints.isNotEmpty()) " · 웨이포인트 ${gpx.waypoints.size}개" else ""
                    }
                }
                .onFailure {
                    Toast.makeText(context, "GPX 파일을 읽을 수 없습니다.", Toast.LENGTH_SHORT).show()
                }
        }
    }

    Column(modifier = modifier) {
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 16.dp, vertical = 4.dp),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(8.dp),
        ) {
            // GPX has no registered MIME type on most devices, so allow any file.
            Button(onClick = { gpxLauncher.launch(arrayOf("*/*")) }) {
                Text("GPX 파일 불러오기")
            }
            Text(
                gpxStatus ?: "",
                fontSize = 12.sp,
                maxLines = 2,
                overflow = TextOverflow.Ellipsis,
                modifier = Modifier.weight(1f),
            )
            if (gpxStatus != null) {
                OutlinedButton(onClick = ::clearGpx) { Text("지우기") }
            }
        }

        MapContainer(
            mapView = mapView,
            modifier = Modifier
                .fillMaxWidth()
                .weight(1f),
        )
    }
}

@Composable
private fun MapContainer(mapView: MapView, modifier: Modifier = Modifier) {
    // MapView pans by scrolling its own canvas, and Compose's AndroidView host does not clip
    // children, so without clipping the map draws (and drags) over the buttons above it.
    // The FrameLayout clips the map to its slot; clipToBounds does the same on the Compose side.
    AndroidView(
        modifier = modifier.clipToBounds(),
        factory = { viewContext ->
            FrameLayout(viewContext).apply {
                clipChildren = true
                clipToPadding = true
                (mapView.parent as? ViewGroup)?.removeView(mapView)
                addView(
                    mapView,
                    FrameLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT,
                        ViewGroup.LayoutParams.MATCH_PARENT,
                    ),
                )
            }
        },
    )
}

@Composable
private fun StatusBar(state: ConnectionState, device: ScannedDevice?) {
    val (label, color) = when (state) {
        ConnectionState.DISCONNECTED -> "연결 안 됨" to Color(0xFF888888)
        ConnectionState.CONNECTING -> "연결 중..." to Color(0xFFE0A200)
        ConnectionState.CONNECTED -> "서비스 탐색 중..." to Color(0xFFE0A200)
        ConnectionState.READY -> "연결됨" to Color(0xFF2E9E4F)
    }
    Row(verticalAlignment = Alignment.CenterVertically) {
        Box(
            Modifier
                .size(10.dp)
                .background(color, RoundedCornerShape(50))
        )
        Spacer(Modifier.width(8.dp))
        Text(
            buildString {
                append(label)
                device?.let { append("  ·  ${it.name ?: it.address}") }
            },
            fontSize = 13.sp,
            color = color,
        )
    }
}

/** Single line showing the connected device, or else the best scan result. */
@Composable
private fun DeviceLine(
    device: ScannedDevice?,
    connected: Boolean,
    scanning: Boolean,
    onClick: () -> Unit,
) {
    Card(
        modifier = Modifier.fillMaxWidth(),
        colors = CardDefaults.cardColors(
            containerColor = MaterialTheme.colorScheme.surfaceVariant
        ),
    ) {
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .clickable(enabled = device != null, onClick = onClick)
                .padding(horizontal = 12.dp, vertical = 10.dp),
            verticalAlignment = Alignment.CenterVertically,
        ) {
            Text(
                device?.let { it.name ?: it.address }
                    ?: if (scanning) "검색 중..." else "'장치 찾기'를 눌러 검색하세요.",
                fontSize = 14.sp,
                maxLines = 1,
                overflow = TextOverflow.Ellipsis,
                modifier = Modifier.weight(1f),
            )
            if (device != null) {
                Spacer(Modifier.width(8.dp))
                Text(
                    if (connected) "연결됨" else "${device.rssi} dBm",
                    fontSize = 12.sp,
                    color = if (connected) Color(0xFF2E9E4F)
                    else MaterialTheme.colorScheme.onSurfaceVariant,
                )
            }
        }
    }
}
