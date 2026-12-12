.class public Lcom/baidu/trace/az;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/trace/az$a;
  }
.end annotation

.field protected static a:Lcom/baidu/trace/ao;

.field public static b:I = 5000

.field public static c:I = 1

.field public static d:I = 600000

.field private e:Landroid/content/Context;

.field private f:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/baidu/trace/LBSTraceService;",
      ">;"
    }
  .end annotation
.end field

.field private g:Lcom/baidu/trace/api/entity/LocRequest;

.field private h:Lcom/baidu/trace/aa;

.field private i:Lcom/baidu/trace/r;

.field private j:Lcom/baidu/trace/ap;

.field private k:Lcom/baidu/trace/am;

.field private l:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Lcom/baidu/trace/bo;",
      ">;"
    }
  .end annotation
.end field

.field private m:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Lcom/baidu/trace/i;",
      ">;"
    }
  .end annotation
.end field

.field private n:Z

.field private o:Z

.field private p:Z

.field private q:Z

.field private r:I

.field private s:Landroid/os/Handler;

.field private t:Lcom/baidu/trace/api/entity/OnEntityListener;

.method static bridge synthetic \u002d$$Nest$fgetj(Lcom/baidu/trace/az;)Lcom/baidu/trace/ap;
  .registers 1
    iget-object p0, p0, Lcom/baidu/trace/az;->j:Lcom/baidu/trace/ap;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fputj(Lcom/baidu/trace/az;Lcom/baidu/trace/ap;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/az;->j:Lcom/baidu/trace/ap;
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$ma(Lcom/baidu/trace/az;Lcom/baidu/trace/model/LatLng;JLcom/baidu/trace/model/CoordType;D)V
  .registers 7
    invoke-direct/range { p0 .. p6 }, Lcom/baidu/trace/az;->a(Lcom/baidu/trace/model/LatLng;JLcom/baidu/trace/model/CoordType;D)V
    return-void
.end method

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;)V
  .registers 6
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/az;->e:Landroid/content/Context;
    iput-object v0, p0, Lcom/baidu/trace/az;->f:Ljava/lang/ref/WeakReference;
    iput-object v0, p0, Lcom/baidu/trace/az;->g:Lcom/baidu/trace/api/entity/LocRequest;
    iput-object v0, p0, Lcom/baidu/trace/az;->k:Lcom/baidu/trace/am;
    iput-object v0, p0, Lcom/baidu/trace/az;->l:Ljava/util/ArrayList;
    iput-object v0, p0, Lcom/baidu/trace/az;->m:Ljava/util/ArrayList;
    const/4 v1, 1
    iput-boolean v1, p0, Lcom/baidu/trace/az;->n:Z
    const/4 v2, 0
    iput-boolean v2, p0, Lcom/baidu/trace/az;->o:Z
    iput-boolean v1, p0, Lcom/baidu/trace/az;->p:Z
    iput-boolean v1, p0, Lcom/baidu/trace/az;->q:Z
    sget-object v1, Lcom/baidu/trace/model/LocationMode;->High_Accuracy:Lcom/baidu/trace/model/LocationMode;
    invoke-virtual { v1 }, Lcom/baidu/trace/model/LocationMode;->ordinal()I
    move-result v1
    iput v1, p0, Lcom/baidu/trace/az;->r:I
    iput-object v0, p0, Lcom/baidu/trace/az;->s:Landroid/os/Handler;
    iput-object v0, p0, Lcom/baidu/trace/az;->t:Lcom/baidu/trace/api/entity/OnEntityListener;
    iput-object p1, p0, Lcom/baidu/trace/az;->e:Landroid/content/Context;
    new-instance p1, Lcom/baidu/trace/aa;
    iget-object v0, p0, Lcom/baidu/trace/az;->e:Landroid/content/Context;
    invoke-direct { p1, v0 }, Lcom/baidu/trace/aa;-><init>(Landroid/content/Context;)V
    iput-object p1, p0, Lcom/baidu/trace/az;->h:Lcom/baidu/trace/aa;
    new-instance p1, Lcom/baidu/trace/r;
    iget-object v0, p0, Lcom/baidu/trace/az;->e:Landroid/content/Context;
    invoke-direct { p1, v0 }, Lcom/baidu/trace/r;-><init>(Landroid/content/Context;)V
    iput-object p1, p0, Lcom/baidu/trace/az;->i:Lcom/baidu/trace/r;
    new-instance p1, Lcom/baidu/trace/ap;
    iget-object v0, p0, Lcom/baidu/trace/az;->e:Landroid/content/Context;
    invoke-direct { p1, v0 }, Lcom/baidu/trace/ap;-><init>(Landroid/content/Context;)V
    iput-object p1, p0, Lcom/baidu/trace/az;->j:Lcom/baidu/trace/ap;
    iput-object p2, p0, Lcom/baidu/trace/az;->s:Landroid/os/Handler;
    return-void
.end method

.method public constructor <init>(Ljava/lang/ref/WeakReference;Landroid/os/Handler;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/ref/WeakReference<",
      "Lcom/baidu/trace/LBSTraceService;",
      ">;",
      "Landroid/os/Handler;",
      ")V"
    }
  .end annotation
  .registers 6
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/az;->e:Landroid/content/Context;
    iput-object v0, p0, Lcom/baidu/trace/az;->f:Ljava/lang/ref/WeakReference;
    iput-object v0, p0, Lcom/baidu/trace/az;->g:Lcom/baidu/trace/api/entity/LocRequest;
    iput-object v0, p0, Lcom/baidu/trace/az;->k:Lcom/baidu/trace/am;
    iput-object v0, p0, Lcom/baidu/trace/az;->l:Ljava/util/ArrayList;
    iput-object v0, p0, Lcom/baidu/trace/az;->m:Ljava/util/ArrayList;
    const/4 v1, 1
    iput-boolean v1, p0, Lcom/baidu/trace/az;->n:Z
    const/4 v2, 0
    iput-boolean v2, p0, Lcom/baidu/trace/az;->o:Z
    iput-boolean v1, p0, Lcom/baidu/trace/az;->p:Z
    iput-boolean v1, p0, Lcom/baidu/trace/az;->q:Z
    sget-object v1, Lcom/baidu/trace/model/LocationMode;->High_Accuracy:Lcom/baidu/trace/model/LocationMode;
    invoke-virtual { v1 }, Lcom/baidu/trace/model/LocationMode;->ordinal()I
    move-result v1
    iput v1, p0, Lcom/baidu/trace/az;->r:I
    iput-object v0, p0, Lcom/baidu/trace/az;->s:Landroid/os/Handler;
    iput-object v0, p0, Lcom/baidu/trace/az;->t:Lcom/baidu/trace/api/entity/OnEntityListener;
    iput-object p1, p0, Lcom/baidu/trace/az;->f:Ljava/lang/ref/WeakReference;
    if-eqz p1, :L0
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    if-eqz p1, :L0
    iget-object p1, p0, Lcom/baidu/trace/az;->f:Ljava/lang/ref/WeakReference;
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/baidu/trace/LBSTraceService;
    invoke-virtual { p1 }, Lcom/baidu/trace/LBSTraceService;->getServiceContext()Landroid/content/Context;
    move-result-object p1
    iput-object p1, p0, Lcom/baidu/trace/az;->e:Landroid/content/Context;
    iget-object p1, p0, Lcom/baidu/trace/az;->f:Ljava/lang/ref/WeakReference;
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/baidu/trace/LBSTraceService;
    invoke-virtual { p1 }, Lcom/baidu/trace/LBSTraceService;->getLocationMode()I
    move-result p1
    iput p1, p0, Lcom/baidu/trace/az;->r:I
  :L0
    new-instance p1, Lcom/baidu/trace/aa;
    iget-object v0, p0, Lcom/baidu/trace/az;->e:Landroid/content/Context;
    invoke-direct { p1, v0 }, Lcom/baidu/trace/aa;-><init>(Landroid/content/Context;)V
    iput-object p1, p0, Lcom/baidu/trace/az;->h:Lcom/baidu/trace/aa;
    new-instance p1, Lcom/baidu/trace/r;
    iget-object v0, p0, Lcom/baidu/trace/az;->e:Landroid/content/Context;
    invoke-direct { p1, v0 }, Lcom/baidu/trace/r;-><init>(Landroid/content/Context;)V
    iput-object p1, p0, Lcom/baidu/trace/az;->i:Lcom/baidu/trace/r;
    new-instance p1, Lcom/baidu/trace/ap;
    iget-object v0, p0, Lcom/baidu/trace/az;->e:Landroid/content/Context;
    invoke-direct { p1, v0 }, Lcom/baidu/trace/ap;-><init>(Landroid/content/Context;)V
    iput-object p1, p0, Lcom/baidu/trace/az;->j:Lcom/baidu/trace/ap;
    iput-object p2, p0, Lcom/baidu/trace/az;->s:Landroid/os/Handler;
    iget-object p1, p0, Lcom/baidu/trace/az;->e:Landroid/content/Context;
    invoke-static { p1 }, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object p1
    const-string p2, "same_process"
    invoke-interface { p1, p2, v2 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result p1
    if-eqz p1, :L1
    iget-object p1, p0, Lcom/baidu/trace/az;->e:Landroid/content/Context;
    const-class p2, Lcom/baidu/trace/LBSTraceClient;
    goto :L2
  :L1
    iget-object p1, p0, Lcom/baidu/trace/az;->e:Landroid/content/Context;
    const-class p2, Lcom/baidu/trace/LBSTraceService;
  :L2
    invoke-static { p1, p2 }, Lcom/baidu/trace/b/a;->a(Landroid/content/Context;Ljava/lang/Class;)V
    new-instance p1, Lcom/baidu/trace/ba;
    invoke-direct { p1, p0 }, Lcom/baidu/trace/ba;-><init>(Lcom/baidu/trace/az;)V
    iput-object p1, p0, Lcom/baidu/trace/az;->t:Lcom/baidu/trace/api/entity/OnEntityListener;
    return-void
.end method

.method private a(J)Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J)",
      "Ljava/util/ArrayList<",
      "Lcom/baidu/trace/ac;",
      ">;"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .registers 7
    iget-object v0, p0, Lcom/baidu/trace/az;->f:Ljava/lang/ref/WeakReference;
    const/4 v1, 0
    if-eqz v0, :L6
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :L6
    iget-object v0, p0, Lcom/baidu/trace/az;->f:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/baidu/trace/LBSTraceService;
    invoke-virtual { v0 }, Lcom/baidu/trace/LBSTraceService;->getClientListener()Lcom/baidu/trace/IListener;
    move-result-object v0
    if-nez v0, :L0
    goto :L6
  :L0
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  :L1
    iget-object v2, p0, Lcom/baidu/trace/az;->f:Ljava/lang/ref/WeakReference;
    if-eqz v2, :L3
    invoke-virtual { v2 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v2
    if-eqz v2, :L3
    iget-object v2, p0, Lcom/baidu/trace/az;->f:Ljava/lang/ref/WeakReference;
    invoke-virtual { v2 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/baidu/trace/LBSTraceService;
    invoke-virtual { v2 }, Lcom/baidu/trace/LBSTraceService;->getClientListener()Lcom/baidu/trace/IListener;
    move-result-object v2
    invoke-interface { v2, p1, p2 }, Lcom/baidu/trace/IListener;->gatherAttribute(J)Ljava/util/Map;
    move-result-object p1
  :L2
    move-object v1, p1
  :L3
    if-eqz v1, :L5
    invoke-interface { v1 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L4
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result p2
    if-eqz p2, :L5
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Ljava/util/Map$Entry;
    new-instance v1, Lcom/baidu/trace/ac;
    invoke-direct { v1 }, Lcom/baidu/trace/ac;-><init>()V
    const-string v2, "_entity_name"
    invoke-interface { p2 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L4
    invoke-interface { p2 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    invoke-static { v2 }, Lcom/baidu/trace/b/f;->a(Ljava/lang/String;)[B
    move-result-object v2
    iput-object v2, v1, Lcom/baidu/trace/ac;->a:[B
    invoke-interface { p2 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Ljava/lang/String;
    invoke-static { p2 }, Lcom/baidu/trace/b/f;->a(Ljava/lang/String;)[B
    move-result-object p2
    iput-object p2, v1, Lcom/baidu/trace/ac;->b:[B
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L4
  :L5
    return-object v0
  :L6
    return-object v1
.end method

.method private a(Lcom/baidu/trace/model/LatLng;JLcom/baidu/trace/model/CoordType;D)V
  .registers 18
    sget-object v0, Lcom/baidu/trace/az;->a:Lcom/baidu/trace/ao;
    if-nez v0, :L0
    return-void
  :L0
    new-instance v0, Lcom/baidu/trace/bu$a;
    move-object v1, v0
    move-object v2, p1
    move-object v3, p4
    move-wide v4, p2
    move-wide/from16 v6, p5
    invoke-direct/range { v1 .. v7 }, Lcom/baidu/trace/bu$a;-><init>(Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;JD)V
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    invoke-virtual { v0 }, Lcom/baidu/trace/bu$a;->getLocation()Lcom/baidu/trace/model/LatLng;
    move-result-object v1
    iget-wide v2, v1, Lcom/baidu/trace/model/LatLng;->latitude:D
    invoke-virtual { v0 }, Lcom/baidu/trace/bu$a;->getLocation()Lcom/baidu/trace/model/LatLng;
    move-result-object v1
    iget-wide v4, v1, Lcom/baidu/trace/model/LatLng;->longitude:D
    invoke-virtual { v0 }, Lcom/baidu/trace/bu$a;->getRadius()D
    move-result-wide v6
    invoke-virtual { v0 }, Lcom/baidu/trace/bu$a;->getLocTime()J
    move-result-wide v8
    invoke-virtual { v0 }, Lcom/baidu/trace/bu$a;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidu/trace/model/CoordType;->ordinal()I
    move-result v10
    invoke-static/range { v2 .. v10 }, Lcom/baidu/trace/TraceJniInterface;->processTrackPoint(DDDJI)[D
    move-result-object v1
    if-eqz v1, :L1
    array-length v2, v1
    const/4 v3, 3
    if-le v2, v3, :L1
    new-instance v2, Lcom/baidu/trace/model/LatLng;
    const/4 v4, 0
    aget-wide v4, v1, v4
    const/4 v6, 1
    aget-wide v6, v1, v6
    invoke-direct { v2, v4, v5, v6, v7 }, Lcom/baidu/trace/model/LatLng;-><init>(DD)V
    invoke-virtual { v0, v2 }, Lcom/baidu/trace/bu$a;->setLocation(Lcom/baidu/trace/model/LatLng;)V
    const/4 v2, 2
    aget-wide v4, v1, v2
    double-to-long v4, v4
    invoke-virtual { v0, v4, v5 }, Lcom/baidu/trace/bu$a;->setLocTime(J)V
    aget-wide v2, v1, v3
    invoke-virtual { v0, v2, v3 }, Lcom/baidu/trace/bu$a;->setRadius(D)V
    sget-object v1, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    invoke-virtual { v0, v1 }, Lcom/baidu/trace/bu$a;->setCoordType(Lcom/baidu/trace/model/CoordType;)V
    sget-object v1, Lcom/baidu/trace/az;->a:Lcom/baidu/trace/ao;
    move-object v2, p0
    iget-object v3, v2, Lcom/baidu/trace/az;->s:Landroid/os/Handler;
    invoke-virtual { v1, v0, v3 }, Lcom/baidu/trace/ao;->a(Lcom/baidu/trace/bu$a;Landroid/os/Handler;)V
    goto :L2
  :L1
    move-object v2, p0
  :L2
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    return-void
.end method

.method protected final a()V
  .registers 38
    move-object/from16 v0, p0
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidu/trace/TraceJniInterface;->clearCustomData()V
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidu/trace/TraceJniInterface;->clearWifiData()V
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidu/trace/TraceJniInterface;->clearBluetoothData()V
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidu/trace/TraceJniInterface;->clearNearbyCells()V
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidu/trace/TraceJniInterface;->clearCellData()V
    sget-object v1, Lcom/baidu/trace/model/LocationMode;->Battery_Saving:Lcom/baidu/trace/model/LocationMode;
    invoke-virtual { v1 }, Lcom/baidu/trace/model/LocationMode;->ordinal()I
    move-result v1
    iget v2, v0, Lcom/baidu/trace/az;->r:I
    const/4 v3, 0
    const/4 v4, 0
    if-eq v1, v2, :L3
    sget v1, Lcom/baidu/trace/az;->b:I
    div-int/lit8 v2, v1, 2
    mul-int/lit8 v1, v1, 2
    new-instance v5, Lcom/baidu/trace/am;
    invoke-direct { v5 }, Lcom/baidu/trace/am;-><init>()V
    iget-object v6, v0, Lcom/baidu/trace/az;->j:Lcom/baidu/trace/ap;
    if-eqz v6, :L0
    iget-object v6, v0, Lcom/baidu/trace/az;->e:Landroid/content/Context;
    invoke-static { v6 }, Lcom/baidu/trace/b/g;->d(Landroid/content/Context;)Z
    move-result v6
    if-eqz v6, :L0
    iget-object v6, v0, Lcom/baidu/trace/az;->j:Lcom/baidu/trace/ap;
    invoke-virtual { v6, v2 }, Lcom/baidu/trace/ap;->a(I)Z
    move-result v2
    if-eqz v2, :L0
    iget-object v2, v0, Lcom/baidu/trace/az;->j:Lcom/baidu/trace/ap;
    invoke-virtual { v2, v5, v1 }, Lcom/baidu/trace/ap;->a(Lcom/baidu/trace/am;I)V
    iget-boolean v1, v5, Lcom/baidu/trace/am;->a:Z
    if-eqz v1, :L1
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/az;->e()V
    goto :L2
  :L0
    iput-boolean v3, v0, Lcom/baidu/trace/az;->o:Z
    iput-boolean v3, v5, Lcom/baidu/trace/am;->a:Z
  :L1
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/az;->d()V
  :L2
    iput-object v5, v0, Lcom/baidu/trace/az;->k:Lcom/baidu/trace/am;
    goto :L4
  :L3
    move-object v5, v4
  :L4
    if-eqz v5, :L5
    iget-boolean v1, v5, Lcom/baidu/trace/am;->a:Z
    if-eqz v1, :L5
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v6
    iget-byte v7, v5, Lcom/baidu/trace/am;->c:B
    iget-short v8, v5, Lcom/baidu/trace/am;->d:S
    iget-byte v9, v5, Lcom/baidu/trace/am;->e:B
    iget-short v10, v5, Lcom/baidu/trace/am;->f:S
    iget-short v11, v5, Lcom/baidu/trace/am;->g:S
    iget v12, v5, Lcom/baidu/trace/am;->h:I
    iget v13, v5, Lcom/baidu/trace/am;->i:I
    invoke-virtual/range { v6 .. v13 }, Lcom/baidu/trace/TraceJniInterface;->setGPSData(BSBSSII)V
    goto :L6
  :L5
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v14
    const/16 v20, 0
    const/16 v21, 0
    const/4 v15, 0
    const/16 v16, 0
    const/16 v17, 0
    const/16 v18, 0
    const/16 v19, 0
    invoke-virtual/range { v14 .. v21 }, Lcom/baidu/trace/TraceJniInterface;->setGPSData(BSBSSII)V
  :L6
    sget-object v1, Lcom/baidu/trace/model/LocationMode;->Device_Sensors:Lcom/baidu/trace/model/LocationMode;
    invoke-virtual { v1 }, Lcom/baidu/trace/model/LocationMode;->ordinal()I
    move-result v1
    iget v2, v0, Lcom/baidu/trace/az;->r:I
    if-eq v1, v2, :L9
    iget-boolean v1, v0, Lcom/baidu/trace/az;->p:Z
    if-nez v1, :L7
    move-object v1, v4
    goto :L8
  :L7
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    iget-object v2, v0, Lcom/baidu/trace/az;->h:Lcom/baidu/trace/aa;
    if-eqz v2, :L8
    iget-object v2, v0, Lcom/baidu/trace/az;->e:Landroid/content/Context;
    invoke-static { v2 }, Lcom/baidu/trace/b/g;->e(Landroid/content/Context;)Z
    move-result v2
    if-eqz v2, :L8
    iget-object v2, v0, Lcom/baidu/trace/az;->h:Lcom/baidu/trace/aa;
    invoke-virtual { v2 }, Lcom/baidu/trace/aa;->a()Z
    move-result v2
    if-eqz v2, :L8
    iget-object v2, v0, Lcom/baidu/trace/az;->h:Lcom/baidu/trace/aa;
    invoke-virtual { v2, v1 }, Lcom/baidu/trace/aa;->a(Ljava/util/ArrayList;)V
  :L8
    iput-object v1, v0, Lcom/baidu/trace/az;->l:Ljava/util/ArrayList;
    goto :L10
  :L9
    move-object v1, v4
  :L10
    if-eqz v1, :L12
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v2
    if-lez v2, :L12
    move v2, v3
  :L11
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v6
    if-ge v2, v6, :L12
    invoke-virtual { v1, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Lcom/baidu/trace/bo;
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v7
    iget-object v8, v6, Lcom/baidu/trace/bo;->a:[B
    iget-byte v9, v6, Lcom/baidu/trace/bo;->b:B
    iget-object v10, v6, Lcom/baidu/trace/bo;->c:[B
    iget-byte v11, v6, Lcom/baidu/trace/bo;->d:B
    iget-byte v12, v6, Lcom/baidu/trace/bo;->e:B
    invoke-virtual/range { v7 .. v12 }, Lcom/baidu/trace/TraceJniInterface;->addWifiData([BB[BBB)V
    add-int/lit8 v2, v2, 1
    goto :L11
  :L12
    sget-object v2, Lcom/baidu/trace/model/LocationMode;->Device_Sensors:Lcom/baidu/trace/model/LocationMode;
    invoke-virtual { v2 }, Lcom/baidu/trace/model/LocationMode;->ordinal()I
    move-result v2
    iget v6, v0, Lcom/baidu/trace/az;->r:I
    if-eq v2, v6, :L16
    iget-boolean v2, v0, Lcom/baidu/trace/az;->q:Z
    if-nez v2, :L13
    goto :L15
  :L13
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
    iget-object v4, v0, Lcom/baidu/trace/az;->i:Lcom/baidu/trace/r;
    if-eqz v4, :L14
    iget-object v4, v0, Lcom/baidu/trace/az;->e:Landroid/content/Context;
    invoke-static { v4 }, Lcom/baidu/trace/b/g;->f(Landroid/content/Context;)Z
    move-result v4
    if-eqz v4, :L14
    iget-object v4, v0, Lcom/baidu/trace/az;->i:Lcom/baidu/trace/r;
    invoke-virtual { v4 }, Lcom/baidu/trace/r;->a()Z
    move-result v4
    if-eqz v4, :L14
    iget-object v4, v0, Lcom/baidu/trace/az;->i:Lcom/baidu/trace/r;
    invoke-virtual { v4, v2 }, Lcom/baidu/trace/r;->a(Ljava/util/ArrayList;)V
  :L14
    move-object v4, v2
  :L15
    iput-object v4, v0, Lcom/baidu/trace/az;->m:Ljava/util/ArrayList;
  :L16
    if-eqz v4, :L20
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v2
    if-lez v2, :L20
    move v2, v3
  :L17
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v6
    if-ge v2, v6, :L20
    invoke-virtual { v4, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Lcom/baidu/trace/i;
    if-eqz v6, :L18
    iget-boolean v7, v6, Lcom/baidu/trace/i;->a:Z
    if-eqz v7, :L18
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v8
    iget-byte v9, v6, Lcom/baidu/trace/i;->l:B
    iget-byte v10, v6, Lcom/baidu/trace/i;->b:B
    iget-byte v11, v6, Lcom/baidu/trace/i;->c:B
    iget-short v12, v6, Lcom/baidu/trace/i;->d:S
    iget-short v13, v6, Lcom/baidu/trace/i;->e:S
    iget v14, v6, Lcom/baidu/trace/i;->f:I
    move-object/from16 v22, v4
    iget-wide v3, v6, Lcom/baidu/trace/i;->g:J
    iget v15, v6, Lcom/baidu/trace/i;->i:I
    move-object/from16 v16, v8
    iget-wide v7, v6, Lcom/baidu/trace/i;->h:J
    move-wide/from16 v17, v7
    iget v7, v6, Lcom/baidu/trace/i;->j:I
    iget v6, v6, Lcom/baidu/trace/i;->k:I
    move-wide/from16 v18, v17
    move-object/from16 v8, v16
    move/from16 v17, v15
    move-wide v15, v3
    move/from16 v20, v7
    move/from16 v21, v6
    invoke-virtual/range { v8 .. v21 }, Lcom/baidu/trace/TraceJniInterface;->setCellData(BBBSSIJIJII)V
    goto :L19
  :L18
    move-object/from16 v22, v4
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v23
    const/16 v35, 0
    const/16 v36, 0
    const/16 v24, 48
    const/16 v25, 0
    const/16 v26, 0
    const/16 v27, 0
    const/16 v28, 0
    const/16 v29, 0
    const-wide/16 v30, 0
    const/16 v32, 0
    const-wide/16 v33, 0
    invoke-virtual/range { v23 .. v36 }, Lcom/baidu/trace/TraceJniInterface;->setCellData(BBBSSIJIJII)V
  :L19
    add-int/lit8 v2, v2, 1
    move-object/from16 v4, v22
    const/4 v3, 0
    goto :L17
  :L20
    move-object/from16 v22, v4
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    if-eqz v5, :L21
    iget-boolean v4, v5, Lcom/baidu/trace/am;->a:Z
    if-eqz v4, :L21
    iget-wide v6, v5, Lcom/baidu/trace/am;->b:J
    const-wide/16 v8, 0
    cmp-long v4, v6, v8
    if-lez v4, :L21
    iget-wide v6, v5, Lcom/baidu/trace/am;->b:J
    new-instance v4, Ljava/lang/StringBuilder;
    const-string v8, "L-GPS local time is: "
    invoke-direct { v4, v8 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v4, v6, v7 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-static { v4 }, Lcom/baidu/trace/g;->a(Ljava/lang/String;)V
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v6
    iget-wide v8, v5, Lcom/baidu/trace/am;->b:J
    sub-long/2addr v6, v8
    invoke-static { v6, v7 }, Ljava/lang/Math;->abs(J)J
    move-result-wide v6
    sget v4, Lcom/baidu/trace/az;->d:I
    int-to-long v8, v4
    cmp-long v4, v6, v8
    if-lez v4, :L21
    iget-wide v2, v5, Lcom/baidu/trace/am;->b:J
  :L21
    new-instance v4, Ljava/lang/StringBuilder;
    const-string v6, "L-GPS locTime is: "
    invoke-direct { v4, v6 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v4, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-static { v4 }, Lcom/baidu/trace/g;->a(Ljava/lang/String;)V
    sget-object v4, Lcom/baidu/trace/ab;->c:Ljava/lang/String;
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v6
    const-string v7, "_entity_name"
    invoke-virtual { v7 }, Ljava/lang/String;->getBytes()[B
    move-result-object v7
    invoke-virtual { v4 }, Ljava/lang/String;->getBytes()[B
    move-result-object v4
    invoke-virtual { v6, v7, v4 }, Lcom/baidu/trace/TraceJniInterface;->addCustomData([B[B)V
    invoke-direct { v0, v2, v3 }, Lcom/baidu/trace/az;->a(J)Ljava/util/ArrayList;
    move-result-object v4
    if-eqz v4, :L23
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v6
    if-lez v6, :L23
    const/4 v6, 0
  :L22
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v7
    if-ge v6, v7, :L23
    invoke-virtual { v4, v6 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Lcom/baidu/trace/ac;
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v8
    iget-object v9, v7, Lcom/baidu/trace/ac;->a:[B
    iget-object v7, v7, Lcom/baidu/trace/ac;->b:[B
    invoke-virtual { v8, v9, v7 }, Lcom/baidu/trace/TraceJniInterface;->addCustomData([B[B)V
    add-int/lit8 v6, v6, 1
    goto :L22
  :L23
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v6
    const-wide/16 v7, 1000
    div-long/2addr v2, v7
    long-to-int v7, v2
    invoke-virtual { v6, v7 }, Lcom/baidu/trace/TraceJniInterface;->buildLocationData(I)[B
    move-result-object v6
    if-nez v6, :L24
    return-void
  :L24
    sget v7, Lcom/baidu/trace/az;->b:I
    const/16 v8, 5000
    if-gt v7, v8, :L25
    iget-boolean v7, v0, Lcom/baidu/trace/az;->n:Z
    if-eqz v7, :L25
    if-eqz v5, :L25
    iget-boolean v7, v5, Lcom/baidu/trace/am;->a:Z
    if-eqz v7, :L25
    const/4 v7, 0
    iput-boolean v7, v0, Lcom/baidu/trace/az;->n:Z
    return-void
  :L25
    new-instance v7, Lcom/baidu/trace/az$a;
    sget-object v8, Lcom/baidu/trace/ab;->c:Ljava/lang/String;
    invoke-direct { v7, v8, v6, v2, v3 }, Lcom/baidu/trace/az$a;-><init>(Ljava/lang/String;[BJ)V
    sget-object v2, Lcom/baidu/trace/bn;->c:Ljava/util/Deque;
    if-eqz v2, :L26
    sget-object v2, Lcom/baidu/trace/bn;->c:Ljava/util/Deque;
    invoke-interface { v2, v7 }, Ljava/util/Deque;->offer(Ljava/lang/Object;)Z
  :L26
    sget-object v2, Lcom/baidu/trace/az;->a:Lcom/baidu/trace/ao;
    if-eqz v2, :L31
    invoke-virtual { v2 }, Lcom/baidu/trace/ao;->a()Z
    move-result v2
    if-nez v2, :L31
    iget-wide v2, v7, Lcom/baidu/trace/az$a;->c:J
    if-eqz v5, :L29
    iget-boolean v6, v5, Lcom/baidu/trace/am;->a:Z
    if-nez v6, :L27
    goto :L29
  :L27
    sget-object v6, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    if-nez v6, :L28
    goto :L31
  :L28
    sget-object v6, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    new-instance v7, Lcom/baidu/trace/bb;
    invoke-direct { v7, v0, v5, v2, v3 }, Lcom/baidu/trace/bb;-><init>(Lcom/baidu/trace/az;Lcom/baidu/trace/am;J)V
    invoke-interface { v6, v7 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    goto :L31
  :L29
    iget-object v2, v0, Lcom/baidu/trace/az;->g:Lcom/baidu/trace/api/entity/LocRequest;
    if-nez v2, :L30
    new-instance v2, Lcom/baidu/trace/api/entity/LocRequest;
    sget-wide v5, Lcom/baidu/trace/ab;->b:J
    invoke-direct { v2, v5, v6 }, Lcom/baidu/trace/api/entity/LocRequest;-><init>(J)V
    iput-object v2, v0, Lcom/baidu/trace/az;->g:Lcom/baidu/trace/api/entity/LocRequest;
  :L30
    iget-object v2, v0, Lcom/baidu/trace/az;->e:Landroid/content/Context;
    iget-object v3, v0, Lcom/baidu/trace/az;->g:Lcom/baidu/trace/api/entity/LocRequest;
    iget-object v5, v0, Lcom/baidu/trace/az;->t:Lcom/baidu/trace/api/entity/OnEntityListener;
    invoke-static { v2, v3, v5 }, Lcom/baidu/trace/ad;->a(Landroid/content/Context;Lcom/baidu/trace/api/entity/LocRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  :L31
    if-eqz v1, :L32
    invoke-virtual { v1 }, Ljava/util/ArrayList;->clear()V
  :L32
    if-eqz v4, :L33
    invoke-virtual { v4 }, Ljava/util/ArrayList;->clear()V
  :L33
    if-eqz v22, :L34
    invoke-virtual/range { v22 .. v22 }, Ljava/util/ArrayList;->clear()V
  :L34
    return-void
.end method

.method public final a(F)V
  .registers 3
    iget-object v0, p0, Lcom/baidu/trace/az;->j:Lcom/baidu/trace/ap;
    if-eqz v0, :L0
    invoke-virtual { v0, p1 }, Lcom/baidu/trace/ap;->a(F)V
  :L0
    return-void
.end method

.method public final a(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/az;->r:I
    return-void
.end method

.method protected final a(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/model/TraceLocation;)Z
  .catchall { :L3 .. :L4 } :L5
  .registers 8
    iget-boolean v0, p0, Lcom/baidu/trace/az;->o:Z
    const/4 v1, 0
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/baidu/trace/az;->j:Lcom/baidu/trace/ap;
    if-eqz v0, :L2
    if-nez v0, :L0
    return v1
  :L0
    new-instance p1, Lcom/baidu/trace/am;
    invoke-direct { p1 }, Lcom/baidu/trace/am;-><init>()V
    iget-object p2, p0, Lcom/baidu/trace/az;->j:Lcom/baidu/trace/ap;
    const/16 v0, 10000
    invoke-virtual { p2, p1, v0 }, Lcom/baidu/trace/ap;->a(Lcom/baidu/trace/am;I)V
    iget-boolean p2, p1, Lcom/baidu/trace/am;->a:Z
    if-eqz p2, :L1
    iget p2, p1, Lcom/baidu/trace/am;->i:I
    int-to-double v0, p2
    const-wide v2, 4693401172847886336L
    div-double/2addr v0, v2
    invoke-virtual { p3, v0, v1 }, Lcom/baidu/trace/model/TraceLocation;->setLatitude(D)V
    iget p2, p1, Lcom/baidu/trace/am;->h:I
    int-to-double v0, p2
    div-double/2addr v0, v2
    invoke-virtual { p3, v0, v1 }, Lcom/baidu/trace/model/TraceLocation;->setLongitude(D)V
    iget-short p2, p1, Lcom/baidu/trace/am;->d:S
    int-to-double v0, p2
    invoke-virtual { p3, v0, v1 }, Lcom/baidu/trace/model/TraceLocation;->setRadius(D)V
    iget-short p2, p1, Lcom/baidu/trace/am;->g:S
    invoke-virtual { p3, p2 }, Lcom/baidu/trace/model/TraceLocation;->setAltitude(I)V
    iget-byte p2, p1, Lcom/baidu/trace/am;->e:B
    shl-int/lit8 p2, p2, 1
    int-to-float p2, p2
    invoke-virtual { p3, p2 }, Lcom/baidu/trace/model/TraceLocation;->setDirection(F)V
    iget-short p2, p1, Lcom/baidu/trace/am;->f:S
    int-to-float p2, p2
    const/high16 v0, 17096
    div-float/2addr p2, v0
    invoke-virtual { p3, p2 }, Lcom/baidu/trace/model/TraceLocation;->setSpeed(F)V
    invoke-static { }, Lcom/baidu/trace/b/g;->d()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p3, p2 }, Lcom/baidu/trace/model/TraceLocation;->setTime(Ljava/lang/String;)V
    invoke-static { p3 }, Lcom/baidu/trace/b/g;->a(Lcom/baidu/trace/model/TraceLocation;)V
  :L1
    iget-boolean p1, p1, Lcom/baidu/trace/am;->a:Z
    return p1
  :L2
    const-class p3, Lcom/baidu/trace/az;
    monitor-enter p3
  :L3
    new-instance v0, Lcom/baidu/trace/bc;
    invoke-direct { v0, p0, p1 }, Lcom/baidu/trace/bc;-><init>(Lcom/baidu/trace/az;Landroid/content/Context;)V
    invoke-virtual { p2, v0 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    monitor-exit p3
  :L4
    return v1
  :L5
    move-exception p1
    monitor-exit p3
    throw p1
.end method

.method protected final b()V
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/az;->j:Lcom/baidu/trace/ap;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/baidu/trace/ap;->b()V
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/az;->j:Lcom/baidu/trace/ap;
  :L0
    return-void
.end method

.method protected final c()V
  .registers 4
    invoke-virtual { p0 }, Lcom/baidu/trace/az;->b()V
    sget-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    if-nez v0, :L0
    goto :L1
  :L0
    iget-object v0, p0, Lcom/baidu/trace/az;->e:Landroid/content/Context;
    invoke-static { v0 }, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "same_process"
    const/4 v2, 1
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-nez v0, :L1
    sget-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    invoke-virtual { v0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v0
    const-string v1, "FinalizableDelegatedExecutorService"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    invoke-static { }, Lcom/baidu/trace/b/a;->a()V
  :L1
    iget-object v0, p0, Lcom/baidu/trace/az;->h:Lcom/baidu/trace/aa;
    const/4 v1, 0
    if-eqz v0, :L2
    invoke-virtual { v0 }, Lcom/baidu/trace/aa;->b()V
    iput-object v1, p0, Lcom/baidu/trace/az;->h:Lcom/baidu/trace/aa;
  :L2
    iget-object v0, p0, Lcom/baidu/trace/az;->i:Lcom/baidu/trace/r;
    if-eqz v0, :L3
    invoke-virtual { v0 }, Lcom/baidu/trace/r;->b()V
    iput-object v1, p0, Lcom/baidu/trace/az;->i:Lcom/baidu/trace/r;
  :L3
    iget-object v0, p0, Lcom/baidu/trace/az;->l:Ljava/util/ArrayList;
    if-eqz v0, :L4
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
    iput-object v1, p0, Lcom/baidu/trace/az;->l:Ljava/util/ArrayList;
  :L4
    iget-object v0, p0, Lcom/baidu/trace/az;->m:Ljava/util/ArrayList;
    if-eqz v0, :L5
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
    iput-object v1, p0, Lcom/baidu/trace/az;->m:Ljava/util/ArrayList;
  :L5
    iget-object v0, p0, Lcom/baidu/trace/az;->k:Lcom/baidu/trace/am;
    if-eqz v0, :L6
    iput-object v1, p0, Lcom/baidu/trace/az;->k:Lcom/baidu/trace/am;
  :L6
    iget-object v0, p0, Lcom/baidu/trace/az;->e:Landroid/content/Context;
    if-eqz v0, :L7
    iput-object v1, p0, Lcom/baidu/trace/az;->e:Landroid/content/Context;
  :L7
    iget-object v0, p0, Lcom/baidu/trace/az;->f:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L8
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->clear()V
    iput-object v1, p0, Lcom/baidu/trace/az;->f:Ljava/lang/ref/WeakReference;
  :L8
    iget-object v0, p0, Lcom/baidu/trace/az;->s:Landroid/os/Handler;
    if-eqz v0, :L9
    iput-object v1, p0, Lcom/baidu/trace/az;->s:Landroid/os/Handler;
  :L9
    sget-object v0, Lcom/baidu/trace/az;->a:Lcom/baidu/trace/ao;
    if-eqz v0, :L10
    invoke-virtual { v0 }, Lcom/baidu/trace/ao;->b()V
    sput-object v1, Lcom/baidu/trace/az;->a:Lcom/baidu/trace/ao;
  :L10
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->clearTrackData()V
    return-void
.end method

.method protected final d()V
  .registers 2
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/baidu/trace/az;->q:Z
    iput-boolean v0, p0, Lcom/baidu/trace/az;->p:Z
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/baidu/trace/az;->o:Z
    return-void
.end method

.method protected final e()V
  .registers 2
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/baidu/trace/az;->p:Z
    iput-boolean v0, p0, Lcom/baidu/trace/az;->q:Z
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/baidu/trace/az;->o:Z
    return-void
.end method

.method public final f()F
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/az;->j:Lcom/baidu/trace/ap;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/baidu/trace/ap;->a()F
    move-result v0
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method
