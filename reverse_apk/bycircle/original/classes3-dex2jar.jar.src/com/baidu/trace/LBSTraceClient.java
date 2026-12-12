package com.baidu.trace;

import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.os.Parcelable;
import android.os.Process;
import android.os.RemoteException;
import android.text.TextUtils;
import com.baidu.lbsapi.auth.tracesdk.LBSAuthManager;
import com.baidu.trace.api.analysis.DrivingBehaviorRequest;
import com.baidu.trace.api.analysis.OnAnalysisListener;
import com.baidu.trace.api.analysis.StayPointRequest;
import com.baidu.trace.api.bos.BosGeneratePresignedUrlRequest;
import com.baidu.trace.api.bos.BosGetObjectRequest;
import com.baidu.trace.api.bos.BosPutObjectRequest;
import com.baidu.trace.api.bos.OnBosListener;
import com.baidu.trace.api.entity.AddEntityRequest;
import com.baidu.trace.api.entity.AroundSearchRequest;
import com.baidu.trace.api.entity.BoundSearchRequest;
import com.baidu.trace.api.entity.DeleteEntityRequest;
import com.baidu.trace.api.entity.DistrictSearchRequest;
import com.baidu.trace.api.entity.EntityListRequest;
import com.baidu.trace.api.entity.LocRequest;
import com.baidu.trace.api.entity.OnEntityListener;
import com.baidu.trace.api.entity.PolygonSearchRequest;
import com.baidu.trace.api.entity.SearchRequest;
import com.baidu.trace.api.entity.UpdateEntityRequest;
import com.baidu.trace.api.fence.AddMonitoredPersonRequest;
import com.baidu.trace.api.fence.CreateFenceRequest;
import com.baidu.trace.api.fence.DeleteFenceRequest;
import com.baidu.trace.api.fence.DeleteMonitoredPersonRequest;
import com.baidu.trace.api.fence.FenceListRequest;
import com.baidu.trace.api.fence.HistoryAlarmRequest;
import com.baidu.trace.api.fence.ListMonitoredPersonRequest;
import com.baidu.trace.api.fence.MonitoredStatusByLocationRequest;
import com.baidu.trace.api.fence.MonitoredStatusRequest;
import com.baidu.trace.api.fence.OnFenceListener;
import com.baidu.trace.api.fence.UpdateFenceRequest;
import com.baidu.trace.api.track.AddPointRequest;
import com.baidu.trace.api.track.AddPointsRequest;
import com.baidu.trace.api.track.ClearCacheTrackRequest;
import com.baidu.trace.api.track.ClearCacheTrackResponse;
import com.baidu.trace.api.track.DistanceRequest;
import com.baidu.trace.api.track.HistoryTrackRequest;
import com.baidu.trace.api.track.LatestPointRequest;
import com.baidu.trace.api.track.OnTrackListener;
import com.baidu.trace.api.track.QueryCacheTrackRequest;
import com.baidu.trace.api.track.QueryCacheTrackResponse;
import com.baidu.trace.b.a;
import com.baidu.trace.b.g;
import com.baidu.trace.b.j;
import com.baidu.trace.model.BaseRequest;
import com.baidu.trace.model.LocationMode;
import com.baidu.trace.model.OnCustomAttributeListener;
import com.baidu.trace.model.OnTraceListener;
import com.baidu.trace.model.ProtocolType;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.lang.ref.WeakReference;
import java.util.List;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

public final class LBSTraceClient {
  protected static LBSTraceClient a;
  
  private static boolean l;
  
  private static String m;
  
  private Context b;
  
  private Intent c = null;
  
  private IService d = null;
  
  private ClientListener e = null;
  
  private a f = new a(this);
  
  private LocationMode g = LocationMode.High_Accuracy;
  
  private OnTraceListener h = null;
  
  private OnCustomAttributeListener i = null;
  
  private boolean j = false;
  
  private az k = null;
  
  private ServiceConnection n = new aw(this);
  
  public LBSTraceClient(Context paramContext) throws Exception {
    this.b = paramContext.getApplicationContext();
    if (l) {
      this.e = new ClientListener(this);
      c();
      return;
    } 
    throw new Exception("BaiduTraceSDK: did not agree to the privacy policy");
  }
  
  private void b() {
    try {
      this.b.startService(this.c);
      this.b.bindService(this.c, this.n, 1);
      return;
    } catch (Exception exception) {
      StringWriter stringWriter = new StringWriter();
      exception.printStackTrace(new PrintWriter(stringWriter));
      String str = stringWriter.toString();
      g.a("start and bind service failed, Exception : " + str);
      OnTraceListener onTraceListener = this.h;
      if (onTraceListener != null)
        onTraceListener.onBindServiceCallback(1, "失败"); 
      return;
    } 
  }
  
  private void c() {
    if (this.j)
      return; 
    this.j = true;
    bd.a(this.b);
    d.b = LBSAuthManager.getInstance(this.b);
    s.a(this.b, d.b);
    g.a(this.b);
    a.a(this.b, LBSTraceClient.class);
    as.a(this.b);
    Context context = this.b;
    String str = g.c;
    j.a(context);
    d.a();
  }
  
  public static String getDynamicAK() {
    return m;
  }
  
  public static void setAgreePrivacy(Context paramContext, boolean paramBoolean) {
    l = paramBoolean;
    LBSAuthManager.getInstance(paramContext).setPrivacyMode(paramBoolean);
  }
  
  public static void setAndroid(Context paramContext, String paramString) {
    if (TextUtils.isEmpty(paramString))
      return; 
    LBSAuthManager.getInstance(paramContext).setAndroidId(paramString);
  }
  
  public static void setDynamicAk(Context paramContext, String paramString) {
    m = paramString;
    LBSAuthManager.getInstance(paramContext).setKey(paramString);
  }
  
  protected final void a() {
    try {
      this.d.handleExtendedOperate(0);
    } catch (Exception exception) {}
  }
  
  public final void addEntity(AddEntityRequest paramAddEntityRequest, OnEntityListener paramOnEntityListener) {
    if (av.a("addEntity", (BaseRequest)paramAddEntityRequest, paramOnEntityListener))
      ac.a(paramAddEntityRequest, paramOnEntityListener); 
  }
  
  public final void addFenceMonitoredPerson(AddMonitoredPersonRequest paramAddMonitoredPersonRequest, OnFenceListener paramOnFenceListener) {
    if (av.a("addFenceMonitoredPerson", (BaseRequest)paramAddMonitoredPersonRequest, paramOnFenceListener))
      ae.a(paramAddMonitoredPersonRequest, paramOnFenceListener); 
  }
  
  public final void addPoint(AddPointRequest paramAddPointRequest, OnTrackListener paramOnTrackListener) {
    if (av.a("addPoint", (BaseRequest)paramAddPointRequest, paramOnTrackListener))
      bo.a(paramAddPointRequest, paramOnTrackListener); 
  }
  
  public final void addPoints(AddPointsRequest paramAddPointsRequest, OnTrackListener paramOnTrackListener) {
    if (av.a("addPoints", (BaseRequest)paramAddPointsRequest, paramOnTrackListener))
      bo.a(paramAddPointsRequest, paramOnTrackListener); 
  }
  
  public final void aroundSearchEntity(AroundSearchRequest paramAroundSearchRequest, OnEntityListener paramOnEntityListener) {
    if (av.a("aroundSearchEntity", (BaseRequest)paramAroundSearchRequest, paramOnEntityListener))
      ac.a(paramAroundSearchRequest, paramOnEntityListener); 
  }
  
  public final void boundSearchEntity(BoundSearchRequest paramBoundSearchRequest, OnEntityListener paramOnEntityListener) {
    if (av.a("boundSearchEntity", (BaseRequest)paramBoundSearchRequest, paramOnEntityListener))
      ac.a(paramBoundSearchRequest, paramOnEntityListener); 
  }
  
  public final void clear() {
    as.a();
    a.a();
    d.b();
    az az1 = this.k;
    if (az1 != null) {
      az1.c();
      this.k = null;
    } 
    a = null;
    this.j = false;
  }
  
  public final void clearCacheTrack(ClearCacheTrackRequest paramClearCacheTrackRequest, OnTrackListener paramOnTrackListener) {
    if (av.a("clearCacheTrack", (BaseRequest)paramClearCacheTrackRequest, paramOnTrackListener)) {
      Context context = this.b;
      a a1 = this.f;
      ClearCacheTrackResponse clearCacheTrackResponse = new ClearCacheTrackResponse(paramClearCacheTrackRequest.getTag(), 0, "成功");
      List list2 = paramClearCacheTrackRequest.getEntityNames();
      List list1 = paramClearCacheTrackRequest.getCacheTrackInfos();
      if (a.a == null)
        return; 
      a.a.execute(new br(context, list2, list1, clearCacheTrackResponse, a1, paramOnTrackListener));
    } 
  }
  
  public final void createFence(CreateFenceRequest paramCreateFenceRequest, OnFenceListener paramOnFenceListener) {
    if (av.a("createFence", (BaseRequest)paramCreateFenceRequest, paramOnFenceListener))
      ae.a(this.b, this.d, this.f, paramCreateFenceRequest, paramOnFenceListener); 
  }
  
  public final void deleteEntity(DeleteEntityRequest paramDeleteEntityRequest, OnEntityListener paramOnEntityListener) {
    if (av.a("deleteEntity", (BaseRequest)paramDeleteEntityRequest, paramOnEntityListener))
      ac.a(paramDeleteEntityRequest, paramOnEntityListener); 
  }
  
  public final void deleteFence(DeleteFenceRequest paramDeleteFenceRequest, OnFenceListener paramOnFenceListener) {
    if (av.a("deleteFence", (BaseRequest)paramDeleteFenceRequest, paramOnFenceListener))
      ae.a(this.b, this.d, this.f, paramDeleteFenceRequest, paramOnFenceListener); 
  }
  
  public final void deleteFenceMonitoredPerson(DeleteMonitoredPersonRequest paramDeleteMonitoredPersonRequest, OnFenceListener paramOnFenceListener) {
    if (av.a("deleteFenceMonitoredPerson", (BaseRequest)paramDeleteMonitoredPersonRequest, paramOnFenceListener))
      ae.a(paramDeleteMonitoredPersonRequest, paramOnFenceListener); 
  }
  
  public final void districtSearchEntity(DistrictSearchRequest paramDistrictSearchRequest, OnEntityListener paramOnEntityListener) {
    if (av.a("districtSearchRequest", (BaseRequest)paramDistrictSearchRequest, paramOnEntityListener))
      ac.a(paramDistrictSearchRequest, paramOnEntityListener); 
  }
  
  public final void generatePresignedUrl(BosGeneratePresignedUrlRequest paramBosGeneratePresignedUrlRequest, OnBosListener paramOnBosListener) {
    if (av.a("generatePresignedUrl", (BaseRequest)paramBosGeneratePresignedUrlRequest, paramOnBosListener))
      i.a(paramBosGeneratePresignedUrlRequest, paramOnBosListener); 
  }
  
  public final float getMinDistance() {
    az az1 = this.k;
    if (az1 != null)
      az1.f(); 
    return 0.0F;
  }
  
  public final void getObject(BosGetObjectRequest paramBosGetObjectRequest, OnBosListener paramOnBosListener) {
    if (av.a("getObject", (BaseRequest)paramBosGetObjectRequest, paramOnBosListener))
      i.a(paramBosGetObjectRequest, paramOnBosListener); 
  }
  
  public final ServiceState getTraceStatus() {
    IService iService = this.d;
    if (iService == null)
      return ServiceState.NOT_START; 
    try {
      return ServiceState.fromValue(iService.getTraceStatus());
    } catch (RemoteException remoteException) {
      throw new RuntimeException(remoteException);
    } 
  }
  
  public final boolean initThreadPoolConfig(int paramInt1, int paramInt2, int paramInt3) {
    return a.a(paramInt1, paramInt2, paramInt3);
  }
  
  public final void listFenceMonitoredPerson(ListMonitoredPersonRequest paramListMonitoredPersonRequest, OnFenceListener paramOnFenceListener) {
    if (av.a("listFenceMonitoredPerson", (BaseRequest)paramListMonitoredPersonRequest, paramOnFenceListener))
      ae.a(paramListMonitoredPersonRequest, paramOnFenceListener); 
  }
  
  public final void polygonSearchEntity(PolygonSearchRequest paramPolygonSearchRequest, OnEntityListener paramOnEntityListener) {
    if (av.a("polygonSearchRequest", (BaseRequest)paramPolygonSearchRequest, paramOnEntityListener))
      ac.a(paramPolygonSearchRequest, paramOnEntityListener); 
  }
  
  public final void putObject(BosPutObjectRequest paramBosPutObjectRequest, OnBosListener paramOnBosListener) {
    if (av.a("putObject", (BaseRequest)paramBosPutObjectRequest, paramOnBosListener))
      i.a(paramBosPutObjectRequest, paramOnBosListener); 
  }
  
  public final void queryCacheTrack(QueryCacheTrackRequest paramQueryCacheTrackRequest, OnTrackListener paramOnTrackListener) {
    if (av.a("queryCacheTrack", (BaseRequest)paramQueryCacheTrackRequest, paramOnTrackListener)) {
      Context context = this.b;
      a a1 = this.f;
      QueryCacheTrackResponse queryCacheTrackResponse = new QueryCacheTrackResponse(paramQueryCacheTrackRequest.getTag(), 0, "成功");
      if (a.a == null)
        return; 
      a.a.execute(new bp(context, paramQueryCacheTrackRequest, queryCacheTrackResponse, a1, paramOnTrackListener));
    } 
  }
  
  public final void queryDistance(DistanceRequest paramDistanceRequest, OnTrackListener paramOnTrackListener) {
    if (av.a("queryDistance", (BaseRequest)paramDistanceRequest, paramOnTrackListener))
      bo.a(paramDistanceRequest, paramOnTrackListener); 
  }
  
  public final void queryDrivingBehavior(DrivingBehaviorRequest paramDrivingBehaviorRequest, OnAnalysisListener paramOnAnalysisListener) {
    if (av.a("queryDrivingBehavior", (BaseRequest)paramDrivingBehaviorRequest, paramOnAnalysisListener))
      a.a(paramDrivingBehaviorRequest, paramOnAnalysisListener); 
  }
  
  public final void queryEntityList(EntityListRequest paramEntityListRequest, OnEntityListener paramOnEntityListener) {
    if (av.a("queryEntityList", (BaseRequest)paramEntityListRequest, paramOnEntityListener))
      ac.a(paramEntityListRequest, paramOnEntityListener); 
  }
  
  public final void queryFenceHistoryAlarmInfo(HistoryAlarmRequest paramHistoryAlarmRequest, OnFenceListener paramOnFenceListener) {
    if (av.a("queryFenceHistoryAlarmInfo", (BaseRequest)paramHistoryAlarmRequest, paramOnFenceListener))
      ae.a(this.b, this.f, paramHistoryAlarmRequest, paramOnFenceListener); 
  }
  
  public final void queryFenceList(FenceListRequest paramFenceListRequest, OnFenceListener paramOnFenceListener) {
    if (av.a("queryFenceList", (BaseRequest)paramFenceListRequest, paramOnFenceListener))
      ae.a(this.b, this.f, paramFenceListRequest, paramOnFenceListener); 
  }
  
  public final void queryHistoryTrack(HistoryTrackRequest paramHistoryTrackRequest, OnTrackListener paramOnTrackListener) {
    if (av.a("queryHistoryTrack", (BaseRequest)paramHistoryTrackRequest, paramOnTrackListener))
      bo.a(paramHistoryTrackRequest, paramOnTrackListener); 
  }
  
  public final void queryLatestPoint(LatestPointRequest paramLatestPointRequest, OnTrackListener paramOnTrackListener) {
    if (av.a("queryLatestPoint", (BaseRequest)paramLatestPointRequest, paramOnTrackListener))
      bo.a(paramLatestPointRequest, paramOnTrackListener); 
  }
  
  public final void queryMonitoredStatus(MonitoredStatusRequest paramMonitoredStatusRequest, OnFenceListener paramOnFenceListener) {
    if (av.a("queryMonitoredStatus", (BaseRequest)paramMonitoredStatusRequest, paramOnFenceListener))
      ae.a(this.b, this.f, paramMonitoredStatusRequest, paramOnFenceListener); 
  }
  
  public final void queryMonitoredStatusByLocation(MonitoredStatusByLocationRequest paramMonitoredStatusByLocationRequest, OnFenceListener paramOnFenceListener) {
    if (av.a("queryMonitoredStatusByLocation", (BaseRequest)paramMonitoredStatusByLocationRequest, paramOnFenceListener))
      ae.a(this.b, this.f, paramMonitoredStatusByLocationRequest, paramOnFenceListener); 
  }
  
  public final void queryRealTimeLoc(LocRequest paramLocRequest, OnEntityListener paramOnEntityListener) {
    // Byte code:
    //   0: ldc_w 'queryRealTimeLoc'
    //   3: aload_1
    //   4: aload_2
    //   5: invokestatic a : (Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    //   8: ifne -> 12
    //   11: return
    //   12: aload_0
    //   13: getfield k : Lcom/baidu/trace/az;
    //   16: ifnonnull -> 62
    //   19: ldc com/baidu/trace/LBSTraceClient
    //   21: monitorenter
    //   22: aload_0
    //   23: getfield k : Lcom/baidu/trace/az;
    //   26: ifnonnull -> 50
    //   29: new com/baidu/trace/az
    //   32: astore_3
    //   33: aload_3
    //   34: aload_0
    //   35: getfield b : Landroid/content/Context;
    //   38: aload_0
    //   39: getfield f : Lcom/baidu/trace/LBSTraceClient$a;
    //   42: invokespecial <init> : (Landroid/content/Context;Landroid/os/Handler;)V
    //   45: aload_0
    //   46: aload_3
    //   47: putfield k : Lcom/baidu/trace/az;
    //   50: ldc com/baidu/trace/LBSTraceClient
    //   52: monitorexit
    //   53: goto -> 62
    //   56: astore_1
    //   57: ldc com/baidu/trace/LBSTraceClient
    //   59: monitorexit
    //   60: aload_1
    //   61: athrow
    //   62: new com/baidu/trace/model/TraceLocation
    //   65: dup
    //   66: aload_1
    //   67: invokevirtual getTag : ()I
    //   70: iconst_0
    //   71: ldc_w '成功'
    //   74: ldc_w ''
    //   77: ldc_w ''
    //   80: ldc_w ''
    //   83: dconst_0
    //   84: dconst_0
    //   85: getstatic com/baidu/trace/model/CoordType.bd09ll : Lcom/baidu/trace/model/CoordType;
    //   88: dconst_0
    //   89: fconst_0
    //   90: fconst_0
    //   91: iconst_0
    //   92: ldc_w ''
    //   95: invokespecial <init> : (IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDLcom/baidu/trace/model/CoordType;DFFILjava/lang/String;)V
    //   98: astore #4
    //   100: aload_0
    //   101: getfield k : Lcom/baidu/trace/az;
    //   104: astore_3
    //   105: aload_3
    //   106: ifnull -> 148
    //   109: aload_3
    //   110: aload_0
    //   111: getfield b : Landroid/content/Context;
    //   114: aload_0
    //   115: getfield f : Lcom/baidu/trace/LBSTraceClient$a;
    //   118: aload #4
    //   120: invokevirtual a : (Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/model/TraceLocation;)Z
    //   123: ifeq -> 148
    //   126: aload_1
    //   127: invokevirtual isCanceled : ()Z
    //   130: ifne -> 157
    //   133: aload #4
    //   135: getstatic com/baidu/trace/model/LocType.GPS : Lcom/baidu/trace/model/LocType;
    //   138: invokevirtual setLocType : (Lcom/baidu/trace/model/LocType;)V
    //   141: aload_2
    //   142: aload #4
    //   144: invokevirtual onReceiveLocation : (Lcom/baidu/trace/model/TraceLocation;)V
    //   147: return
    //   148: aload_0
    //   149: getfield b : Landroid/content/Context;
    //   152: aload_1
    //   153: aload_2
    //   154: invokestatic a : (Landroid/content/Context;Lcom/baidu/trace/api/entity/LocRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
    //   157: return
    // Exception table:
    //   from	to	target	type
    //   22	50	56	finally
    //   50	53	56	finally
  }
  
  public final void queryStayPoint(StayPointRequest paramStayPointRequest, OnAnalysisListener paramOnAnalysisListener) {
    if (av.a("queryStayPoint", (BaseRequest)paramStayPointRequest, paramOnAnalysisListener))
      a.a(paramStayPointRequest, paramOnAnalysisListener); 
  }
  
  public final void searchEntity(SearchRequest paramSearchRequest, OnEntityListener paramOnEntityListener) {
    if (av.a("searchEntity", (BaseRequest)paramSearchRequest, paramOnEntityListener))
      ac.a(paramSearchRequest, paramOnEntityListener); 
  }
  
  public final boolean setCacheSize(int paramInt) {
    if (paramInt < 50)
      return false; 
    IService iService = this.d;
    if (iService == null) {
      if (Trace.a(paramInt)) {
        as.a(paramInt);
        return true;
      } 
      return false;
    } 
    try {
      if (iService.setCacheSize(paramInt)) {
        as.a(paramInt);
        return true;
      } 
    } catch (Exception exception) {}
    return false;
  }
  
  public final boolean setInterval(int paramInt1, int paramInt2) {
    if (paramInt1 > 0 && paramInt1 <= 300 && paramInt2 >= paramInt1 && paramInt2 >= 2 && paramInt2 <= 300 && paramInt2 % paramInt1 == 0) {
      boolean bool = Trace.a(paramInt1, paramInt2);
      IService iService = this.d;
      if (iService == null)
        return bool; 
      try {
        return iService.setInterval(paramInt1, paramInt2);
      } catch (Exception exception) {}
    } 
    return false;
  }
  
  public final boolean setLocTimeOffset(int paramInt) {
    if (paramInt <= 0)
      return false; 
    boolean bool = Trace.b(paramInt);
    IService iService = this.d;
    if (iService == null)
      return bool; 
    try {
      return iService.setLocTimeOffset(paramInt);
    } catch (Exception exception) {
      return false;
    } 
  }
  
  public final LBSTraceClient setLocationMode(LocationMode paramLocationMode) {
    LocationMode locationMode = paramLocationMode;
    if (paramLocationMode == null)
      locationMode = LocationMode.High_Accuracy; 
    this.g = locationMode;
    IService iService = this.d;
    if (iService == null)
      return this; 
    try {
      iService.setLocationMode(locationMode.ordinal());
    } catch (Exception exception) {}
    return this;
  }
  
  public final void setMinDistance(float paramFloat) {
    az az1 = this.k;
    if (az1 != null)
      az1.a(paramFloat); 
  }
  
  public final void setOnCustomAttributeListener(OnCustomAttributeListener paramOnCustomAttributeListener) {
    this.i = paramOnCustomAttributeListener;
  }
  
  public final void setOnTraceListener(OnTraceListener paramOnTraceListener) {
    this.h = paramOnTraceListener;
  }
  
  public final LBSTraceClient setProtocolType(ProtocolType paramProtocolType) {
    return this;
  }
  
  public final void startGather(OnTraceListener paramOnTraceListener) {
    OnTraceListener onTraceListener;
    if (paramOnTraceListener != null)
      setOnTraceListener(paramOnTraceListener); 
    IService iService = this.d;
    if (iService == null) {
      if (g.a(this.b, LBSTraceService.class.getName())) {
        if (this.c == null)
          this.c = new Intent(this.b, LBSTraceService.class); 
        this.c.putExtra("operateType", 1);
        b();
        return;
      } 
      onTraceListener = this.h;
      if (onTraceListener != null)
        onTraceListener.onStartGatherCallback(12002, "服务未开启"); 
      return;
    } 
    try {
      int i = onTraceListener.startGather();
      onTraceListener = this.h;
      if (onTraceListener == null)
        return; 
      if (52 == i) {
        onTraceListener.onStartGatherCallback(0, "成功");
      } else if (54 == i) {
        onTraceListener.onStartGatherCallback(12003, "采集已开启");
      } else {
        onTraceListener.onStartGatherCallback(12001, "采集开启失败");
        return;
      } 
    } catch (Exception exception) {
      if (this.h == null)
        return; 
      if (!g.a(this.b, LBSTraceService.class.getName())) {
        this.h.onStartGatherCallback(12002, "服务未开启");
        return;
      } 
      this.h.onStartGatherCallback(12000, "请求发送失败");
    } 
  }
  
  public final void startTrace(Trace paramTrace, OnTraceListener paramOnTraceListener) {
    if (paramTrace == null) {
      g.a("BaiduTraceSDK", "Trace instance is null");
      return;
    } 
    if (paramOnTraceListener != null)
      setOnTraceListener(paramOnTraceListener); 
    try {
      String str;
      c();
      if (a == null)
        a = this; 
      long l = paramTrace.getServiceId();
      if (l <= 0L) {
        OnTraceListener onTraceListener = this.h;
        if (onTraceListener != null) {
          onTraceListener.onStartTraceCallback(10002, "service_id参数错误");
          str = "serviceId is invalid";
        } else {
          return;
        } 
      } else {
        String str1;
        ab.b = l;
        if (!TextUtils.isEmpty(m)) {
          str1 = m;
        } else {
          str1 = d.b.getKey();
        } 
        if (TextUtils.isEmpty(str1)) {
          OnTraceListener onTraceListener = this.h;
          if (onTraceListener != null) {
            onTraceListener.onStartTraceCallback(10002, "ak参数错误");
            str = "ak is empty string or null";
          } else {
            return;
          } 
        } else {
          String str2 = str.getEntityName();
          if (!g.a(str2)) {
            OnTraceListener onTraceListener = this.h;
            if (onTraceListener != null) {
              onTraceListener.onStartTraceCallback(10002, "entity_name参数错误");
              str = "entityName is empty string or null";
            } else {
              return;
            } 
          } else {
            if (this.c == null) {
              Intent intent = new Intent();
              this(this.b, LBSTraceService.class);
              this.c = intent;
            } 
            Bundle bundle = new Bundle();
            this();
            bundle.putInt("locationMode", this.g.ordinal());
            bundle.putInt("protocolType", a.b.ordinal());
            bundle.putInt("gatherInterval", Trace.a);
            bundle.putInt("packInterval", Trace.b);
            bundle.putInt("locTimeOffset", Trace.d);
            bundle.putLong("serviceId", l);
            bundle.putBoolean("isNeedObjectStorage", str.isNeedObjectStorage());
            bundle.putString("ak", str1);
            bundle.putString("entityName", str2);
            bundle.putString("mcode", d.b.getMCode());
            bundle.putString("pcn", g.b(this.b));
            if (50 <= Trace.c)
              bundle.putInt("cacheSize", Trace.c); 
            if (str.getNotification() != null)
              bundle.putParcelable("notification", (Parcelable)str.getNotification()); 
            this.c.putExtra("initData", bundle);
            this.c.putExtra("operateType", 0);
            this.c.putExtra("processID", Process.myPid());
            b();
            return;
          } 
        } 
      } 
      g.a("BaiduTraceSDK", str);
    } catch (Exception exception) {
      OnTraceListener onTraceListener = this.h;
      if (onTraceListener != null)
        onTraceListener.onStartTraceCallback(10000, "请求发送失败"); 
    } 
  }
  
  public final void stopGather(OnTraceListener paramOnTraceListener) {
    OnTraceListener onTraceListener;
    if (paramOnTraceListener != null)
      setOnTraceListener(paramOnTraceListener); 
    IService iService = this.d;
    if (iService == null) {
      if (g.a(this.b, LBSTraceService.class.getName())) {
        if (this.c == null)
          this.c = new Intent(this.b, LBSTraceService.class); 
        this.c.putExtra("operateType", 2);
        b();
        return;
      } 
      onTraceListener = this.h;
      if (onTraceListener != null)
        onTraceListener.onStopGatherCallback(13002, "服务未开启"); 
      return;
    } 
    try {
      int i = onTraceListener.stopGather();
      onTraceListener = this.h;
      if (onTraceListener == null)
        return; 
      if (55 == i) {
        onTraceListener.onStopGatherCallback(0, "成功");
      } else if (57 == i) {
        onTraceListener.onStopGatherCallback(13003, "采集已停止");
      } else {
        onTraceListener.onStopGatherCallback(13001, "采集停止失败");
        return;
      } 
    } catch (Exception exception) {
      if (this.h == null)
        return; 
      if (!g.a(this.b, LBSTraceService.class.getName())) {
        this.h.onStopGatherCallback(13002, "服务未开启");
        return;
      } 
      this.h.onStartGatherCallback(13000, "请求发送失败");
    } 
  }
  
  public final void stopRealTimeLoc() {
    az az1 = this.k;
    if (az1 != null)
      az1.b(); 
  }
  
  public final void stopTrace(Trace paramTrace, OnTraceListener paramOnTraceListener) {
    OnTraceListener onTraceListener;
    if (paramTrace == null) {
      g.a("BaiduTraceSDK", "Trace instance is null");
      return;
    } 
    if (paramOnTraceListener != null)
      setOnTraceListener(paramOnTraceListener); 
    IService iService = this.d;
    if (iService == null) {
      onTraceListener = this.h;
      if (onTraceListener != null)
        onTraceListener.onStopTraceCallback(11002, "服务未开启"); 
      return;
    } 
    try {
      iService.stopTrace(onTraceListener.getServiceId(), onTraceListener.getEntityName());
      return;
    } catch (Exception exception) {
      OnTraceListener onTraceListener1 = this.h;
      if (onTraceListener1 != null)
        onTraceListener1.onStopTraceCallback(11000, "请求发送失败"); 
      return;
    } 
  }
  
  public final void updateEntity(UpdateEntityRequest paramUpdateEntityRequest, OnEntityListener paramOnEntityListener) {
    if (av.a("updateEntity", (BaseRequest)paramUpdateEntityRequest, paramOnEntityListener))
      ac.a(paramUpdateEntityRequest, paramOnEntityListener); 
  }
  
  public final void updateFence(UpdateFenceRequest paramUpdateFenceRequest, OnFenceListener paramOnFenceListener) {
    if (av.a("updateFence", (BaseRequest)paramUpdateFenceRequest, paramOnFenceListener))
      ae.a(this.b, this.d, this.f, paramUpdateFenceRequest, paramOnFenceListener); 
  }
  
  private static class ClientListener extends IListener.Stub {
    private WeakReference<LBSTraceClient> traceClient = null;
    
    public ClientListener(LBSTraceClient param1LBSTraceClient) {
      this.traceClient = new WeakReference<>(param1LBSTraceClient);
    }
    
    private void sendMessage(int param1Int) {
      Message message = new Message();
      message.what = param1Int;
      WeakReference<LBSTraceClient> weakReference = this.traceClient;
      if (weakReference != null && LBSTraceClient.-$$Nest$fgetf(weakReference.get()) != null)
        LBSTraceClient.-$$Nest$fgetf(this.traceClient.get()).sendMessage(message); 
    }
    
    public void extendedOperationCallback(int param1Int, String param1String) throws RemoteException {
      char c = '¬';
      if (param1Int != 0) {
        sendMessage(172);
        return;
      } 
      try {
        JSONObject jSONObject = new JSONObject();
        this(param1String);
        h.a = jSONObject.getString("accessKey");
        h.c = jSONObject.getString("secretKey");
        h.d = jSONObject.getString("token");
        h.b = jSONObject.getLong("expireTime");
        j.a();
        param1Int = 171;
      } catch (JSONException jSONException) {
        param1Int = c;
      } 
      sendMessage(param1Int);
    }
    
    public Map<String, String> gatherAttribute(long param1Long) throws RemoteException {
      Map map;
      LBSTraceClient lBSTraceClient = this.traceClient.get();
      if (lBSTraceClient != null && LBSTraceClient.-$$Nest$fgeti(lBSTraceClient) != null) {
        g.a("LC-GPS locTime is: " + param1Long);
        Map map1 = LBSTraceClient.-$$Nest$fgeti(lBSTraceClient).onTrackAttributeCallback(param1Long);
        map = map1;
        if (map1 == null)
          map = LBSTraceClient.-$$Nest$fgeti(lBSTraceClient).onTrackAttributeCallback(); 
      } else {
        map = null;
      } 
      return map;
    }
    
    public void pushCallback(byte param1Byte, String param1String) throws RemoteException {
      Message message = new Message();
      message.arg1 = param1Byte;
      message.obj = param1String;
      message.what = 162;
      WeakReference<LBSTraceClient> weakReference = this.traceClient;
      if (weakReference != null && LBSTraceClient.-$$Nest$fgetf(weakReference.get()) != null)
        LBSTraceClient.-$$Nest$fgetf(this.traceClient.get()).sendMessage(message); 
    }
    
    public void startGatherCallback(int param1Int) throws RemoteException {
      sendMessage(param1Int);
    }
    
    public void startTraceCallback(int param1Int) throws RemoteException {
      sendMessage(param1Int);
    }
    
    public void stopGatherCallback(int param1Int) throws RemoteException {
      sendMessage(param1Int);
    }
    
    public void stopTraceCallback(int param1Int) throws RemoteException {
      sendMessage(param1Int);
    }
    
    public void uploadCallback(int param1Int1, int param1Int2, int param1Int3) throws RemoteException {
      Message message = new Message();
      message.what = param1Int1;
      Bundle bundle = new Bundle();
      bundle.putInt("length", param1Int2);
      bundle.putInt("time", param1Int3);
      message.setData(bundle);
      WeakReference<LBSTraceClient> weakReference = this.traceClient;
      if (weakReference != null && LBSTraceClient.-$$Nest$fgetf(weakReference.get()) != null)
        LBSTraceClient.-$$Nest$fgetf(this.traceClient.get()).sendMessage(message); 
    }
  }
  
  static final class a extends Handler {
    private WeakReference<LBSTraceClient> a = null;
    
    public a(LBSTraceClient param1LBSTraceClient) {
      this.a = new WeakReference<>(param1LBSTraceClient);
    }
    
    public final void handleMessage(Message param1Message) {
      // Byte code:
      //   0: aload_0
      //   1: aload_1
      //   2: invokespecial handleMessage : (Landroid/os/Message;)V
      //   5: aload_0
      //   6: getfield a : Ljava/lang/ref/WeakReference;
      //   9: invokevirtual get : ()Ljava/lang/Object;
      //   12: checkcast com/baidu/trace/LBSTraceClient
      //   15: astore #6
      //   17: aload #6
      //   19: ifnonnull -> 28
      //   22: ldc 'LBSTraceClient instance is null'
      //   24: invokestatic a : (Ljava/lang/String;)V
      //   27: return
      //   28: aload_1
      //   29: getfield what : I
      //   32: istore_3
      //   33: iload_3
      //   34: bipush #18
      //   36: if_icmpeq -> 1448
      //   39: iload_3
      //   40: bipush #19
      //   42: if_icmpeq -> 1423
      //   45: iload_3
      //   46: bipush #22
      //   48: if_icmpeq -> 1398
      //   51: iload_3
      //   52: bipush #25
      //   54: if_icmpeq -> 1373
      //   57: iload_3
      //   58: bipush #27
      //   60: if_icmpeq -> 1348
      //   63: iload_3
      //   64: bipush #124
      //   66: if_icmpeq -> 1326
      //   69: iload_3
      //   70: sipush #152
      //   73: if_icmpeq -> 1302
      //   76: iload_3
      //   77: sipush #162
      //   80: if_icmpeq -> 774
      //   83: iload_3
      //   84: sipush #10000
      //   87: if_icmpeq -> 750
      //   90: iload_3
      //   91: sipush #142
      //   94: if_icmpeq -> 558
      //   97: iload_3
      //   98: sipush #143
      //   101: if_icmpeq -> 558
      //   104: iload_3
      //   105: sipush #171
      //   108: if_icmpeq -> 536
      //   111: iload_3
      //   112: sipush #172
      //   115: if_icmpeq -> 514
      //   118: iload_3
      //   119: sipush #181
      //   122: if_icmpeq -> 490
      //   125: iload_3
      //   126: sipush #182
      //   129: if_icmpeq -> 466
      //   132: iload_3
      //   133: sipush #191
      //   136: if_icmpeq -> 417
      //   139: iload_3
      //   140: sipush #192
      //   143: if_icmpeq -> 391
      //   146: iload_3
      //   147: sipush #1241
      //   150: if_icmpeq -> 367
      //   153: iload_3
      //   154: sipush #1242
      //   157: if_icmpeq -> 343
      //   160: iload_3
      //   161: tableswitch default -> 200, 52 -> 321, 53 -> 297, 54 -> 273, 55 -> 249, 56 -> 225, 57 -> 203
      //   200: goto -> 1472
      //   203: aload #6
      //   205: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   208: ifnull -> 1472
      //   211: aload #6
      //   213: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   216: iconst_0
      //   217: ldc '成功'
      //   219: invokeinterface onStopGatherCallback : (ILjava/lang/String;)V
      //   224: return
      //   225: aload #6
      //   227: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   230: ifnull -> 1472
      //   233: aload #6
      //   235: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   238: sipush #13001
      //   241: ldc '采集停止失败'
      //   243: invokeinterface onStopGatherCallback : (ILjava/lang/String;)V
      //   248: return
      //   249: aload #6
      //   251: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   254: ifnull -> 1472
      //   257: aload #6
      //   259: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   262: sipush #13003
      //   265: ldc '采集已停止'
      //   267: invokeinterface onStopGatherCallback : (ILjava/lang/String;)V
      //   272: return
      //   273: aload #6
      //   275: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   278: ifnull -> 1472
      //   281: aload #6
      //   283: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   286: sipush #12003
      //   289: ldc '采集已开启'
      //   291: invokeinterface onStartGatherCallback : (ILjava/lang/String;)V
      //   296: return
      //   297: aload #6
      //   299: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   302: ifnull -> 1472
      //   305: aload #6
      //   307: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   310: sipush #12001
      //   313: ldc '采集开启失败'
      //   315: invokeinterface onStartGatherCallback : (ILjava/lang/String;)V
      //   320: return
      //   321: aload #6
      //   323: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   326: ifnull -> 1472
      //   329: aload #6
      //   331: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   334: iconst_0
      //   335: ldc '成功'
      //   337: invokeinterface onStartGatherCallback : (ILjava/lang/String;)V
      //   342: return
      //   343: aload #6
      //   345: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   348: ifnull -> 1472
      //   351: aload #6
      //   353: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   356: sipush #10001
      //   359: ldc '服务开启失败，entity数量超限'
      //   361: invokeinterface onStartTraceCallback : (ILjava/lang/String;)V
      //   366: return
      //   367: aload #6
      //   369: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   372: ifnull -> 1472
      //   375: aload #6
      //   377: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   380: sipush #10001
      //   383: ldc '服务开启失败'
      //   385: invokeinterface onStartTraceCallback : (ILjava/lang/String;)V
      //   390: return
      //   391: aload #6
      //   393: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   396: ifnull -> 1472
      //   399: aload #6
      //   401: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   404: iconst_1
      //   405: ldc '失败'
      //   407: iconst_0
      //   408: iconst_0
      //   409: invokeinterface onTraceDataUploadCallBack : (ILjava/lang/String;II)V
      //   414: goto -> 1472
      //   417: aload_1
      //   418: invokevirtual getData : ()Landroid/os/Bundle;
      //   421: astore_1
      //   422: aload #6
      //   424: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   427: ifnull -> 1472
      //   430: aload_1
      //   431: ifnull -> 1472
      //   434: aload_1
      //   435: ldc 'length'
      //   437: invokevirtual getInt : (Ljava/lang/String;)I
      //   440: istore #4
      //   442: aload_1
      //   443: ldc 'time'
      //   445: invokevirtual getInt : (Ljava/lang/String;)I
      //   448: istore_3
      //   449: aload #6
      //   451: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   454: iconst_0
      //   455: ldc '成功'
      //   457: iload #4
      //   459: iload_3
      //   460: invokeinterface onTraceDataUploadCallBack : (ILjava/lang/String;II)V
      //   465: return
      //   466: aload #6
      //   468: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   471: ifnull -> 1472
      //   474: aload #6
      //   476: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   479: sipush #11003
      //   482: ldc '服务正在停止'
      //   484: invokeinterface onStopTraceCallback : (ILjava/lang/String;)V
      //   489: return
      //   490: aload #6
      //   492: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   495: ifnull -> 1472
      //   498: aload #6
      //   500: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   503: sipush #10007
      //   506: ldc '服务正在停止'
      //   508: invokeinterface onStartTraceCallback : (ILjava/lang/String;)V
      //   513: return
      //   514: aload #6
      //   516: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   519: ifnull -> 1472
      //   522: aload #6
      //   524: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   527: iconst_1
      //   528: ldc '失败'
      //   530: invokeinterface onInitBOSCallback : (ILjava/lang/String;)V
      //   535: return
      //   536: aload #6
      //   538: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   541: ifnull -> 1472
      //   544: aload #6
      //   546: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   549: iconst_0
      //   550: ldc '成功'
      //   552: invokeinterface onInitBOSCallback : (ILjava/lang/String;)V
      //   557: return
      //   558: aload #6
      //   560: invokestatic -$$Nest$fgetd : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/IService;
      //   563: invokeinterface unregisterListener : ()V
      //   568: aload #6
      //   570: invokestatic -$$Nest$fgetb : (Lcom/baidu/trace/LBSTraceClient;)Landroid/content/Context;
      //   573: aload #6
      //   575: invokestatic -$$Nest$fgetn : (Lcom/baidu/trace/LBSTraceClient;)Landroid/content/ServiceConnection;
      //   578: invokevirtual unbindService : (Landroid/content/ServiceConnection;)V
      //   581: aload #6
      //   583: invokestatic -$$Nest$fgetb : (Lcom/baidu/trace/LBSTraceClient;)Landroid/content/Context;
      //   586: aload #6
      //   588: invokestatic -$$Nest$fgetc : (Lcom/baidu/trace/LBSTraceClient;)Landroid/content/Intent;
      //   591: invokevirtual stopService : (Landroid/content/Intent;)Z
      //   594: pop
      //   595: aload #6
      //   597: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   600: ifnull -> 644
      //   603: sipush #142
      //   606: aload_1
      //   607: getfield what : I
      //   610: if_icmpne -> 629
      //   613: aload #6
      //   615: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   618: iconst_0
      //   619: ldc '成功'
      //   621: invokeinterface onStopTraceCallback : (ILjava/lang/String;)V
      //   626: goto -> 644
      //   629: aload #6
      //   631: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   634: sipush #11004
      //   637: ldc '服务停止成功，还有未上传的缓存轨迹'
      //   639: invokeinterface onStopTraceCallback : (ILjava/lang/String;)V
      //   644: aload #6
      //   646: aconst_null
      //   647: invokestatic -$$Nest$fputd : (Lcom/baidu/trace/LBSTraceClient;Lcom/baidu/trace/IService;)V
      //   650: invokestatic a : ()V
      //   653: goto -> 1472
      //   656: astore_1
      //   657: goto -> 745
      //   660: astore_1
      //   661: new java/io/StringWriter
      //   664: astore #5
      //   666: aload #5
      //   668: invokespecial <init> : ()V
      //   671: new java/io/PrintWriter
      //   674: astore #7
      //   676: aload #7
      //   678: aload #5
      //   680: invokespecial <init> : (Ljava/io/Writer;)V
      //   683: aload_1
      //   684: aload #7
      //   686: invokevirtual printStackTrace : (Ljava/io/PrintWriter;)V
      //   689: aload #5
      //   691: invokevirtual toString : ()Ljava/lang/String;
      //   694: astore_1
      //   695: new java/lang/StringBuilder
      //   698: astore #5
      //   700: aload #5
      //   702: ldc 'unbind and stop LBSTraceService failed, Exception : '
      //   704: invokespecial <init> : (Ljava/lang/String;)V
      //   707: aload #5
      //   709: aload_1
      //   710: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
      //   713: invokevirtual toString : ()Ljava/lang/String;
      //   716: invokestatic a : (Ljava/lang/String;)V
      //   719: aload #6
      //   721: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   724: ifnull -> 650
      //   727: aload #6
      //   729: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   732: sipush #11001
      //   735: ldc '服务停止失败'
      //   737: invokeinterface onStopTraceCallback : (ILjava/lang/String;)V
      //   742: goto -> 650
      //   745: invokestatic a : ()V
      //   748: aload_1
      //   749: athrow
      //   750: aload #6
      //   752: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   755: ifnull -> 1472
      //   758: aload #6
      //   760: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   763: sipush #10000
      //   766: ldc '请求发送失败'
      //   768: invokeinterface onStartTraceCallback : (ILjava/lang/String;)V
      //   773: return
      //   774: aload #6
      //   776: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   779: ifnonnull -> 783
      //   782: return
      //   783: aload_1
      //   784: getfield arg1 : I
      //   787: i2b
      //   788: istore_2
      //   789: aload_1
      //   790: getfield obj : Ljava/lang/Object;
      //   793: checkcast java/lang/String
      //   796: astore_1
      //   797: new com/baidu/trace/model/PushMessage
      //   800: dup
      //   801: invokespecial <init> : ()V
      //   804: astore #8
      //   806: new com/baidu/trace/api/fence/FenceAlarmPushInfo
      //   809: dup
      //   810: invokespecial <init> : ()V
      //   813: astore #7
      //   815: new org/json/JSONObject
      //   818: astore #5
      //   820: aload #5
      //   822: aload_1
      //   823: invokespecial <init> : (Ljava/lang/String;)V
      //   826: aload #5
      //   828: ldc 'fence_id'
      //   830: invokevirtual has : (Ljava/lang/String;)Z
      //   833: ifeq -> 851
      //   836: aload #7
      //   838: aload #5
      //   840: ldc 'fence_id'
      //   842: invokevirtual getLong : (Ljava/lang/String;)J
      //   845: invokevirtual setFenceId : (J)V
      //   848: goto -> 851
      //   851: aload #5
      //   853: ldc 'fence'
      //   855: invokevirtual has : (Ljava/lang/String;)Z
      //   858: ifeq -> 873
      //   861: aload #7
      //   863: aload #5
      //   865: ldc 'fence'
      //   867: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
      //   870: invokevirtual setFenceName : (Ljava/lang/String;)V
      //   873: aload #5
      //   875: ldc 'monitored_person'
      //   877: invokevirtual has : (Ljava/lang/String;)Z
      //   880: ifeq -> 895
      //   883: aload #7
      //   885: aload #5
      //   887: ldc 'monitored_person'
      //   889: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
      //   892: invokevirtual setMonitoredPerson : (Ljava/lang/String;)V
      //   895: aload #5
      //   897: ldc 'action'
      //   899: invokevirtual has : (Ljava/lang/String;)Z
      //   902: ifeq -> 970
      //   905: iconst_3
      //   906: iload_2
      //   907: if_icmpne -> 951
      //   910: aload #5
      //   912: ldc 'action'
      //   914: invokevirtual getInt : (Ljava/lang/String;)I
      //   917: istore_3
      //   918: iload_3
      //   919: iconst_1
      //   920: if_icmpeq -> 944
      //   923: iload_3
      //   924: iconst_2
      //   925: if_icmpeq -> 931
      //   928: goto -> 970
      //   931: getstatic com/baidu/trace/api/fence/MonitoredAction.exit : Lcom/baidu/trace/api/fence/MonitoredAction;
      //   934: astore_1
      //   935: aload #7
      //   937: aload_1
      //   938: invokevirtual setMonitoredAction : (Lcom/baidu/trace/api/fence/MonitoredAction;)V
      //   941: goto -> 970
      //   944: getstatic com/baidu/trace/api/fence/MonitoredAction.enter : Lcom/baidu/trace/api/fence/MonitoredAction;
      //   947: astore_1
      //   948: goto -> 935
      //   951: iconst_4
      //   952: iload_2
      //   953: if_icmpne -> 970
      //   956: aload #5
      //   958: ldc 'action'
      //   960: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
      //   963: invokestatic valueOf : (Ljava/lang/String;)Lcom/baidu/trace/api/fence/MonitoredAction;
      //   966: astore_1
      //   967: goto -> 935
      //   970: new com/baidu/trace/api/fence/AlarmPoint
      //   973: astore #10
      //   975: aload #10
      //   977: invokespecial <init> : ()V
      //   980: new com/baidu/trace/api/fence/AlarmPoint
      //   983: astore #9
      //   985: aload #9
      //   987: invokespecial <init> : ()V
      //   990: aload #5
      //   992: ldc 'time'
      //   994: invokevirtual has : (Ljava/lang/String;)Z
      //   997: ifeq -> 1012
      //   1000: aload #10
      //   1002: aload #5
      //   1004: ldc 'time'
      //   1006: invokevirtual getLong : (Ljava/lang/String;)J
      //   1009: invokevirtual setLocTime : (J)V
      //   1012: aload #5
      //   1014: ldc 'create_time'
      //   1016: invokevirtual has : (Ljava/lang/String;)Z
      //   1019: ifeq -> 1034
      //   1022: aload #10
      //   1024: aload #5
      //   1026: ldc 'create_time'
      //   1028: invokevirtual getLong : (Ljava/lang/String;)J
      //   1031: invokevirtual setCreateTime : (J)V
      //   1034: aload #5
      //   1036: ldc 'latitude'
      //   1038: invokevirtual has : (Ljava/lang/String;)Z
      //   1041: ifeq -> 1084
      //   1044: aload #5
      //   1046: ldc_w 'longitude'
      //   1049: invokevirtual has : (Ljava/lang/String;)Z
      //   1052: ifeq -> 1084
      //   1055: new com/baidu/trace/model/LatLng
      //   1058: astore_1
      //   1059: aload_1
      //   1060: aload #5
      //   1062: ldc 'latitude'
      //   1064: invokevirtual getDouble : (Ljava/lang/String;)D
      //   1067: aload #5
      //   1069: ldc_w 'longitude'
      //   1072: invokevirtual getDouble : (Ljava/lang/String;)D
      //   1075: invokespecial <init> : (DD)V
      //   1078: aload #10
      //   1080: aload_1
      //   1081: invokevirtual setLocation : (Lcom/baidu/trace/model/LatLng;)V
      //   1084: aload #5
      //   1086: ldc_w 'coord_type'
      //   1089: invokevirtual has : (Ljava/lang/String;)Z
      //   1092: ifeq -> 1150
      //   1095: getstatic com/baidu/trace/model/CoordType.bd09ll : Lcom/baidu/trace/model/CoordType;
      //   1098: astore_1
      //   1099: aload #5
      //   1101: ldc_w 'coord_type'
      //   1104: invokevirtual getInt : (Ljava/lang/String;)I
      //   1107: istore_3
      //   1108: iload_3
      //   1109: iconst_1
      //   1110: if_icmpeq -> 1140
      //   1113: iload_3
      //   1114: iconst_2
      //   1115: if_icmpeq -> 1133
      //   1118: iload_3
      //   1119: iconst_3
      //   1120: if_icmpeq -> 1126
      //   1123: goto -> 1144
      //   1126: getstatic com/baidu/trace/model/CoordType.bd09ll : Lcom/baidu/trace/model/CoordType;
      //   1129: astore_1
      //   1130: goto -> 1144
      //   1133: getstatic com/baidu/trace/model/CoordType.gcj02 : Lcom/baidu/trace/model/CoordType;
      //   1136: astore_1
      //   1137: goto -> 1144
      //   1140: getstatic com/baidu/trace/model/CoordType.wgs84 : Lcom/baidu/trace/model/CoordType;
      //   1143: astore_1
      //   1144: aload #10
      //   1146: aload_1
      //   1147: invokevirtual setCoordType : (Lcom/baidu/trace/model/CoordType;)V
      //   1150: aload #5
      //   1152: ldc_w 'radius'
      //   1155: invokevirtual has : (Ljava/lang/String;)Z
      //   1158: ifeq -> 1174
      //   1161: aload #10
      //   1163: aload #5
      //   1165: ldc_w 'radius'
      //   1168: invokevirtual getDouble : (Ljava/lang/String;)D
      //   1171: invokevirtual setRadius : (D)V
      //   1174: aload #5
      //   1176: ldc_w 'cur_point'
      //   1179: invokevirtual has : (Ljava/lang/String;)Z
      //   1182: ifeq -> 1203
      //   1185: aload #5
      //   1187: ldc_w 'cur_point'
      //   1190: invokevirtual getJSONObject : (Ljava/lang/String;)Lorg/json/JSONObject;
      //   1193: getstatic com/baidu/trace/model/CoordType.bd09ll : Lcom/baidu/trace/model/CoordType;
      //   1196: aload #10
      //   1198: ldc java/lang/String
      //   1200: invokestatic a : (Lorg/json/JSONObject;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/fence/AlarmPoint;Ljava/lang/Class;)V
      //   1203: aload #7
      //   1205: aload #10
      //   1207: invokevirtual setCurrentPoint : (Lcom/baidu/trace/api/fence/AlarmPoint;)V
      //   1210: aload #5
      //   1212: ldc_w 'pre_point'
      //   1215: invokevirtual has : (Ljava/lang/String;)Z
      //   1218: ifeq -> 1281
      //   1221: aload #5
      //   1223: ldc_w 'pre_point'
      //   1226: invokevirtual getJSONObject : (Ljava/lang/String;)Lorg/json/JSONObject;
      //   1229: astore #10
      //   1231: iconst_3
      //   1232: iload_2
      //   1233: if_icmpne -> 1258
      //   1236: getstatic com/baidu/trace/model/CoordType.bd09ll : Lcom/baidu/trace/model/CoordType;
      //   1239: astore #5
      //   1241: ldc_w java/lang/Integer
      //   1244: astore_1
      //   1245: aload #10
      //   1247: aload #5
      //   1249: aload #9
      //   1251: aload_1
      //   1252: invokestatic a : (Lorg/json/JSONObject;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/fence/AlarmPoint;Ljava/lang/Class;)V
      //   1255: goto -> 1274
      //   1258: iconst_4
      //   1259: iload_2
      //   1260: if_icmpne -> 1274
      //   1263: getstatic com/baidu/trace/model/CoordType.bd09ll : Lcom/baidu/trace/model/CoordType;
      //   1266: astore #5
      //   1268: ldc java/lang/String
      //   1270: astore_1
      //   1271: goto -> 1245
      //   1274: aload #7
      //   1276: aload #9
      //   1278: invokevirtual setPrePoint : (Lcom/baidu/trace/api/fence/AlarmPoint;)V
      //   1281: aload #8
      //   1283: aload #7
      //   1285: invokevirtual setFenceAlarmPushInfo : (Lcom/baidu/trace/api/fence/FenceAlarmPushInfo;)V
      //   1288: aload #6
      //   1290: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   1293: iload_2
      //   1294: aload #8
      //   1296: invokeinterface onPushCallback : (BLcom/baidu/trace/model/PushMessage;)V
      //   1301: return
      //   1302: aload #6
      //   1304: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   1307: ifnull -> 1472
      //   1310: aload #6
      //   1312: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   1315: sipush #11001
      //   1318: ldc '服务停止失败'
      //   1320: invokeinterface onStopTraceCallback : (ILjava/lang/String;)V
      //   1325: return
      //   1326: aload #6
      //   1328: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   1331: ifnull -> 1472
      //   1334: aload #6
      //   1336: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   1339: iconst_0
      //   1340: ldc '成功'
      //   1342: invokeinterface onStartTraceCallback : (ILjava/lang/String;)V
      //   1347: return
      //   1348: aload #6
      //   1350: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   1353: ifnull -> 1472
      //   1356: aload #6
      //   1358: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   1361: sipush #11002
      //   1364: ldc_w '服务未开启'
      //   1367: invokeinterface onStopTraceCallback : (ILjava/lang/String;)V
      //   1372: return
      //   1373: aload #6
      //   1375: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   1378: ifnull -> 1472
      //   1381: aload #6
      //   1383: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   1386: sipush #10006
      //   1389: ldc_w '服务已开启'
      //   1392: invokeinterface onStartTraceCallback : (ILjava/lang/String;)V
      //   1397: return
      //   1398: aload #6
      //   1400: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   1403: ifnull -> 1472
      //   1406: aload #6
      //   1408: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   1411: sipush #10005
      //   1414: ldc_w '服务正在开启'
      //   1417: invokeinterface onStartTraceCallback : (ILjava/lang/String;)V
      //   1422: return
      //   1423: aload #6
      //   1425: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   1428: ifnull -> 1472
      //   1431: aload #6
      //   1433: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   1436: sipush #10004
      //   1439: ldc_w '网络未开启'
      //   1442: invokeinterface onStartTraceCallback : (ILjava/lang/String;)V
      //   1447: return
      //   1448: aload #6
      //   1450: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   1453: ifnull -> 1472
      //   1456: aload #6
      //   1458: invokestatic -$$Nest$fgeth : (Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
      //   1461: sipush #10003
      //   1464: ldc_w '网络连接失败'
      //   1467: invokeinterface onStartTraceCallback : (ILjava/lang/String;)V
      //   1472: return
      //   1473: astore_1
      //   1474: goto -> 1281
      // Exception table:
      //   from	to	target	type
      //   558	626	660	java/lang/Exception
      //   558	626	656	finally
      //   629	644	660	java/lang/Exception
      //   629	644	656	finally
      //   644	650	660	java/lang/Exception
      //   644	650	656	finally
      //   661	742	656	finally
      //   815	848	1473	java/lang/Exception
      //   851	873	1473	java/lang/Exception
      //   873	895	1473	java/lang/Exception
      //   895	905	1473	java/lang/Exception
      //   910	918	1473	java/lang/Exception
      //   931	935	1473	java/lang/Exception
      //   935	941	1473	java/lang/Exception
      //   944	948	1473	java/lang/Exception
      //   956	967	1473	java/lang/Exception
      //   970	1012	1473	java/lang/Exception
      //   1012	1034	1473	java/lang/Exception
      //   1034	1084	1473	java/lang/Exception
      //   1084	1108	1473	java/lang/Exception
      //   1126	1130	1473	java/lang/Exception
      //   1133	1137	1473	java/lang/Exception
      //   1140	1144	1473	java/lang/Exception
      //   1144	1150	1473	java/lang/Exception
      //   1150	1174	1473	java/lang/Exception
      //   1174	1203	1473	java/lang/Exception
      //   1203	1231	1473	java/lang/Exception
      //   1236	1241	1473	java/lang/Exception
      //   1245	1255	1473	java/lang/Exception
      //   1263	1268	1473	java/lang/Exception
      //   1274	1281	1473	java/lang/Exception
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\LBSTraceClient.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */