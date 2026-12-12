package com.fnwinter.bycircle.gpx

import android.util.Xml
import org.osmdroid.util.GeoPoint
import org.xmlpull.v1.XmlPullParser
import java.io.InputStream

data class GpxWaypoint(val point: GeoPoint, val name: String?)

/** Each line is one track segment or route; points are in file order. */
data class GpxData(
    val lines: List<List<GeoPoint>>,
    val waypoints: List<GpxWaypoint>,
) {
    val allPoints: List<GeoPoint> get() = lines.flatten() + waypoints.map { it.point }
    val isEmpty: Boolean get() = lines.isEmpty() && waypoints.isEmpty()
}

/** Minimal GPX 1.0/1.1 reader: track segments (trkpt), routes (rtept) and waypoints (wpt). */
object GpxParser {

    fun parse(input: InputStream): GpxData {
        val parser = Xml.newPullParser()
        // Namespaces off so both default-namespaced and prefixed files parse; prefixes are
        // stripped from tag names below.
        parser.setFeature(XmlPullParser.FEATURE_PROCESS_NAMESPACES, false)
        parser.setInput(input, null)

        val lines = mutableListOf<List<GeoPoint>>()
        val waypoints = mutableListOf<GpxWaypoint>()
        var line: MutableList<GeoPoint>? = null
        var waypoint: GeoPoint? = null
        var waypointName: String? = null

        fun flushLine() {
            line?.takeIf { it.size >= 2 }?.let(lines::add)
            line = null
        }

        var event = parser.eventType
        while (event != XmlPullParser.END_DOCUMENT) {
            val tag = parser.name?.substringAfter(':')
            when (event) {
                XmlPullParser.START_TAG -> when (tag) {
                    "trkseg", "rte" -> {
                        flushLine()
                        line = mutableListOf()
                    }
                    "trkpt", "rtept" -> parser.point()?.let { point ->
                        (line ?: mutableListOf<GeoPoint>().also { line = it }).add(point)
                    }
                    "wpt" -> {
                        waypoint = parser.point()
                        waypointName = null
                    }
                    "name" -> if (waypoint != null) {
                        waypointName = parser.nextText().trim().ifEmpty { null }
                    }
                }
                XmlPullParser.END_TAG -> when (tag) {
                    "trkseg", "rte", "trk" -> flushLine()
                    "wpt" -> {
                        waypoint?.let { waypoints.add(GpxWaypoint(it, waypointName)) }
                        waypoint = null
                    }
                }
            }
            event = parser.next()
        }
        flushLine()
        return GpxData(lines, waypoints)
    }

    private fun XmlPullParser.point(): GeoPoint? {
        val lat = getAttributeValue(null, "lat")?.toDoubleOrNull() ?: return null
        val lon = getAttributeValue(null, "lon")?.toDoubleOrNull() ?: return null
        return GeoPoint(lat, lon)
    }
}
