package com.baidu.trace;

import com.baidu.trace.api.analysis.DrivingBehaviorRequest;
import com.baidu.trace.api.analysis.DrivingBehaviorResponse;
import com.baidu.trace.api.analysis.OnAnalysisListener;
import com.baidu.trace.api.analysis.StayPointRequest;
import com.baidu.trace.api.analysis.StayPointResponse;
import com.baidu.trace.api.analysis.ThresholdOption;
import com.baidu.trace.b.a;
import com.baidu.trace.b.g;
import com.baidu.trace.model.BaseRequest;
import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.ProcessOption;
import java.util.TreeMap;

public class a {
  public byte a;
  
  protected static void a(DrivingBehaviorRequest paramDrivingBehaviorRequest, OnAnalysisListener paramOnAnalysisListener) {
    a((BaseRequest)paramDrivingBehaviorRequest, paramDrivingBehaviorRequest.getEntityName(), paramDrivingBehaviorRequest.getServiceId(), paramDrivingBehaviorRequest.getStartTime(), paramDrivingBehaviorRequest.getEndTime(), "analysis/drivingbehavior", 2, 0, 0, paramDrivingBehaviorRequest.getSpeedingThreshold(), paramDrivingBehaviorRequest.getThresholdOption(), paramDrivingBehaviorRequest.getProcessOption(), paramDrivingBehaviorRequest.getCoordTypeOutput(), paramOnAnalysisListener);
  }
  
  protected static void a(StayPointRequest paramStayPointRequest, OnAnalysisListener paramOnAnalysisListener) {
    a((BaseRequest)paramStayPointRequest, paramStayPointRequest.getEntityName(), paramStayPointRequest.getServiceId(), paramStayPointRequest.getStartTime(), paramStayPointRequest.getEndTime(), "analysis/staypoint", 1, paramStayPointRequest.getStayTime(), paramStayPointRequest.getStayRadius(), 0, null, paramStayPointRequest.getProcessOption(), paramStayPointRequest.getCoordTypeOutput(), paramOnAnalysisListener);
  }
  
  private static void a(ThresholdOption paramThresholdOption, TreeMap<String, String> paramTreeMap) {
    if (paramThresholdOption.getSpeedingThreshold() > 0.0D)
      paramTreeMap.put("speeding_threshold", String.valueOf(paramThresholdOption.getSpeedingThreshold())); 
    if (paramThresholdOption.getHarshAccelerationThreshold() > 0.0D)
      paramTreeMap.put("harsh_acceleration_threshold", String.valueOf(paramThresholdOption.getHarshAccelerationThreshold())); 
    if (paramThresholdOption.getHarshBreakingThreshold() < 0.0D)
      paramTreeMap.put("harsh_breaking_threshold", String.valueOf(paramThresholdOption.getHarshBreakingThreshold())); 
    if (paramThresholdOption.getHarshSteeringThreshold() > 0.0D)
      paramTreeMap.put("harsh_steering_threshold", String.valueOf(paramThresholdOption.getHarshSteeringThreshold())); 
  }
  
  public static void a(BaseRequest paramBaseRequest, int paramInt1, boolean paramBoolean, int paramInt2, String paramString, OnAnalysisListener paramOnAnalysisListener) {
    // Byte code:
    //   0: ldc 'stay_point'
    //   2: astore #9
    //   4: ldc 'duration'
    //   6: astore #8
    //   8: aload_0
    //   9: invokevirtual getTag : ()I
    //   12: istore #6
    //   14: iload_1
    //   15: iconst_1
    //   16: if_icmpeq -> 69
    //   19: iload_1
    //   20: iconst_2
    //   21: if_icmpeq -> 27
    //   24: goto -> 68
    //   27: new com/baidu/trace/api/analysis/DrivingBehaviorResponse
    //   30: dup
    //   31: iload #6
    //   33: iload_3
    //   34: aload #4
    //   36: invokespecial <init> : (IILjava/lang/String;)V
    //   39: astore #7
    //   41: iload_2
    //   42: ifeq -> 59
    //   45: aload #4
    //   47: aload_0
    //   48: checkcast com/baidu/trace/api/analysis/DrivingBehaviorRequest
    //   51: invokevirtual getCoordTypeOutput : ()Lcom/baidu/trace/model/CoordType;
    //   54: aload #7
    //   56: invokestatic a : (Ljava/lang/String;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;)V
    //   59: aload #5
    //   61: aload #7
    //   63: invokeinterface onDrivingBehaviorCallback : (Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;)V
    //   68: return
    //   69: new com/baidu/trace/api/analysis/StayPointResponse
    //   72: dup
    //   73: iload #6
    //   75: iload_3
    //   76: aload #4
    //   78: invokespecial <init> : (IILjava/lang/String;)V
    //   81: astore_0
    //   82: aload_0
    //   83: astore #7
    //   85: iload_2
    //   86: ifeq -> 462
    //   89: aload_0
    //   90: astore #7
    //   92: new org/json/JSONObject
    //   95: astore #10
    //   97: aload_0
    //   98: astore #7
    //   100: aload #10
    //   102: aload #4
    //   104: invokespecial <init> : (Ljava/lang/String;)V
    //   107: aload_0
    //   108: astore #7
    //   110: aload #4
    //   112: aload_0
    //   113: invokestatic b : (Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    //   116: ifne -> 125
    //   119: aload_0
    //   120: astore #7
    //   122: goto -> 462
    //   125: aload_0
    //   126: astore #7
    //   128: aload #10
    //   130: ldc 'staypoint_num'
    //   132: invokevirtual has : (Ljava/lang/String;)Z
    //   135: ifeq -> 152
    //   138: aload_0
    //   139: astore #7
    //   141: aload_0
    //   142: aload #10
    //   144: ldc 'staypoint_num'
    //   146: invokevirtual getInt : (Ljava/lang/String;)I
    //   149: invokevirtual setStayPointNum : (I)V
    //   152: aload_0
    //   153: astore #7
    //   155: new java/util/ArrayList
    //   158: astore #11
    //   160: aload_0
    //   161: astore #7
    //   163: aload #11
    //   165: invokespecial <init> : ()V
    //   168: aload_0
    //   169: astore #4
    //   171: aload_0
    //   172: astore #7
    //   174: aload #10
    //   176: ldc 'stay_points'
    //   178: invokevirtual has : (Ljava/lang/String;)Z
    //   181: ifeq -> 441
    //   184: aload_0
    //   185: astore #7
    //   187: aload #10
    //   189: ldc 'stay_points'
    //   191: invokevirtual getJSONArray : (Ljava/lang/String;)Lorg/json/JSONArray;
    //   194: astore #10
    //   196: aload_0
    //   197: astore #7
    //   199: aload #10
    //   201: invokevirtual length : ()I
    //   204: istore_3
    //   205: iconst_0
    //   206: istore_1
    //   207: aload_0
    //   208: astore #4
    //   210: iload_1
    //   211: iload_3
    //   212: if_icmpge -> 441
    //   215: aload_0
    //   216: astore #7
    //   218: new com/baidu/trace/api/analysis/StayPoint
    //   221: astore #4
    //   223: aload_0
    //   224: astore #7
    //   226: aload #4
    //   228: invokespecial <init> : ()V
    //   231: aload_0
    //   232: astore #7
    //   234: aload #10
    //   236: iload_1
    //   237: invokevirtual getJSONObject : (I)Lorg/json/JSONObject;
    //   240: astore #12
    //   242: aload_0
    //   243: astore #7
    //   245: aload #12
    //   247: ldc 'start_time'
    //   249: invokevirtual has : (Ljava/lang/String;)Z
    //   252: istore_2
    //   253: iload_2
    //   254: ifeq -> 272
    //   257: aload #4
    //   259: aload #12
    //   261: ldc 'start_time'
    //   263: invokevirtual getLong : (Ljava/lang/String;)J
    //   266: invokevirtual setStartTime : (J)V
    //   269: goto -> 272
    //   272: aload #12
    //   274: ldc 'end_time'
    //   276: invokevirtual has : (Ljava/lang/String;)Z
    //   279: ifeq -> 294
    //   282: aload #4
    //   284: aload #12
    //   286: ldc 'end_time'
    //   288: invokevirtual getLong : (Ljava/lang/String;)J
    //   291: invokevirtual setEndTime : (J)V
    //   294: aload #12
    //   296: aload #8
    //   298: invokevirtual has : (Ljava/lang/String;)Z
    //   301: ifeq -> 316
    //   304: aload #4
    //   306: aload #12
    //   308: aload #8
    //   310: invokevirtual getInt : (Ljava/lang/String;)I
    //   313: invokevirtual setDuration : (I)V
    //   316: aload #12
    //   318: aload #9
    //   320: invokevirtual has : (Ljava/lang/String;)Z
    //   323: ifeq -> 417
    //   326: aload #12
    //   328: aload #9
    //   330: invokevirtual getJSONObject : (Ljava/lang/String;)Lorg/json/JSONObject;
    //   333: astore #12
    //   335: aload #12
    //   337: ldc 'longitude'
    //   339: invokevirtual has : (Ljava/lang/String;)Z
    //   342: ifeq -> 389
    //   345: aload #12
    //   347: ldc 'latitude'
    //   349: invokevirtual has : (Ljava/lang/String;)Z
    //   352: ifeq -> 389
    //   355: new com/baidu/trace/model/LatLng
    //   358: astore #7
    //   360: aload #7
    //   362: aload #12
    //   364: ldc 'latitude'
    //   366: invokevirtual getDouble : (Ljava/lang/String;)D
    //   369: aload #12
    //   371: ldc 'longitude'
    //   373: invokevirtual getDouble : (Ljava/lang/String;)D
    //   376: invokespecial <init> : (DD)V
    //   379: aload #4
    //   381: aload #7
    //   383: invokevirtual setLocation : (Lcom/baidu/trace/model/LatLng;)V
    //   386: goto -> 389
    //   389: aload #12
    //   391: ldc 'coord_type'
    //   393: invokevirtual has : (Ljava/lang/String;)Z
    //   396: ifeq -> 417
    //   399: aload #4
    //   401: aload #12
    //   403: ldc 'coord_type'
    //   405: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   408: invokestatic valueOf : (Ljava/lang/String;)Lcom/baidu/trace/model/CoordType;
    //   411: invokevirtual setCoordType : (Lcom/baidu/trace/model/CoordType;)V
    //   414: goto -> 417
    //   417: aload #11
    //   419: aload #4
    //   421: invokeinterface add : (Ljava/lang/Object;)Z
    //   426: pop
    //   427: iinc #1, 1
    //   430: goto -> 207
    //   433: astore #4
    //   435: aload_0
    //   436: astore #7
    //   438: goto -> 462
    //   441: aload #4
    //   443: astore #7
    //   445: aload #4
    //   447: aload #11
    //   449: invokevirtual setStayPoints : (Ljava/util/List;)V
    //   452: aload #4
    //   454: astore #7
    //   456: goto -> 462
    //   459: astore_0
    //   460: aload_0
    //   461: athrow
    //   462: aload #5
    //   464: aload #7
    //   466: invokeinterface onStayPointCallback : (Lcom/baidu/trace/api/analysis/StayPointResponse;)V
    //   471: return
    //   472: astore_0
    //   473: goto -> 462
    // Exception table:
    //   from	to	target	type
    //   92	97	472	java/lang/Exception
    //   92	97	459	finally
    //   100	107	472	java/lang/Exception
    //   100	107	459	finally
    //   110	119	472	java/lang/Exception
    //   110	119	459	finally
    //   128	138	472	java/lang/Exception
    //   128	138	459	finally
    //   141	152	472	java/lang/Exception
    //   141	152	459	finally
    //   155	160	472	java/lang/Exception
    //   155	160	459	finally
    //   163	168	472	java/lang/Exception
    //   163	168	459	finally
    //   174	184	472	java/lang/Exception
    //   174	184	459	finally
    //   187	196	472	java/lang/Exception
    //   187	196	459	finally
    //   199	205	472	java/lang/Exception
    //   199	205	459	finally
    //   218	223	472	java/lang/Exception
    //   218	223	459	finally
    //   226	231	472	java/lang/Exception
    //   226	231	459	finally
    //   234	242	472	java/lang/Exception
    //   234	242	459	finally
    //   245	253	472	java/lang/Exception
    //   245	253	459	finally
    //   257	269	433	java/lang/Exception
    //   257	269	459	finally
    //   272	294	433	java/lang/Exception
    //   272	294	459	finally
    //   294	316	433	java/lang/Exception
    //   294	316	459	finally
    //   316	386	433	java/lang/Exception
    //   316	386	459	finally
    //   389	414	433	java/lang/Exception
    //   389	414	459	finally
    //   417	427	433	java/lang/Exception
    //   417	427	459	finally
    //   445	452	472	java/lang/Exception
    //   445	452	459	finally
  }
  
  private static void a(BaseRequest paramBaseRequest, String paramString1, long paramLong1, long paramLong2, long paramLong3, String paramString2, int paramInt1, int paramInt2, int paramInt3, int paramInt4, ThresholdOption paramThresholdOption, ProcessOption paramProcessOption, CoordType paramCoordType, OnAnalysisListener paramOnAnalysisListener) {
    if (!g.a(paramString1)) {
      if (paramBaseRequest instanceof StayPointRequest) {
        paramOnAnalysisListener.onStayPointCallback(new StayPointResponse(paramBaseRequest.getTag(), 2, "entityName参数错误"));
        return;
      } 
      if (paramBaseRequest instanceof DrivingBehaviorRequest)
        paramOnAnalysisListener.onDrivingBehaviorCallback(new DrivingBehaviorResponse(paramBaseRequest.getTag(), 2, "entityName参数错误")); 
      return;
    } 
    TreeMap<Object, Object> treeMap = new TreeMap<>();
    treeMap.put("entity_name", paramString1);
    if (paramLong2 > 0L)
      treeMap.put("start_time", String.valueOf(paramLong2)); 
    if (paramLong3 > 0L)
      treeMap.put("end_time", String.valueOf(paramLong3)); 
    if (paramInt2 > 0)
      treeMap.put("stay_time", String.valueOf(paramInt2)); 
    if (paramInt3 > 0)
      treeMap.put("stay_radius", String.valueOf(paramInt3)); 
    if (paramThresholdOption != null)
      a(paramThresholdOption, (TreeMap)treeMap); 
    if (paramInt4 > 0)
      treeMap.put("speeding_threshold", String.valueOf(paramInt4)); 
    av.a(paramProcessOption, (TreeMap)treeMap);
    if (paramCoordType != null)
      treeMap.put("coord_type_output", paramCoordType.name()); 
    a.a(paramBaseRequest, 4, paramString2, a.c.a, paramInt1, av.a((TreeMap)treeMap, paramLong1, a.c.a), paramOnAnalysisListener);
    treeMap.clear();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\a.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */