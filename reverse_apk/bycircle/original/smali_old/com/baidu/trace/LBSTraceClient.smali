.class public final Lcom/baidu/trace/LBSTraceClient;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/trace/LBSTraceClient$ClientListener;,
    Lcom/baidu/trace/LBSTraceClient$a;
  }
.end annotation

.field protected static a:Lcom/baidu/trace/LBSTraceClient;

.field private static l:Z

.field private static m:Ljava/lang/String;

.field private b:Landroid/content/Context;

.field private c:Landroid/content/Intent;

.field private d:Lcom/baidu/trace/IService;

.field private e:Lcom/baidu/trace/LBSTraceClient$ClientListener;

.field private f:Lcom/baidu/trace/LBSTraceClient$a;

.field private g:Lcom/baidu/trace/model/LocationMode;

.field private h:Lcom/baidu/trace/model/OnTraceListener;

.field private i:Lcom/baidu/trace/model/OnCustomAttributeListener;

.field private j:Z

.field private k:Lcom/baidu/trace/az;

.field private n:Landroid/content/ServiceConnection;

.method static bridge synthetic \u002d$$Nest$fgetb(Lcom/baidu/trace/LBSTraceClient;)Landroid/content/Context;
  .registers 1
    iget-object p0, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetc(Lcom/baidu/trace/LBSTraceClient;)Landroid/content/Intent;
  .registers 1
    iget-object p0, p0, Lcom/baidu/trace/LBSTraceClient;->c:Landroid/content/Intent;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetd(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/IService;
  .registers 1
    iget-object p0, p0, Lcom/baidu/trace/LBSTraceClient;->d:Lcom/baidu/trace/IService;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgete(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/LBSTraceClient$ClientListener;
  .registers 1
    iget-object p0, p0, Lcom/baidu/trace/LBSTraceClient;->e:Lcom/baidu/trace/LBSTraceClient$ClientListener;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetf(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/LBSTraceClient$a;
  .registers 1
    iget-object p0, p0, Lcom/baidu/trace/LBSTraceClient;->f:Lcom/baidu/trace/LBSTraceClient$a;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
  .registers 1
    iget-object p0, p0, Lcom/baidu/trace/LBSTraceClient;->h:Lcom/baidu/trace/model/OnTraceListener;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgeti(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnCustomAttributeListener;
  .registers 1
    iget-object p0, p0, Lcom/baidu/trace/LBSTraceClient;->i:Lcom/baidu/trace/model/OnCustomAttributeListener;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetn(Lcom/baidu/trace/LBSTraceClient;)Landroid/content/ServiceConnection;
  .registers 1
    iget-object p0, p0, Lcom/baidu/trace/LBSTraceClient;->n:Landroid/content/ServiceConnection;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fputd(Lcom/baidu/trace/LBSTraceClient;Lcom/baidu/trace/IService;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->d:Lcom/baidu/trace/IService;
    return-void
.end method

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 4
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->c:Landroid/content/Intent;
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->d:Lcom/baidu/trace/IService;
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->e:Lcom/baidu/trace/LBSTraceClient$ClientListener;
    new-instance v1, Lcom/baidu/trace/LBSTraceClient$a;
    invoke-direct { v1, p0 }, Lcom/baidu/trace/LBSTraceClient$a;-><init>(Lcom/baidu/trace/LBSTraceClient;)V
    iput-object v1, p0, Lcom/baidu/trace/LBSTraceClient;->f:Lcom/baidu/trace/LBSTraceClient$a;
    sget-object v1, Lcom/baidu/trace/model/LocationMode;->High_Accuracy:Lcom/baidu/trace/model/LocationMode;
    iput-object v1, p0, Lcom/baidu/trace/LBSTraceClient;->g:Lcom/baidu/trace/model/LocationMode;
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->h:Lcom/baidu/trace/model/OnTraceListener;
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->i:Lcom/baidu/trace/model/OnCustomAttributeListener;
    const/4 v1, 0
    iput-boolean v1, p0, Lcom/baidu/trace/LBSTraceClient;->j:Z
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->k:Lcom/baidu/trace/az;
    new-instance v0, Lcom/baidu/trace/aw;
    invoke-direct { v0, p0 }, Lcom/baidu/trace/aw;-><init>(Lcom/baidu/trace/LBSTraceClient;)V
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->n:Landroid/content/ServiceConnection;
    invoke-virtual { p1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p1
    iput-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    sget-boolean p1, Lcom/baidu/trace/LBSTraceClient;->l:Z
    if-eqz p1, :L0
    new-instance p1, Lcom/baidu/trace/LBSTraceClient$ClientListener;
    invoke-direct { p1, p0 }, Lcom/baidu/trace/LBSTraceClient$ClientListener;-><init>(Lcom/baidu/trace/LBSTraceClient;)V
    iput-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->e:Lcom/baidu/trace/LBSTraceClient$ClientListener;
    invoke-direct { p0 }, Lcom/baidu/trace/LBSTraceClient;->c()V
    return-void
  :L0
    new-instance p1, Ljava/lang/Exception;
    const-string v0, "BaiduTraceSDK: did not agree to the privacy policy"
    invoke-direct { p1, v0 }, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private b()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 5
    const/4 v0, 1
  :L0
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    iget-object v2, p0, Lcom/baidu/trace/LBSTraceClient;->c:Landroid/content/Intent;
    invoke-virtual { v1, v2 }, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    iget-object v2, p0, Lcom/baidu/trace/LBSTraceClient;->c:Landroid/content/Intent;
    iget-object v3, p0, Lcom/baidu/trace/LBSTraceClient;->n:Landroid/content/ServiceConnection;
    invoke-virtual { v1, v2, v3, v0 }, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z
  :L1
    return-void
  :L2
    move-exception v1
    new-instance v2, Ljava/io/StringWriter;
    invoke-direct { v2 }, Ljava/io/StringWriter;-><init>()V
    new-instance v3, Ljava/io/PrintWriter;
    invoke-direct { v3, v2 }, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V
    invoke-virtual { v1, v3 }, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V
    invoke-virtual { v2 }, Ljava/io/StringWriter;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "start and bind service failed, Exception : "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lcom/baidu/trace/g;->a(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceClient;->h:Lcom/baidu/trace/model/OnTraceListener;
    if-eqz v1, :L3
    const-string/jumbo v2, "\u5931\u8d25"
    invoke-interface { v1, v0, v2 }, Lcom/baidu/trace/model/OnTraceListener;->onBindServiceCallback(ILjava/lang/String;)V
  :L3
    return-void
.end method

.method private c()V
  .registers 3
    iget-boolean v0, p0, Lcom/baidu/trace/LBSTraceClient;->j:Z
    if-eqz v0, :L0
    return-void
  :L0
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/baidu/trace/LBSTraceClient;->j:Z
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    invoke-static { v0 }, Lcom/baidu/trace/bd;->a(Landroid/content/Context;)V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->getInstance(Landroid/content/Context;)Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    move-result-object v0
    sput-object v0, Lcom/baidu/trace/d;->b:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    sget-object v1, Lcom/baidu/trace/d;->b:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    invoke-static { v0, v1 }, Lcom/baidu/trace/s;->a(Landroid/content/Context;Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;)V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    invoke-static { v0 }, Lcom/baidu/trace/b/g;->a(Landroid/content/Context;)V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    const-class v1, Lcom/baidu/trace/LBSTraceClient;
    invoke-static { v0, v1 }, Lcom/baidu/trace/b/a;->a(Landroid/content/Context;Ljava/lang/Class;)V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    invoke-static { v0 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;)V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    sget-object v1, Lcom/baidu/trace/b/g;->c:Ljava/lang/String;
    invoke-static { v0 }, Lcom/baidu/trace/b/j;->a(Landroid/content/Context;)V
    invoke-static { }, Lcom/baidu/trace/d;->a()V
    return-void
.end method

.method public static getDynamicAK()Ljava/lang/String;
  .registers 1
    sget-object v0, Lcom/baidu/trace/LBSTraceClient;->m:Ljava/lang/String;
    return-object v0
.end method

.method public static setAgreePrivacy(Landroid/content/Context;Z)V
  .registers 2
    sput-boolean p1, Lcom/baidu/trace/LBSTraceClient;->l:Z
    invoke-static { p0 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->getInstance(Landroid/content/Context;)Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    move-result-object p0
    invoke-virtual { p0, p1 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->setPrivacyMode(Z)V
    return-void
.end method

.method public static setAndroid(Landroid/content/Context;Ljava/lang/String;)V
  .registers 3
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
    invoke-static { p0 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->getInstance(Landroid/content/Context;)Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    move-result-object p0
    invoke-virtual { p0, p1 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->setAndroidId(Ljava/lang/String;)V
    return-void
.end method

.method public static setDynamicAk(Landroid/content/Context;Ljava/lang/String;)V
  .registers 2
    sput-object p1, Lcom/baidu/trace/LBSTraceClient;->m:Ljava/lang/String;
    invoke-static { p0 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->getInstance(Landroid/content/Context;)Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    move-result-object p0
    invoke-virtual { p0, p1 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->setKey(Ljava/lang/String;)V
    return-void
.end method

.method protected final a()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L1
  .registers 3
  :L0
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->d:Lcom/baidu/trace/IService;
    const/4 v1, 0
    invoke-interface { v0, v1 }, Lcom/baidu/trace/IService;->handleExtendedOperate(I)V
  :L1
    return-void
.end method

.method public final addEntity(Lcom/baidu/trace/api/entity/AddEntityRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  .registers 4
    const-string v0, "addEntity"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p1, p2 }, Lcom/baidu/trace/ac;->a(Lcom/baidu/trace/api/entity/AddEntityRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  :L0
    return-void
.end method

.method public final addFenceMonitoredPerson(Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .registers 4
    const-string v0, "addFenceMonitoredPerson"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p1, p2 }, Lcom/baidu/trace/ae;->a(Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  :L0
    return-void
.end method

.method public final addPoint(Lcom/baidu/trace/api/track/AddPointRequest;Lcom/baidu/trace/api/track/OnTrackListener;)V
  .registers 4
    const-string v0, "addPoint"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p1, p2 }, Lcom/baidu/trace/bo;->a(Lcom/baidu/trace/api/track/AddPointRequest;Lcom/baidu/trace/api/track/OnTrackListener;)V
  :L0
    return-void
.end method

.method public final addPoints(Lcom/baidu/trace/api/track/AddPointsRequest;Lcom/baidu/trace/api/track/OnTrackListener;)V
  .registers 4
    const-string v0, "addPoints"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p1, p2 }, Lcom/baidu/trace/bo;->a(Lcom/baidu/trace/api/track/AddPointsRequest;Lcom/baidu/trace/api/track/OnTrackListener;)V
  :L0
    return-void
.end method

.method public final aroundSearchEntity(Lcom/baidu/trace/api/entity/AroundSearchRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  .registers 4
    const-string v0, "aroundSearchEntity"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p1, p2 }, Lcom/baidu/trace/ac;->a(Lcom/baidu/trace/api/entity/AroundSearchRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  :L0
    return-void
.end method

.method public final boundSearchEntity(Lcom/baidu/trace/api/entity/BoundSearchRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  .registers 4
    const-string v0, "boundSearchEntity"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p1, p2 }, Lcom/baidu/trace/ac;->a(Lcom/baidu/trace/api/entity/BoundSearchRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  :L0
    return-void
.end method

.method public final clear()V
  .registers 3
    invoke-static { }, Lcom/baidu/trace/as;->a()V
    invoke-static { }, Lcom/baidu/trace/b/a;->a()V
    invoke-static { }, Lcom/baidu/trace/d;->b()V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->k:Lcom/baidu/trace/az;
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/baidu/trace/az;->c()V
    iput-object v1, p0, Lcom/baidu/trace/LBSTraceClient;->k:Lcom/baidu/trace/az;
  :L0
    sput-object v1, Lcom/baidu/trace/LBSTraceClient;->a:Lcom/baidu/trace/LBSTraceClient;
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/baidu/trace/LBSTraceClient;->j:Z
    return-void
.end method

.method public final clearCacheTrack(Lcom/baidu/trace/api/track/ClearCacheTrackRequest;Lcom/baidu/trace/api/track/OnTrackListener;)V
  .registers 11
    const-string v0, "clearCacheTrack"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    iget-object v2, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    iget-object v6, p0, Lcom/baidu/trace/LBSTraceClient;->f:Lcom/baidu/trace/LBSTraceClient$a;
    new-instance v5, Lcom/baidu/trace/api/track/ClearCacheTrackResponse;
    invoke-virtual { p1 }, Lcom/baidu/trace/api/track/ClearCacheTrackRequest;->getTag()I
    move-result v0
    const/4 v1, 0
    const-string/jumbo v3, "\u6210\u529f"
    invoke-direct { v5, v0, v1, v3 }, Lcom/baidu/trace/api/track/ClearCacheTrackResponse;-><init>(IILjava/lang/String;)V
    invoke-virtual { p1 }, Lcom/baidu/trace/api/track/ClearCacheTrackRequest;->getEntityNames()Ljava/util/List;
    move-result-object v3
    invoke-virtual { p1 }, Lcom/baidu/trace/api/track/ClearCacheTrackRequest;->getCacheTrackInfos()Ljava/util/List;
    move-result-object v4
    sget-object p1, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    if-nez p1, :L0
    return-void
  :L0
    sget-object p1, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    new-instance v0, Lcom/baidu/trace/br;
    move-object v1, v0
    move-object v7, p2
    invoke-direct/range { v1 .. v7 }, Lcom/baidu/trace/br;-><init>(Landroid/content/Context;Ljava/util/List;Ljava/util/List;Lcom/baidu/trace/api/track/ClearCacheTrackResponse;Landroid/os/Handler;Lcom/baidu/trace/api/track/OnTrackListener;)V
    invoke-interface { p1, v0 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
  :L1
    return-void
.end method

.method public final createFence(Lcom/baidu/trace/api/fence/CreateFenceRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .registers 6
    const-string v0, "createFence"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceClient;->d:Lcom/baidu/trace/IService;
    iget-object v2, p0, Lcom/baidu/trace/LBSTraceClient;->f:Lcom/baidu/trace/LBSTraceClient$a;
    invoke-static { v0, v1, v2, p1, p2 }, Lcom/baidu/trace/ae;->a(Landroid/content/Context;Lcom/baidu/trace/IService;Landroid/os/Handler;Lcom/baidu/trace/api/fence/CreateFenceRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  :L0
    return-void
.end method

.method public final deleteEntity(Lcom/baidu/trace/api/entity/DeleteEntityRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  .registers 4
    const-string v0, "deleteEntity"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p1, p2 }, Lcom/baidu/trace/ac;->a(Lcom/baidu/trace/api/entity/DeleteEntityRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  :L0
    return-void
.end method

.method public final deleteFence(Lcom/baidu/trace/api/fence/DeleteFenceRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .registers 6
    const-string v0, "deleteFence"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceClient;->d:Lcom/baidu/trace/IService;
    iget-object v2, p0, Lcom/baidu/trace/LBSTraceClient;->f:Lcom/baidu/trace/LBSTraceClient$a;
    invoke-static { v0, v1, v2, p1, p2 }, Lcom/baidu/trace/ae;->a(Landroid/content/Context;Lcom/baidu/trace/IService;Landroid/os/Handler;Lcom/baidu/trace/api/fence/DeleteFenceRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  :L0
    return-void
.end method

.method public final deleteFenceMonitoredPerson(Lcom/baidu/trace/api/fence/DeleteMonitoredPersonRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .registers 4
    const-string v0, "deleteFenceMonitoredPerson"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p1, p2 }, Lcom/baidu/trace/ae;->a(Lcom/baidu/trace/api/fence/DeleteMonitoredPersonRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  :L0
    return-void
.end method

.method public final districtSearchEntity(Lcom/baidu/trace/api/entity/DistrictSearchRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  .registers 4
    const-string v0, "districtSearchRequest"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p1, p2 }, Lcom/baidu/trace/ac;->a(Lcom/baidu/trace/api/entity/DistrictSearchRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  :L0
    return-void
.end method

.method public final generatePresignedUrl(Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlRequest;Lcom/baidu/trace/api/bos/OnBosListener;)V
  .registers 4
    const-string v0, "generatePresignedUrl"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p1, p2 }, Lcom/baidu/trace/i;->a(Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlRequest;Lcom/baidu/trace/api/bos/OnBosListener;)V
  :L0
    return-void
.end method

.method public final getMinDistance()F
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->k:Lcom/baidu/trace/az;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/baidu/trace/az;->f()F
  :L0
    const/4 v0, 0
    return v0
.end method

.method public final getObject(Lcom/baidu/trace/api/bos/BosGetObjectRequest;Lcom/baidu/trace/api/bos/OnBosListener;)V
  .registers 4
    const-string v0, "getObject"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p1, p2 }, Lcom/baidu/trace/i;->a(Lcom/baidu/trace/api/bos/BosGetObjectRequest;Lcom/baidu/trace/api/bos/OnBosListener;)V
  :L0
    return-void
.end method

.method public final getTraceStatus()Lcom/baidu/trace/ServiceState;
  .catch Landroid/os/RemoteException; { :L0 .. :L1 } :L2
  .registers 3
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->d:Lcom/baidu/trace/IService;
    if-nez v0, :L0
    sget-object v0, Lcom/baidu/trace/ServiceState;->NOT_START:Lcom/baidu/trace/ServiceState;
    return-object v0
  :L0
    invoke-interface { v0 }, Lcom/baidu/trace/IService;->getTraceStatus()I
    move-result v0
    invoke-static { v0 }, Lcom/baidu/trace/ServiceState;->fromValue(I)Lcom/baidu/trace/ServiceState;
    move-result-object v0
  :L1
    return-object v0
  :L2
    move-exception v0
    new-instance v1, Ljava/lang/RuntimeException;
    invoke-direct { v1, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V
    throw v1
.end method

.method public final initThreadPoolConfig(III)Z
  .registers 6
    int-to-long v0, p3
    invoke-static { p1, p2, v0, v1 }, Lcom/baidu/trace/b/a;->a(IIJ)Z
    move-result p1
    return p1
.end method

.method public final listFenceMonitoredPerson(Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .registers 4
    const-string v0, "listFenceMonitoredPerson"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p1, p2 }, Lcom/baidu/trace/ae;->a(Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  :L0
    return-void
.end method

.method public final polygonSearchEntity(Lcom/baidu/trace/api/entity/PolygonSearchRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  .registers 4
    const-string v0, "polygonSearchRequest"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p1, p2 }, Lcom/baidu/trace/ac;->a(Lcom/baidu/trace/api/entity/PolygonSearchRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  :L0
    return-void
.end method

.method public final putObject(Lcom/baidu/trace/api/bos/BosPutObjectRequest;Lcom/baidu/trace/api/bos/OnBosListener;)V
  .registers 4
    const-string v0, "putObject"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p1, p2 }, Lcom/baidu/trace/i;->a(Lcom/baidu/trace/api/bos/BosPutObjectRequest;Lcom/baidu/trace/api/bos/OnBosListener;)V
  :L0
    return-void
.end method

.method public final queryCacheTrack(Lcom/baidu/trace/api/track/QueryCacheTrackRequest;Lcom/baidu/trace/api/track/OnTrackListener;)V
  .registers 11
    const-string v0, "queryCacheTrack"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    iget-object v2, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    iget-object v5, p0, Lcom/baidu/trace/LBSTraceClient;->f:Lcom/baidu/trace/LBSTraceClient$a;
    new-instance v4, Lcom/baidu/trace/api/track/QueryCacheTrackResponse;
    invoke-virtual { p1 }, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->getTag()I
    move-result v0
    const/4 v1, 0
    const-string/jumbo v3, "\u6210\u529f"
    invoke-direct { v4, v0, v1, v3 }, Lcom/baidu/trace/api/track/QueryCacheTrackResponse;-><init>(IILjava/lang/String;)V
    sget-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    if-nez v0, :L0
    return-void
  :L0
    sget-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    new-instance v7, Lcom/baidu/trace/bp;
    move-object v1, v7
    move-object v3, p1
    move-object v6, p2
    invoke-direct/range { v1 .. v6 }, Lcom/baidu/trace/bp;-><init>(Landroid/content/Context;Lcom/baidu/trace/api/track/QueryCacheTrackRequest;Lcom/baidu/trace/api/track/QueryCacheTrackResponse;Landroid/os/Handler;Lcom/baidu/trace/api/track/OnTrackListener;)V
    invoke-interface { v0, v7 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
  :L1
    return-void
.end method

.method public final queryDistance(Lcom/baidu/trace/api/track/DistanceRequest;Lcom/baidu/trace/api/track/OnTrackListener;)V
  .registers 4
    const-string v0, "queryDistance"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p1, p2 }, Lcom/baidu/trace/bo;->a(Lcom/baidu/trace/api/track/DistanceRequest;Lcom/baidu/trace/api/track/OnTrackListener;)V
  :L0
    return-void
.end method

.method public final queryDrivingBehavior(Lcom/baidu/trace/api/analysis/DrivingBehaviorRequest;Lcom/baidu/trace/api/analysis/OnAnalysisListener;)V
  .registers 4
    const-string v0, "queryDrivingBehavior"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p1, p2 }, Lcom/baidu/trace/a;->a(Lcom/baidu/trace/api/analysis/DrivingBehaviorRequest;Lcom/baidu/trace/api/analysis/OnAnalysisListener;)V
  :L0
    return-void
.end method

.method public final queryEntityList(Lcom/baidu/trace/api/entity/EntityListRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  .registers 4
    const-string v0, "queryEntityList"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p1, p2 }, Lcom/baidu/trace/ac;->a(Lcom/baidu/trace/api/entity/EntityListRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  :L0
    return-void
.end method

.method public final queryFenceHistoryAlarmInfo(Lcom/baidu/trace/api/fence/HistoryAlarmRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .registers 5
    const-string v0, "queryFenceHistoryAlarmInfo"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceClient;->f:Lcom/baidu/trace/LBSTraceClient$a;
    invoke-static { v0, v1, p1, p2 }, Lcom/baidu/trace/ae;->a(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/HistoryAlarmRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  :L0
    return-void
.end method

.method public final queryFenceList(Lcom/baidu/trace/api/fence/FenceListRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .registers 5
    const-string v0, "queryFenceList"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceClient;->f:Lcom/baidu/trace/LBSTraceClient$a;
    invoke-static { v0, v1, p1, p2 }, Lcom/baidu/trace/ae;->a(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/FenceListRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  :L0
    return-void
.end method

.method public final queryHistoryTrack(Lcom/baidu/trace/api/track/HistoryTrackRequest;Lcom/baidu/trace/api/track/OnTrackListener;)V
  .registers 4
    const-string v0, "queryHistoryTrack"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p1, p2 }, Lcom/baidu/trace/bo;->a(Lcom/baidu/trace/api/track/HistoryTrackRequest;Lcom/baidu/trace/api/track/OnTrackListener;)V
  :L0
    return-void
.end method

.method public final queryLatestPoint(Lcom/baidu/trace/api/track/LatestPointRequest;Lcom/baidu/trace/api/track/OnTrackListener;)V
  .registers 4
    const-string v0, "queryLatestPoint"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p1, p2 }, Lcom/baidu/trace/bo;->a(Lcom/baidu/trace/api/track/LatestPointRequest;Lcom/baidu/trace/api/track/OnTrackListener;)V
  :L0
    return-void
.end method

.method public final queryMonitoredStatus(Lcom/baidu/trace/api/fence/MonitoredStatusRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .registers 5
    const-string v0, "queryMonitoredStatus"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceClient;->f:Lcom/baidu/trace/LBSTraceClient$a;
    invoke-static { v0, v1, p1, p2 }, Lcom/baidu/trace/ae;->a(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/MonitoredStatusRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  :L0
    return-void
.end method

.method public final queryMonitoredStatusByLocation(Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .registers 5
    const-string v0, "queryMonitoredStatusByLocation"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceClient;->f:Lcom/baidu/trace/LBSTraceClient$a;
    invoke-static { v0, v1, p1, p2 }, Lcom/baidu/trace/ae;->a(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  :L0
    return-void
.end method

.method public final queryRealTimeLoc(Lcom/baidu/trace/api/entity/LocRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  .catchall { :L1 .. :L3 } :L4
  .registers 25
    move-object/from16 v1, p0
    move-object/from16 v0, p1
    move-object/from16 v2, p2
    const-string v3, "queryRealTimeLoc"
    invoke-static { v3, v0, v2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L0
    return-void
  :L0
    iget-object v3, v1, Lcom/baidu/trace/LBSTraceClient;->k:Lcom/baidu/trace/az;
    if-nez v3, :L5
    const-class v3, Lcom/baidu/trace/LBSTraceClient;
    monitor-enter v3
  :L1
    iget-object v4, v1, Lcom/baidu/trace/LBSTraceClient;->k:Lcom/baidu/trace/az;
    if-nez v4, :L2
    new-instance v4, Lcom/baidu/trace/az;
    iget-object v5, v1, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    iget-object v6, v1, Lcom/baidu/trace/LBSTraceClient;->f:Lcom/baidu/trace/LBSTraceClient$a;
    invoke-direct { v4, v5, v6 }, Lcom/baidu/trace/az;-><init>(Landroid/content/Context;Landroid/os/Handler;)V
    iput-object v4, v1, Lcom/baidu/trace/LBSTraceClient;->k:Lcom/baidu/trace/az;
  :L2
    monitor-exit v3
  :L3
    goto :L5
  :L4
    move-exception v0
    monitor-exit v3
    throw v0
  :L5
    new-instance v3, Lcom/baidu/trace/model/TraceLocation;
    move-object v4, v3
    invoke-virtual/range { p1 .. p1 }, Lcom/baidu/trace/api/entity/LocRequest;->getTag()I
    move-result v5
    const-string/jumbo v7, "\u6210\u529f"
    const-string v8, ""
    const-string v9, ""
    const-string v10, ""
    sget-object v15, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    const/16 v20, 0
    const-string v21, ""
    const/4 v6, 0
    const-wide/16 v11, 0
    const-wide/16 v13, 0
    const-wide/16 v16, 0
    const/16 v18, 0
    const/16 v19, 0
    invoke-direct/range { v4 .. v21 }, Lcom/baidu/trace/model/TraceLocation;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDLcom/baidu/trace/model/CoordType;DFFILjava/lang/String;)V
    iget-object v4, v1, Lcom/baidu/trace/LBSTraceClient;->k:Lcom/baidu/trace/az;
    if-eqz v4, :L6
    iget-object v5, v1, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    iget-object v6, v1, Lcom/baidu/trace/LBSTraceClient;->f:Lcom/baidu/trace/LBSTraceClient$a;
    invoke-virtual { v4, v5, v6, v3 }, Lcom/baidu/trace/az;->a(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/model/TraceLocation;)Z
    move-result v4
    if-eqz v4, :L6
    invoke-virtual/range { p1 .. p1 }, Lcom/baidu/trace/api/entity/LocRequest;->isCanceled()Z
    move-result v0
    if-nez v0, :L7
    sget-object v0, Lcom/baidu/trace/model/LocType;->GPS:Lcom/baidu/trace/model/LocType;
    invoke-virtual { v3, v0 }, Lcom/baidu/trace/model/TraceLocation;->setLocType(Lcom/baidu/trace/model/LocType;)V
    invoke-virtual { v2, v3 }, Lcom/baidu/trace/api/entity/OnEntityListener;->onReceiveLocation(Lcom/baidu/trace/model/TraceLocation;)V
    return-void
  :L6
    iget-object v3, v1, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    invoke-static { v3, v0, v2 }, Lcom/baidu/trace/ad;->a(Landroid/content/Context;Lcom/baidu/trace/api/entity/LocRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  :L7
    return-void
.end method

.method public final queryStayPoint(Lcom/baidu/trace/api/analysis/StayPointRequest;Lcom/baidu/trace/api/analysis/OnAnalysisListener;)V
  .registers 4
    const-string v0, "queryStayPoint"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p1, p2 }, Lcom/baidu/trace/a;->a(Lcom/baidu/trace/api/analysis/StayPointRequest;Lcom/baidu/trace/api/analysis/OnAnalysisListener;)V
  :L0
    return-void
.end method

.method public final searchEntity(Lcom/baidu/trace/api/entity/SearchRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  .registers 4
    const-string v0, "searchEntity"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p1, p2 }, Lcom/baidu/trace/ac;->a(Lcom/baidu/trace/api/entity/SearchRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  :L0
    return-void
.end method

.method public final setCacheSize(I)Z
  .catch Ljava/lang/Exception; { :L2 .. :L3 } :L4
  .registers 5
    const/16 v0, 50
    const/4 v1, 0
    if-ge p1, v0, :L0
    return v1
  :L0
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->d:Lcom/baidu/trace/IService;
    const/4 v2, 1
    if-nez v0, :L2
    invoke-static { p1 }, Lcom/baidu/trace/Trace;->a(I)Z
    move-result v0
    if-eqz v0, :L1
    invoke-static { p1 }, Lcom/baidu/trace/as;->a(I)V
    return v2
  :L1
    return v1
  :L2
    invoke-interface { v0, p1 }, Lcom/baidu/trace/IService;->setCacheSize(I)Z
    move-result v0
    if-eqz v0, :L4
    invoke-static { p1 }, Lcom/baidu/trace/as;->a(I)V
  :L3
    return v2
  :L4
    return v1
.end method

.method public final setInterval(II)Z
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .registers 6
    const/4 v0, 0
    if-lez p1, :L3
    const/16 v1, 300
    if-gt p1, v1, :L3
    if-lt p2, p1, :L3
    const/4 v2, 2
    if-lt p2, v2, :L3
    if-gt p2, v1, :L3
    rem-int v1, p2, p1
    if-eqz v1, :L0
    goto :L3
  :L0
    invoke-static { p1, p2 }, Lcom/baidu/trace/Trace;->a(II)Z
    move-result v1
    iget-object v2, p0, Lcom/baidu/trace/LBSTraceClient;->d:Lcom/baidu/trace/IService;
    if-nez v2, :L1
    return v1
  :L1
    invoke-interface { v2, p1, p2 }, Lcom/baidu/trace/IService;->setInterval(II)Z
    move-result p1
  :L2
    return p1
  :L3
    return v0
.end method

.method public final setLocTimeOffset(I)Z
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .registers 5
    const/4 v0, 0
    if-gtz p1, :L0
    return v0
  :L0
    invoke-static { p1 }, Lcom/baidu/trace/Trace;->b(I)Z
    move-result v1
    iget-object v2, p0, Lcom/baidu/trace/LBSTraceClient;->d:Lcom/baidu/trace/IService;
    if-nez v2, :L1
    return v1
  :L1
    invoke-interface { v2, p1 }, Lcom/baidu/trace/IService;->setLocTimeOffset(I)Z
    move-result p1
  :L2
    return p1
  :L3
    return v0
.end method

.method public final setLocationMode(Lcom/baidu/trace/model/LocationMode;)Lcom/baidu/trace/LBSTraceClient;
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L2
  .registers 3
    if-nez p1, :L0
    sget-object p1, Lcom/baidu/trace/model/LocationMode;->High_Accuracy:Lcom/baidu/trace/model/LocationMode;
  :L0
    iput-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->g:Lcom/baidu/trace/model/LocationMode;
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->d:Lcom/baidu/trace/IService;
    if-nez v0, :L1
    return-object p0
  :L1
    invoke-virtual { p1 }, Lcom/baidu/trace/model/LocationMode;->ordinal()I
    move-result p1
    invoke-interface { v0, p1 }, Lcom/baidu/trace/IService;->setLocationMode(I)Z
  :L2
    return-object p0
.end method

.method public final setMinDistance(F)V
  .registers 3
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->k:Lcom/baidu/trace/az;
    if-eqz v0, :L0
    invoke-virtual { v0, p1 }, Lcom/baidu/trace/az;->a(F)V
  :L0
    return-void
.end method

.method public final setOnCustomAttributeListener(Lcom/baidu/trace/model/OnCustomAttributeListener;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->i:Lcom/baidu/trace/model/OnCustomAttributeListener;
    return-void
.end method

.method public final setOnTraceListener(Lcom/baidu/trace/model/OnTraceListener;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->h:Lcom/baidu/trace/model/OnTraceListener;
    return-void
.end method

.method public final setProtocolType(Lcom/baidu/trace/model/ProtocolType;)Lcom/baidu/trace/LBSTraceClient;
  .registers 2
    return-object p0
.end method

.method public final startGather(Lcom/baidu/trace/model/OnTraceListener;)V
  .catch Ljava/lang/Exception; { :L4 .. :L8 } :L9
  .registers 6
    if-eqz p1, :L0
    invoke-virtual { p0, p1 }, Lcom/baidu/trace/LBSTraceClient;->setOnTraceListener(Lcom/baidu/trace/model/OnTraceListener;)V
  :L0
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->d:Lcom/baidu/trace/IService;
    const-string/jumbo v0, "\u670d\u52a1\u672a\u5f00\u542f"
    const/16 v1, 12002
    if-nez p1, :L4
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    const-class v2, Lcom/baidu/trace/LBSTraceService;
    invoke-virtual { v2 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v2
    invoke-static { p1, v2 }, Lcom/baidu/trace/b/g;->a(Landroid/content/Context;Ljava/lang/String;)Z
    move-result p1
    if-eqz p1, :L2
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->c:Landroid/content/Intent;
    if-nez p1, :L1
    new-instance p1, Landroid/content/Intent;
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    const-class v1, Lcom/baidu/trace/LBSTraceService;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    iput-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->c:Landroid/content/Intent;
  :L1
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->c:Landroid/content/Intent;
    const-string v0, "operateType"
    const/4 v1, 1
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    invoke-direct { p0 }, Lcom/baidu/trace/LBSTraceClient;->b()V
    return-void
  :L2
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->h:Lcom/baidu/trace/model/OnTraceListener;
    if-eqz p1, :L3
    invoke-interface { p1, v1, v0 }, Lcom/baidu/trace/model/OnTraceListener;->onStartGatherCallback(ILjava/lang/String;)V
  :L3
    return-void
  :L4
    invoke-interface { p1 }, Lcom/baidu/trace/IService;->startGather()I
    move-result p1
    iget-object v2, p0, Lcom/baidu/trace/LBSTraceClient;->h:Lcom/baidu/trace/model/OnTraceListener;
    if-nez v2, :L5
    return-void
  :L5
    const/16 v3, 52
    if-ne v3, p1, :L6
    const-string/jumbo p1, "\u6210\u529f"
    const/4 v3, 0
    invoke-interface { v2, v3, p1 }, Lcom/baidu/trace/model/OnTraceListener;->onStartGatherCallback(ILjava/lang/String;)V
    goto :L12
  :L6
    const/16 v3, 54
    if-ne v3, p1, :L7
    const-string/jumbo p1, "\u91c7\u96c6\u5df2\u5f00\u542f"
    const/16 v3, 12003
    invoke-interface { v2, v3, p1 }, Lcom/baidu/trace/model/OnTraceListener;->onStartGatherCallback(ILjava/lang/String;)V
    goto :L12
  :L7
    const-string/jumbo p1, "\u91c7\u96c6\u5f00\u542f\u5931\u8d25"
    const/16 v3, 12001
    invoke-interface { v2, v3, p1 }, Lcom/baidu/trace/model/OnTraceListener;->onStartGatherCallback(ILjava/lang/String;)V
  :L8
    return-void
  :L9
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->h:Lcom/baidu/trace/model/OnTraceListener;
    if-nez p1, :L10
    return-void
  :L10
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    const-class v2, Lcom/baidu/trace/LBSTraceService;
    invoke-virtual { v2 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v2
    invoke-static { p1, v2 }, Lcom/baidu/trace/b/g;->a(Landroid/content/Context;Ljava/lang/String;)Z
    move-result p1
    if-nez p1, :L11
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->h:Lcom/baidu/trace/model/OnTraceListener;
    invoke-interface { p1, v1, v0 }, Lcom/baidu/trace/model/OnTraceListener;->onStartGatherCallback(ILjava/lang/String;)V
    return-void
  :L11
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->h:Lcom/baidu/trace/model/OnTraceListener;
    const/16 v0, 12000
    const-string/jumbo v1, "\u8bf7\u6c42\u53d1\u9001\u5931\u8d25"
    invoke-interface { p1, v0, v1 }, Lcom/baidu/trace/model/OnTraceListener;->onStartGatherCallback(ILjava/lang/String;)V
  :L12
    return-void
.end method

.method public final startTrace(Lcom/baidu/trace/Trace;Lcom/baidu/trace/model/OnTraceListener;)V
  .catch Ljava/lang/Exception; { :L1 .. :L12 } :L13
  .registers 9
    const-string v0, "BaiduTraceSDK"
    if-nez p1, :L0
    const-string p1, "Trace instance is null"
    invoke-static { v0, p1 }, Lcom/baidu/trace/g;->a(Ljava/lang/String;Ljava/lang/String;)V
    return-void
  :L0
    if-eqz p2, :L1
    invoke-virtual { p0, p2 }, Lcom/baidu/trace/LBSTraceClient;->setOnTraceListener(Lcom/baidu/trace/model/OnTraceListener;)V
  :L1
    invoke-direct { p0 }, Lcom/baidu/trace/LBSTraceClient;->c()V
    sget-object p2, Lcom/baidu/trace/LBSTraceClient;->a:Lcom/baidu/trace/LBSTraceClient;
    if-nez p2, :L2
    sput-object p0, Lcom/baidu/trace/LBSTraceClient;->a:Lcom/baidu/trace/LBSTraceClient;
  :L2
    invoke-virtual { p1 }, Lcom/baidu/trace/Trace;->getServiceId()J
    move-result-wide v1
    const-wide/16 v3, 0
    cmp-long p2, v1, v3
    const/16 v3, 10002
    if-gtz p2, :L4
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->h:Lcom/baidu/trace/model/OnTraceListener;
    if-eqz p1, :L14
    const-string p2, "service_id\u53c2\u6570\u9519\u8bef"
    invoke-interface { p1, v3, p2 }, Lcom/baidu/trace/model/OnTraceListener;->onStartTraceCallback(ILjava/lang/String;)V
    const-string p1, "serviceId is invalid"
  :L3
    invoke-static { v0, p1 }, Lcom/baidu/trace/g;->a(Ljava/lang/String;Ljava/lang/String;)V
    goto/16 :L14
  :L4
    sput-wide v1, Lcom/baidu/trace/ab;->b:J
    sget-object p2, Lcom/baidu/trace/LBSTraceClient;->m:Ljava/lang/String;
    invoke-static { p2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p2
    if-nez p2, :L5
    sget-object p2, Lcom/baidu/trace/LBSTraceClient;->m:Ljava/lang/String;
    goto :L6
  :L5
    sget-object p2, Lcom/baidu/trace/d;->b:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    invoke-virtual { p2 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->getKey()Ljava/lang/String;
    move-result-object p2
  :L6
    invoke-static { p2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v4
    if-eqz v4, :L7
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->h:Lcom/baidu/trace/model/OnTraceListener;
    if-eqz p1, :L14
    const-string p2, "ak\u53c2\u6570\u9519\u8bef"
    invoke-interface { p1, v3, p2 }, Lcom/baidu/trace/model/OnTraceListener;->onStartTraceCallback(ILjava/lang/String;)V
    const-string p1, "ak is empty string or null"
    goto :L3
  :L7
    invoke-virtual { p1 }, Lcom/baidu/trace/Trace;->getEntityName()Ljava/lang/String;
    move-result-object v4
    invoke-static { v4 }, Lcom/baidu/trace/b/g;->a(Ljava/lang/String;)Z
    move-result v5
    if-nez v5, :L8
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->h:Lcom/baidu/trace/model/OnTraceListener;
    if-eqz p1, :L14
    const-string p2, "entity_name\u53c2\u6570\u9519\u8bef"
    invoke-interface { p1, v3, p2 }, Lcom/baidu/trace/model/OnTraceListener;->onStartTraceCallback(ILjava/lang/String;)V
    const-string p1, "entityName is empty string or null"
    goto :L3
  :L8
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->c:Landroid/content/Intent;
    if-nez v0, :L9
    new-instance v0, Landroid/content/Intent;
    iget-object v3, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    const-class v5, Lcom/baidu/trace/LBSTraceService;
    invoke-direct { v0, v3, v5 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->c:Landroid/content/Intent;
  :L9
    new-instance v0, Landroid/os/Bundle;
    invoke-direct { v0 }, Landroid/os/Bundle;-><init>()V
    const-string v3, "locationMode"
    iget-object v5, p0, Lcom/baidu/trace/LBSTraceClient;->g:Lcom/baidu/trace/model/LocationMode;
    invoke-virtual { v5 }, Lcom/baidu/trace/model/LocationMode;->ordinal()I
    move-result v5
    invoke-virtual { v0, v3, v5 }, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    const-string v3, "protocolType"
    sget-object v5, Lcom/baidu/trace/b/a;->b:Lcom/baidu/trace/model/ProtocolType;
    invoke-virtual { v5 }, Lcom/baidu/trace/model/ProtocolType;->ordinal()I
    move-result v5
    invoke-virtual { v0, v3, v5 }, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    const-string v3, "gatherInterval"
    sget v5, Lcom/baidu/trace/Trace;->a:I
    invoke-virtual { v0, v3, v5 }, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    const-string v3, "packInterval"
    sget v5, Lcom/baidu/trace/Trace;->b:I
    invoke-virtual { v0, v3, v5 }, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    const-string v3, "locTimeOffset"
    sget v5, Lcom/baidu/trace/Trace;->d:I
    invoke-virtual { v0, v3, v5 }, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    const-string v3, "serviceId"
    invoke-virtual { v0, v3, v1, v2 }, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V
    const-string v1, "isNeedObjectStorage"
    invoke-virtual { p1 }, Lcom/baidu/trace/Trace;->isNeedObjectStorage()Z
    move-result v2
    invoke-virtual { v0, v1, v2 }, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V
    const-string v1, "ak"
    invoke-virtual { v0, v1, p2 }, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const-string p2, "entityName"
    invoke-virtual { v0, p2, v4 }, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const-string p2, "mcode"
    sget-object v1, Lcom/baidu/trace/d;->b:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    invoke-virtual { v1 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->getMCode()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, p2, v1 }, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    const-string p2, "pcn"
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    invoke-static { v1 }, Lcom/baidu/trace/b/g;->b(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, p2, v1 }, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    sget p2, Lcom/baidu/trace/Trace;->c:I
    const/16 v1, 50
    if-gt v1, p2, :L10
    const-string p2, "cacheSize"
    sget v1, Lcom/baidu/trace/Trace;->c:I
    invoke-virtual { v0, p2, v1 }, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
  :L10
    invoke-virtual { p1 }, Lcom/baidu/trace/Trace;->getNotification()Landroid/app/Notification;
    move-result-object p2
    if-eqz p2, :L11
    const-string p2, "notification"
    invoke-virtual { p1 }, Lcom/baidu/trace/Trace;->getNotification()Landroid/app/Notification;
    move-result-object p1
    invoke-virtual { v0, p2, p1 }, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V
  :L11
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->c:Landroid/content/Intent;
    const-string p2, "initData"
    invoke-virtual { p1, p2, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->c:Landroid/content/Intent;
    const-string p2, "operateType"
    const/4 v0, 0
    invoke-virtual { p1, p2, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->c:Landroid/content/Intent;
    const-string p2, "processID"
    invoke-static { }, Landroid/os/Process;->myPid()I
    move-result v0
    invoke-virtual { p1, p2, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    invoke-direct { p0 }, Lcom/baidu/trace/LBSTraceClient;->b()V
  :L12
    return-void
  :L13
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->h:Lcom/baidu/trace/model/OnTraceListener;
    if-eqz p1, :L14
    const/16 p2, 10000
    const-string/jumbo v0, "\u8bf7\u6c42\u53d1\u9001\u5931\u8d25"
    invoke-interface { p1, p2, v0 }, Lcom/baidu/trace/model/OnTraceListener;->onStartTraceCallback(ILjava/lang/String;)V
  :L14
    return-void
.end method

.method public final stopGather(Lcom/baidu/trace/model/OnTraceListener;)V
  .catch Ljava/lang/Exception; { :L4 .. :L8 } :L9
  .registers 6
    if-eqz p1, :L0
    invoke-virtual { p0, p1 }, Lcom/baidu/trace/LBSTraceClient;->setOnTraceListener(Lcom/baidu/trace/model/OnTraceListener;)V
  :L0
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->d:Lcom/baidu/trace/IService;
    const-string/jumbo v0, "\u670d\u52a1\u672a\u5f00\u542f"
    const/16 v1, 13002
    if-nez p1, :L4
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    const-class v2, Lcom/baidu/trace/LBSTraceService;
    invoke-virtual { v2 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v2
    invoke-static { p1, v2 }, Lcom/baidu/trace/b/g;->a(Landroid/content/Context;Ljava/lang/String;)Z
    move-result p1
    if-eqz p1, :L2
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->c:Landroid/content/Intent;
    if-nez p1, :L1
    new-instance p1, Landroid/content/Intent;
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    const-class v1, Lcom/baidu/trace/LBSTraceService;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    iput-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->c:Landroid/content/Intent;
  :L1
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->c:Landroid/content/Intent;
    const-string v0, "operateType"
    const/4 v1, 2
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    invoke-direct { p0 }, Lcom/baidu/trace/LBSTraceClient;->b()V
    return-void
  :L2
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->h:Lcom/baidu/trace/model/OnTraceListener;
    if-eqz p1, :L3
    invoke-interface { p1, v1, v0 }, Lcom/baidu/trace/model/OnTraceListener;->onStopGatherCallback(ILjava/lang/String;)V
  :L3
    return-void
  :L4
    invoke-interface { p1 }, Lcom/baidu/trace/IService;->stopGather()I
    move-result p1
    iget-object v2, p0, Lcom/baidu/trace/LBSTraceClient;->h:Lcom/baidu/trace/model/OnTraceListener;
    if-nez v2, :L5
    return-void
  :L5
    const/16 v3, 55
    if-ne v3, p1, :L6
    const-string/jumbo p1, "\u6210\u529f"
    const/4 v3, 0
    invoke-interface { v2, v3, p1 }, Lcom/baidu/trace/model/OnTraceListener;->onStopGatherCallback(ILjava/lang/String;)V
    goto :L12
  :L6
    const/16 v3, 57
    if-ne v3, p1, :L7
    const-string/jumbo p1, "\u91c7\u96c6\u5df2\u505c\u6b62"
    const/16 v3, 13003
    invoke-interface { v2, v3, p1 }, Lcom/baidu/trace/model/OnTraceListener;->onStopGatherCallback(ILjava/lang/String;)V
    goto :L12
  :L7
    const-string/jumbo p1, "\u91c7\u96c6\u505c\u6b62\u5931\u8d25"
    const/16 v3, 13001
    invoke-interface { v2, v3, p1 }, Lcom/baidu/trace/model/OnTraceListener;->onStopGatherCallback(ILjava/lang/String;)V
  :L8
    return-void
  :L9
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->h:Lcom/baidu/trace/model/OnTraceListener;
    if-nez p1, :L10
    return-void
  :L10
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    const-class v2, Lcom/baidu/trace/LBSTraceService;
    invoke-virtual { v2 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v2
    invoke-static { p1, v2 }, Lcom/baidu/trace/b/g;->a(Landroid/content/Context;Ljava/lang/String;)Z
    move-result p1
    if-nez p1, :L11
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->h:Lcom/baidu/trace/model/OnTraceListener;
    invoke-interface { p1, v1, v0 }, Lcom/baidu/trace/model/OnTraceListener;->onStopGatherCallback(ILjava/lang/String;)V
    return-void
  :L11
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->h:Lcom/baidu/trace/model/OnTraceListener;
    const/16 v0, 13000
    const-string/jumbo v1, "\u8bf7\u6c42\u53d1\u9001\u5931\u8d25"
    invoke-interface { p1, v0, v1 }, Lcom/baidu/trace/model/OnTraceListener;->onStartGatherCallback(ILjava/lang/String;)V
  :L12
    return-void
.end method

.method public final stopRealTimeLoc()V
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->k:Lcom/baidu/trace/az;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/baidu/trace/az;->b()V
  :L0
    return-void
.end method

.method public final stopTrace(Lcom/baidu/trace/Trace;Lcom/baidu/trace/model/OnTraceListener;)V
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L5
  .registers 5
    if-nez p1, :L0
    const-string p1, "BaiduTraceSDK"
    const-string p2, "Trace instance is null"
    invoke-static { p1, p2 }, Lcom/baidu/trace/g;->a(Ljava/lang/String;Ljava/lang/String;)V
    return-void
  :L0
    if-eqz p2, :L1
    invoke-virtual { p0, p2 }, Lcom/baidu/trace/LBSTraceClient;->setOnTraceListener(Lcom/baidu/trace/model/OnTraceListener;)V
  :L1
    iget-object p2, p0, Lcom/baidu/trace/LBSTraceClient;->d:Lcom/baidu/trace/IService;
    if-nez p2, :L3
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->h:Lcom/baidu/trace/model/OnTraceListener;
    if-eqz p1, :L2
    const/16 p2, 11002
    const-string/jumbo v0, "\u670d\u52a1\u672a\u5f00\u542f"
    invoke-interface { p1, p2, v0 }, Lcom/baidu/trace/model/OnTraceListener;->onStopTraceCallback(ILjava/lang/String;)V
  :L2
    return-void
  :L3
    invoke-virtual { p1 }, Lcom/baidu/trace/Trace;->getServiceId()J
    move-result-wide v0
    invoke-virtual { p1 }, Lcom/baidu/trace/Trace;->getEntityName()Ljava/lang/String;
    move-result-object p1
    invoke-interface { p2, v0, v1, p1 }, Lcom/baidu/trace/IService;->stopTrace(JLjava/lang/String;)V
  :L4
    return-void
  :L5
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceClient;->h:Lcom/baidu/trace/model/OnTraceListener;
    if-eqz p1, :L6
    const/16 p2, 11000
    const-string/jumbo v0, "\u8bf7\u6c42\u53d1\u9001\u5931\u8d25"
    invoke-interface { p1, p2, v0 }, Lcom/baidu/trace/model/OnTraceListener;->onStopTraceCallback(ILjava/lang/String;)V
  :L6
    return-void
.end method

.method public final updateEntity(Lcom/baidu/trace/api/entity/UpdateEntityRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  .registers 4
    const-string v0, "updateEntity"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p1, p2 }, Lcom/baidu/trace/ac;->a(Lcom/baidu/trace/api/entity/UpdateEntityRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  :L0
    return-void
.end method

.method public final updateFence(Lcom/baidu/trace/api/fence/UpdateFenceRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .registers 6
    const-string v0, "updateFence"
    invoke-static { v0, p1, p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseRequest;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceClient;->b:Landroid/content/Context;
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceClient;->d:Lcom/baidu/trace/IService;
    iget-object v2, p0, Lcom/baidu/trace/LBSTraceClient;->f:Lcom/baidu/trace/LBSTraceClient$a;
    invoke-static { v0, v1, v2, p1, p2 }, Lcom/baidu/trace/ae;->a(Landroid/content/Context;Lcom/baidu/trace/IService;Landroid/os/Handler;Lcom/baidu/trace/api/fence/UpdateFenceRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  :L0
    return-void
.end method
