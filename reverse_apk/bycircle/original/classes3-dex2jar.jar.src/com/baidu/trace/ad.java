package com.baidu.trace;

import android.content.Context;
import android.text.TextUtils;
import com.baidu.trace.api.entity.FilterCondition;
import com.baidu.trace.api.entity.LocRequest;
import com.baidu.trace.api.entity.OnEntityListener;
import com.baidu.trace.api.entity.SortBy;
import com.baidu.trace.b.g;
import com.baidu.trace.model.BaseRequest;
import com.baidu.trace.model.LatLng;
import com.baidu.trace.model.TraceLocation;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

public final class ad {
  private static String a = "";
  
  private static f b;
  
  private static String a(List<String> paramList) {
    StringBuffer stringBuffer = new StringBuffer();
    for (String str : paramList) {
      try {
        stringBuffer.append(URLEncoder.encode(str, "UTF-8")).append(",");
      } catch (Exception exception) {
        stringBuffer.append(str).append(",");
      } 
    } 
    return TextUtils.isEmpty(stringBuffer.toString()) ? "" : stringBuffer.substring(0, stringBuffer.length() - 1);
  }
  
  private static String a(Map<String, String> paramMap) {
    StringBuffer stringBuffer = new StringBuffer();
    for (Map.Entry<String, String> entry : paramMap.entrySet()) {
      try {
        stringBuffer.append((String)entry.getKey()).append(":").append(URLEncoder.encode((String)entry.getValue(), "UTF-8")).append("|");
      } catch (Exception exception) {
        stringBuffer.append((String)entry.getKey()).append(":").append((String)entry.getValue()).append("|");
      } 
    } 
    return TextUtils.isEmpty(stringBuffer.toString()) ? "" : stringBuffer.substring(0, stringBuffer.length() - 1);
  }
  
  protected static void a(Context paramContext, LocRequest paramLocRequest, OnEntityListener paramOnEntityListener) {
    if (b == null)
      b = new f(paramContext); 
    boolean bool2 = g.d(paramContext);
    boolean bool1 = g.e(paramContext);
    boolean bool3 = g.f(paramContext);
    if ((!bool1 || !bool3) && !bool2) {
      g.a("BaiduTraceSDK", "Need ACCESS_WIFI_STATE or ACCESS_FINE_LOCATION permission to get wifi information");
      paramOnEntityListener.onReceiveLocation(new TraceLocation(paramLocRequest.getTag(), 14001, "请求失败"));
      return;
    } 
    if (!g.c(paramContext) || TextUtils.isEmpty(a))
      a = b.a(); 
    if (TextUtils.isEmpty(a)) {
      paramOnEntityListener.onReceiveLocation(new TraceLocation(paramLocRequest.getTag(), 14001, "请求失败"));
      return;
    } 
    ac.a(paramLocRequest, a, paramOnEntityListener);
  }
  
  protected static void a(FilterCondition paramFilterCondition, TreeMap<String, String> paramTreeMap) {
    if (paramFilterCondition == null)
      return; 
    StringBuffer stringBuffer = new StringBuffer("");
    if (paramFilterCondition.getEntityNames() != null && !paramFilterCondition.getEntityNames().isEmpty())
      stringBuffer.append("entity_names:").append(a(paramFilterCondition.getEntityNames())); 
    if (paramFilterCondition.getActiveTime() > 0L)
      stringBuffer.append("|active_time:").append(paramFilterCondition.getActiveTime()); 
    if (paramFilterCondition.getInActiveTime() > 0L)
      stringBuffer.append("|inactive_time:").append(paramFilterCondition.getInActiveTime()); 
    if (paramFilterCondition.getColumns() != null && !paramFilterCondition.getColumns().isEmpty())
      stringBuffer.append("|").append(a(paramFilterCondition.getColumns())); 
    if (stringBuffer.length() > 0 && stringBuffer.charAt(0) == '|')
      stringBuffer.replace(0, 1, ""); 
    if (!TextUtils.isEmpty(stringBuffer.toString()))
      paramTreeMap.put("filter", stringBuffer.toString()); 
  }
  
  protected static void a(SortBy paramSortBy, TreeMap<String, String> paramTreeMap) {
    if (paramSortBy == null)
      return; 
    StringBuffer stringBuffer = new StringBuffer();
    stringBuffer.append(paramSortBy.getFieldName()).append(":").append(paramSortBy.getSortType().name());
    try {
      paramTreeMap.put("sortby", URLEncoder.encode(stringBuffer.toString(), "UTF-8"));
      return;
    } catch (UnsupportedEncodingException unsupportedEncodingException) {
      paramTreeMap.put("sortby", stringBuffer.toString());
      return;
    } 
  }
  
  public static void a(BaseRequest paramBaseRequest, int paramInt1, boolean paramBoolean, int paramInt2, String paramString, OnEntityListener paramOnEntityListener) {
    // Byte code:
    //   0: aload_0
    //   1: invokevirtual getTag : ()I
    //   4: istore #6
    //   6: iload_1
    //   7: tableswitch default -> 60, 1 -> 734, 2 -> 703, 3 -> 672, 4 -> 641, 5 -> 265, 6 -> 225, 7 -> 185, 8 -> 145, 9 -> 105, 10 -> 63
    //   60: goto -> 773
    //   63: new com/baidu/trace/api/entity/DistrictSearchResponse
    //   66: dup
    //   67: iload #6
    //   69: iload_3
    //   70: aload #4
    //   72: invokespecial <init> : (IILjava/lang/String;)V
    //   75: astore #7
    //   77: iload_2
    //   78: ifeq -> 95
    //   81: aload #4
    //   83: aload_0
    //   84: checkcast com/baidu/trace/api/entity/DistrictSearchRequest
    //   87: invokevirtual getCoordTypeOutput : ()Lcom/baidu/trace/model/CoordType;
    //   90: aload #7
    //   92: invokestatic a : (Ljava/lang/String;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/entity/CommonResponse;)V
    //   95: aload #5
    //   97: aload #7
    //   99: invokevirtual onDistrictSearchCallback : (Lcom/baidu/trace/api/entity/DistrictSearchResponse;)V
    //   102: goto -> 773
    //   105: new com/baidu/trace/api/entity/PolygonSearchResponse
    //   108: dup
    //   109: iload #6
    //   111: iload_3
    //   112: aload #4
    //   114: invokespecial <init> : (IILjava/lang/String;)V
    //   117: astore #7
    //   119: iload_2
    //   120: ifeq -> 137
    //   123: aload #4
    //   125: aload_0
    //   126: checkcast com/baidu/trace/api/entity/PolygonSearchRequest
    //   129: invokevirtual getCoordTypeOutput : ()Lcom/baidu/trace/model/CoordType;
    //   132: aload #7
    //   134: invokestatic a : (Ljava/lang/String;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/entity/CommonResponse;)V
    //   137: aload #5
    //   139: aload #7
    //   141: invokevirtual onPolygonSearchCallback : (Lcom/baidu/trace/api/entity/PolygonSearchResponse;)V
    //   144: return
    //   145: new com/baidu/trace/api/entity/AroundSearchResponse
    //   148: dup
    //   149: iload #6
    //   151: iload_3
    //   152: aload #4
    //   154: invokespecial <init> : (IILjava/lang/String;)V
    //   157: astore #7
    //   159: iload_2
    //   160: ifeq -> 177
    //   163: aload #4
    //   165: aload_0
    //   166: checkcast com/baidu/trace/api/entity/AroundSearchRequest
    //   169: invokevirtual getCoordTypeOutput : ()Lcom/baidu/trace/model/CoordType;
    //   172: aload #7
    //   174: invokestatic a : (Ljava/lang/String;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/entity/CommonResponse;)V
    //   177: aload #5
    //   179: aload #7
    //   181: invokevirtual onAroundSearchCallback : (Lcom/baidu/trace/api/entity/AroundSearchResponse;)V
    //   184: return
    //   185: new com/baidu/trace/api/entity/BoundSearchResponse
    //   188: dup
    //   189: iload #6
    //   191: iload_3
    //   192: aload #4
    //   194: invokespecial <init> : (IILjava/lang/String;)V
    //   197: astore #7
    //   199: iload_2
    //   200: ifeq -> 217
    //   203: aload #4
    //   205: aload_0
    //   206: checkcast com/baidu/trace/api/entity/BoundSearchRequest
    //   209: invokevirtual getCoordTypeOutput : ()Lcom/baidu/trace/model/CoordType;
    //   212: aload #7
    //   214: invokestatic a : (Ljava/lang/String;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/entity/CommonResponse;)V
    //   217: aload #5
    //   219: aload #7
    //   221: invokevirtual onBoundSearchCallback : (Lcom/baidu/trace/api/entity/BoundSearchResponse;)V
    //   224: return
    //   225: new com/baidu/trace/api/entity/SearchResponse
    //   228: dup
    //   229: iload #6
    //   231: iload_3
    //   232: aload #4
    //   234: invokespecial <init> : (IILjava/lang/String;)V
    //   237: astore #7
    //   239: iload_2
    //   240: ifeq -> 257
    //   243: aload #4
    //   245: aload_0
    //   246: checkcast com/baidu/trace/api/entity/SearchRequest
    //   249: invokevirtual getCoordTypeOutput : ()Lcom/baidu/trace/model/CoordType;
    //   252: aload #7
    //   254: invokestatic a : (Ljava/lang/String;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/entity/CommonResponse;)V
    //   257: aload #5
    //   259: aload #7
    //   261: invokevirtual onSearchEntityCallback : (Lcom/baidu/trace/api/entity/SearchResponse;)V
    //   264: return
    //   265: new com/baidu/trace/model/TraceLocation
    //   268: dup
    //   269: iload #6
    //   271: iload_3
    //   272: aload #4
    //   274: invokespecial <init> : (IILjava/lang/String;)V
    //   277: astore_0
    //   278: iload_2
    //   279: ifeq -> 634
    //   282: aload_0
    //   283: getstatic com/baidu/trace/model/LocType.NET_WORK : Lcom/baidu/trace/model/LocType;
    //   286: invokevirtual setLocType : (Lcom/baidu/trace/model/LocType;)V
    //   289: aload #4
    //   291: aload_0
    //   292: invokestatic b : (Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    //   295: ifne -> 301
    //   298: goto -> 634
    //   301: new org/json/JSONObject
    //   304: astore #7
    //   306: aload #7
    //   308: aload #4
    //   310: invokespecial <init> : (Ljava/lang/String;)V
    //   313: aload #7
    //   315: ldc_w 'result'
    //   318: invokevirtual has : (Ljava/lang/String;)Z
    //   321: ifne -> 327
    //   324: goto -> 634
    //   327: aload #7
    //   329: ldc_w 'result'
    //   332: invokevirtual getJSONObject : (Ljava/lang/String;)Lorg/json/JSONObject;
    //   335: astore #8
    //   337: aload #8
    //   339: ldc_w 'content'
    //   342: invokevirtual has : (Ljava/lang/String;)Z
    //   345: ifeq -> 577
    //   348: aload #8
    //   350: ldc_w 'content'
    //   353: invokevirtual getJSONObject : (Ljava/lang/String;)Lorg/json/JSONObject;
    //   356: astore #4
    //   358: aload #4
    //   360: ldc_w 'point'
    //   363: invokevirtual has : (Ljava/lang/String;)Z
    //   366: ifeq -> 465
    //   369: aload #4
    //   371: ldc_w 'point'
    //   374: invokevirtual getJSONObject : (Ljava/lang/String;)Lorg/json/JSONObject;
    //   377: astore #7
    //   379: aload #7
    //   381: ldc_w 'y'
    //   384: invokevirtual has : (Ljava/lang/String;)Z
    //   387: ifeq -> 422
    //   390: aload #7
    //   392: ldc_w 'y'
    //   395: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   398: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   401: ifne -> 422
    //   404: aload_0
    //   405: aload #7
    //   407: ldc_w 'y'
    //   410: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   413: invokestatic parseDouble : (Ljava/lang/String;)D
    //   416: invokevirtual setLatitude : (D)V
    //   419: goto -> 422
    //   422: aload #7
    //   424: ldc_w 'x'
    //   427: invokevirtual has : (Ljava/lang/String;)Z
    //   430: ifeq -> 465
    //   433: aload #7
    //   435: ldc_w 'x'
    //   438: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   441: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   444: ifne -> 465
    //   447: aload_0
    //   448: aload #7
    //   450: ldc_w 'x'
    //   453: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   456: invokestatic parseDouble : (Ljava/lang/String;)D
    //   459: invokevirtual setLongitude : (D)V
    //   462: goto -> 465
    //   465: aload #4
    //   467: ldc_w 'floor'
    //   470: invokevirtual has : (Ljava/lang/String;)Z
    //   473: ifeq -> 488
    //   476: aload_0
    //   477: aload #4
    //   479: ldc_w 'floor'
    //   482: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   485: invokevirtual setFloor : (Ljava/lang/String;)V
    //   488: aload #4
    //   490: ldc_w 'indoor'
    //   493: invokevirtual has : (Ljava/lang/String;)Z
    //   496: ifeq -> 511
    //   499: aload_0
    //   500: aload #4
    //   502: ldc_w 'indoor'
    //   505: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   508: invokevirtual setIndoor : (Ljava/lang/String;)V
    //   511: aload #4
    //   513: ldc_w 'bldg'
    //   516: invokevirtual has : (Ljava/lang/String;)Z
    //   519: ifeq -> 534
    //   522: aload_0
    //   523: aload #4
    //   525: ldc_w 'bldg'
    //   528: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   531: invokevirtual setBuilding : (Ljava/lang/String;)V
    //   534: aload #4
    //   536: ldc_w 'radius'
    //   539: invokevirtual has : (Ljava/lang/String;)Z
    //   542: ifeq -> 574
    //   545: aload #4
    //   547: ldc_w 'radius'
    //   550: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   553: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   556: ifne -> 574
    //   559: aload_0
    //   560: aload #4
    //   562: ldc_w 'radius'
    //   565: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   568: invokestatic parseDouble : (Ljava/lang/String;)D
    //   571: invokevirtual setRadius : (D)V
    //   574: goto -> 577
    //   577: aload #8
    //   579: ldc_w 'result'
    //   582: invokevirtual has : (Ljava/lang/String;)Z
    //   585: ifeq -> 621
    //   588: aload #8
    //   590: ldc_w 'result'
    //   593: invokevirtual getJSONObject : (Ljava/lang/String;)Lorg/json/JSONObject;
    //   596: astore #4
    //   598: aload #4
    //   600: ldc_w 'time'
    //   603: invokevirtual has : (Ljava/lang/String;)Z
    //   606: ifeq -> 621
    //   609: aload_0
    //   610: aload #4
    //   612: ldc_w 'time'
    //   615: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   618: invokevirtual setTime : (Ljava/lang/String;)V
    //   621: aload_0
    //   622: getstatic com/baidu/trace/model/CoordType.bd09ll : Lcom/baidu/trace/model/CoordType;
    //   625: invokevirtual setCoordType : (Lcom/baidu/trace/model/CoordType;)V
    //   628: goto -> 634
    //   631: astore_0
    //   632: aload_0
    //   633: athrow
    //   634: aload #5
    //   636: aload_0
    //   637: invokevirtual onReceiveLocation : (Lcom/baidu/trace/model/TraceLocation;)V
    //   640: return
    //   641: new com/baidu/trace/api/entity/UpdateEntityResponse
    //   644: dup
    //   645: iload #6
    //   647: iload_3
    //   648: aload #4
    //   650: invokespecial <init> : (IILjava/lang/String;)V
    //   653: astore_0
    //   654: iload_2
    //   655: ifeq -> 665
    //   658: aload #4
    //   660: aload_0
    //   661: invokestatic b : (Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    //   664: pop
    //   665: aload #5
    //   667: aload_0
    //   668: invokevirtual onUpdateEntityCallback : (Lcom/baidu/trace/api/entity/UpdateEntityResponse;)V
    //   671: return
    //   672: new com/baidu/trace/api/entity/DeleteEntityResponse
    //   675: dup
    //   676: iload #6
    //   678: iload_3
    //   679: aload #4
    //   681: invokespecial <init> : (IILjava/lang/String;)V
    //   684: astore_0
    //   685: iload_2
    //   686: ifeq -> 696
    //   689: aload #4
    //   691: aload_0
    //   692: invokestatic b : (Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    //   695: pop
    //   696: aload #5
    //   698: aload_0
    //   699: invokevirtual onDeleteEntityCallback : (Lcom/baidu/trace/api/entity/DeleteEntityResponse;)V
    //   702: return
    //   703: new com/baidu/trace/api/entity/AddEntityResponse
    //   706: dup
    //   707: iload #6
    //   709: iload_3
    //   710: aload #4
    //   712: invokespecial <init> : (IILjava/lang/String;)V
    //   715: astore_0
    //   716: iload_2
    //   717: ifeq -> 727
    //   720: aload #4
    //   722: aload_0
    //   723: invokestatic b : (Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    //   726: pop
    //   727: aload #5
    //   729: aload_0
    //   730: invokevirtual onAddEntityCallback : (Lcom/baidu/trace/api/entity/AddEntityResponse;)V
    //   733: return
    //   734: new com/baidu/trace/api/entity/EntityListResponse
    //   737: dup
    //   738: iload #6
    //   740: iload_3
    //   741: aload #4
    //   743: invokespecial <init> : (IILjava/lang/String;)V
    //   746: astore #7
    //   748: iload_2
    //   749: ifeq -> 766
    //   752: aload #4
    //   754: aload_0
    //   755: checkcast com/baidu/trace/api/entity/EntityListRequest
    //   758: invokevirtual getCoordTypeOutput : ()Lcom/baidu/trace/model/CoordType;
    //   761: aload #7
    //   763: invokestatic a : (Ljava/lang/String;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/entity/CommonResponse;)V
    //   766: aload #5
    //   768: aload #7
    //   770: invokevirtual onEntityListCallback : (Lcom/baidu/trace/api/entity/EntityListResponse;)V
    //   773: return
    //   774: astore #4
    //   776: goto -> 634
    // Exception table:
    //   from	to	target	type
    //   289	298	774	java/lang/Exception
    //   289	298	631	finally
    //   301	324	774	java/lang/Exception
    //   301	324	631	finally
    //   327	419	774	java/lang/Exception
    //   327	419	631	finally
    //   422	462	774	java/lang/Exception
    //   422	462	631	finally
    //   465	488	774	java/lang/Exception
    //   465	488	631	finally
    //   488	511	774	java/lang/Exception
    //   488	511	631	finally
    //   511	534	774	java/lang/Exception
    //   511	534	631	finally
    //   534	574	774	java/lang/Exception
    //   534	574	631	finally
    //   577	621	774	java/lang/Exception
    //   577	621	631	finally
    //   621	628	774	java/lang/Exception
    //   621	628	631	finally
  }
  
  protected static void a(List<LatLng> paramList, TreeMap<String, String> paramTreeMap) {
    if (paramList != null && !paramList.isEmpty()) {
      StringBuffer stringBuffer = new StringBuffer("");
      for (LatLng latLng : paramList)
        stringBuffer.append(latLng.getLatitude()).append(",").append(latLng.getLongitude()).append(";"); 
      if (stringBuffer.length() > 0) {
        stringBuffer.deleteCharAt(stringBuffer.length() - 1);
        paramTreeMap.put("vertexes", stringBuffer.toString());
      } 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\ad.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */