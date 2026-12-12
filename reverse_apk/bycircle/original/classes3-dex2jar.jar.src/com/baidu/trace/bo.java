package com.baidu.trace;

import android.text.TextUtils;
import com.baidu.trace.api.track.AddPointRequest;
import com.baidu.trace.api.track.AddPointResponse;
import com.baidu.trace.api.track.AddPointsRequest;
import com.baidu.trace.api.track.AddPointsResponse;
import com.baidu.trace.api.track.DistanceRequest;
import com.baidu.trace.api.track.Extensions;
import com.baidu.trace.api.track.HistoryTrackRequest;
import com.baidu.trace.api.track.LatestPointRequest;
import com.baidu.trace.api.track.OnTrackListener;
import com.baidu.trace.api.track.SupplementContent;
import com.baidu.trace.api.track.SupplementMode;
import com.baidu.trace.api.track.TrackPoint;
import com.baidu.trace.b.a;
import com.baidu.trace.b.g;
import com.baidu.trace.model.BaseRequest;
import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LatLng;
import com.baidu.trace.model.Point;
import com.baidu.trace.model.ProcessOption;
import com.baidu.trace.model.SortType;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

public class bo {
  public byte[] a;
  
  public byte b;
  
  public byte[] c;
  
  public byte d;
  
  public byte e;
  
  protected static void a(AddPointRequest paramAddPointRequest, OnTrackListener paramOnTrackListener) {
    TreeMap<Object, Object> treeMap = new TreeMap<>();
    if (!TextUtils.isEmpty(paramAddPointRequest.getEntityName()))
      treeMap.put("entity_name", paramAddPointRequest.getEntityName()); 
    AddPointResponse addPointResponse = new AddPointResponse(paramAddPointRequest.getTag());
    Point point = paramAddPointRequest.getPoint();
    if (point == null) {
      addPointResponse.setStatus(2);
      addPointResponse.setMessage("point参数错误");
      paramOnTrackListener.onAddPointCallback(addPointResponse);
      return;
    } 
    LatLng latLng = point.getLocation();
    if (g.a(latLng)) {
      treeMap.put("latitude", String.valueOf(latLng.getLatitude()));
      treeMap.put("longitude", String.valueOf(latLng.getLongitude()));
      if (point.getLocTime() > 0L) {
        treeMap.put("loc_time", String.valueOf(point.getLocTime()));
        if (point.getCoordType() != null)
          treeMap.put("coord_type_input", point.getCoordType().name()); 
        treeMap.put("speed", String.valueOf(point.getSpeed()));
        treeMap.put("direction", String.valueOf(point.getDirection()));
        treeMap.put("height", String.valueOf(point.getHeight()));
        treeMap.put("radius", String.valueOf(point.getRadius()));
        if (!TextUtils.isEmpty(paramAddPointRequest.getObjectName()))
          treeMap.put("object_name", paramAddPointRequest.getObjectName()); 
        Map<String, String> map = paramAddPointRequest.getColumns();
        if (map != null && !bt.a(map, (TreeMap)treeMap, null)) {
          addPointResponse.setStatus(2);
          addPointResponse.setMessage("column_key参数错误");
          paramOnTrackListener.onAddPointCallback(addPointResponse);
          return;
        } 
        a.a((BaseRequest)paramAddPointRequest, 2, "track/addpoint", a.c.b, 4, av.a((TreeMap)treeMap, paramAddPointRequest.getServiceId(), a.c.b), paramOnTrackListener);
        treeMap.clear();
        return;
      } 
      addPointResponse.setStatus(2);
      addPointResponse.setMessage("locTime参数错误");
      paramOnTrackListener.onAddPointCallback(addPointResponse);
      return;
    } 
    addPointResponse.setStatus(2);
    addPointResponse.setMessage("location参数错误");
    paramOnTrackListener.onAddPointCallback(addPointResponse);
  }
  
  protected static void a(AddPointsRequest paramAddPointsRequest, OnTrackListener paramOnTrackListener) {
    TreeMap<Object, Object> treeMap = new TreeMap<>();
    AddPointsResponse addPointsResponse = new AddPointsResponse(paramAddPointsRequest.getTag());
    Map<String, List<TrackPoint>> map = paramAddPointsRequest.getPoints();
    if (map == null) {
      addPointsResponse.setStatus(2);
      addPointsResponse.setMessage("pointList参数错误");
      paramOnTrackListener.onAddPointsCallback(addPointsResponse);
      return;
    } 
    StringBuffer stringBuffer = new StringBuffer();
    if (bt.a(map, stringBuffer)) {
      if (!TextUtils.isEmpty(stringBuffer))
        treeMap.put("point_list", stringBuffer.toString()); 
      a.a((BaseRequest)paramAddPointsRequest, 2, "track/addpoints", a.c.b, 5, av.a((TreeMap)treeMap, paramAddPointsRequest.getServiceId(), a.c.b), paramOnTrackListener);
      treeMap.clear();
      return;
    } 
    addPointsResponse.setStatus(2);
    addPointsResponse.setMessage("pointList参数错误");
    paramOnTrackListener.onAddPointsCallback(addPointsResponse);
  }
  
  protected static void a(DistanceRequest paramDistanceRequest, OnTrackListener paramOnTrackListener) {
    TreeMap<Object, Object> treeMap = new TreeMap<>();
    a((BaseRequest)paramDistanceRequest, "track/getdistance", 2, paramDistanceRequest.getServiceId(), paramDistanceRequest.getEntityName(), paramDistanceRequest.getStartTime(), paramDistanceRequest.getEndTime(), paramDistanceRequest.isProcessed(), paramDistanceRequest.getProcessOption(), paramDistanceRequest.getSupplementMode(), null, null, 0, 0, paramDistanceRequest.getLowSpeedThreshold(), null, null, (TreeMap)treeMap, paramOnTrackListener);
    treeMap.clear();
  }
  
  protected static void a(HistoryTrackRequest paramHistoryTrackRequest, OnTrackListener paramOnTrackListener) {
    TreeMap<Object, Object> treeMap = new TreeMap<>();
    a((BaseRequest)paramHistoryTrackRequest, "track/gettrack", 1, paramHistoryTrackRequest.getServiceId(), paramHistoryTrackRequest.getEntityName(), paramHistoryTrackRequest.getStartTime(), paramHistoryTrackRequest.getEndTime(), paramHistoryTrackRequest.isProcessed(), paramHistoryTrackRequest.getProcessOption(), paramHistoryTrackRequest.getSupplementMode(), paramHistoryTrackRequest.getCoordTypeOutput(), paramHistoryTrackRequest.getSortType(), paramHistoryTrackRequest.getPageSize(), paramHistoryTrackRequest.getPageIndex(), paramHistoryTrackRequest.getLowSpeedThreshold(), paramHistoryTrackRequest.getSupplementContent(), paramHistoryTrackRequest.getExtensions(), (TreeMap)treeMap, paramOnTrackListener);
    treeMap.clear();
  }
  
  protected static void a(LatestPointRequest paramLatestPointRequest, OnTrackListener paramOnTrackListener) {
    TreeMap<Object, Object> treeMap = new TreeMap<>();
    a((BaseRequest)paramLatestPointRequest, "track/getlatestpoint", 3, paramLatestPointRequest.getServiceId(), paramLatestPointRequest.getEntityName(), 0L, 0L, false, paramLatestPointRequest.getProcessOption(), null, paramLatestPointRequest.getCoordTypeOutput(), null, 0, 0, 0.0D, null, null, (TreeMap)treeMap, paramOnTrackListener);
    treeMap.clear();
  }
  
  private static void a(BaseRequest paramBaseRequest, String paramString1, int paramInt1, long paramLong1, String paramString2, long paramLong2, long paramLong3, boolean paramBoolean, ProcessOption paramProcessOption, SupplementMode paramSupplementMode, CoordType paramCoordType, SortType paramSortType, int paramInt2, int paramInt3, double paramDouble, SupplementContent paramSupplementContent, Extensions paramExtensions, TreeMap<String, String> paramTreeMap, OnTrackListener paramOnTrackListener) {
    if (!TextUtils.isEmpty(paramString2))
      paramTreeMap.put("entity_name", paramString2); 
    if (paramLong2 > 0L)
      paramTreeMap.put("start_time", String.valueOf(paramLong2)); 
    if (paramLong3 > 0L)
      paramTreeMap.put("end_time", String.valueOf(paramLong3)); 
    if (paramBoolean) {
      paramString2 = "1";
    } else {
      paramString2 = "0";
    } 
    paramTreeMap.put("is_processed", paramString2);
    if (paramSupplementMode != null)
      paramTreeMap.put("supplement_mode", paramSupplementMode.name()); 
    av.a(paramProcessOption, paramTreeMap);
    if (paramCoordType != null)
      paramTreeMap.put("coord_type_output", paramCoordType.name()); 
    if (paramSortType != null)
      paramTreeMap.put("sort_type", paramSortType.name()); 
    if (paramInt2 > 0)
      paramTreeMap.put("page_size", String.valueOf(paramInt2)); 
    if (paramInt3 > 0)
      paramTreeMap.put("page_index", String.valueOf(paramInt3)); 
    if (paramDouble > 0.0D)
      paramTreeMap.put("low_speed_threshold", String.valueOf(paramDouble)); 
    if (paramSupplementContent != null)
      paramTreeMap.put("supplement_content", paramSupplementContent.name()); 
    if (paramExtensions != null)
      paramTreeMap.put("extensions", paramExtensions.name()); 
    a.a(paramBaseRequest, 2, paramString1, a.c.a, paramInt1, av.a(paramTreeMap, paramLong1, a.c.a), paramOnTrackListener);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\bo.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */