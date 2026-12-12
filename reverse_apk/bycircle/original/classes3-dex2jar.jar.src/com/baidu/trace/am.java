package com.baidu.trace;

import android.os.Handler;
import android.text.TextUtils;
import com.baidu.trace.api.fence.AddMonitoredPersonResponse;
import com.baidu.trace.api.fence.CircleFence;
import com.baidu.trace.api.fence.CreateFenceRequest;
import com.baidu.trace.api.fence.CreateFenceResponse;
import com.baidu.trace.api.fence.DeleteFenceResponse;
import com.baidu.trace.api.fence.DeleteMonitoredPersonResponse;
import com.baidu.trace.api.fence.Fence;
import com.baidu.trace.api.fence.FenceListRequest;
import com.baidu.trace.api.fence.FenceListResponse;
import com.baidu.trace.api.fence.FenceShape;
import com.baidu.trace.api.fence.FenceType;
import com.baidu.trace.api.fence.HistoryAlarmRequest;
import com.baidu.trace.api.fence.HistoryAlarmResponse;
import com.baidu.trace.api.fence.ListMonitoredPersonResponse;
import com.baidu.trace.api.fence.MonitoredStatus;
import com.baidu.trace.api.fence.MonitoredStatusByLocationResponse;
import com.baidu.trace.api.fence.MonitoredStatusInfo;
import com.baidu.trace.api.fence.MonitoredStatusResponse;
import com.baidu.trace.api.fence.OnFenceListener;
import com.baidu.trace.api.fence.UpdateFenceRequest;
import com.baidu.trace.api.fence.UpdateFenceResponse;
import com.baidu.trace.b.g;
import com.baidu.trace.model.BaseRequest;
import com.baidu.trace.model.BaseResponse;
import com.baidu.trace.model.LatLng;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

public class am {
  public boolean a = false;
  
  public long b = 0L;
  
  public byte c = 0;
  
  public short d = 0;
  
  public byte e = 0;
  
  public short f = 0;
  
  public short g = 0;
  
  public int h = 0;
  
  public int i = 0;
  
  protected static String a(List<Long> paramList) {
    StringBuffer stringBuffer = new StringBuffer();
    for (Long long_ : paramList) {
      if (long_ != null)
        stringBuffer.append(long_).append(","); 
    } 
    return TextUtils.isEmpty(stringBuffer.toString()) ? "" : stringBuffer.substring(0, stringBuffer.length() - 1);
  }
  
  protected static void a(int paramInt, Handler paramHandler, BaseResponse paramBaseResponse, OnFenceListener paramOnFenceListener) {
    paramHandler.post(new an(paramInt, paramOnFenceListener, paramBaseResponse));
  }
  
  protected static void a(CircleFence paramCircleFence, StringBuffer paramStringBuffer1, StringBuffer paramStringBuffer2) throws JSONException {
    JSONObject jSONObject1 = new JSONObject();
    jSONObject1.put("latitude", (paramCircleFence.getCenter()).latitude);
    jSONObject1.put("longitude", (paramCircleFence.getCenter()).longitude);
    JSONObject jSONObject2 = new JSONObject();
    jSONObject2.put("radius", paramCircleFence.getRadius());
    jSONObject2.put("center", jSONObject1);
    paramStringBuffer2.append(jSONObject2.toString());
    if (paramStringBuffer1 != null) {
      JSONObject jSONObject = new JSONObject();
      jSONObject.put("fenceName", paramCircleFence.getFenceName());
      jSONObject.put("monitoredPerson", paramCircleFence.getMonitoredPerson());
      jSONObject.put("coordType", paramCircleFence.getCoordType());
      jSONObject.put("denoise", paramCircleFence.getDenoise());
      jSONObject.put("fenceShape", "CircleFence");
      jSONObject.put("radius", paramCircleFence.getRadius());
      jSONObject.put("center", jSONObject1);
      paramStringBuffer1.append(jSONObject.toString());
    } 
  }
  
  protected static void a(Fence paramFence, String paramString, LatLng paramLatLng, List<MonitoredStatusInfo> paramList) {
    if (paramFence instanceof CircleFence) {
      CircleFence circleFence = (CircleFence)paramFence;
      long l = paramFence.getFenceId();
      if (circleFence.getMonitoredPerson().equals(paramString)) {
        MonitoredStatus monitoredStatus;
        MonitoredStatusInfo monitoredStatusInfo = new MonitoredStatusInfo();
        double d = g.a(circleFence.getCenter(), paramLatLng);
        if (circleFence.getRadius() > d) {
          monitoredStatus = MonitoredStatus.in;
        } else {
          monitoredStatus = MonitoredStatus.out;
        } 
        monitoredStatusInfo.setMonitoredStatus(monitoredStatus);
        monitoredStatusInfo.setFenceId(l);
        paramList.add(monitoredStatusInfo);
      } 
    } 
  }
  
  public static void a(BaseRequest paramBaseRequest, int paramInt1, boolean paramBoolean, int paramInt2, String paramString, OnFenceListener paramOnFenceListener) {
    ListMonitoredPersonResponse listMonitoredPersonResponse;
    DeleteMonitoredPersonResponse deleteMonitoredPersonResponse;
    AddMonitoredPersonResponse addMonitoredPersonResponse;
    MonitoredStatusByLocationResponse monitoredStatusByLocationResponse;
    MonitoredStatusResponse monitoredStatusResponse;
    DeleteFenceResponse deleteFenceResponse;
    String str;
    FenceShape fenceShape1;
    HistoryAlarmResponse historyAlarmResponse;
    FenceListResponse fenceListResponse;
    UpdateFenceResponse updateFenceResponse;
    int i = paramBaseRequest.getTag();
    FenceShape fenceShape2 = FenceShape.circle;
    switch (paramInt1) {
      default:
        return;
      case 10:
        listMonitoredPersonResponse = new ListMonitoredPersonResponse(i, paramInt2, paramString, FenceType.server);
        if (paramBoolean)
          bl.a(paramString, listMonitoredPersonResponse); 
        paramOnFenceListener.onListMonitoredPersonCallback(listMonitoredPersonResponse);
      case 9:
        deleteMonitoredPersonResponse = new DeleteMonitoredPersonResponse(i, paramInt2, paramString, FenceType.server);
        if (paramBoolean)
          bl.b(paramString, (BaseResponse)deleteMonitoredPersonResponse); 
        paramOnFenceListener.onDeleteMonitoredPersonCallback(deleteMonitoredPersonResponse);
        return;
      case 8:
        addMonitoredPersonResponse = new AddMonitoredPersonResponse(i, paramInt2, paramString, FenceType.server);
        if (paramBoolean)
          bl.b(paramString, (BaseResponse)addMonitoredPersonResponse); 
        paramOnFenceListener.onAddMonitoredPersonCallback(addMonitoredPersonResponse);
        return;
      case 7:
        historyAlarmResponse = new HistoryAlarmResponse(i, paramInt2, paramString, FenceType.server);
        if (paramBoolean)
          bl.a(paramString, ((HistoryAlarmRequest)addMonitoredPersonResponse).getCoordTypeOutput(), historyAlarmResponse); 
        paramOnFenceListener.onHistoryAlarmCallback(historyAlarmResponse);
        return;
      case 6:
        monitoredStatusByLocationResponse = new MonitoredStatusByLocationResponse(i, paramInt2, paramString, FenceType.server);
        if (paramBoolean)
          bl.a(paramString, (BaseResponse)monitoredStatusByLocationResponse); 
        paramOnFenceListener.onMonitoredStatusByLocationCallback(monitoredStatusByLocationResponse);
        return;
      case 5:
        monitoredStatusResponse = new MonitoredStatusResponse(i, paramInt2, paramString, FenceType.server);
        if (paramBoolean)
          bl.a(paramString, (BaseResponse)monitoredStatusResponse); 
        paramOnFenceListener.onMonitoredStatusCallback(monitoredStatusResponse);
        return;
      case 4:
        fenceListResponse = new FenceListResponse(i, paramInt2, paramString, FenceType.server);
        if (paramBoolean)
          bl.a(paramString, ((FenceListRequest)monitoredStatusResponse).getCoordTypeOutput(), fenceListResponse); 
        paramOnFenceListener.onFenceListCallback(fenceListResponse);
        return;
      case 3:
        deleteFenceResponse = new DeleteFenceResponse(i, paramInt2, paramString, FenceType.server);
        if (paramBoolean)
          bl.a(paramString, deleteFenceResponse); 
        paramOnFenceListener.onDeleteFenceCallback(deleteFenceResponse);
        return;
      case 2:
        fence = ((UpdateFenceRequest)deleteFenceResponse).getFence();
        str = fence.getFenceName();
        updateFenceResponse = new UpdateFenceResponse(i, paramInt2, paramString, fence.getFenceId(), str, FenceType.server);
        fenceShape1 = FenceShape.circle;
        if (fence instanceof CircleFence) {
          fenceShape1 = FenceShape.circle;
        } else if (fence instanceof com.baidu.trace.api.fence.PolygonFence) {
          fenceShape1 = FenceShape.polygon;
        } else if (fence instanceof com.baidu.trace.api.fence.PolylineFence) {
          fenceShape1 = FenceShape.polyline;
        } else if (fence instanceof com.baidu.trace.api.fence.DistrictFence) {
          fenceShape1 = FenceShape.district;
        } 
        updateFenceResponse.setFenceShape(fenceShape1);
        if (paramBoolean)
          bl.a(paramString, updateFenceResponse); 
        paramOnFenceListener.onUpdateFenceCallback(updateFenceResponse);
        return;
      case 1:
        break;
    } 
    Fence fence = ((CreateFenceRequest)fenceShape1).getFence();
    if (fence instanceof com.baidu.trace.api.fence.PolygonFence) {
      fenceShape1 = FenceShape.polygon;
    } else if (fence instanceof com.baidu.trace.api.fence.PolylineFence) {
      fenceShape1 = FenceShape.polyline;
    } else {
      UpdateFenceResponse updateFenceResponse1 = updateFenceResponse;
      if (fence instanceof com.baidu.trace.api.fence.DistrictFence)
        fenceShape1 = FenceShape.district; 
    } 
    CreateFenceResponse createFenceResponse = new CreateFenceResponse(i, paramInt2, paramString, fence.getFenceName(), fenceShape1, FenceType.server);
    if (paramBoolean)
      try {
        JSONObject jSONObject = new JSONObject();
        this(paramString);
        if (bl.b(paramString, (BaseResponse)createFenceResponse)) {
          if (jSONObject.has("fence_id"))
            createFenceResponse.setFenceId(jSONObject.getLong("fence_id")); 
          if (jSONObject.has("fence_name"))
            createFenceResponse.setFenceName(jSONObject.getString("fence_name")); 
          if (jSONObject.has("shape"))
            createFenceResponse.setFenceShape((FenceShape)FenceShape.valueOf(FenceShape.class, jSONObject.getString("shape"))); 
          if (jSONObject.has("district"))
            createFenceResponse.setDistrict(jSONObject.getString("district")); 
          if (jSONObject.has("district_list")) {
            JSONArray jSONArray = jSONObject.getJSONArray("district_list");
            paramInt2 = jSONArray.length();
            ArrayList<String> arrayList = new ArrayList();
            this();
            for (paramInt1 = 0; paramInt1 < paramInt2; paramInt1++)
              arrayList.add(jSONArray.getString(paramInt1)); 
            createFenceResponse.setDistrictList(arrayList);
          } 
        } 
      } catch (Exception exception) {
      
      } finally {} 
    paramOnFenceListener.onCreateFenceCallback(createFenceResponse);
  }
  
  protected static void a(JSONObject paramJSONObject, CircleFence paramCircleFence) throws JSONException {
    if (paramJSONObject.has("fenceName"))
      paramCircleFence.setFenceName(paramJSONObject.getString("fenceName")); 
    if (paramJSONObject.has("monitoredPerson"))
      paramCircleFence.setMonitoredPerson(paramJSONObject.getString("monitoredPerson")); 
    if (paramJSONObject.has("denoise"))
      paramCircleFence.setDenoise(paramJSONObject.getInt("denoise")); 
    if (paramJSONObject.has("radius"))
      paramCircleFence.setRadius(paramJSONObject.getDouble("radius")); 
    if (paramJSONObject.has("center")) {
      paramJSONObject = paramJSONObject.getJSONObject("center");
      LatLng latLng = new LatLng();
      if (paramJSONObject.has("latitude")) {
        latLng.latitude = paramJSONObject.getDouble("latitude");
        latLng.longitude = paramJSONObject.getDouble("longitude");
      } 
      paramCircleFence.setCenter(latLng);
    } 
  }
  
  protected static boolean a(double paramDouble, String paramString, BaseResponse paramBaseResponse) {
    if (paramDouble < 0.0D) {
      paramBaseResponse.setStatus(2);
      paramBaseResponse.setMessage(paramString + "参数错误");
      return false;
    } 
    return true;
  }
  
  protected static boolean a(String paramString1, String paramString2, BaseResponse paramBaseResponse) {
    if (g.a(paramString1))
      return true; 
    paramBaseResponse.setStatus(2);
    paramBaseResponse.setMessage(paramString2 + "参数错误");
    return false;
  }
  
  protected static String b(List<LatLng> paramList) {
    StringBuffer stringBuffer = new StringBuffer();
    for (LatLng latLng : paramList)
      stringBuffer.append(latLng.latitude).append(",").append(latLng.longitude).append(";"); 
    return TextUtils.isEmpty(stringBuffer.toString()) ? "" : stringBuffer.substring(0, stringBuffer.length() - 1);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\am.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */