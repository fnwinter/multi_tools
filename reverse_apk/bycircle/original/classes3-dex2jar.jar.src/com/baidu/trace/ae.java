package com.baidu.trace;

import android.content.Context;
import android.os.Handler;
import android.text.TextUtils;
import com.baidu.trace.api.fence.AddMonitoredPersonRequest;
import com.baidu.trace.api.fence.AddMonitoredPersonResponse;
import com.baidu.trace.api.fence.CircleFence;
import com.baidu.trace.api.fence.CreateFenceRequest;
import com.baidu.trace.api.fence.CreateFenceResponse;
import com.baidu.trace.api.fence.DeleteFenceRequest;
import com.baidu.trace.api.fence.DeleteFenceResponse;
import com.baidu.trace.api.fence.DeleteMonitoredPersonRequest;
import com.baidu.trace.api.fence.DeleteMonitoredPersonResponse;
import com.baidu.trace.api.fence.DistrictFence;
import com.baidu.trace.api.fence.Fence;
import com.baidu.trace.api.fence.FenceAlarmInfo;
import com.baidu.trace.api.fence.FenceInfo;
import com.baidu.trace.api.fence.FenceListRequest;
import com.baidu.trace.api.fence.FenceListResponse;
import com.baidu.trace.api.fence.FenceShape;
import com.baidu.trace.api.fence.FenceType;
import com.baidu.trace.api.fence.HistoryAlarmRequest;
import com.baidu.trace.api.fence.HistoryAlarmResponse;
import com.baidu.trace.api.fence.ListMonitoredPersonRequest;
import com.baidu.trace.api.fence.ListMonitoredPersonResponse;
import com.baidu.trace.api.fence.MonitoredStatusByLocationRequest;
import com.baidu.trace.api.fence.MonitoredStatusInfo;
import com.baidu.trace.api.fence.MonitoredStatusRequest;
import com.baidu.trace.api.fence.MonitoredStatusResponse;
import com.baidu.trace.api.fence.OnFenceListener;
import com.baidu.trace.api.fence.PolygonFence;
import com.baidu.trace.api.fence.PolylineFence;
import com.baidu.trace.api.fence.UpdateFenceRequest;
import com.baidu.trace.api.fence.UpdateFenceResponse;
import com.baidu.trace.b.a;
import com.baidu.trace.b.g;
import com.baidu.trace.model.BaseRequest;
import com.baidu.trace.model.BaseResponse;
import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LatLng;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.List;
import java.util.TreeMap;
import org.json.JSONException;

public class ae {
  public byte a;
  
  public byte b;
  
  public byte c;
  
  public byte d;
  
  public byte e;
  
  public byte f;
  
  public byte g;
  
  public byte h;
  
  public byte i;
  
  public byte j;
  
  public byte k;
  
  private static String a(Context paramContext, Handler paramHandler, int paramInt, Fence paramFence, OnFenceListener paramOnFenceListener) {
    String str1;
    String str2 = "创建本地围栏失败";
    CreateFenceResponse createFenceResponse = new CreateFenceResponse(paramInt, 0, "成功", FenceType.local);
    if (paramFence == null) {
      createFenceResponse.setStatus(2);
      str1 = "fence参数错误";
    } else {
      CircleFence circleFence = (CircleFence)paramFence;
      createFenceResponse.setFenceName(circleFence.getFenceName());
      createFenceResponse.setFenceShape(FenceShape.circle);
      if (g.a(circleFence.getCenter())) {
        if (circleFence.getCoordType() != null && CoordType.bd09ll != circleFence.getCoordType()) {
          if (CoordType.wgs84 == circleFence.getCoordType()) {
            double[] arrayOfDouble = TraceJniInterface.wgsToBaidu((circleFence.getCenter()).latitude, (circleFence.getCenter()).longitude);
          } else if (CoordType.gcj02 == circleFence.getCoordType()) {
            double[] arrayOfDouble = TraceJniInterface.gcjToBaidu((circleFence.getCenter()).latitude, (circleFence.getCenter()).longitude);
          } else {
            paramFence = null;
          } 
          if (paramFence == null) {
            createFenceResponse.setStatus(2);
            createFenceResponse.setMessage("center参数错误");
          } 
          circleFence.setCenter(new LatLng(paramFence[0], paramFence[1]));
        } 
        circleFence.setCoordType(CoordType.bd09ll);
        if (!am.a(circleFence.getFenceName(), "fenceName", (BaseResponse)createFenceResponse) || !am.a(circleFence.getMonitoredPerson(), "monitoredPerson", (BaseResponse)createFenceResponse) || !am.a(circleFence.getDenoise(), "denoise", (BaseResponse)createFenceResponse) || !am.a(circleFence.getRadius(), "radius", (BaseResponse)createFenceResponse)) {
          am.a(1, paramHandler, (BaseResponse)createFenceResponse, paramOnFenceListener);
          return null;
        } 
        StringBuffer stringBuffer1 = new StringBuffer();
        StringBuffer stringBuffer2 = new StringBuffer();
        try {
          am.a(circleFence, stringBuffer2, stringBuffer1);
          long l = as.a((Context)str1, circleFence.getFenceName(), circleFence.getMonitoredPerson(), circleFence.getCoordType(), circleFence.getDenoise(), FenceShape.circle, stringBuffer1.toString());
          if (-1L != l) {
            circleFence.setFenceId(l);
            createFenceResponse.setFenceId(l);
            am.a(1, paramHandler, (BaseResponse)createFenceResponse, paramOnFenceListener);
            return stringBuffer2.toString();
          } 
          createFenceResponse.setStatus(15001);
          str1 = str2;
          createFenceResponse.setMessage(str1);
        } catch (JSONException jSONException) {}
        am.a(1, paramHandler, (BaseResponse)createFenceResponse, paramOnFenceListener);
        return null;
      } 
      createFenceResponse.setStatus(2);
      createFenceResponse.setMessage("center参数错误");
    } 
    createFenceResponse.setMessage((String)jSONException);
  }
  
  private static String a(Context paramContext, Handler paramHandler, UpdateFenceRequest paramUpdateFenceRequest, OnFenceListener paramOnFenceListener) {
    String str;
    UpdateFenceResponse updateFenceResponse = new UpdateFenceResponse(paramUpdateFenceRequest.getTag(), 0, "成功", FenceType.local);
    if (paramUpdateFenceRequest.getFence() == null) {
      updateFenceResponse.setStatus(2);
      str = "fence参数错误";
      updateFenceResponse.setMessage(str);
      am.a(2, paramHandler, (BaseResponse)updateFenceResponse, paramOnFenceListener);
      return null;
    } 
    long l = paramUpdateFenceRequest.getFence().getFenceId();
    CircleFence circleFence1 = as.a((Context)str, l);
    if (circleFence1 == null) {
      updateFenceResponse.setStatus(15000);
      str = "指定fenceId不存在";
      updateFenceResponse.setMessage(str);
      am.a(2, paramHandler, (BaseResponse)updateFenceResponse, paramOnFenceListener);
      return null;
    } 
    CircleFence circleFence2 = (CircleFence)paramUpdateFenceRequest.getFence();
    if (!TextUtils.isEmpty(circleFence2.getFenceName()))
      if (am.a(circleFence2.getFenceName(), "fenceName", (BaseResponse)updateFenceResponse)) {
        circleFence1.setFenceName(circleFence2.getFenceName());
      } else {
        am.a(2, paramHandler, (BaseResponse)updateFenceResponse, paramOnFenceListener);
        return null;
      }  
    if (!TextUtils.isEmpty(circleFence2.getMonitoredPerson()))
      if (am.a(circleFence2.getMonitoredPerson(), "monitoredPerson", (BaseResponse)updateFenceResponse)) {
        circleFence1.setMonitoredPerson(circleFence2.getMonitoredPerson());
      } else {
        am.a(2, paramHandler, (BaseResponse)updateFenceResponse, paramOnFenceListener);
        return null;
      }  
    if (g.a(circleFence2.getCenter())) {
      if (circleFence2.getCoordType() == null || CoordType.bd09ll == circleFence2.getCoordType()) {
        circleFence1.setCenter(circleFence2.getCenter());
      } else {
        if (CoordType.wgs84 == circleFence2.getCoordType()) {
          double[] arrayOfDouble = TraceJniInterface.wgsToBaidu((circleFence2.getCenter()).latitude, (circleFence2.getCenter()).longitude);
        } else if (CoordType.gcj02 == circleFence2.getCoordType()) {
          double[] arrayOfDouble = TraceJniInterface.gcjToBaidu((circleFence2.getCenter()).latitude, (circleFence2.getCenter()).longitude);
        } else {
          paramUpdateFenceRequest = null;
        } 
        if (paramUpdateFenceRequest == null) {
          updateFenceResponse.setStatus(2);
          str = "center参数错误";
          updateFenceResponse.setMessage(str);
          am.a(2, paramHandler, (BaseResponse)updateFenceResponse, paramOnFenceListener);
          return null;
        } 
        circleFence1.setCenter(new LatLng(paramUpdateFenceRequest[0], paramUpdateFenceRequest[1]));
      } 
      circleFence1.setCoordType(CoordType.bd09ll);
    } 
    if (!am.a(circleFence2.getDenoise(), "denoise", (BaseResponse)updateFenceResponse) || !am.a(circleFence2.getRadius(), "radius", (BaseResponse)updateFenceResponse)) {
      am.a(2, paramHandler, (BaseResponse)updateFenceResponse, paramOnFenceListener);
      return null;
    } 
    if (circleFence2.getDenoise() > 0)
      circleFence1.setDenoise(circleFence2.getDenoise()); 
    if (circleFence2.getRadius() > 0.0D)
      circleFence1.setRadius(circleFence2.getRadius()); 
    StringBuffer stringBuffer2 = new StringBuffer();
    StringBuffer stringBuffer1 = new StringBuffer();
    try {
      am.a(circleFence1, stringBuffer1, stringBuffer2);
      if (as.a((Context)str, l, circleFence1.getFenceName(), circleFence1.getMonitoredPerson(), circleFence1.getCoordType(), circleFence1.getDenoise(), FenceShape.circle, stringBuffer2.toString())) {
        updateFenceResponse.setFenceName(circleFence1.getFenceName());
        updateFenceResponse.setFenceId(l);
        am.a(2, paramHandler, (BaseResponse)updateFenceResponse, paramOnFenceListener);
        return stringBuffer1.toString();
      } 
      updateFenceResponse.setStatus(15002);
      updateFenceResponse.setMessage("更新本地围栏失败");
      am.a(2, paramHandler, (BaseResponse)updateFenceResponse, paramOnFenceListener);
      return null;
    } catch (JSONException jSONException) {
      updateFenceResponse.setStatus(15002);
      updateFenceResponse.setMessage("更新本地围栏失败");
      updateFenceResponse.setFenceId(l);
      am.a(2, paramHandler, (BaseResponse)updateFenceResponse, paramOnFenceListener);
      return null;
    } 
  }
  
  private static void a(long paramLong, String paramString1, String paramString2, String paramString3, LatLng paramLatLng, double paramDouble, List<LatLng> paramList, int paramInt1, CoordType paramCoordType, int paramInt2, TreeMap<String, String> paramTreeMap) {
    if (paramLong > 0L)
      paramTreeMap.put("fence_id", String.valueOf(paramLong)); 
    if (!TextUtils.isEmpty(paramString1))
      try {
        paramTreeMap.put("fence_name", URLEncoder.encode(paramString1, "UTF-8"));
      } catch (Exception exception) {
        paramTreeMap.put("fence_name", paramString1);
      }  
    if (!TextUtils.isEmpty(paramString2))
      try {
        paramTreeMap.put("monitored_person", URLEncoder.encode(paramString2, "UTF-8"));
      } catch (Exception exception) {
        paramTreeMap.put("monitored_person", paramString2);
      }  
    if (paramLatLng != null) {
      paramTreeMap.put("longitude", String.valueOf(paramLatLng.longitude));
      paramTreeMap.put("latitude", String.valueOf(paramLatLng.latitude));
    } 
    if (paramDouble > 0.0D)
      paramTreeMap.put("radius", String.valueOf(paramDouble)); 
    if (paramList != null)
      paramTreeMap.put("vertexes", String.valueOf(am.b(paramList))); 
    if (paramInt1 > 0)
      paramTreeMap.put("offset", String.valueOf(paramInt1)); 
    if (paramCoordType != null)
      paramTreeMap.put("coord_type", paramCoordType.name()); 
    if (paramInt2 >= 0)
      paramTreeMap.put("denoise", String.valueOf(paramInt2)); 
    if (!TextUtils.isEmpty(paramString3))
      try {
        paramTreeMap.put("keyword", URLEncoder.encode(paramString3, "UTF-8"));
        return;
      } catch (Exception exception) {
        paramTreeMap.put("keyword", paramString3);
      }  
  }
  
  protected static void a(Context paramContext, Handler paramHandler, FenceListRequest paramFenceListRequest, OnFenceListener paramOnFenceListener) {
    TreeMap<Object, Object> treeMap;
    if (FenceType.server == paramFenceListRequest.getFenceType()) {
      treeMap = new TreeMap<>();
      if (!TextUtils.isEmpty(paramFenceListRequest.getMonitoredPerson()))
        try {
          treeMap.put("monitored_person", URLEncoder.encode(paramFenceListRequest.getMonitoredPerson(), "UTF-8"));
        } catch (Exception exception) {
          treeMap.put("monitored_person", paramFenceListRequest.getMonitoredPerson());
        }  
      if (paramFenceListRequest.getFenceIds() != null && !paramFenceListRequest.getFenceIds().isEmpty())
        treeMap.put("fence_ids", am.a(paramFenceListRequest.getFenceIds())); 
      if (paramFenceListRequest.getCoordTypeOutput() != null)
        treeMap.put("coord_type_output", paramFenceListRequest.getCoordTypeOutput().name()); 
      if (paramFenceListRequest.getPageIndex() > 0)
        treeMap.put("page_index", String.valueOf(paramFenceListRequest.getPageIndex())); 
      if (paramFenceListRequest.getPageSize() > 0)
        treeMap.put("page_size", String.valueOf(paramFenceListRequest.getPageSize())); 
      a.a((BaseRequest)paramFenceListRequest, 0, "fence/list", a.c.a, 4, av.a((TreeMap)treeMap, paramFenceListRequest.getServiceId(), a.c.a), paramOnFenceListener);
      treeMap.clear();
      return;
    } 
    if (a.a == null)
      return; 
    a.a.execute(new ai((Context)exception, (Handler)treeMap, paramFenceListRequest, paramOnFenceListener));
  }
  
  protected static void a(Context paramContext, Handler paramHandler, HistoryAlarmRequest paramHistoryAlarmRequest, OnFenceListener paramOnFenceListener) {
    TreeMap<Object, Object> treeMap;
    if (FenceType.server == paramHistoryAlarmRequest.getFenceType()) {
      treeMap = new TreeMap<>();
      if (!TextUtils.isEmpty(paramHistoryAlarmRequest.getMonitoredPerson()))
        try {
          treeMap.put("monitored_person", URLEncoder.encode(paramHistoryAlarmRequest.getMonitoredPerson(), "UTF-8"));
        } catch (Exception exception) {
          treeMap.put("monitored_person", paramHistoryAlarmRequest.getMonitoredPerson());
        }  
      if (paramHistoryAlarmRequest.getStartTime() > 0L)
        treeMap.put("start_time", String.valueOf(paramHistoryAlarmRequest.getStartTime())); 
      if (paramHistoryAlarmRequest.getEndTime() > 0L)
        treeMap.put("end_time", String.valueOf(paramHistoryAlarmRequest.getEndTime())); 
      if (paramHistoryAlarmRequest.getFenceIds() != null && !paramHistoryAlarmRequest.getFenceIds().isEmpty())
        treeMap.put("fence_ids", am.a(paramHistoryAlarmRequest.getFenceIds())); 
      if (paramHistoryAlarmRequest.getCoordTypeOutput() != null)
        treeMap.put("coord_type_output", paramHistoryAlarmRequest.getCoordTypeOutput().name()); 
      a.a((BaseRequest)paramHistoryAlarmRequest, 0, "fence/historyalarm", a.c.a, 7, av.a((TreeMap)treeMap, paramHistoryAlarmRequest.getServiceId(), a.c.a), paramOnFenceListener);
      treeMap.clear();
      return;
    } 
    if (a.a == null)
      return; 
    a.a.execute(new al((Context)exception, (Handler)treeMap, paramHistoryAlarmRequest, paramOnFenceListener));
  }
  
  protected static void a(Context paramContext, Handler paramHandler, MonitoredStatusByLocationRequest paramMonitoredStatusByLocationRequest, OnFenceListener paramOnFenceListener) {
    TreeMap<Object, Object> treeMap;
    if (FenceType.server == paramMonitoredStatusByLocationRequest.getFenceType()) {
      treeMap = new TreeMap<>();
      if (!TextUtils.isEmpty(paramMonitoredStatusByLocationRequest.getMonitoredPerson()))
        try {
          treeMap.put("monitored_person", URLEncoder.encode(paramMonitoredStatusByLocationRequest.getMonitoredPerson(), "UTF-8"));
        } catch (Exception exception) {
          treeMap.put("monitored_person", paramMonitoredStatusByLocationRequest.getMonitoredPerson());
        }  
      if (paramMonitoredStatusByLocationRequest.getFenceIds() != null && !paramMonitoredStatusByLocationRequest.getFenceIds().isEmpty())
        treeMap.put("fence_ids", am.a(paramMonitoredStatusByLocationRequest.getFenceIds())); 
      if (paramMonitoredStatusByLocationRequest.getLatLng() != null) {
        treeMap.put("longitude", String.valueOf((paramMonitoredStatusByLocationRequest.getLatLng()).longitude));
        treeMap.put("latitude", String.valueOf((paramMonitoredStatusByLocationRequest.getLatLng()).latitude));
      } 
      if (paramMonitoredStatusByLocationRequest.getCoordType() != null)
        treeMap.put("coord_type", String.valueOf(paramMonitoredStatusByLocationRequest.getCoordType().name())); 
      if (paramMonitoredStatusByLocationRequest.getPageIndex() > 0)
        treeMap.put("page_index", String.valueOf(paramMonitoredStatusByLocationRequest.getPageIndex())); 
      if (paramMonitoredStatusByLocationRequest.getPageSize() > 0)
        treeMap.put("page_size", String.valueOf(paramMonitoredStatusByLocationRequest.getPageSize())); 
      a.a((BaseRequest)paramMonitoredStatusByLocationRequest, 0, "fence/querystatusbylocation", a.c.a, 6, av.a((TreeMap)treeMap, paramMonitoredStatusByLocationRequest.getServiceId(), a.c.a), paramOnFenceListener);
      treeMap.clear();
      return;
    } 
    if (a.a == null)
      return; 
    a.a.execute(new ak((Context)treeMap, (Handler)exception, paramMonitoredStatusByLocationRequest, paramOnFenceListener));
  }
  
  protected static void a(Context paramContext, Handler paramHandler, MonitoredStatusRequest paramMonitoredStatusRequest, OnFenceListener paramOnFenceListener) {
    TreeMap<Object, Object> treeMap;
    if (FenceType.server == paramMonitoredStatusRequest.getFenceType()) {
      treeMap = new TreeMap<>();
      if (!TextUtils.isEmpty(paramMonitoredStatusRequest.getMonitoredPerson()))
        try {
          treeMap.put("monitored_person", URLEncoder.encode(paramMonitoredStatusRequest.getMonitoredPerson(), "UTF-8"));
        } catch (Exception exception) {
          treeMap.put("monitored_person", paramMonitoredStatusRequest.getMonitoredPerson());
        }  
      if (paramMonitoredStatusRequest.getFenceIds() != null && !paramMonitoredStatusRequest.getFenceIds().isEmpty())
        treeMap.put("fence_ids", am.a(paramMonitoredStatusRequest.getFenceIds())); 
      if (paramMonitoredStatusRequest.getPageIndex() > 0)
        treeMap.put("page_index", String.valueOf(paramMonitoredStatusRequest.getPageIndex())); 
      if (paramMonitoredStatusRequest.getPageSize() > 0)
        treeMap.put("page_size", String.valueOf(paramMonitoredStatusRequest.getPageSize())); 
      a.a((BaseRequest)paramMonitoredStatusRequest, 0, "fence/querystatus", a.c.a, 5, av.a((TreeMap)treeMap, paramMonitoredStatusRequest.getServiceId(), a.c.a), paramOnFenceListener);
      treeMap.clear();
      return;
    } 
    if (a.a == null)
      return; 
    a.a.execute(new aj((Context)treeMap, (Handler)exception, paramMonitoredStatusRequest, paramOnFenceListener));
  }
  
  protected static void a(Context paramContext, IService paramIService, Handler paramHandler, CreateFenceRequest paramCreateFenceRequest, OnFenceListener paramOnFenceListener) {
    DistrictFence districtFence;
    if (FenceType.server == paramCreateFenceRequest.getFence().getFenceType()) {
      CircleFence circleFence;
      PolygonFence polygonFence;
      PolylineFence polylineFence;
      Fence fence = paramCreateFenceRequest.getFence();
      if (fence instanceof CircleFence) {
        circleFence = (CircleFence)fence;
        a((BaseRequest)paramCreateFenceRequest, 1, FenceShape.circle, 0L, circleFence.getFenceName(), circleFence.getMonitoredPerson(), null, circleFence.getCenter(), circleFence.getRadius(), null, 0, circleFence.getCoordType(), circleFence.getDenoise(), paramOnFenceListener);
        return;
      } 
      if (circleFence instanceof PolygonFence) {
        polygonFence = (PolygonFence)circleFence;
        a((BaseRequest)paramCreateFenceRequest, 1, FenceShape.polygon, 0L, polygonFence.getFenceName(), polygonFence.getMonitoredPerson(), null, null, 0.0D, polygonFence.getVertexes(), 0, polygonFence.getCoordType(), polygonFence.getDenoise(), paramOnFenceListener);
        return;
      } 
      if (polygonFence instanceof PolylineFence) {
        polylineFence = (PolylineFence)polygonFence;
        a((BaseRequest)paramCreateFenceRequest, 1, FenceShape.polyline, 0L, polylineFence.getFenceName(), polylineFence.getMonitoredPerson(), null, null, 0.0D, polylineFence.getVertexes(), polylineFence.getOffset(), polylineFence.getCoordType(), polylineFence.getDenoise(), paramOnFenceListener);
        return;
      } 
      if (polylineFence instanceof DistrictFence) {
        districtFence = (DistrictFence)polylineFence;
        a((BaseRequest)paramCreateFenceRequest, 1, FenceShape.district, 0L, districtFence.getFenceName(), districtFence.getMonitoredPerson(), districtFence.getKeyword(), null, 0.0D, null, 0, null, districtFence.getDenoise(), paramOnFenceListener);
      } 
      return;
    } 
    if (a.a == null)
      return; 
    a.a.execute(new af((Context)districtFence, paramHandler, paramCreateFenceRequest, paramOnFenceListener, paramIService));
  }
  
  protected static void a(Context paramContext, IService paramIService, Handler paramHandler, DeleteFenceRequest paramDeleteFenceRequest, OnFenceListener paramOnFenceListener) {
    TreeMap<Object, Object> treeMap;
    if (FenceType.server == paramDeleteFenceRequest.getFenceType()) {
      treeMap = new TreeMap<>();
      if (paramDeleteFenceRequest.getFenceIds() != null && !paramDeleteFenceRequest.getFenceIds().isEmpty())
        treeMap.put("fence_ids", am.a(paramDeleteFenceRequest.getFenceIds())); 
      if (!TextUtils.isEmpty(paramDeleteFenceRequest.getMonitoredPerson()))
        try {
          treeMap.put("monitored_person", URLEncoder.encode(paramDeleteFenceRequest.getMonitoredPerson(), "UTF-8"));
        } catch (Exception exception) {
          treeMap.put("monitored_person", paramDeleteFenceRequest.getMonitoredPerson());
        }  
      a.a((BaseRequest)paramDeleteFenceRequest, 0, "fence/delete", a.c.b, 3, av.a((TreeMap)treeMap, paramDeleteFenceRequest.getServiceId(), a.c.b), paramOnFenceListener);
      treeMap.clear();
      return;
    } 
    if (a.a == null)
      return; 
    a.a.execute(new ah((Context)treeMap, paramHandler, paramDeleteFenceRequest, paramOnFenceListener, (IService)exception));
  }
  
  protected static void a(Context paramContext, IService paramIService, Handler paramHandler, UpdateFenceRequest paramUpdateFenceRequest, OnFenceListener paramOnFenceListener) {
    DistrictFence districtFence;
    if (FenceType.server == paramUpdateFenceRequest.getFence().getFenceType()) {
      CircleFence circleFence;
      PolygonFence polygonFence;
      PolylineFence polylineFence;
      Fence fence = paramUpdateFenceRequest.getFence();
      if (fence instanceof CircleFence) {
        circleFence = (CircleFence)fence;
        if (FenceType.server == circleFence.getFenceType())
          a((BaseRequest)paramUpdateFenceRequest, 2, FenceShape.circle, circleFence.getFenceId(), circleFence.getFenceName(), circleFence.getMonitoredPerson(), null, circleFence.getCenter(), circleFence.getRadius(), null, 0, circleFence.getCoordType(), circleFence.getDenoise(), paramOnFenceListener); 
        return;
      } 
      if (circleFence instanceof PolygonFence) {
        polygonFence = (PolygonFence)circleFence;
        a((BaseRequest)paramUpdateFenceRequest, 2, FenceShape.polygon, polygonFence.getFenceId(), polygonFence.getFenceName(), polygonFence.getMonitoredPerson(), null, null, 0.0D, polygonFence.getVertexes(), 0, polygonFence.getCoordType(), polygonFence.getDenoise(), paramOnFenceListener);
        return;
      } 
      if (polygonFence instanceof PolylineFence) {
        polylineFence = (PolylineFence)polygonFence;
        a((BaseRequest)paramUpdateFenceRequest, 2, FenceShape.polyline, polylineFence.getFenceId(), polylineFence.getFenceName(), polylineFence.getMonitoredPerson(), null, null, 0.0D, polylineFence.getVertexes(), polylineFence.getOffset(), polylineFence.getCoordType(), polylineFence.getDenoise(), paramOnFenceListener);
        return;
      } 
      if (polylineFence instanceof DistrictFence) {
        districtFence = (DistrictFence)polylineFence;
        a((BaseRequest)paramUpdateFenceRequest, 2, FenceShape.district, districtFence.getFenceId(), districtFence.getFenceName(), districtFence.getMonitoredPerson(), districtFence.getKeyword(), null, 0.0D, null, 0, null, districtFence.getDenoise(), paramOnFenceListener);
      } 
      return;
    } 
    if (a.a == null)
      return; 
    a.a.execute(new ag((Context)districtFence, paramHandler, paramUpdateFenceRequest, paramOnFenceListener, paramIService));
  }
  
  protected static void a(AddMonitoredPersonRequest paramAddMonitoredPersonRequest, OnFenceListener paramOnFenceListener) {
    if (FenceType.server != paramAddMonitoredPersonRequest.getFenceType()) {
      paramOnFenceListener.onAddMonitoredPersonCallback(new AddMonitoredPersonResponse(paramAddMonitoredPersonRequest.tag, 2, "只支持服务端围栏", FenceType.server));
      return;
    } 
    TreeMap<Object, Object> treeMap = new TreeMap<>();
    treeMap.put("fence_id", String.valueOf(paramAddMonitoredPersonRequest.getFenceId()));
    if (TextUtils.isEmpty(paramAddMonitoredPersonRequest.getMonitoredPerson())) {
      paramOnFenceListener.onAddMonitoredPersonCallback(new AddMonitoredPersonResponse(paramAddMonitoredPersonRequest.tag, 2, "monitoredPerson参数为null", FenceType.server));
      return;
    } 
    try {
      treeMap.put("monitored_person", URLEncoder.encode(paramAddMonitoredPersonRequest.getMonitoredPerson(), "UTF-8"));
    } catch (Exception exception) {
      treeMap.put("monitored_person", paramAddMonitoredPersonRequest.getMonitoredPerson());
    } 
    a.a((BaseRequest)paramAddMonitoredPersonRequest, 0, "fence/addmonitoredperson", a.c.b, 8, av.a((TreeMap)treeMap, paramAddMonitoredPersonRequest.getServiceId(), a.c.b), paramOnFenceListener);
    treeMap.clear();
  }
  
  protected static void a(DeleteMonitoredPersonRequest paramDeleteMonitoredPersonRequest, OnFenceListener paramOnFenceListener) {
    if (FenceType.server != paramDeleteMonitoredPersonRequest.getFenceType()) {
      paramOnFenceListener.onDeleteMonitoredPersonCallback(new DeleteMonitoredPersonResponse(paramDeleteMonitoredPersonRequest.tag, 2, "只支持服务端围栏", FenceType.server));
      return;
    } 
    TreeMap<Object, Object> treeMap = new TreeMap<>();
    treeMap.put("fence_id", String.valueOf(paramDeleteMonitoredPersonRequest.getFenceId()));
    if (TextUtils.isEmpty(paramDeleteMonitoredPersonRequest.getMonitoredPerson())) {
      paramOnFenceListener.onDeleteMonitoredPersonCallback(new DeleteMonitoredPersonResponse(paramDeleteMonitoredPersonRequest.tag, 2, "monitoredPerson参数为null", FenceType.server));
      return;
    } 
    try {
      treeMap.put("monitored_person", URLEncoder.encode(paramDeleteMonitoredPersonRequest.getMonitoredPerson(), "UTF-8"));
    } catch (Exception exception) {
      treeMap.put("monitored_person", paramDeleteMonitoredPersonRequest.getMonitoredPerson());
    } 
    a.a((BaseRequest)paramDeleteMonitoredPersonRequest, 0, "fence/deletemonitoredperson", a.c.b, 9, av.a((TreeMap)treeMap, paramDeleteMonitoredPersonRequest.getServiceId(), a.c.b), paramOnFenceListener);
    treeMap.clear();
  }
  
  protected static void a(ListMonitoredPersonRequest paramListMonitoredPersonRequest, OnFenceListener paramOnFenceListener) {
    if (FenceType.server != paramListMonitoredPersonRequest.getFenceType()) {
      paramOnFenceListener.onListMonitoredPersonCallback(new ListMonitoredPersonResponse(paramListMonitoredPersonRequest.tag, 2, "只支持服务端围栏", 0, 0, null, FenceType.server));
      return;
    } 
    TreeMap<Object, Object> treeMap = new TreeMap<>();
    treeMap.put("fence_id", String.valueOf(paramListMonitoredPersonRequest.getFenceId()));
    if (paramListMonitoredPersonRequest.getPageIndex() > 0)
      treeMap.put("page_index", String.valueOf(paramListMonitoredPersonRequest.getPageIndex())); 
    if (paramListMonitoredPersonRequest.getPageSize() > 0)
      treeMap.put("page_size", String.valueOf(paramListMonitoredPersonRequest.getPageSize())); 
    a.a((BaseRequest)paramListMonitoredPersonRequest, 0, "fence/listmonitoredperson", a.c.a, 10, av.a((TreeMap)treeMap, paramListMonitoredPersonRequest.getServiceId(), a.c.a), paramOnFenceListener);
    treeMap.clear();
  }
  
  private static void a(BaseRequest paramBaseRequest, int paramInt1, FenceShape paramFenceShape, long paramLong, String paramString1, String paramString2, String paramString3, LatLng paramLatLng, double paramDouble, List<LatLng> paramList, int paramInt2, CoordType paramCoordType, int paramInt3, OnFenceListener paramOnFenceListener) {
    // Byte code:
    //   0: new java/util/TreeMap
    //   3: dup
    //   4: invokespecial <init> : ()V
    //   7: astore #16
    //   9: lload_3
    //   10: aload #5
    //   12: aload #6
    //   14: aload #7
    //   16: aload #8
    //   18: dload #9
    //   20: aload #11
    //   22: iload #12
    //   24: aload #13
    //   26: iload #14
    //   28: aload #16
    //   30: invokestatic a : (JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;DLjava/util/List;ILcom/baidu/trace/model/CoordType;ILjava/util/TreeMap;)V
    //   33: iconst_1
    //   34: iload_1
    //   35: if_icmpne -> 94
    //   38: getstatic com/baidu/trace/api/fence/FenceShape.circle : Lcom/baidu/trace/api/fence/FenceShape;
    //   41: aload_2
    //   42: if_acmpne -> 52
    //   45: ldc_w 'createcirclefence'
    //   48: astore_2
    //   49: goto -> 159
    //   52: getstatic com/baidu/trace/api/fence/FenceShape.polygon : Lcom/baidu/trace/api/fence/FenceShape;
    //   55: aload_2
    //   56: if_acmpne -> 66
    //   59: ldc_w 'createpolygonfence'
    //   62: astore_2
    //   63: goto -> 159
    //   66: getstatic com/baidu/trace/api/fence/FenceShape.polyline : Lcom/baidu/trace/api/fence/FenceShape;
    //   69: aload_2
    //   70: if_acmpne -> 80
    //   73: ldc_w 'createpolylinefence'
    //   76: astore_2
    //   77: goto -> 159
    //   80: getstatic com/baidu/trace/api/fence/FenceShape.district : Lcom/baidu/trace/api/fence/FenceShape;
    //   83: aload_2
    //   84: if_acmpne -> 155
    //   87: ldc_w 'createdistrictfence'
    //   90: astore_2
    //   91: goto -> 159
    //   94: iconst_2
    //   95: iload_1
    //   96: if_icmpne -> 155
    //   99: getstatic com/baidu/trace/api/fence/FenceShape.circle : Lcom/baidu/trace/api/fence/FenceShape;
    //   102: aload_2
    //   103: if_acmpne -> 113
    //   106: ldc_w 'updatecirclefence'
    //   109: astore_2
    //   110: goto -> 159
    //   113: getstatic com/baidu/trace/api/fence/FenceShape.polygon : Lcom/baidu/trace/api/fence/FenceShape;
    //   116: aload_2
    //   117: if_acmpne -> 127
    //   120: ldc_w 'updatepolygonfence'
    //   123: astore_2
    //   124: goto -> 159
    //   127: getstatic com/baidu/trace/api/fence/FenceShape.polyline : Lcom/baidu/trace/api/fence/FenceShape;
    //   130: aload_2
    //   131: if_acmpne -> 141
    //   134: ldc_w 'updatepolylinefence'
    //   137: astore_2
    //   138: goto -> 159
    //   141: getstatic com/baidu/trace/api/fence/FenceShape.district : Lcom/baidu/trace/api/fence/FenceShape;
    //   144: aload_2
    //   145: if_acmpne -> 155
    //   148: ldc_w 'updatedistrictfence'
    //   151: astore_2
    //   152: goto -> 159
    //   155: ldc_w ''
    //   158: astore_2
    //   159: aload #16
    //   161: invokevirtual isEmpty : ()Z
    //   164: ifne -> 197
    //   167: aload_0
    //   168: iconst_0
    //   169: ldc_w 'fence/'
    //   172: aload_2
    //   173: invokevirtual concat : (Ljava/lang/String;)Ljava/lang/String;
    //   176: getstatic com/baidu/trace/b/a$c.b : Lcom/baidu/trace/b/a$c;
    //   179: iload_1
    //   180: aload #16
    //   182: aload_0
    //   183: invokevirtual getServiceId : ()J
    //   186: getstatic com/baidu/trace/b/a$c.b : Lcom/baidu/trace/b/a$c;
    //   189: invokestatic a : (Ljava/util/TreeMap;JLcom/baidu/trace/b/a$c;)Ljava/lang/String;
    //   192: aload #15
    //   194: invokestatic a : (Lcom/baidu/trace/model/BaseRequest;ILjava/lang/String;Lcom/baidu/trace/b/a$c;ILjava/lang/String;Ljava/lang/Object;)V
    //   197: aload #16
    //   199: invokevirtual clear : ()V
    //   202: return
  }
  
  private static boolean a(Context paramContext, Handler paramHandler, DeleteFenceRequest paramDeleteFenceRequest, StringBuffer paramStringBuffer, OnFenceListener paramOnFenceListener) {
    DeleteFenceResponse deleteFenceResponse = new DeleteFenceResponse(paramDeleteFenceRequest.getTag(), 0, "成功", null, FenceType.local);
    ArrayList<Long> arrayList = new ArrayList();
    String str = paramDeleteFenceRequest.getMonitoredPerson();
    if (paramDeleteFenceRequest.getFenceIds() != null) {
      ArrayList arrayList1 = new ArrayList();
      arrayList1.addAll(paramDeleteFenceRequest.getFenceIds());
      for (Long long_ : arrayList1) {
        if (long_ != null && as.a(paramContext, long_.longValue(), str)) {
          arrayList.add(long_);
          paramStringBuffer.append(String.valueOf(long_)).append(",");
        } 
      } 
      arrayList1.clear();
    } else if (!as.a(paramContext, str)) {
      deleteFenceResponse.setStatus(15003);
      deleteFenceResponse.setMessage("删除本地围栏失败");
      deleteFenceResponse.setFenceIds(arrayList);
      am.a(3, paramHandler, (BaseResponse)deleteFenceResponse, paramOnFenceListener);
      return false;
    } 
    deleteFenceResponse.setFenceIds(arrayList);
    am.a(3, paramHandler, (BaseResponse)deleteFenceResponse, paramOnFenceListener);
    return true;
  }
  
  private static void b(Context paramContext, Handler paramHandler, FenceListRequest paramFenceListRequest, OnFenceListener paramOnFenceListener) {
    FenceListResponse fenceListResponse = new FenceListResponse(paramFenceListRequest.getTag(), 0, "成功", 0, FenceType.local, null, 0);
    ArrayList<FenceInfo> arrayList = new ArrayList();
    as.a(paramContext, paramFenceListRequest.getMonitoredPerson(), paramFenceListRequest.getFenceIds(), arrayList);
    fenceListResponse.setSize(arrayList.size());
    fenceListResponse.setFenceInfos(arrayList);
    am.a(4, paramHandler, (BaseResponse)fenceListResponse, paramOnFenceListener);
  }
  
  private static void b(Context paramContext, Handler paramHandler, HistoryAlarmRequest paramHistoryAlarmRequest, OnFenceListener paramOnFenceListener) {
    HistoryAlarmResponse historyAlarmResponse = new HistoryAlarmResponse(paramHistoryAlarmRequest.getTag(), 0, "成功", 0, 0, FenceType.local, null);
    ArrayList<FenceAlarmInfo> arrayList = new ArrayList();
    as.a(paramContext, paramHistoryAlarmRequest, arrayList);
    historyAlarmResponse.setTotal(arrayList.size());
    historyAlarmResponse.setSize(arrayList.size());
    historyAlarmResponse.setFenceAlarmInfos(arrayList);
    am.a(7, paramHandler, (BaseResponse)historyAlarmResponse, paramOnFenceListener);
  }
  
  private static void b(Context paramContext, Handler paramHandler, MonitoredStatusByLocationRequest paramMonitoredStatusByLocationRequest, OnFenceListener paramOnFenceListener) {
    // Byte code:
    //   0: aload_2
    //   1: invokevirtual getTag : ()I
    //   4: istore #4
    //   6: aload_2
    //   7: invokevirtual getMonitoredPerson : ()Ljava/lang/String;
    //   10: astore #8
    //   12: aload_2
    //   13: invokevirtual getLatLng : ()Lcom/baidu/trace/model/LatLng;
    //   16: astore #7
    //   18: aload_2
    //   19: invokevirtual getCoordType : ()Lcom/baidu/trace/model/CoordType;
    //   22: astore #5
    //   24: new com/baidu/trace/api/fence/MonitoredStatusByLocationResponse
    //   27: dup
    //   28: iload #4
    //   30: iconst_0
    //   31: ldc '成功'
    //   33: getstatic com/baidu/trace/api/fence/FenceType.local : Lcom/baidu/trace/api/fence/FenceType;
    //   36: invokespecial <init> : (IILjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
    //   39: astore #6
    //   41: aload #8
    //   43: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   46: ifeq -> 73
    //   49: aload #6
    //   51: iconst_2
    //   52: invokevirtual setStatus : (I)V
    //   55: aload #6
    //   57: ldc_w 'monitored_person参数错误'
    //   60: invokevirtual setMessage : (Ljava/lang/String;)V
    //   63: bipush #6
    //   65: aload_1
    //   66: aload #6
    //   68: aload_3
    //   69: invokestatic a : (ILandroid/os/Handler;Lcom/baidu/trace/model/BaseResponse;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    //   72: return
    //   73: aload #7
    //   75: invokestatic a : (Lcom/baidu/trace/model/LatLng;)Z
    //   78: ifne -> 98
    //   81: aload #6
    //   83: iconst_2
    //   84: invokevirtual setStatus : (I)V
    //   87: aload #6
    //   89: ldc_w 'location参数错误'
    //   92: invokevirtual setMessage : (Ljava/lang/String;)V
    //   95: goto -> 63
    //   98: aload #5
    //   100: ifnull -> 192
    //   103: getstatic com/baidu/trace/model/CoordType.bd09ll : Lcom/baidu/trace/model/CoordType;
    //   106: aload #5
    //   108: if_acmpeq -> 192
    //   111: getstatic com/baidu/trace/model/CoordType.wgs84 : Lcom/baidu/trace/model/CoordType;
    //   114: aload #5
    //   116: if_acmpne -> 137
    //   119: aload #7
    //   121: getfield latitude : D
    //   124: aload #7
    //   126: getfield longitude : D
    //   129: invokestatic wgsToBaidu : (DD)[D
    //   132: astore #5
    //   134: goto -> 166
    //   137: getstatic com/baidu/trace/model/CoordType.gcj02 : Lcom/baidu/trace/model/CoordType;
    //   140: aload #5
    //   142: if_acmpne -> 163
    //   145: aload #7
    //   147: getfield latitude : D
    //   150: aload #7
    //   152: getfield longitude : D
    //   155: invokestatic gcjToBaidu : (DD)[D
    //   158: astore #5
    //   160: goto -> 166
    //   163: aconst_null
    //   164: astore #5
    //   166: aload #5
    //   168: ifnonnull -> 174
    //   171: goto -> 81
    //   174: aload #7
    //   176: aload #5
    //   178: iconst_0
    //   179: daload
    //   180: putfield latitude : D
    //   183: aload #7
    //   185: aload #5
    //   187: iconst_1
    //   188: daload
    //   189: putfield longitude : D
    //   192: getstatic com/baidu/trace/az.a : Lcom/baidu/trace/ao;
    //   195: ifnonnull -> 209
    //   198: new com/baidu/trace/ao
    //   201: dup
    //   202: aload_0
    //   203: invokespecial <init> : (Landroid/content/Context;)V
    //   206: putstatic com/baidu/trace/az.a : Lcom/baidu/trace/ao;
    //   209: aload_0
    //   210: aconst_null
    //   211: aconst_null
    //   212: invokestatic a : (Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)V
    //   215: getstatic com/baidu/trace/az.a : Lcom/baidu/trace/ao;
    //   218: invokevirtual a : ()Z
    //   221: ifeq -> 234
    //   224: bipush #6
    //   226: aload_1
    //   227: aload #6
    //   229: aload_3
    //   230: invokestatic a : (ILandroid/os/Handler;Lcom/baidu/trace/model/BaseResponse;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    //   233: return
    //   234: new java/util/ArrayList
    //   237: dup
    //   238: invokespecial <init> : ()V
    //   241: astore #5
    //   243: aload_2
    //   244: invokevirtual getFenceIds : ()Ljava/util/List;
    //   247: ifnull -> 342
    //   250: new java/util/ArrayList
    //   253: dup
    //   254: invokespecial <init> : ()V
    //   257: astore_0
    //   258: aload_0
    //   259: aload_2
    //   260: invokevirtual getFenceIds : ()Ljava/util/List;
    //   263: invokeinterface addAll : (Ljava/util/Collection;)Z
    //   268: pop
    //   269: aload_0
    //   270: invokeinterface iterator : ()Ljava/util/Iterator;
    //   275: astore_2
    //   276: aload_2
    //   277: invokeinterface hasNext : ()Z
    //   282: ifeq -> 333
    //   285: aload_2
    //   286: invokeinterface next : ()Ljava/lang/Object;
    //   291: checkcast java/lang/Long
    //   294: astore #9
    //   296: aload #9
    //   298: ifnull -> 276
    //   301: getstatic com/baidu/trace/az.a : Lcom/baidu/trace/ao;
    //   304: aload #9
    //   306: invokevirtual longValue : ()J
    //   309: invokevirtual b : (J)Lcom/baidu/trace/api/fence/Fence;
    //   312: astore #9
    //   314: aload #9
    //   316: ifnull -> 276
    //   319: aload #9
    //   321: aload #8
    //   323: aload #7
    //   325: aload #5
    //   327: invokestatic a : (Lcom/baidu/trace/api/fence/Fence;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;Ljava/util/List;)V
    //   330: goto -> 276
    //   333: aload_0
    //   334: invokeinterface clear : ()V
    //   339: goto -> 354
    //   342: getstatic com/baidu/trace/az.a : Lcom/baidu/trace/ao;
    //   345: aload #8
    //   347: aload #7
    //   349: aload #5
    //   351: invokevirtual a : (Ljava/lang/String;Lcom/baidu/trace/model/LatLng;Ljava/util/List;)V
    //   354: aload #6
    //   356: aload #5
    //   358: invokeinterface size : ()I
    //   363: invokevirtual setSize : (I)V
    //   366: aload #6
    //   368: aload #5
    //   370: invokevirtual setMonitoredStatusInfos : (Ljava/util/List;)V
    //   373: goto -> 63
  }
  
  private static void b(Context paramContext, Handler paramHandler, MonitoredStatusRequest paramMonitoredStatusRequest, OnFenceListener paramOnFenceListener) {
    MonitoredStatusResponse monitoredStatusResponse = new MonitoredStatusResponse(paramMonitoredStatusRequest.getTag(), 0, "成功", 0, FenceType.local, null);
    ArrayList<MonitoredStatusInfo> arrayList = new ArrayList();
    if (g.a(paramMonitoredStatusRequest.getMonitoredPerson()))
      as.a(paramContext, paramMonitoredStatusRequest.getFenceIds(), paramMonitoredStatusRequest.getMonitoredPerson(), arrayList); 
    if (paramMonitoredStatusRequest.getFenceIds() != null && arrayList.isEmpty()) {
      ArrayList arrayList1 = new ArrayList();
      arrayList1.addAll(paramMonitoredStatusRequest.getFenceIds());
      for (Long long_ : arrayList1) {
        if (long_ != null) {
          MonitoredStatusInfo monitoredStatusInfo = new MonitoredStatusInfo();
          monitoredStatusInfo.setFenceId(long_.longValue());
          arrayList.add(monitoredStatusInfo);
        } 
      } 
      arrayList1.clear();
    } 
    monitoredStatusResponse.setSize(arrayList.size());
    monitoredStatusResponse.setMonitoredStatusInfos(arrayList);
    am.a(5, paramHandler, (BaseResponse)monitoredStatusResponse, paramOnFenceListener);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\ae.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */