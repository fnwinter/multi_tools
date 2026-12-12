package com.baidu.trace;

import android.text.TextUtils;
import com.baidu.trace.api.track.AddPointResponse;
import com.baidu.trace.api.track.AddPointsResponse;
import com.baidu.trace.api.track.DistanceRequest;
import com.baidu.trace.api.track.DistanceResponse;
import com.baidu.trace.api.track.HistoryTrackRequest;
import com.baidu.trace.api.track.HistoryTrackResponse;
import com.baidu.trace.api.track.LatestPointRequest;
import com.baidu.trace.api.track.LatestPointResponse;
import com.baidu.trace.api.track.OnTrackListener;
import com.baidu.trace.api.track.TrackPoint;
import com.baidu.trace.b.g;
import com.baidu.trace.model.BaseRequest;
import com.baidu.trace.model.BaseResponse;
import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LatLng;
import com.baidu.trace.model.Point;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import org.json.JSONArray;
import org.json.JSONObject;

public final class bt {
  public static void a(BaseRequest paramBaseRequest, int paramInt1, boolean paramBoolean, int paramInt2, String paramString, OnTrackListener paramOnTrackListener) {
    String str;
    int i = paramBaseRequest.getTag();
    if (paramBaseRequest instanceof DistanceRequest) {
      str = ((DistanceRequest)paramBaseRequest).getEntityName();
    } else if (paramBaseRequest instanceof HistoryTrackRequest) {
      str = ((HistoryTrackRequest)paramBaseRequest).getEntityName();
    } else if (paramBaseRequest instanceof LatestPointRequest) {
      str = ((LatestPointRequest)paramBaseRequest).getEntityName();
    } else {
      str = "";
    } 
    if (paramInt1 != 1) {
      if (paramInt1 != 2) {
        AddPointResponse addPointResponse;
        if (paramInt1 != 3) {
          if (paramInt1 != 4) {
            if (paramInt1 == 5) {
              AddPointsResponse addPointsResponse = new AddPointsResponse(i, paramInt2, paramString);
              if (paramBoolean)
                bl.a(paramString, addPointsResponse); 
              paramOnTrackListener.onAddPointsCallback(addPointsResponse);
            } 
            return;
          } 
          addPointResponse = new AddPointResponse(i, paramInt2, paramString);
          if (paramBoolean)
            bl.b(paramString, (BaseResponse)addPointResponse); 
          paramOnTrackListener.onAddPointCallback(addPointResponse);
          return;
        } 
        LatestPointResponse latestPointResponse = new LatestPointResponse(i, paramInt2, paramString);
        if (paramBoolean)
          bl.a(paramString, ((LatestPointRequest)addPointResponse).getCoordTypeOutput(), latestPointResponse); 
        latestPointResponse.setEntityName(str);
        paramOnTrackListener.onLatestPointCallback(latestPointResponse);
        return;
      } 
      DistanceResponse distanceResponse = new DistanceResponse(i, paramInt2, paramString);
      if (paramBoolean)
        try {
          if (bl.b(paramString, (BaseResponse)distanceResponse)) {
            JSONObject jSONObject = new JSONObject();
            this(paramString);
            if (jSONObject.has("distance"))
              distanceResponse.setDistance(jSONObject.getDouble("distance")); 
            if (jSONObject.has("low_speed_distance"))
              distanceResponse.setLowSpeedDistance(jSONObject.optDouble("low_speed_distance")); 
          } 
        } catch (Exception exception) {
        
        } finally {} 
      distanceResponse.setEntityName(str);
      paramOnTrackListener.onDistanceCallback(distanceResponse);
      return;
    } 
    HistoryTrackResponse historyTrackResponse = new HistoryTrackResponse(i, paramInt2, (String)exception);
    if (paramBoolean) {
      null = ((HistoryTrackRequest)paramBaseRequest).getCoordTypeOutput();
      if (null == null)
        null = CoordType.bd09ll; 
      try {
        if (bl.b((String)exception, (BaseResponse)historyTrackResponse)) {
          JSONObject jSONObject = new JSONObject();
          this((String)exception);
          if (jSONObject.has("total"))
            historyTrackResponse.setTotal(jSONObject.getInt("total")); 
          if (jSONObject.has("size"))
            historyTrackResponse.setSize(jSONObject.getInt("size")); 
          if (jSONObject.has("distance"))
            historyTrackResponse.setDistance(jSONObject.getDouble("distance")); 
          if (jSONObject.has("toll_distance"))
            historyTrackResponse.setTollDistance(jSONObject.getDouble("toll_distance")); 
          if (jSONObject.has("start_point")) {
            JSONObject jSONObject1 = jSONObject.getJSONObject("start_point");
            Point point = new Point();
            this(null, null);
            bl.a(jSONObject1, point, (List<String>)null);
            historyTrackResponse.setStartPoint(point);
          } 
          if (jSONObject.has("end_point")) {
            JSONObject jSONObject1 = jSONObject.getJSONObject("end_point");
            Point point = new Point();
            this(null, null);
            bl.a(jSONObject1, point, (List<String>)null);
            historyTrackResponse.setEndPoint(point);
          } 
          if (jSONObject.has("low_speed_distance"))
            historyTrackResponse.setLowSpeedDistance(jSONObject.optDouble("low_speed_distance")); 
          ArrayList<TrackPoint> arrayList = new ArrayList();
          this();
          if (jSONObject.has("points")) {
            JSONArray jSONArray = jSONObject.getJSONArray("points");
            paramInt2 = jSONArray.length();
            for (paramInt1 = 0; paramInt1 < paramInt2; paramInt1++) {
              JSONObject jSONObject1 = jSONArray.getJSONObject(paramInt1);
              Iterator<String> iterator = jSONObject1.keys();
              ArrayList<String> arrayList1 = new ArrayList();
              this();
              while (iterator.hasNext())
                arrayList1.add(iterator.next()); 
              TrackPoint trackPoint = new TrackPoint();
              this(null);
              bl.a(jSONObject1, (Point)trackPoint, arrayList1);
              arrayList.add(trackPoint);
            } 
          } 
          historyTrackResponse.setTrackPoints(arrayList);
        } 
      } catch (Exception exception1) {
      
      } finally {}
    } 
    historyTrackResponse.setEntityName(str);
    paramOnTrackListener.onHistoryTrackCallback(historyTrackResponse);
  }
  
  protected static boolean a(Map<String, List<TrackPoint>> paramMap, StringBuffer paramStringBuffer) {
    if (paramMap != null) {
      JSONArray jSONArray = new JSONArray();
      try {
        for (Map.Entry<String, List<TrackPoint>> entry : paramMap.entrySet()) {
          String str = (String)entry.getKey();
          List list = (List)entry.getValue();
          if (list == null)
            continue; 
          for (TrackPoint trackPoint : list) {
            if (trackPoint == null)
              continue; 
            JSONObject jSONObject = new JSONObject();
            this();
            jSONObject.put("entity_name", str);
            jSONObject.put("loc_time", trackPoint.getLocTime());
            LatLng latLng = trackPoint.getLocation();
            if (latLng != null) {
              jSONObject.put("latitude", latLng.getLatitude());
              jSONObject.put("longitude", latLng.getLongitude());
            } 
            if (trackPoint.getCoordType() != null)
              jSONObject.put("coord_type_input", trackPoint.getCoordType().name()); 
            jSONObject.put("speed", trackPoint.getSpeed());
            jSONObject.put("direction", trackPoint.getDirection());
            jSONObject.put("height", trackPoint.getHeight());
            jSONObject.put("radius", trackPoint.getRadius());
            jSONObject.put("object_name", trackPoint.getObjectName());
            Map<String, String> map = trackPoint.getColumns();
            if (map != null && !a(map, null, jSONObject))
              return false; 
            jSONArray.put(jSONObject);
          } 
        } 
        paramStringBuffer.append(jSONArray.toString());
        return true;
      } catch (Exception exception) {}
    } 
    return false;
  }
  
  protected static boolean a(Map<String, String> paramMap, TreeMap<String, String> paramTreeMap, JSONObject paramJSONObject) {
    for (Map.Entry<String, String> entry : paramMap.entrySet()) {
      if (!g.b((String)entry.getKey()))
        return false; 
      if (!TextUtils.isEmpty((CharSequence)entry.getValue())) {
        if (paramTreeMap != null) {
          try {
            paramTreeMap.put((String)entry.getKey(), URLEncoder.encode((String)entry.getValue(), "UTF-8"));
          } catch (Exception exception) {
            if (paramTreeMap != null)
              paramTreeMap.put((String)entry.getKey(), (String)entry.getValue()); 
          } 
          continue;
        } 
        if (paramJSONObject != null)
          paramJSONObject.put((String)entry.getKey(), entry.getValue()); 
      } 
    } 
    return true;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\bt.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */