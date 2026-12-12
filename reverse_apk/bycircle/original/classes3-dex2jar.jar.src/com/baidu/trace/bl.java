package com.baidu.trace;

import com.baidu.trace.api.analysis.DrivingBehaviorResponse;
import com.baidu.trace.api.analysis.EndPoint;
import com.baidu.trace.api.analysis.HarshAccelerationPoint;
import com.baidu.trace.api.analysis.HarshBreakingPoint;
import com.baidu.trace.api.analysis.HarshSteeringPoint;
import com.baidu.trace.api.analysis.SpeedingInfo;
import com.baidu.trace.api.analysis.SpeedingPoint;
import com.baidu.trace.api.analysis.StartPoint;
import com.baidu.trace.api.analysis.TurnType;
import com.baidu.trace.api.entity.CommonResponse;
import com.baidu.trace.api.entity.DistrictSearchResponse;
import com.baidu.trace.api.entity.EntityInfo;
import com.baidu.trace.api.entity.LatestLocation;
import com.baidu.trace.api.fence.AlarmPoint;
import com.baidu.trace.api.fence.CircleFence;
import com.baidu.trace.api.fence.DeleteFenceResponse;
import com.baidu.trace.api.fence.DistrictFence;
import com.baidu.trace.api.fence.FenceAlarmInfo;
import com.baidu.trace.api.fence.FenceInfo;
import com.baidu.trace.api.fence.FenceListResponse;
import com.baidu.trace.api.fence.FenceShape;
import com.baidu.trace.api.fence.HistoryAlarmResponse;
import com.baidu.trace.api.fence.ListMonitoredPersonResponse;
import com.baidu.trace.api.fence.MonitoredAction;
import com.baidu.trace.api.fence.MonitoredStatus;
import com.baidu.trace.api.fence.MonitoredStatusByLocationResponse;
import com.baidu.trace.api.fence.MonitoredStatusInfo;
import com.baidu.trace.api.fence.MonitoredStatusResponse;
import com.baidu.trace.api.fence.PolygonFence;
import com.baidu.trace.api.fence.PolylineFence;
import com.baidu.trace.api.fence.UpdateFenceResponse;
import com.baidu.trace.api.track.AddPointsResponse;
import com.baidu.trace.api.track.FailInfo;
import com.baidu.trace.api.track.LatestPoint;
import com.baidu.trace.api.track.LatestPointResponse;
import com.baidu.trace.api.track.TrackPoint;
import com.baidu.trace.model.BaseResponse;
import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LatLng;
import com.baidu.trace.model.Point;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Objects;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

public class bl {
  public String a;
  
  public int b;
  
  public byte c;
  
  public String d;
  
  public static void a(String paramString, DeleteFenceResponse paramDeleteFenceResponse) {
    try {
      JSONObject jSONObject = new JSONObject();
      this(paramString);
      if (!b(paramString, (BaseResponse)paramDeleteFenceResponse))
        return; 
      ArrayList<Long> arrayList = new ArrayList();
      this();
      if (jSONObject.has("fence_ids")) {
        JSONArray jSONArray = jSONObject.getJSONArray("fence_ids");
        int i = jSONArray.length();
        for (byte b = 0; b < i; b++)
          arrayList.add(Long.valueOf(jSONArray.getLong(b))); 
      } 
      paramDeleteFenceResponse.setFenceIds(arrayList);
      return;
    } catch (Exception exception) {
      return;
    } finally {}
  }
  
  public static void a(String paramString, ListMonitoredPersonResponse paramListMonitoredPersonResponse) {
    try {
      JSONObject jSONObject = new JSONObject(paramString);
      if (!b(paramString, (BaseResponse)paramListMonitoredPersonResponse))
        return; 
      if (jSONObject.has("total"))
        paramListMonitoredPersonResponse.setTotalSize(jSONObject.optInt("total")); 
      if (jSONObject.has("size"))
        paramListMonitoredPersonResponse.setPageSize(jSONObject.optInt("size")); 
      if (jSONObject.has("monitored_person")) {
        ArrayList<String> arrayList = new ArrayList();
        JSONArray jSONArray = jSONObject.optJSONArray("monitored_person");
        for (byte b = 0; b < jSONArray.length(); b++)
          arrayList.add(jSONArray.optString(b)); 
        paramListMonitoredPersonResponse.setMonitoredPerson(arrayList);
      } 
      return;
    } catch (JSONException jSONException) {
      paramListMonitoredPersonResponse.setStatus(14001);
      paramListMonitoredPersonResponse.setMessage("解析响应失败");
      return;
    } 
  }
  
  public static void a(String paramString, UpdateFenceResponse paramUpdateFenceResponse) {
    try {
      JSONObject jSONObject = new JSONObject();
      this(paramString);
      if (!b(paramString, (BaseResponse)paramUpdateFenceResponse))
        return; 
      if (jSONObject.has("district"))
        paramUpdateFenceResponse.setDistrict(jSONObject.getString("district")); 
      if (jSONObject.has("district_list")) {
        JSONArray jSONArray = jSONObject.getJSONArray("district_list");
        int i = jSONArray.length();
        ArrayList<String> arrayList = new ArrayList();
        this();
        for (byte b = 0; b < i; b++)
          arrayList.add(jSONArray.getString(b)); 
        paramUpdateFenceResponse.setDistrictList(arrayList);
      } 
      return;
    } catch (JSONException jSONException) {
      return;
    } finally {}
  }
  
  public static void a(String paramString, AddPointsResponse paramAddPointsResponse) {
    try {
      if (!b(paramString, (BaseResponse)paramAddPointsResponse))
        return; 
      JSONObject jSONObject = new JSONObject();
      this(paramString);
      if (jSONObject.has("success_num"))
        paramAddPointsResponse.setSuccessNum(jSONObject.getInt("success_num")); 
      FailInfo failInfo = new FailInfo();
      this();
      if (jSONObject.has("fail_info")) {
        jSONObject = jSONObject.getJSONObject("fail_info");
        ArrayList<FailInfo.ParamError> arrayList1 = new ArrayList();
        this();
        boolean bool = jSONObject.has("param_error");
        byte b = 0;
        if (bool) {
          JSONArray jSONArray = jSONObject.getJSONArray("param_error");
          for (byte b1 = 0; b1 < jSONArray.length(); b1++) {
            FailInfo.ParamError paramError = new FailInfo.ParamError();
            Objects.requireNonNull(failInfo);
            this(failInfo);
            a(jSONArray.getJSONObject(b1), (FailInfo.InternalError)paramError);
            arrayList1.add(paramError);
          } 
        } 
        failInfo.setParamErrors(arrayList1);
        ArrayList<FailInfo.InternalError> arrayList = new ArrayList();
        this();
        if (jSONObject.has("internal_error")) {
          JSONArray jSONArray = jSONObject.getJSONArray("internal_error");
          for (byte b1 = b; b1 < jSONArray.length(); b1++) {
            FailInfo.InternalError internalError = new FailInfo.InternalError();
            Objects.requireNonNull(failInfo);
            this(failInfo);
            a(jSONArray.getJSONObject(b1), internalError);
            arrayList.add(internalError);
          } 
        } 
        failInfo.setInternalErrors(arrayList);
      } 
      paramAddPointsResponse.setFailInfo(failInfo);
      return;
    } catch (Exception exception) {
      return;
    } finally {}
  }
  
  public static void a(String paramString, BaseResponse paramBaseResponse) {
    try {
      JSONObject jSONObject = new JSONObject();
      this(paramString);
      if (!b(paramString, paramBaseResponse))
        return; 
      if (jSONObject.has("total"))
        if (paramBaseResponse instanceof MonitoredStatusResponse) {
          ((MonitoredStatusResponse)paramBaseResponse).setTotalSize(jSONObject.optInt("total"));
        } else if (paramBaseResponse instanceof MonitoredStatusByLocationResponse) {
          ((MonitoredStatusByLocationResponse)paramBaseResponse).setTotalSize(jSONObject.optInt("total"));
        }  
      if (jSONObject.has("size"))
        if (paramBaseResponse instanceof MonitoredStatusResponse) {
          ((MonitoredStatusResponse)paramBaseResponse).setSize(jSONObject.getInt("size"));
        } else if (paramBaseResponse instanceof MonitoredStatusByLocationResponse) {
          ((MonitoredStatusByLocationResponse)paramBaseResponse).setSize(jSONObject.getInt("size"));
        }  
      ArrayList<MonitoredStatusInfo> arrayList = new ArrayList();
      this();
      if (jSONObject.has("monitored_statuses")) {
        JSONArray jSONArray = jSONObject.getJSONArray("monitored_statuses");
        int i = jSONArray.length();
        for (byte b = 0; b < i; b++) {
          MonitoredStatusInfo monitoredStatusInfo = new MonitoredStatusInfo();
          this();
          jSONObject = jSONArray.getJSONObject(b);
          if (jSONObject.has("fence_id"))
            monitoredStatusInfo.setFenceId(jSONObject.getLong("fence_id")); 
          if (jSONObject.has("monitored_status"))
            monitoredStatusInfo.setMonitoredStatus((MonitoredStatus)MonitoredStatus.valueOf(MonitoredStatus.class, jSONObject.getString("monitored_status"))); 
          arrayList.add(monitoredStatusInfo);
        } 
      } 
      if (paramBaseResponse instanceof MonitoredStatusResponse) {
        ((MonitoredStatusResponse)paramBaseResponse).setMonitoredStatusInfos(arrayList);
        return;
      } 
      if (paramBaseResponse instanceof MonitoredStatusByLocationResponse)
        ((MonitoredStatusByLocationResponse)paramBaseResponse).setMonitoredStatusInfos(arrayList); 
      return;
    } catch (Exception exception) {
      return;
    } finally {}
  }
  
  public static void a(String paramString, CoordType paramCoordType, DrivingBehaviorResponse paramDrivingBehaviorResponse) {
    CoordType coordType;
    String str1 = "speeding_points";
    String str4 = "speeding_distance";
    if (paramCoordType != null) {
      coordType = paramCoordType;
    } else {
      coordType = CoordType.bd09ll;
    } 
    String str2 = "harsh_steering";
    String str3 = "harsh_breaking";
    try {
      JSONObject jSONObject = new JSONObject();
      this(paramString);
      if (!b(paramString, (BaseResponse)paramDrivingBehaviorResponse))
        return; 
      if (jSONObject.has("distance"))
        paramDrivingBehaviorResponse.setDistance(jSONObject.getDouble("distance")); 
      String str = "speeding";
      if (jSONObject.has("duration"))
        paramDrivingBehaviorResponse.setDuration(jSONObject.getInt("duration")); 
      if (jSONObject.has("average_speed"))
        paramDrivingBehaviorResponse.setAverageSpeed(jSONObject.getDouble("average_speed")); 
      if (jSONObject.has("max_speed"))
        paramDrivingBehaviorResponse.setMaxSpeed(jSONObject.getDouble("max_speed")); 
      if (jSONObject.has("speeding_num"))
        paramDrivingBehaviorResponse.setSpeedingNum(jSONObject.getInt("speeding_num")); 
      if (jSONObject.has("harsh_acceleration_num"))
        paramDrivingBehaviorResponse.setHarshAccelerationNum(jSONObject.getInt("harsh_acceleration_num")); 
      if (jSONObject.has("harsh_breaking_num"))
        paramDrivingBehaviorResponse.setHarshBreakingNum(jSONObject.getInt("harsh_breaking_num")); 
      if (jSONObject.has("harsh_steering_num"))
        paramDrivingBehaviorResponse.setHarshSteeringNum(jSONObject.getInt("harsh_steering_num")); 
      boolean bool1 = jSONObject.has("start_point");
      boolean bool = false;
      if (bool1) {
        JSONObject jSONObject1 = jSONObject.getJSONObject("start_point");
        StartPoint startPoint = new StartPoint();
        this(coordType);
        a(jSONObject1, (Point)startPoint, (List<String>)null);
        paramDrivingBehaviorResponse.setStartPoint(startPoint);
      } 
      if (jSONObject.has("end_point")) {
        JSONObject jSONObject1 = jSONObject.getJSONObject("end_point");
        EndPoint endPoint = new EndPoint();
        this(coordType);
        a(jSONObject1, (Point)endPoint, (List<String>)null);
        paramDrivingBehaviorResponse.setEndPoint(endPoint);
      } 
      String[] arrayOfString = new String[4];
      arrayOfString[0] = "speeding";
      arrayOfString[1] = "harsh_acceleration";
      arrayOfString[2] = "harsh_breaking";
      arrayOfString[3] = "harsh_steering";
      ArrayList<SpeedingInfo> arrayList3 = new ArrayList();
      this();
      ArrayList<HarshAccelerationPoint> arrayList2 = new ArrayList();
      this();
      ArrayList<HarshBreakingPoint> arrayList = new ArrayList();
      this();
      ArrayList<HarshSteeringPoint> arrayList1 = new ArrayList();
      this();
      for (byte b = 0; b < 4 && jSONObject.has(arrayOfString[b]); b++) {
        JSONArray jSONArray = jSONObject.getJSONArray(arrayOfString[b]);
        int i = jSONArray.length();
        byte b1 = 0;
        while (true) {
          ArrayList<HarshSteeringPoint> arrayList4;
          if (b1 < i) {
            if (str.equals(arrayOfString[b])) {
              JSONObject jSONObject1 = jSONArray.getJSONObject(b1);
              SpeedingInfo speedingInfo = new SpeedingInfo();
              this();
              if (jSONObject1.has(str4))
                speedingInfo.setDistance(jSONObject1.getDouble(str4)); 
              if (jSONObject1.has(str1)) {
                JSONArray jSONArray1 = jSONObject1.getJSONArray(str1);
                ArrayList<SpeedingPoint> arrayList8 = new ArrayList();
                this();
                int j = jSONArray1.length();
                for (byte b2 = 0; b2 < j; b2++) {
                  SpeedingPoint speedingPoint = new SpeedingPoint();
                  this(coordType);
                  JSONObject jSONObject2 = jSONArray1.getJSONObject(b2);
                  a(jSONObject2, (Point)speedingPoint, (List<String>)null);
                  a(jSONObject2, (Point)speedingPoint);
                  arrayList8.add(speedingPoint);
                } 
                speedingInfo.setPoints(arrayList8);
              } 
              arrayList3.add(speedingInfo);
            } else if ("harsh_acceleration".equals(arrayOfString[b])) {
              HarshAccelerationPoint harshAccelerationPoint = new HarshAccelerationPoint();
              this(coordType);
              JSONObject jSONObject1 = jSONArray.getJSONObject(b1);
              a(jSONObject1, (Point)harshAccelerationPoint, (List<String>)null);
              a(jSONObject1, (Point)harshAccelerationPoint);
              arrayList2.add(harshAccelerationPoint);
            } else {
              if (str3.equals(arrayOfString[b])) {
                HarshBreakingPoint harshBreakingPoint = new HarshBreakingPoint();
                this(coordType);
                JSONObject jSONObject1 = jSONArray.getJSONObject(b1);
                a(jSONObject1, (Point)harshBreakingPoint, (List<String>)null);
                a(jSONObject1, (Point)harshBreakingPoint);
                ArrayList<HarshBreakingPoint> arrayList10 = arrayList;
                arrayList10.add(harshBreakingPoint);
              } else {
                ArrayList<HarshSteeringPoint> arrayList11;
                ArrayList<HarshBreakingPoint> arrayList12 = arrayList;
                String str5 = str1;
                if (str2.equals(arrayOfString[b])) {
                  HarshSteeringPoint harshSteeringPoint = new HarshSteeringPoint();
                  this(coordType);
                  JSONObject jSONObject1 = jSONArray.getJSONObject(b1);
                  a(jSONObject1, (Point)harshSteeringPoint, (List<String>)null);
                  a(jSONObject1, (Point)harshSteeringPoint);
                  arrayList11 = arrayList1;
                  arrayList11.add(harshSteeringPoint);
                  continue;
                } 
                ArrayList<HarshBreakingPoint> arrayList10 = arrayList;
                arrayList4 = arrayList1;
                arrayList4 = arrayList11;
              } 
              ArrayList<HarshBreakingPoint> arrayList9 = arrayList;
              ArrayList<HarshSteeringPoint> arrayList8 = arrayList4;
            } 
            ArrayList<HarshBreakingPoint> arrayList7 = arrayList;
          } else {
            break;
          } 
          ArrayList<HarshBreakingPoint> arrayList6 = arrayList;
          ArrayList<HarshSteeringPoint> arrayList5 = arrayList4;
          b1++;
          bool = false;
        } 
      } 
      paramDrivingBehaviorResponse.setSpeedings(arrayList3);
      paramDrivingBehaviorResponse.setHarshAccelerationPoints(arrayList2);
      paramDrivingBehaviorResponse.setHarshBreakingPoints(arrayList);
      paramDrivingBehaviorResponse.setHarshSteeringPoints(arrayList1);
      return;
    } catch (Exception exception) {
      return;
    } finally {}
  }
  
  public static void a(String paramString, CoordType paramCoordType, CommonResponse paramCommonResponse) {
    CoordType coordType;
    String str = "latest_location";
    if (paramCoordType != null) {
      coordType = paramCoordType;
    } else {
      coordType = CoordType.bd09ll;
    } 
    try {
      if (!b(paramString, (BaseResponse)paramCommonResponse))
        return; 
      JSONObject jSONObject = new JSONObject();
      this(paramString);
      if (jSONObject.has("total"))
        paramCommonResponse.setTotal(jSONObject.getInt("total")); 
      if (jSONObject.has("size"))
        paramCommonResponse.setSize(jSONObject.getInt("size")); 
      ArrayList<EntityInfo> arrayList = new ArrayList();
      this();
      if (jSONObject.has("entities")) {
        JSONArray jSONArray = jSONObject.getJSONArray("entities");
        int i = jSONArray.length();
        byte b = 0;
        paramString = str;
        while (b < i) {
          EntityInfo entityInfo = new EntityInfo();
          this();
          JSONObject jSONObject1 = jSONArray.getJSONObject(b);
          Iterator<String> iterator = jSONObject1.keys();
          ArrayList<String> arrayList1 = new ArrayList();
          this();
          while (iterator.hasNext())
            arrayList1.add(iterator.next()); 
          if (jSONObject1.has("entity_name")) {
            entityInfo.setEntityName(jSONObject1.getString("entity_name"));
            arrayList1.remove("entity_name");
          } 
          if (jSONObject1.has("entity_desc")) {
            entityInfo.setEntityDesc(jSONObject1.getString("entity_desc"));
            arrayList1.remove("entity_desc");
          } 
          if (jSONObject1.has("create_time")) {
            entityInfo.setCreateTime(jSONObject1.getString("create_time"));
            arrayList1.remove("create_time");
          } 
          if (jSONObject1.has("modify_time")) {
            entityInfo.setModifyTime(jSONObject1.getString("modify_time"));
            arrayList1.remove("modify_time");
          } 
          if (jSONObject1.has(paramString)) {
            JSONObject jSONObject2 = jSONObject1.getJSONObject(paramString);
            arrayList1.remove(paramString);
            Iterator<String> iterator1 = jSONObject2.keys();
            ArrayList<String> arrayList2 = new ArrayList();
            this();
            while (iterator1.hasNext())
              arrayList2.add(iterator1.next()); 
            LatestLocation latestLocation = new LatestLocation();
            this(coordType);
            a(jSONObject2, (Point)latestLocation, arrayList2);
            entityInfo.setLatestLocation(latestLocation);
          } 
          HashMap<Object, Object> hashMap = new HashMap<>();
          this();
          for (String str1 : arrayList1)
            hashMap.put(str1, jSONObject1.getString(str1)); 
          entityInfo.setColumns(hashMap);
          arrayList.add(entityInfo);
          b++;
        } 
      } 
      if (paramCommonResponse instanceof DistrictSearchResponse && jSONObject.has("district_list")) {
        JSONArray jSONArray = jSONObject.getJSONArray("district_list");
        int i = jSONArray.length();
        ArrayList<String> arrayList1 = new ArrayList();
        this();
        for (byte b = 0; b < i; b++)
          arrayList1.add(jSONArray.getString(b)); 
        ((DistrictSearchResponse)paramCommonResponse).setDistrictList(arrayList1);
      } 
      paramCommonResponse.setEntities(arrayList);
      return;
    } catch (Exception exception) {
      return;
    } finally {}
  }
  
  public static void a(String paramString, CoordType paramCoordType, FenceListResponse paramFenceListResponse) {
    String str7 = "vertexes";
    String str3 = "radius";
    String str6 = "monitored_person";
    String str4 = "fence_name";
    String str2 = "shape";
    String str5 = "modify_time";
    String str1 = "create_time";
    String str10 = "district";
    String str8 = "denoise";
    String str9 = "offset";
    try {
      DistrictFence districtFence;
      JSONObject jSONObject = new JSONObject();
      this(paramString);
      if (!b(paramString, (BaseResponse)paramFenceListResponse))
        return; 
      if (jSONObject.has("total"))
        paramFenceListResponse.setTotalSize(jSONObject.optInt("total")); 
      if (jSONObject.has("size"))
        paramFenceListResponse.setSize(jSONObject.getInt("size")); 
      ArrayList<FenceInfo> arrayList1 = new ArrayList();
      this();
      ArrayList<FenceInfo> arrayList2 = arrayList1;
      if (jSONObject.has("fences")) {
        JSONArray jSONArray = jSONObject.getJSONArray("fences");
        int i = jSONArray.length();
        byte b = 0;
        while (true) {
          arrayList2 = arrayList1;
          if (b < i) {
            double d;
            boolean bool1;
            boolean bool2;
            long l;
            CoordType coordType;
            String str12;
            String str13;
            LatLng latLng;
            ArrayList<LatLng> arrayList;
            String str14;
            FenceInfo fenceInfo = new FenceInfo();
            this();
            JSONObject jSONObject1 = jSONArray.getJSONObject(b);
            if (jSONObject1.has("fence_id")) {
              l = jSONObject1.getLong("fence_id");
            } else {
              l = 0L;
            } 
            if (jSONObject1.has(str1))
              fenceInfo.setCreateTime(jSONObject1.getString(str1)); 
            if (jSONObject1.has(str5))
              fenceInfo.setModifyTime(jSONObject1.getString(str5)); 
            if (jSONObject1.has(str2))
              fenceInfo.setFenceShape((FenceShape)FenceShape.valueOf(FenceShape.class, jSONObject1.getString(str2))); 
            boolean bool = jSONObject1.has(str4);
            if (bool) {
              str12 = jSONObject1.getString(str4);
            } else {
              str12 = "";
            } 
            if (jSONObject1.has(str6)) {
              str13 = jSONObject1.getString(str6);
            } else {
              str13 = "";
            } 
            bool = jSONObject1.has("longitude");
            JSONArray jSONArray1 = null;
            String str11 = "latitude";
            if (bool && jSONObject1.has("latitude")) {
              latLng = new LatLng();
              this(jSONObject1.getDouble("latitude"), jSONObject1.getDouble("longitude"));
            } else {
              latLng = null;
            } 
            if (jSONObject1.has(str3)) {
              d = jSONObject1.getDouble(str3);
            } else {
              d = 0.0D;
            } 
            if (jSONObject1.has(str7)) {
              ArrayList<LatLng> arrayList3 = new ArrayList();
              this();
              jSONArray1 = jSONObject1.getJSONArray(str7);
              bool1 = jSONArray1.length();
              for (bool2 = false; bool2 < bool1; bool2++) {
                JSONObject jSONObject2 = jSONArray1.getJSONObject(bool2);
                LatLng latLng1 = new LatLng();
                this(jSONObject2.getDouble(str11), jSONObject2.getDouble("longitude"));
                arrayList3.add(latLng1);
              } 
              arrayList = arrayList3;
            } 
            if (paramCoordType != null) {
              coordType = paramCoordType;
            } else {
              coordType = CoordType.bd09ll;
            } 
            if (jSONObject1.has("coord_type"))
              coordType = CoordType.valueOf(jSONObject1.getString("coord_type")); 
            if (jSONObject1.has(str9)) {
              bool1 = jSONObject1.getInt(str9);
            } else {
              bool1 = false;
            } 
            if (jSONObject1.has(str8)) {
              bool2 = jSONObject1.getInt(str8);
            } else {
              bool2 = false;
            } 
            if (jSONObject1.has(str10)) {
              str14 = jSONObject1.getString(str10);
            } else {
              str14 = "";
            } 
            if (fenceInfo.getFenceShape() == FenceShape.circle) {
              fenceInfo.setCircleFence(CircleFence.buildServerFence(l, str12, str13, latLng, d, bool2, coordType));
            } else if (fenceInfo.getFenceShape() == FenceShape.polygon) {
              fenceInfo.setPolygonFence(PolygonFence.buildServerFence(l, str12, str13, arrayList, bool2, coordType));
            } else if (fenceInfo.getFenceShape() == FenceShape.polyline) {
              fenceInfo.setPolylineFence(PolylineFence.buildServerFence(l, str12, str13, arrayList, bool1, bool2, coordType));
            } else if (fenceInfo.getFenceShape() == FenceShape.district) {
              districtFence = DistrictFence.buildServerFence(l, str12, str13, bool2, null);
              districtFence.setDistrict(str14);
              fenceInfo.setDistrictFence(districtFence);
            } 
            arrayList1.add(fenceInfo);
            b++;
            continue;
          } 
          break;
        } 
      } 
      paramFenceListResponse.setFenceInfos((List)districtFence);
      return;
    } catch (Exception exception) {
      return;
    } finally {}
  }
  
  public static void a(String paramString, CoordType paramCoordType, HistoryAlarmResponse paramHistoryAlarmResponse) {
    String str = "alarm_point";
    if (paramCoordType == null)
      paramCoordType = CoordType.bd09ll; 
    try {
      JSONObject jSONObject = new JSONObject();
      this(paramString);
      if (!b(paramString, (BaseResponse)paramHistoryAlarmResponse))
        return; 
      if (jSONObject.has("size"))
        paramHistoryAlarmResponse.setSize(jSONObject.getInt("size")); 
      if (jSONObject.has("total"))
        paramHistoryAlarmResponse.setTotal(jSONObject.getInt("total")); 
      ArrayList<FenceAlarmInfo> arrayList = new ArrayList();
      this();
      if (jSONObject.has("alarms")) {
        JSONArray jSONArray = jSONObject.getJSONArray("alarms");
        int i = jSONArray.length();
        byte b = 0;
        paramString = str;
        while (b < i) {
          FenceAlarmInfo fenceAlarmInfo = new FenceAlarmInfo();
          this();
          JSONObject jSONObject1 = jSONArray.getJSONObject(b);
          if (jSONObject1.has("fence_id"))
            fenceAlarmInfo.setFenceId(jSONObject1.getLong("fence_id")); 
          if (jSONObject1.has("fence_name"))
            fenceAlarmInfo.setFenceName(jSONObject1.getString("fence_name")); 
          if (jSONObject1.has("monitored_person"))
            fenceAlarmInfo.setMonitoredPerson(jSONObject1.getString("monitored_person")); 
          if (jSONObject1.has("action"))
            fenceAlarmInfo.setMonitoredAction((MonitoredAction)MonitoredAction.valueOf(MonitoredAction.class, jSONObject1.getString("action"))); 
          if (jSONObject1.has(paramString)) {
            AlarmPoint alarmPoint = new AlarmPoint();
            this();
            a(jSONObject1.getJSONObject(paramString), paramCoordType, alarmPoint, String.class);
            fenceAlarmInfo.setCurrentPoint(alarmPoint);
          } 
          if (jSONObject1.has("pre_point")) {
            AlarmPoint alarmPoint = new AlarmPoint();
            this();
            a(jSONObject1.getJSONObject("pre_point"), paramCoordType, alarmPoint, String.class);
            fenceAlarmInfo.setPrePoint(alarmPoint);
          } 
          arrayList.add(fenceAlarmInfo);
          b++;
        } 
      } 
      paramHistoryAlarmResponse.setFenceAlarmInfos(arrayList);
      return;
    } catch (Exception exception) {
      return;
    } finally {}
  }
  
  public static void a(String paramString, CoordType paramCoordType, LatestPointResponse paramLatestPointResponse) {
    if (paramCoordType == null)
      paramCoordType = CoordType.bd09ll; 
    try {
      if (!b(paramString, (BaseResponse)paramLatestPointResponse))
        return; 
      JSONObject jSONObject = new JSONObject();
      this(paramString);
      LatestPoint latestPoint = new LatestPoint();
      this(null, paramCoordType);
      if (jSONObject.has("latest_point")) {
        JSONObject jSONObject1 = jSONObject.getJSONObject("latest_point");
        Iterator<String> iterator = jSONObject1.keys();
        ArrayList<String> arrayList = new ArrayList();
        this();
        while (iterator.hasNext())
          arrayList.add(iterator.next()); 
        a(jSONObject1, (Point)latestPoint, arrayList);
        paramLatestPointResponse.setLatestPoint(latestPoint);
      } 
      if (jSONObject.has("limit_speed"))
        paramLatestPointResponse.setLimitSpeed(jSONObject.getDouble("limit_speed")); 
      return;
    } catch (Exception exception) {
      return;
    } finally {}
  }
  
  private static void a(JSONObject paramJSONObject, FailInfo.InternalError paramInternalError) throws JSONException {
    if (paramJSONObject == null)
      return; 
    Iterator<String> iterator = paramJSONObject.keys();
    ArrayList<String> arrayList = new ArrayList();
    while (iterator.hasNext())
      arrayList.add(iterator.next()); 
    if (paramJSONObject.has("entity_name")) {
      paramInternalError.setEntityName(paramJSONObject.getString("entity_name"));
      arrayList.remove("entity_name");
    } 
    if (paramJSONObject.has("error")) {
      if (paramInternalError instanceof FailInfo.ParamError)
        ((FailInfo.ParamError)paramInternalError).setError(paramJSONObject.getString("error")); 
      arrayList.remove("error");
    } 
    TrackPoint trackPoint = new TrackPoint();
    a(paramJSONObject, (Point)trackPoint, arrayList);
    paramInternalError.setTrackPoint(trackPoint);
  }
  
  public static void a(JSONObject paramJSONObject, CoordType paramCoordType, AlarmPoint paramAlarmPoint, Class paramClass) throws JSONException {
    // Byte code:
    //   0: ldc_w 'loc_time'
    //   3: astore #5
    //   5: aload_0
    //   6: ldc_w 'loc_time'
    //   9: invokevirtual has : (Ljava/lang/String;)Z
    //   12: ifeq -> 28
    //   15: aload_2
    //   16: aload_0
    //   17: aload #5
    //   19: invokevirtual getLong : (Ljava/lang/String;)J
    //   22: invokevirtual setLocTime : (J)V
    //   25: goto -> 46
    //   28: ldc_w 'time'
    //   31: astore #5
    //   33: aload_0
    //   34: ldc_w 'time'
    //   37: invokevirtual has : (Ljava/lang/String;)Z
    //   40: ifeq -> 46
    //   43: goto -> 15
    //   46: aload_0
    //   47: ldc_w 'create_time'
    //   50: invokevirtual has : (Ljava/lang/String;)Z
    //   53: ifeq -> 67
    //   56: aload_2
    //   57: aload_0
    //   58: ldc_w 'create_time'
    //   61: invokevirtual getLong : (Ljava/lang/String;)J
    //   64: invokevirtual setCreateTime : (J)V
    //   67: aload_0
    //   68: ldc_w 'longitude'
    //   71: invokevirtual has : (Ljava/lang/String;)Z
    //   74: ifeq -> 112
    //   77: aload_0
    //   78: ldc_w 'latitude'
    //   81: invokevirtual has : (Ljava/lang/String;)Z
    //   84: ifeq -> 112
    //   87: aload_2
    //   88: new com/baidu/trace/model/LatLng
    //   91: dup
    //   92: aload_0
    //   93: ldc_w 'latitude'
    //   96: invokevirtual getDouble : (Ljava/lang/String;)D
    //   99: aload_0
    //   100: ldc_w 'longitude'
    //   103: invokevirtual getDouble : (Ljava/lang/String;)D
    //   106: invokespecial <init> : (DD)V
    //   109: invokevirtual setLocation : (Lcom/baidu/trace/model/LatLng;)V
    //   112: aload_0
    //   113: ldc_w 'radius'
    //   116: invokevirtual has : (Ljava/lang/String;)Z
    //   119: ifeq -> 133
    //   122: aload_2
    //   123: aload_0
    //   124: ldc_w 'radius'
    //   127: invokevirtual getDouble : (Ljava/lang/String;)D
    //   130: invokevirtual setRadius : (D)V
    //   133: aload_1
    //   134: ifnull -> 143
    //   137: aload_1
    //   138: astore #5
    //   140: goto -> 148
    //   143: getstatic com/baidu/trace/model/CoordType.bd09ll : Lcom/baidu/trace/model/CoordType;
    //   146: astore #5
    //   148: aload #5
    //   150: astore_1
    //   151: aload_0
    //   152: ldc_w 'coord_type'
    //   155: invokevirtual has : (Ljava/lang/String;)Z
    //   158: ifeq -> 237
    //   161: ldc_w java/lang/String
    //   164: aload_3
    //   165: invokevirtual isAssignableFrom : (Ljava/lang/Class;)Z
    //   168: ifeq -> 185
    //   171: aload_0
    //   172: ldc_w 'coord_type'
    //   175: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   178: invokestatic valueOf : (Ljava/lang/String;)Lcom/baidu/trace/model/CoordType;
    //   181: astore_1
    //   182: goto -> 237
    //   185: aload #5
    //   187: astore_1
    //   188: ldc_w java/lang/Integer
    //   191: aload_3
    //   192: invokevirtual isAssignableFrom : (Ljava/lang/Class;)Z
    //   195: ifeq -> 237
    //   198: aload_0
    //   199: ldc_w 'coord_type'
    //   202: invokevirtual getInt : (Ljava/lang/String;)I
    //   205: istore #4
    //   207: iload #4
    //   209: iconst_1
    //   210: if_icmpeq -> 233
    //   213: iload #4
    //   215: iconst_2
    //   216: if_icmpeq -> 226
    //   219: getstatic com/baidu/trace/model/CoordType.bd09ll : Lcom/baidu/trace/model/CoordType;
    //   222: astore_1
    //   223: goto -> 237
    //   226: getstatic com/baidu/trace/model/CoordType.gcj02 : Lcom/baidu/trace/model/CoordType;
    //   229: astore_1
    //   230: goto -> 237
    //   233: getstatic com/baidu/trace/model/CoordType.wgs84 : Lcom/baidu/trace/model/CoordType;
    //   236: astore_1
    //   237: aload_2
    //   238: aload_1
    //   239: invokevirtual setCoordType : (Lcom/baidu/trace/model/CoordType;)V
    //   242: return
  }
  
  private static void a(JSONObject paramJSONObject, Point paramPoint) throws JSONException {
    if (paramJSONObject.has("actual_speed") && paramPoint instanceof SpeedingPoint)
      ((SpeedingPoint)paramPoint).setActualSpeed(paramJSONObject.getDouble("actual_speed")); 
    if (paramJSONObject.has("limit_speed") && paramPoint instanceof SpeedingPoint)
      ((SpeedingPoint)paramPoint).setLimitSpeed(paramJSONObject.getDouble("limit_speed")); 
    if (paramJSONObject.has("acceleration"))
      if (paramPoint instanceof HarshAccelerationPoint) {
        ((HarshAccelerationPoint)paramPoint).setAcceleration(paramJSONObject.getDouble("acceleration"));
      } else if (paramPoint instanceof HarshBreakingPoint) {
        ((HarshBreakingPoint)paramPoint).setAcceleration(paramJSONObject.getDouble("acceleration"));
      }  
    if (paramJSONObject.has("initial_speed"))
      if (paramPoint instanceof HarshAccelerationPoint) {
        ((HarshAccelerationPoint)paramPoint).setInitialSpeed(paramJSONObject.getDouble("initial_speed"));
      } else if (paramPoint instanceof HarshBreakingPoint) {
        ((HarshBreakingPoint)paramPoint).setInitialSpeed(paramJSONObject.getDouble("initial_speed"));
      }  
    if (paramJSONObject.has("end_speed"))
      if (paramPoint instanceof HarshAccelerationPoint) {
        ((HarshAccelerationPoint)paramPoint).setEndSpeed(paramJSONObject.getDouble("end_speed"));
      } else if (paramPoint instanceof HarshBreakingPoint) {
        ((HarshBreakingPoint)paramPoint).setEndSpeed(paramJSONObject.getDouble("end_speed"));
      }  
    if (paramJSONObject.has("centripetal_acceleration") && paramPoint instanceof HarshSteeringPoint)
      ((HarshSteeringPoint)paramPoint).setCentripetalAcceleration(paramJSONObject.getDouble("centripetal_acceleration")); 
    if (paramJSONObject.has("turn_type") && paramPoint instanceof HarshSteeringPoint)
      ((HarshSteeringPoint)paramPoint).setTurnType((TurnType)TurnType.valueOf(TurnType.class, paramJSONObject.getString("turn_type"))); 
    if (paramJSONObject.has("speed") && paramPoint instanceof HarshSteeringPoint)
      ((HarshSteeringPoint)paramPoint).setTurnSpeed(paramJSONObject.getDouble("speed")); 
  }
  
  public static void a(JSONObject paramJSONObject, Point paramPoint, List<String> paramList) throws JSONException {
    // Byte code:
    //   0: aload_0
    //   1: ldc_w 'longitude'
    //   4: invokevirtual has : (Ljava/lang/String;)Z
    //   7: ifeq -> 45
    //   10: aload_0
    //   11: ldc_w 'latitude'
    //   14: invokevirtual has : (Ljava/lang/String;)Z
    //   17: ifeq -> 45
    //   20: aload_1
    //   21: new com/baidu/trace/model/LatLng
    //   24: dup
    //   25: aload_0
    //   26: ldc_w 'latitude'
    //   29: invokevirtual getDouble : (Ljava/lang/String;)D
    //   32: aload_0
    //   33: ldc_w 'longitude'
    //   36: invokevirtual getDouble : (Ljava/lang/String;)D
    //   39: invokespecial <init> : (DD)V
    //   42: invokevirtual setLocation : (Lcom/baidu/trace/model/LatLng;)V
    //   45: aload_2
    //   46: ifnull -> 71
    //   49: aload_2
    //   50: ldc_w 'longitude'
    //   53: invokeinterface contains : (Ljava/lang/Object;)Z
    //   58: ifeq -> 71
    //   61: aload_2
    //   62: ldc_w 'longitude'
    //   65: invokeinterface remove : (Ljava/lang/Object;)Z
    //   70: pop
    //   71: aload_2
    //   72: ifnull -> 97
    //   75: aload_2
    //   76: ldc_w 'latitude'
    //   79: invokeinterface contains : (Ljava/lang/Object;)Z
    //   84: ifeq -> 97
    //   87: aload_2
    //   88: ldc_w 'latitude'
    //   91: invokeinterface remove : (Ljava/lang/Object;)Z
    //   96: pop
    //   97: ldc_w 'coord_type'
    //   100: astore_3
    //   101: aload_0
    //   102: ldc_w 'coord_type'
    //   105: invokevirtual has : (Ljava/lang/String;)Z
    //   108: ifeq -> 140
    //   111: aload_1
    //   112: aload_0
    //   113: ldc_w 'coord_type'
    //   116: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   119: invokestatic valueOf : (Ljava/lang/String;)Lcom/baidu/trace/model/CoordType;
    //   122: invokevirtual setCoordType : (Lcom/baidu/trace/model/CoordType;)V
    //   125: aload_2
    //   126: ifnull -> 175
    //   129: aload_2
    //   130: aload_3
    //   131: invokeinterface remove : (Ljava/lang/Object;)Z
    //   136: pop
    //   137: goto -> 175
    //   140: ldc_w 'coord_type_input'
    //   143: astore_3
    //   144: aload_0
    //   145: ldc_w 'coord_type_input'
    //   148: invokevirtual has : (Ljava/lang/String;)Z
    //   151: ifeq -> 175
    //   154: aload_1
    //   155: aload_0
    //   156: ldc_w 'coord_type_input'
    //   159: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   162: invokestatic valueOf : (Ljava/lang/String;)Lcom/baidu/trace/model/CoordType;
    //   165: invokevirtual setCoordType : (Lcom/baidu/trace/model/CoordType;)V
    //   168: aload_2
    //   169: ifnull -> 175
    //   172: goto -> 129
    //   175: aload_0
    //   176: ldc_w 'address'
    //   179: invokevirtual has : (Ljava/lang/String;)Z
    //   182: ifeq -> 244
    //   185: aload_1
    //   186: instanceof com/baidu/trace/api/analysis/StartPoint
    //   189: ifeq -> 209
    //   192: aload_1
    //   193: checkcast com/baidu/trace/api/analysis/StartPoint
    //   196: aload_0
    //   197: ldc_w 'address'
    //   200: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   203: invokevirtual setAddress : (Ljava/lang/String;)V
    //   206: goto -> 230
    //   209: aload_1
    //   210: instanceof com/baidu/trace/api/analysis/EndPoint
    //   213: ifeq -> 230
    //   216: aload_1
    //   217: checkcast com/baidu/trace/api/analysis/EndPoint
    //   220: aload_0
    //   221: ldc_w 'address'
    //   224: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   227: invokevirtual setAddress : (Ljava/lang/String;)V
    //   230: aload_2
    //   231: ifnull -> 244
    //   234: aload_2
    //   235: ldc_w 'address'
    //   238: invokeinterface remove : (Ljava/lang/Object;)Z
    //   243: pop
    //   244: aload_0
    //   245: ldc_w 'radius'
    //   248: invokevirtual has : (Ljava/lang/String;)Z
    //   251: ifeq -> 279
    //   254: aload_1
    //   255: aload_0
    //   256: ldc_w 'radius'
    //   259: invokevirtual getDouble : (Ljava/lang/String;)D
    //   262: invokevirtual setRadius : (D)V
    //   265: aload_2
    //   266: ifnull -> 279
    //   269: aload_2
    //   270: ldc_w 'radius'
    //   273: invokeinterface remove : (Ljava/lang/Object;)Z
    //   278: pop
    //   279: aload_0
    //   280: ldc_w 'loc_time'
    //   283: invokevirtual has : (Ljava/lang/String;)Z
    //   286: ifeq -> 317
    //   289: aload_1
    //   290: aload_0
    //   291: ldc_w 'loc_time'
    //   294: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   297: invokestatic parseLong : (Ljava/lang/String;)J
    //   300: invokevirtual setLocTime : (J)V
    //   303: aload_2
    //   304: ifnull -> 317
    //   307: aload_2
    //   308: ldc_w 'loc_time'
    //   311: invokeinterface remove : (Ljava/lang/Object;)Z
    //   316: pop
    //   317: aload_0
    //   318: ldc_w 'create_time'
    //   321: invokevirtual has : (Ljava/lang/String;)Z
    //   324: ifeq -> 362
    //   327: aload_1
    //   328: instanceof com/baidu/trace/api/track/TrackPoint
    //   331: ifeq -> 362
    //   334: aload_1
    //   335: checkcast com/baidu/trace/api/track/TrackPoint
    //   338: aload_0
    //   339: ldc_w 'create_time'
    //   342: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   345: invokevirtual setCreateTime : (Ljava/lang/String;)V
    //   348: aload_2
    //   349: ifnull -> 362
    //   352: aload_2
    //   353: ldc_w 'create_time'
    //   356: invokeinterface remove : (Ljava/lang/Object;)Z
    //   361: pop
    //   362: aload_0
    //   363: ldc_w 'direction'
    //   366: invokevirtual has : (Ljava/lang/String;)Z
    //   369: ifeq -> 397
    //   372: aload_1
    //   373: aload_0
    //   374: ldc_w 'direction'
    //   377: invokevirtual getInt : (Ljava/lang/String;)I
    //   380: invokevirtual setDirection : (I)V
    //   383: aload_2
    //   384: ifnull -> 397
    //   387: aload_2
    //   388: ldc_w 'direction'
    //   391: invokeinterface remove : (Ljava/lang/Object;)Z
    //   396: pop
    //   397: aload_0
    //   398: ldc_w 'speed'
    //   401: invokevirtual has : (Ljava/lang/String;)Z
    //   404: ifeq -> 432
    //   407: aload_1
    //   408: aload_0
    //   409: ldc_w 'speed'
    //   412: invokevirtual getDouble : (Ljava/lang/String;)D
    //   415: invokevirtual setSpeed : (D)V
    //   418: aload_2
    //   419: ifnull -> 432
    //   422: aload_2
    //   423: ldc_w 'speed'
    //   426: invokeinterface remove : (Ljava/lang/Object;)Z
    //   431: pop
    //   432: aload_0
    //   433: ldc_w 'height'
    //   436: invokevirtual has : (Ljava/lang/String;)Z
    //   439: ifeq -> 467
    //   442: aload_1
    //   443: aload_0
    //   444: ldc_w 'height'
    //   447: invokevirtual getDouble : (Ljava/lang/String;)D
    //   450: invokevirtual setHeight : (D)V
    //   453: aload_2
    //   454: ifnull -> 467
    //   457: aload_2
    //   458: ldc_w 'height'
    //   461: invokeinterface remove : (Ljava/lang/Object;)Z
    //   466: pop
    //   467: aload_0
    //   468: ldc 'distance'
    //   470: invokevirtual has : (Ljava/lang/String;)Z
    //   473: ifeq -> 509
    //   476: aload_1
    //   477: instanceof com/baidu/trace/api/entity/LatestLocation
    //   480: ifeq -> 509
    //   483: aload_1
    //   484: checkcast com/baidu/trace/api/entity/LatestLocation
    //   487: aload_0
    //   488: ldc 'distance'
    //   490: invokevirtual getDouble : (Ljava/lang/String;)D
    //   493: invokevirtual setDistance : (D)V
    //   496: aload_2
    //   497: ifnull -> 509
    //   500: aload_2
    //   501: ldc 'distance'
    //   503: invokeinterface remove : (Ljava/lang/Object;)Z
    //   508: pop
    //   509: aload_0
    //   510: ldc_w 'floor'
    //   513: invokevirtual has : (Ljava/lang/String;)Z
    //   516: ifeq -> 602
    //   519: aload_1
    //   520: instanceof com/baidu/trace/api/entity/LatestLocation
    //   523: ifeq -> 543
    //   526: aload_1
    //   527: checkcast com/baidu/trace/api/entity/LatestLocation
    //   530: aload_0
    //   531: ldc_w 'floor'
    //   534: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   537: invokevirtual setFloor : (Ljava/lang/String;)V
    //   540: goto -> 588
    //   543: aload_1
    //   544: instanceof com/baidu/trace/api/track/LatestPoint
    //   547: ifeq -> 567
    //   550: aload_1
    //   551: checkcast com/baidu/trace/api/track/LatestPoint
    //   554: aload_0
    //   555: ldc_w 'floor'
    //   558: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   561: invokevirtual setFloor : (Ljava/lang/String;)V
    //   564: goto -> 588
    //   567: aload_1
    //   568: instanceof com/baidu/trace/api/track/TrackPoint
    //   571: ifeq -> 588
    //   574: aload_1
    //   575: checkcast com/baidu/trace/api/track/TrackPoint
    //   578: aload_0
    //   579: ldc_w 'floor'
    //   582: invokevirtual optString : (Ljava/lang/String;)Ljava/lang/String;
    //   585: invokevirtual setFloor : (Ljava/lang/String;)V
    //   588: aload_2
    //   589: ifnull -> 602
    //   592: aload_2
    //   593: ldc_w 'floor'
    //   596: invokeinterface remove : (Ljava/lang/Object;)Z
    //   601: pop
    //   602: aload_0
    //   603: ldc_w 'object_name'
    //   606: invokevirtual has : (Ljava/lang/String;)Z
    //   609: ifeq -> 695
    //   612: aload_1
    //   613: instanceof com/baidu/trace/api/entity/LatestLocation
    //   616: ifeq -> 636
    //   619: aload_1
    //   620: checkcast com/baidu/trace/api/entity/LatestLocation
    //   623: aload_0
    //   624: ldc_w 'object_name'
    //   627: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   630: invokevirtual setObjectName : (Ljava/lang/String;)V
    //   633: goto -> 681
    //   636: aload_1
    //   637: instanceof com/baidu/trace/api/track/TrackPoint
    //   640: ifeq -> 660
    //   643: aload_1
    //   644: checkcast com/baidu/trace/api/track/TrackPoint
    //   647: aload_0
    //   648: ldc_w 'object_name'
    //   651: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   654: invokevirtual setObjectName : (Ljava/lang/String;)V
    //   657: goto -> 681
    //   660: aload_1
    //   661: instanceof com/baidu/trace/api/track/LatestPoint
    //   664: ifeq -> 681
    //   667: aload_1
    //   668: checkcast com/baidu/trace/api/track/LatestPoint
    //   671: aload_0
    //   672: ldc_w 'object_name'
    //   675: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   678: invokevirtual setObjectName : (Ljava/lang/String;)V
    //   681: aload_2
    //   682: ifnull -> 695
    //   685: aload_2
    //   686: ldc_w 'object_name'
    //   689: invokeinterface remove : (Ljava/lang/Object;)Z
    //   694: pop
    //   695: aload_0
    //   696: ldc_w 'road_grade'
    //   699: invokevirtual has : (Ljava/lang/String;)Z
    //   702: ifeq -> 764
    //   705: aload_1
    //   706: instanceof com/baidu/trace/api/track/LatestPoint
    //   709: ifeq -> 729
    //   712: aload_1
    //   713: checkcast com/baidu/trace/api/track/LatestPoint
    //   716: aload_0
    //   717: ldc_w 'road_grade'
    //   720: invokevirtual optString : (Ljava/lang/String;)Ljava/lang/String;
    //   723: invokevirtual setRoadGrade : (Ljava/lang/String;)V
    //   726: goto -> 750
    //   729: aload_1
    //   730: instanceof com/baidu/trace/api/track/TrackPoint
    //   733: ifeq -> 750
    //   736: aload_1
    //   737: checkcast com/baidu/trace/api/track/TrackPoint
    //   740: aload_0
    //   741: ldc_w 'road_grade'
    //   744: invokevirtual optString : (Ljava/lang/String;)Ljava/lang/String;
    //   747: invokevirtual setRoadGrade : (Ljava/lang/String;)V
    //   750: aload_2
    //   751: ifnull -> 764
    //   754: aload_2
    //   755: ldc_w 'road_grade'
    //   758: invokeinterface remove : (Ljava/lang/Object;)Z
    //   763: pop
    //   764: aload_0
    //   765: ldc_w 'road_name'
    //   768: invokevirtual has : (Ljava/lang/String;)Z
    //   771: ifeq -> 809
    //   774: aload_1
    //   775: instanceof com/baidu/trace/api/track/TrackPoint
    //   778: ifeq -> 795
    //   781: aload_1
    //   782: checkcast com/baidu/trace/api/track/TrackPoint
    //   785: aload_0
    //   786: ldc_w 'road_name'
    //   789: invokevirtual optString : (Ljava/lang/String;)Ljava/lang/String;
    //   792: invokevirtual setRoadName : (Ljava/lang/String;)V
    //   795: aload_2
    //   796: ifnull -> 809
    //   799: aload_2
    //   800: ldc_w 'road_name'
    //   803: invokeinterface remove : (Ljava/lang/Object;)Z
    //   808: pop
    //   809: aload_0
    //   810: ldc_w 'locate_mode'
    //   813: invokevirtual has : (Ljava/lang/String;)Z
    //   816: ifeq -> 878
    //   819: aload_1
    //   820: instanceof com/baidu/trace/api/track/LatestPoint
    //   823: ifeq -> 843
    //   826: aload_1
    //   827: checkcast com/baidu/trace/api/track/LatestPoint
    //   830: aload_0
    //   831: ldc_w 'locate_mode'
    //   834: invokevirtual optString : (Ljava/lang/String;)Ljava/lang/String;
    //   837: invokevirtual setLocateMode : (Ljava/lang/String;)V
    //   840: goto -> 864
    //   843: aload_1
    //   844: instanceof com/baidu/trace/api/track/TrackPoint
    //   847: ifeq -> 864
    //   850: aload_1
    //   851: checkcast com/baidu/trace/api/track/TrackPoint
    //   854: aload_0
    //   855: ldc_w 'locate_mode'
    //   858: invokevirtual optString : (Ljava/lang/String;)Ljava/lang/String;
    //   861: invokevirtual setLocateMode : (Ljava/lang/String;)V
    //   864: aload_2
    //   865: ifnull -> 878
    //   868: aload_2
    //   869: ldc_w 'locate_mode'
    //   872: invokeinterface remove : (Ljava/lang/Object;)Z
    //   877: pop
    //   878: aload_0
    //   879: ldc_w 'transport_mode'
    //   882: invokevirtual has : (Ljava/lang/String;)Z
    //   885: ifeq -> 947
    //   888: aload_1
    //   889: instanceof com/baidu/trace/api/track/LatestPoint
    //   892: ifeq -> 912
    //   895: aload_1
    //   896: checkcast com/baidu/trace/api/track/LatestPoint
    //   899: aload_0
    //   900: ldc_w 'transport_mode'
    //   903: invokevirtual optString : (Ljava/lang/String;)Ljava/lang/String;
    //   906: invokevirtual setTransportMode : (Ljava/lang/String;)V
    //   909: goto -> 933
    //   912: aload_1
    //   913: instanceof com/baidu/trace/api/track/TrackPoint
    //   916: ifeq -> 933
    //   919: aload_1
    //   920: checkcast com/baidu/trace/api/track/TrackPoint
    //   923: aload_0
    //   924: ldc_w 'transport_mode'
    //   927: invokevirtual optString : (Ljava/lang/String;)Ljava/lang/String;
    //   930: invokevirtual setTransportMode : (Ljava/lang/String;)V
    //   933: aload_2
    //   934: ifnull -> 947
    //   937: aload_2
    //   938: ldc_w 'transport_mode'
    //   941: invokeinterface remove : (Ljava/lang/Object;)Z
    //   946: pop
    //   947: aload_0
    //   948: ldc_w '_supplement'
    //   951: invokevirtual has : (Ljava/lang/String;)Z
    //   954: ifeq -> 971
    //   957: aload_1
    //   958: checkcast com/baidu/trace/api/track/TrackPoint
    //   961: aload_0
    //   962: ldc_w '_supplement'
    //   965: invokevirtual optInt : (Ljava/lang/String;)I
    //   968: invokevirtual setSupplement : (I)V
    //   971: aload_0
    //   972: ldc_w 'car_limit_speed'
    //   975: invokevirtual has : (Ljava/lang/String;)Z
    //   978: ifeq -> 995
    //   981: aload_1
    //   982: checkcast com/baidu/trace/api/track/TrackPoint
    //   985: aload_0
    //   986: ldc_w 'car_limit_speed'
    //   989: invokevirtual optDouble : (Ljava/lang/String;)D
    //   992: invokevirtual setCarLimitSpeed : (D)V
    //   995: new java/util/HashMap
    //   998: dup
    //   999: invokespecial <init> : ()V
    //   1002: astore_3
    //   1003: aload_2
    //   1004: ifnull -> 1061
    //   1007: aload_2
    //   1008: invokeinterface isEmpty : ()Z
    //   1013: ifne -> 1061
    //   1016: aload_2
    //   1017: invokeinterface iterator : ()Ljava/util/Iterator;
    //   1022: astore #4
    //   1024: aload #4
    //   1026: invokeinterface hasNext : ()Z
    //   1031: ifeq -> 1061
    //   1034: aload #4
    //   1036: invokeinterface next : ()Ljava/lang/Object;
    //   1041: checkcast java/lang/String
    //   1044: astore_2
    //   1045: aload_3
    //   1046: aload_2
    //   1047: aload_0
    //   1048: aload_2
    //   1049: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   1052: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   1057: pop
    //   1058: goto -> 1024
    //   1061: aload_1
    //   1062: instanceof com/baidu/trace/api/entity/LatestLocation
    //   1065: ifeq -> 1077
    //   1068: aload_1
    //   1069: checkcast com/baidu/trace/api/entity/LatestLocation
    //   1072: aload_3
    //   1073: invokevirtual setColumns : (Ljava/util/Map;)V
    //   1076: return
    //   1077: aload_1
    //   1078: instanceof com/baidu/trace/api/track/TrackPoint
    //   1081: ifeq -> 1093
    //   1084: aload_1
    //   1085: checkcast com/baidu/trace/api/track/TrackPoint
    //   1088: aload_3
    //   1089: invokevirtual setColumns : (Ljava/util/Map;)V
    //   1092: return
    //   1093: aload_1
    //   1094: instanceof com/baidu/trace/api/track/LatestPoint
    //   1097: ifeq -> 1108
    //   1100: aload_1
    //   1101: checkcast com/baidu/trace/api/track/LatestPoint
    //   1104: aload_3
    //   1105: invokevirtual setColumns : (Ljava/util/Map;)V
    //   1108: return
    //   1109: astore_3
    //   1110: goto -> 303
    // Exception table:
    //   from	to	target	type
    //   289	303	1109	java/lang/Exception
  }
  
  public static boolean b(String paramString, BaseResponse paramBaseResponse) {
    try {
      JSONObject jSONObject = new JSONObject();
      this(paramString);
      boolean bool = jSONObject.has("status_sp");
      if (bool) {
        int i = jSONObject.getInt("status_sp");
        if (i != 1) {
          switch (i) {
            default:
              paramBaseResponse.setStatus(14001);
              paramString = "请求失败";
              paramBaseResponse.setMessage(paramString);
              return false;
            case 105:
            case 108:
              d.a();
              paramBaseResponse.setStatus(14004);
              paramString = "鉴权失败";
              paramBaseResponse.setMessage(paramString);
              return false;
            case 104:
            case 106:
            case 107:
              break;
          } 
          d.a();
          paramBaseResponse.setStatus(14003);
          paramString = "鉴权未完成";
        } else {
          paramBaseResponse.setStatus(i);
          paramBaseResponse.setMessage("服务内部错误");
          return false;
        } 
      } else {
        if (jSONObject.has("status"))
          paramBaseResponse.setStatus(jSONObject.getInt("status")); 
        if (jSONObject.has("message")) {
          paramString = jSONObject.getString("message");
        } else {
          if (jSONObject.has("status"))
            if (jSONObject.getInt("status") != 0) {
              paramBaseResponse.setMessage("服务内部错误");
            } else {
              paramString = "成功";
              paramBaseResponse.setMessage(paramString);
            }  
          return true;
        } 
        paramBaseResponse.setMessage(paramString);
      } 
      paramBaseResponse.setMessage(paramString);
      return false;
    } catch (Exception exception) {
      paramBaseResponse.setStatus(14000);
      paramBaseResponse.setMessage("响应解析失败");
      return false;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\bl.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */