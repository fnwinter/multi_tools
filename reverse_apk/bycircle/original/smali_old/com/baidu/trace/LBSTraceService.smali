.class public final Lcom/baidu/trace/LBSTraceService;
.super Landroid/app/Service;

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/trace/LBSTraceService$ServiceBinder;,
    Lcom/baidu/trace/LBSTraceService$a;
  }
.end annotation

.field private a:Lcom/baidu/trace/LBSTraceService$a;

.field private b:Lcom/baidu/trace/LBSTraceService$ServiceBinder;

.field private c:Lcom/baidu/trace/a/d;

.field private d:Lcom/baidu/trace/bn;

.field private e:Landroid/content/Context;

.field private f:Lcom/baidu/trace/u;

.field private g:Z

.field private h:Lcom/baidu/trace/IListener;

.field private i:Z

.field private j:Z

.field private k:Lcom/baidu/trace/a/c;

.field private l:I

.field private m:I

.field private n:Lcom/baidu/trace/ServiceState;

.method static bridge synthetic \u002d$$Nest$fgete(Lcom/baidu/trace/LBSTraceService;)Landroid/content/Context;
  .registers 1
    iget-object p0, p0, Lcom/baidu/trace/LBSTraceService;->e:Landroid/content/Context;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetg(Lcom/baidu/trace/LBSTraceService;)Z
  .registers 1
    iget-boolean p0, p0, Lcom/baidu/trace/LBSTraceService;->g:Z
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$fgeti(Lcom/baidu/trace/LBSTraceService;)Z
  .registers 1
    iget-boolean p0, p0, Lcom/baidu/trace/LBSTraceService;->i:Z
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$fputi(Lcom/baidu/trace/LBSTraceService;Z)V
  .registers 2
    iput-boolean p1, p0, Lcom/baidu/trace/LBSTraceService;->i:Z
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$mg(Lcom/baidu/trace/LBSTraceService;I)V
  .registers 2
    invoke-direct { p0, p1 }, Lcom/baidu/trace/LBSTraceService;->g(I)V
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$mk(Lcom/baidu/trace/LBSTraceService;)I
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/LBSTraceService;->k()I
    move-result p0
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$ml(Lcom/baidu/trace/LBSTraceService;)I
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/LBSTraceService;->l()I
    move-result p0
    return p0
.end method

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>()V
  .registers 3
    invoke-direct { p0 }, Landroid/app/Service;-><init>()V
    new-instance v0, Lcom/baidu/trace/LBSTraceService$a;
    invoke-direct { v0, p0 }, Lcom/baidu/trace/LBSTraceService$a;-><init>(Lcom/baidu/trace/LBSTraceService;)V
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceService;->a:Lcom/baidu/trace/LBSTraceService$a;
    new-instance v0, Lcom/baidu/trace/LBSTraceService$ServiceBinder;
    invoke-direct { v0, p0 }, Lcom/baidu/trace/LBSTraceService$ServiceBinder;-><init>(Lcom/baidu/trace/LBSTraceService;)V
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceService;->b:Lcom/baidu/trace/LBSTraceService$ServiceBinder;
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
    const/4 v1, 0
    iput-boolean v1, p0, Lcom/baidu/trace/LBSTraceService;->g:Z
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
    iput-boolean v1, p0, Lcom/baidu/trace/LBSTraceService;->i:Z
    iput-boolean v1, p0, Lcom/baidu/trace/LBSTraceService;->j:Z
    new-instance v0, Lcom/baidu/trace/a/c;
    invoke-direct { v0 }, Lcom/baidu/trace/a/c;-><init>()V
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceService;->k:Lcom/baidu/trace/a/c;
    sget-object v0, Lcom/baidu/trace/model/LocationMode;->High_Accuracy:Lcom/baidu/trace/model/LocationMode;
    invoke-virtual { v0 }, Lcom/baidu/trace/model/LocationMode;->ordinal()I
    move-result v0
    iput v0, p0, Lcom/baidu/trace/LBSTraceService;->l:I
    sget-object v0, Lcom/baidu/trace/model/ProtocolType;->HTTPS:Lcom/baidu/trace/model/ProtocolType;
    invoke-virtual { v0 }, Lcom/baidu/trace/model/ProtocolType;->ordinal()I
    move-result v0
    iput v0, p0, Lcom/baidu/trace/LBSTraceService;->m:I
    sget-object v0, Lcom/baidu/trace/ServiceState;->NOT_START:Lcom/baidu/trace/ServiceState;
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceService;->n:Lcom/baidu/trace/ServiceState;
    return-void
.end method

.method private static a(Ljava/lang/String;)Ljava/util/HashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 4
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    return-object v1
  :L0
    const-string v0, "-\\|-"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object p0
  :L1
    if-eqz p0, :L2
    array-length v0, p0
    const/16 v2, 10
    if-lt v0, v2, :L2
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    const/4 v1, 0
    aget-object v1, p0, v1
    const-string v2, "ak"
    invoke-virtual { v0, v2, v1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/4 v1, 1
    aget-object v1, p0, v1
    const-string v2, "serviceId"
    invoke-virtual { v0, v2, v1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/4 v1, 2
    aget-object v1, p0, v1
    const-string v2, "entityName"
    invoke-virtual { v0, v2, v1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/4 v1, 3
    aget-object v1, p0, v1
    const-string v2, "mcode"
    invoke-virtual { v0, v2, v1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/4 v1, 4
    aget-object v1, p0, v1
    const-string v2, "pcn"
    invoke-virtual { v0, v2, v1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/4 v1, 5
    aget-object v1, p0, v1
    const-string v2, "md"
    invoke-virtual { v0, v2, v1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/4 v1, 6
    aget-object v1, p0, v1
    const-string v2, "cpu"
    invoke-virtual { v0, v2, v1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/4 v1, 7
    aget-object v1, p0, v1
    const-string v2, "locationMode"
    invoke-virtual { v0, v2, v1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v1, 8
    aget-object v1, p0, v1
    const-string v2, "protocolType"
    invoke-virtual { v0, v2, v1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/16 v1, 9
    aget-object p0, p0, v1
    const-string v1, "isNeedObjectStorage"
    invoke-virtual { v0, v1, p0 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-object v0
  :L2
    return-object v1
.end method

.method private a(ZZ)V
  .registers 5
    sget v0, Lcom/baidu/trace/Trace;->b:I
    const/16 v1, 30
    if-eq v0, v1, :L0
    sget v0, Lcom/baidu/trace/Trace;->b:I
    const/4 v1, 2
    if-lt v0, v1, :L0
    sget v0, Lcom/baidu/trace/Trace;->b:I
    mul-int/lit16 v0, v0, 1000
    sput v0, Lcom/baidu/trace/bn;->i:I
  :L0
    sget v0, Lcom/baidu/trace/Trace;->a:I
    const/4 v1, 5
    if-eq v0, v1, :L1
    sget v0, Lcom/baidu/trace/Trace;->a:I
    sget v1, Lcom/baidu/trace/az;->c:I
    if-lt v0, v1, :L1
    sget v0, Lcom/baidu/trace/Trace;->a:I
    mul-int/lit16 v0, v0, 1000
    sput v0, Lcom/baidu/trace/az;->b:I
  :L1
    invoke-static { }, Lcom/baidu/trace/bn;->d()V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
    if-eqz v0, :L3
    invoke-virtual { v0 }, Lcom/baidu/trace/bn;->isAlive()Z
    move-result v0
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
    invoke-virtual { v0, p1, p2 }, Lcom/baidu/trace/bn;->a(ZZ)V
    return-void
  :L2
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
    invoke-virtual { v0 }, Lcom/baidu/trace/bn;->c()V
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
  :L3
    new-instance v0, Lcom/baidu/trace/bn;
    invoke-direct { v0, p0 }, Lcom/baidu/trace/bn;-><init>(Lcom/baidu/trace/LBSTraceService;)V
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
    invoke-virtual { v0, p1, p2 }, Lcom/baidu/trace/bn;->a(ZZ)V
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
    invoke-virtual { p1 }, Lcom/baidu/trace/bn;->start()V
    return-void
.end method

.method private a(IJ)Z
  .catch Ljava/lang/Exception; { :L7 .. :L8 } :L13
  .catch Ljava/lang/Exception; { :L8 .. :L9 } :L12
  .registers 22
    move-object/from16 v0, p0
    move/from16 v1, p1
    move-wide/from16 v2, p2
    iget-object v4, v0, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    const-string v5, "pushInfo"
    if-eqz v4, :L0
    invoke-virtual { v4, v5 }, Lcom/baidu/trace/u;->a(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    goto :L1
  :L0
    const/4 v4, 0
  :L1
    const-string v6, "_"
    const/4 v7, 1
    const-string v8, ";"
    if-nez v4, :L2
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    iget-object v2, v0, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    invoke-virtual { v2, v5, v1 }, Lcom/baidu/trace/u;->a(Ljava/lang/String;Ljava/lang/String;)V
    iget-object v1, v0, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    invoke-virtual { v1 }, Lcom/baidu/trace/u;->a()V
    return v7
  :L2
    invoke-virtual { v4, v8 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v9
    array-length v10, v9
    const/4 v12, 0
  :L3
    if-ge v12, v10, :L15
    aget-object v13, v9, v12
    invoke-static { v13 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v14
    if-eqz v14, :L4
    return v7
  :L4
    invoke-virtual { v13, v6 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v14
    array-length v15, v14
    const/4 v7, 2
    const-string v11, ""
    if-ge v15, v7, :L6
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
  :L5
    invoke-virtual { v7, v13 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v4, v7, v11 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v4
    goto :L11
  :L6
    const/4 v7, 0
  :L7
    aget-object v15, v14, v7
  :L8
    invoke-static { v15 }, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/Long;->longValue()J
    move-result-wide v16
    const/4 v7, 1
    aget-object v14, v14, v7
    invoke-static { v14 }, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/Integer;->intValue()I
    move-result v7
  :L9
    if-ne v1, v7, :L10
    const/4 v7, 0
    return v7
  :L10
    sub-long v14, v2, v16
    const-wide/16 v16, 900
    cmp-long v7, v14, v16
    if-ltz v7, :L11
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    goto :L5
  :L11
    add-int/lit8 v12, v12, 1
    const/4 v7, 1
    goto :L3
  :L12
    const/4 v1, 0
    goto :L14
  :L13
    move v1, v7
  :L14
    return v1
  :L15
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    iget-object v2, v0, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    invoke-virtual { v2, v5, v1 }, Lcom/baidu/trace/u;->a(Ljava/lang/String;Ljava/lang/String;)V
    iget-object v1, v0, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    invoke-virtual { v1 }, Lcom/baidu/trace/u;->a()V
    const/4 v1, 1
    return v1
.end method

.method private a(Landroid/content/Intent;)[Z
  .catch Ljava/lang/Exception; { :L4 .. :L5 } :L6
  .registers 13
    const/4 v0, 2
    if-nez p1, :L0
    new-array p1, v0, [Z
    fill-array-data p1, :L29
    return-object p1
  :L0
    const-string v1, "initData"
    invoke-virtual { p1, v1 }, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L1
    invoke-virtual { p1, v1 }, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;
    move-result-object p1
    goto :L2
  :L1
    const/4 p1, 0
  :L2
    if-nez p1, :L3
    new-array p1, v0, [Z
    fill-array-data p1, :L30
    return-object p1
  :L3
    const-string v1, "notification"
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z
    move-result v2
    const/4 v3, 1
    if-eqz v2, :L7
  :L4
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;
    move-result-object v1
    check-cast v1, Landroid/app/Notification;
    invoke-virtual { p0, v3, v1 }, Lcom/baidu/trace/LBSTraceService;->startForeground(ILandroid/app/Notification;)V
  :L5
    goto :L7
  :L6
    const-string v1, "startForeground failed, requires android.permission.FOREGROUND_SERVICE"
    invoke-static { v1 }, Lcom/baidu/trace/g;->b(Ljava/lang/String;)V
  :L7
    const-string v1, "locationMode"
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L8
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result v1
    iput v1, p0, Lcom/baidu/trace/LBSTraceService;->l:I
  :L8
    const-string v1, "protocolType"
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L9
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result v1
    iput v1, p0, Lcom/baidu/trace/LBSTraceService;->m:I
  :L9
    const-string v1, "gatherInterval"
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L10
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result v1
    sput v1, Lcom/baidu/trace/Trace;->a:I
  :L10
    const-string v1, "packInterval"
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L11
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result v1
    sput v1, Lcom/baidu/trace/Trace;->b:I
  :L11
    const-string v1, "cacheSize"
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L12
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result v1
    sput v1, Lcom/baidu/trace/Trace;->c:I
    sget v1, Lcom/baidu/trace/Trace;->c:I
    invoke-virtual { p0, v1 }, Lcom/baidu/trace/LBSTraceService;->b(I)Z
  :L12
    const-string v1, "locTimeOffset"
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L13
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result v1
    sput v1, Lcom/baidu/trace/az;->d:I
  :L13
    const-string v1, "ak"
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z
    move-result v2
    const-string v4, ""
    if-eqz v2, :L14
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    goto :L15
  :L14
    move-object v1, v4
  :L15
    const-string v2, "serviceId"
    invoke-virtual { p1, v2 }, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :L16
    invoke-virtual { p1, v2 }, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J
    move-result-wide v5
    goto :L17
  :L16
    const-wide/16 v5, 0
  :L17
    const-string v2, "entityName"
    invoke-virtual { p1, v2 }, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :L18
    invoke-virtual { p1, v2 }, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    goto :L19
  :L18
    move-object v2, v4
  :L19
    const-string v7, "mcode"
    invoke-virtual { p1, v7 }, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z
    move-result v8
    if-eqz v8, :L20
    invoke-virtual { p1, v7 }, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    goto :L21
  :L20
    move-object v7, v4
  :L21
    const-string v8, "pcn"
    invoke-virtual { p1, v8 }, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z
    move-result v9
    if-eqz v9, :L22
    invoke-virtual { p1, v8 }, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
  :L22
    const-string v8, "isNeedObjectStorage"
    invoke-virtual { p1, v8 }, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z
    move-result v9
    const/4 v10, 0
    if-eqz v9, :L23
    invoke-virtual { p1, v8 }, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z
    move-result p1
    iget-boolean v8, p0, Lcom/baidu/trace/LBSTraceService;->g:Z
    iput-boolean p1, p0, Lcom/baidu/trace/LBSTraceService;->g:Z
    if-eqz v8, :L24
  :L23
    move p1, v10
  :L24
    sget-object v8, Lcom/baidu/trace/ab;->c:Ljava/lang/String;
    invoke-virtual { v8, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :L26
    sget-wide v8, Lcom/baidu/trace/ab;->b:J
    cmp-long v8, v5, v8
    if-eqz v8, :L25
    goto :L26
  :L25
    new-array v0, v0, [Z
    aput-boolean v10, v0, v10
    aput-boolean p1, v0, v3
    return-object v0
  :L26
    sput-object v1, Lcom/baidu/trace/ab;->a:Ljava/lang/String;
    sput-wide v5, Lcom/baidu/trace/ab;->b:J
    sput-object v2, Lcom/baidu/trace/ab;->c:Ljava/lang/String;
    sput-object v7, Lcom/baidu/trace/ab;->d:Ljava/lang/String;
    sput-object v4, Lcom/baidu/trace/ab;->e:Ljava/lang/String;
    sget-object p1, Lcom/baidu/trace/b/h;->a:Ljava/lang/String;
    sput-object p1, Lcom/baidu/trace/ab;->l:Ljava/lang/String;
    sget-object p1, Lcom/baidu/trace/b/h;->b:Ljava/lang/String;
    sput-object p1, Lcom/baidu/trace/ab;->m:Ljava/lang/String;
    invoke-virtual { p0 }, Lcom/baidu/trace/LBSTraceService;->g()V
    new-instance p1, Ljava/lang/StringBuffer;
    invoke-direct { p1 }, Ljava/lang/StringBuffer;-><init>()V
    sget-object v1, Lcom/baidu/trace/ab;->a:Ljava/lang/String;
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    const-string v2, "-|-"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    sget-wide v3, Lcom/baidu/trace/ab;->b:J
    invoke-virtual { v1, v3, v4 }, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    sget-object v3, Lcom/baidu/trace/ab;->c:Ljava/lang/String;
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    sget-object v3, Lcom/baidu/trace/ab;->d:Ljava/lang/String;
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    sget-object v3, Lcom/baidu/trace/ab;->e:Ljava/lang/String;
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    sget-object v3, Lcom/baidu/trace/ab;->l:Ljava/lang/String;
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    sget-object v3, Lcom/baidu/trace/ab;->m:Ljava/lang/String;
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget v3, p0, Lcom/baidu/trace/LBSTraceService;->l:I
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget v3, p0, Lcom/baidu/trace/LBSTraceService;->m:I
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-boolean v2, p0, Lcom/baidu/trace/LBSTraceService;->g:Z
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Z)Ljava/lang/StringBuffer;
    invoke-virtual { p1 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object p1
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    if-nez v1, :L27
    goto :L28
  :L27
    const-string v2, "client"
    invoke-virtual { v1, v2, p1 }, Lcom/baidu/trace/u;->a(Ljava/lang/String;Ljava/lang/String;)V
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    invoke-virtual { p1 }, Lcom/baidu/trace/u;->a()V
  :L28
    new-array p1, v0, [Z
    fill-array-data p1, :L31
    return-object p1
  :L29
  .array-data 1
    0t
    0t
  .end array-data
  :L30
  .array-data 1
    0t
    0t
  .end array-data
  :L31
  .array-data 1
    1t
    0t
  .end array-data
.end method

.method private b(ZZ)V
  .registers 4
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
    if-eqz v0, :L0
    invoke-virtual { v0, p1, p2 }, Lcom/baidu/trace/bn;->a(ZZ)V
    return-void
  :L0
    invoke-direct { p0, p1, p2 }, Lcom/baidu/trace/LBSTraceService;->a(ZZ)V
    return-void
.end method

.method private f(I)V
  .catch Landroid/os/RemoteException; { :L0 .. :L1 } :L1
  .registers 4
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
    const/4 v0, 1
    if-eqz p1, :L2
    const/16 v1, 19
  :L0
    invoke-interface { p1, v1 }, Lcom/baidu/trace/IListener;->startTraceCallback(I)V
  :L1
    const/4 p1, 0
    iput-boolean p1, p0, Lcom/baidu/trace/LBSTraceService;->i:Z
    goto :L3
  :L2
    iput-boolean v0, p0, Lcom/baidu/trace/LBSTraceService;->i:Z
  :L3
    sget-object p1, Lcom/baidu/trace/ServiceState;->LOGGING:Lcom/baidu/trace/ServiceState;
    iput-object p1, p0, Lcom/baidu/trace/LBSTraceService;->n:Lcom/baidu/trace/ServiceState;
    iget-boolean p1, p0, Lcom/baidu/trace/LBSTraceService;->j:Z
    if-eqz p1, :L4
    return-void
  :L4
    new-instance p1, Landroid/content/IntentFilter;
    invoke-direct { p1 }, Landroid/content/IntentFilter;-><init>()V
    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"
    invoke-virtual { p1, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
    const-string v1, "com.baidu.trace.action.SOCKET_RECONNECT"
    invoke-virtual { p1, v1 }, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceService;->k:Lcom/baidu/trace/a/c;
    invoke-virtual { p0, v1, p1 }, Lcom/baidu/trace/LBSTraceService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    iput-boolean v0, p0, Lcom/baidu/trace/LBSTraceService;->j:Z
    return-void
.end method

.method private g(I)V
  .catch Lorg/json/JSONException; { :L0 .. :L1 } :L2
  .catch Landroid/os/RemoteException; { :L4 .. :L5 } :L5
  .registers 7
    const/4 v0, 0
    if-nez p1, :L3
    new-instance v1, Lorg/json/JSONObject;
    invoke-direct { v1 }, Lorg/json/JSONObject;-><init>()V
  :L0
    const-string v2, "accessKey"
    sget-object v3, Lcom/baidu/trace/h;->a:Ljava/lang/String;
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v2, "secretKey"
    sget-object v3, Lcom/baidu/trace/h;->c:Ljava/lang/String;
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v2, "token"
    sget-object v3, Lcom/baidu/trace/h;->d:Ljava/lang/String;
    invoke-virtual { v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v2, "expireTime"
    sget-wide v3, Lcom/baidu/trace/h;->b:J
    invoke-virtual { v1, v2, v3, v4 }, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    invoke-virtual { v1 }, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    move-result-object v0
  :L1
    goto :L3
  :L2
    const/4 p1, 1
  :L3
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
    if-eqz v1, :L5
  :L4
    invoke-interface { v1, p1, v0 }, Lcom/baidu/trace/IListener;->extendedOperationCallback(ILjava/lang/String;)V
  :L5
    return-void
.end method

.method private j()V
  .registers 2
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/baidu/trace/TraceJniInterface;->socketDisconnection()V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/baidu/trace/a/d;->b()V
  :L0
    return-void
.end method

.method private k()I
  .registers 4
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
    if-eqz v0, :L1
    sget-boolean v0, Lcom/baidu/trace/bn;->d:Z
    if-eqz v0, :L0
    const/16 v0, 54
    return v0
  :L0
    const/4 v0, 1
    sput-boolean v0, Lcom/baidu/trace/bn;->d:Z
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    const-string v1, "is_gather"
    const-string v2, "true"
    invoke-virtual { v0, v1, v2 }, Lcom/baidu/trace/u;->a(Ljava/lang/String;Ljava/lang/String;)V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    invoke-virtual { v0 }, Lcom/baidu/trace/u;->a()V
    const/16 v0, 52
    return v0
  :L1
    const/16 v0, 53
    return v0
.end method

.method private l()I
  .registers 4
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
    if-eqz v0, :L1
    sget-boolean v0, Lcom/baidu/trace/bn;->d:Z
    if-nez v0, :L0
    const/16 v0, 57
    return v0
  :L0
    const/4 v0, 0
    sput-boolean v0, Lcom/baidu/trace/bn;->d:Z
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    const-string v1, "is_gather"
    const-string v2, "false"
    invoke-virtual { v0, v1, v2 }, Lcom/baidu/trace/u;->a(Ljava/lang/String;Ljava/lang/String;)V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    invoke-virtual { v0 }, Lcom/baidu/trace/u;->a()V
    const/16 v0, 55
    return v0
  :L1
    const/16 v0, 56
    return v0
.end method

.method protected final a()V
  .registers 4
    sget-object v0, Lcom/baidu/trace/ServiceState;->LOGOUTING:Lcom/baidu/trace/ServiceState;
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceService;->n:Lcom/baidu/trace/ServiceState;
    if-ne v0, v1, :L0
    invoke-direct { p0 }, Lcom/baidu/trace/LBSTraceService;->j()V
    return-void
  :L0
    iget-boolean v0, p0, Lcom/baidu/trace/LBSTraceService;->j:Z
    const/4 v1, 0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->k:Lcom/baidu/trace/a/c;
    invoke-virtual { p0, v0 }, Lcom/baidu/trace/LBSTraceService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    iput-boolean v1, p0, Lcom/baidu/trace/LBSTraceService;->j:Z
  :L1
    invoke-static { v1 }, Lcom/baidu/trace/a/d;->a(Z)V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
    if-eqz v0, :L2
    const-wide/16 v1, 0
    invoke-virtual { v0, v1, v2 }, Lcom/baidu/trace/bn;->a(J)V
  :L2
    sget-object v0, Lcom/baidu/trace/ServiceState;->LOGOUTING:Lcom/baidu/trace/ServiceState;
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceService;->n:Lcom/baidu/trace/ServiceState;
    if-ne v0, v1, :L3
    invoke-direct { p0 }, Lcom/baidu/trace/LBSTraceService;->j()V
    return-void
  :L3
    invoke-static { }, Lcom/baidu/trace/bg;->a()V
    invoke-static { }, Lcom/baidu/trace/bf;->b()V
    invoke-static { }, Lcom/baidu/trace/b/g;->a()I
    move-result v0
    sget-object v1, Lcom/baidu/trace/b/h$a;->a:Lcom/baidu/trace/b/h$a;
    const/16 v2, 16
    invoke-virtual { p0, v2, v0, v1 }, Lcom/baidu/trace/LBSTraceService;->a(SILcom/baidu/trace/b/h$a;)Z
    move-result v0
    if-nez v0, :L4
    const/16 v0, 10000
    invoke-virtual { p0, v0 }, Lcom/baidu/trace/LBSTraceService;->a(I)V
    return-void
  :L4
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
    if-eqz v0, :L5
    invoke-virtual { v0 }, Lcom/baidu/trace/a/d;->g()Z
  :L5
    return-void
.end method

.method protected final a(I)V
  .catch Landroid/os/RemoteException; { :L0 .. :L1 } :L1
  .registers 3
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
    if-eqz v0, :L1
  :L0
    invoke-interface { v0, p1 }, Lcom/baidu/trace/IListener;->startTraceCallback(I)V
  :L1
    sget-object p1, Lcom/baidu/trace/ServiceState;->NOT_START:Lcom/baidu/trace/ServiceState;
    iput-object p1, p0, Lcom/baidu/trace/LBSTraceService;->n:Lcom/baidu/trace/ServiceState;
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/baidu/trace/TraceJniInterface;->socketDisconnection()V
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
    if-eqz p1, :L2
    invoke-virtual { p1 }, Lcom/baidu/trace/a/d;->b()V
  :L2
    invoke-virtual { p0 }, Lcom/baidu/trace/LBSTraceService;->g()V
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
    if-eqz p1, :L4
    invoke-virtual { p1 }, Lcom/baidu/trace/bn;->a()V
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
    iget-object p1, p1, Lcom/baidu/trace/bn;->a:Lcom/baidu/trace/az;
    if-eqz p1, :L3
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
    iget-object p1, p1, Lcom/baidu/trace/bn;->a:Lcom/baidu/trace/az;
    invoke-virtual { p1 }, Lcom/baidu/trace/az;->c()V
  :L3
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
    invoke-virtual { p1 }, Lcom/baidu/trace/bn;->c()V
    const/4 p1, 0
    iput-object p1, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
  :L4
    invoke-static { }, Lcom/baidu/trace/bn;->b()V
    return-void
.end method

.method protected final a(II)V
  .registers 6
    sget v0, Lcom/baidu/trace/az;->c:I
    if-lt p1, v0, :L0
    const/4 v0, 2
    if-lt p2, v0, :L0
    mul-int/lit16 v0, p1, 1000
    sput v0, Lcom/baidu/trace/az;->b:I
    mul-int/lit16 v0, p2, 1000
    sput v0, Lcom/baidu/trace/bn;->i:I
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    if-eqz v0, :L0
    const-string v1, "gather_interval"
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Lcom/baidu/trace/u;->a(Ljava/lang/String;Ljava/lang/String;)V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    const-string v1, "pack_interval"
    invoke-static { p2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Lcom/baidu/trace/u;->a(Ljava/lang/String;Ljava/lang/String;)V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    invoke-virtual { v0 }, Lcom/baidu/trace/u;->a()V
  :L0
    invoke-static { }, Lcom/baidu/trace/bn;->d()V
    invoke-static { p1, p2 }, Lcom/baidu/trace/Trace;->a(II)Z
    return-void
.end method

.method protected final a(ILandroid/os/Bundle;)V
  .catch Landroid/os/RemoteException; { :L0 .. :L1 } :L1
  .registers 5
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
    if-eqz v0, :L1
  :L0
    const-string v0, "length"
    invoke-virtual { p2, v0 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result v0
    const-string v1, "time"
    invoke-virtual { p2, v1 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result p2
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
    invoke-interface { v1, p1, v0, p2 }, Lcom/baidu/trace/IListener;->uploadCallback(III)V
  :L1
    return-void
.end method

.method protected final a(Landroid/os/Message;)V
  .catch Landroid/os/RemoteException; { :L1 .. :L2 } :L2
  .registers 9
    invoke-virtual { p1 }, Landroid/os/Message;->getData()Landroid/os/Bundle;
    move-result-object p1
    const-string v0, "pushId"
    invoke-virtual { p1, v0 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result v0
    const-string v1, "infoType"
    invoke-virtual { p1, v1 }, Landroid/os/Bundle;->getByte(Ljava/lang/String;)B
    move-result v1
    const-string v2, "infoContent"
    invoke-virtual { p1, v2 }, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    const-string v3, "timeStamp"
    invoke-virtual { p1, v3 }, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J
    move-result-wide v3
    const/16 p1, 13
    invoke-static { }, Lcom/baidu/trace/b/g;->a()I
    move-result v5
    invoke-static { p1, v5 }, Lcom/baidu/trace/bg;->a(SI)[B
    move-result-object p1
    if-eqz p1, :L0
    iget-object v5, p0, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
    if-eqz v5, :L0
    const/4 v6, 0
    invoke-virtual { v5, p1, v6 }, Lcom/baidu/trace/a/d;->a([BLcom/baidu/trace/b/h$a;)V
  :L0
    invoke-direct { p0, v0, v3, v4 }, Lcom/baidu/trace/LBSTraceService;->a(IJ)Z
    move-result p1
    if-eqz p1, :L2
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
    if-eqz p1, :L2
  :L1
    invoke-interface { p1, v1, v2 }, Lcom/baidu/trace/IListener;->pushCallback(BLjava/lang/String;)V
  :L2
    return-void
.end method

.method protected final a(SILcom/baidu/trace/b/h$a;)Z
  .registers 6
    const/16 v0, 18
    const/4 v1, 1
    if-ne v0, p1, :L0
    sget-object v0, Lcom/baidu/trace/h;->a:Ljava/lang/String;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
    sget-object v0, Lcom/baidu/trace/h;->c:Ljava/lang/String;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
    sget-object v0, Lcom/baidu/trace/h;->d:Ljava/lang/String;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
    return v1
  :L0
    invoke-static { p1, p2 }, Lcom/baidu/trace/bg;->a(SI)[B
    move-result-object p1
    if-nez p1, :L1
    const/4 p1, 0
    return p1
  :L1
    iget-object p2, p0, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
    if-eqz p2, :L2
    invoke-virtual { p2, p1, p3 }, Lcom/baidu/trace/a/d;->a([BLcom/baidu/trace/b/h$a;)V
  :L2
    return v1
.end method

.method protected final b()V
  .registers 4
    sget-object v0, Lcom/baidu/trace/ServiceState;->LOGOUTING:Lcom/baidu/trace/ServiceState;
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceService;->n:Lcom/baidu/trace/ServiceState;
    if-ne v0, v1, :L0
    invoke-direct { p0 }, Lcom/baidu/trace/LBSTraceService;->j()V
    return-void
  :L0
    invoke-static { }, Lcom/baidu/trace/b/g;->a()I
    move-result v0
    sget-object v1, Lcom/baidu/trace/b/h$a;->b:Lcom/baidu/trace/b/h$a;
    const/16 v2, 17
    invoke-virtual { p0, v2, v0, v1 }, Lcom/baidu/trace/LBSTraceService;->a(SILcom/baidu/trace/b/h$a;)Z
    move-result v0
    if-nez v0, :L1
    const/16 v0, 10000
    invoke-virtual { p0, v0 }, Lcom/baidu/trace/LBSTraceService;->a(I)V
  :L1
    return-void
.end method

.method protected final b(Landroid/os/Message;)V
  .catch Landroid/os/RemoteException; { :L0 .. :L1 } :L1
  .registers 4
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
    if-eqz v0, :L1
  :L0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast p1, Ljava/lang/String;
    const/4 v1, 4
    invoke-interface { v0, v1, p1 }, Lcom/baidu/trace/IListener;->pushCallback(BLjava/lang/String;)V
  :L1
    return-void
.end method

.method protected final b(I)Z
  .registers 4
    invoke-static { p1 }, Lcom/baidu/trace/as;->a(I)V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->e:Landroid/content/Context;
    invoke-static { v0 }, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "cacheSize"
    invoke-interface { v0, v1, p1 }, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
    const/4 p1, 1
    return p1
.end method

.method protected final c()V
  .catch Landroid/os/RemoteException; { :L4 .. :L5 } :L5
  .registers 4
    sget-object v0, Lcom/baidu/trace/ServiceState;->LOGOUTING:Lcom/baidu/trace/ServiceState;
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceService;->n:Lcom/baidu/trace/ServiceState;
    if-ne v0, v1, :L0
    invoke-direct { p0 }, Lcom/baidu/trace/LBSTraceService;->j()V
    return-void
  :L0
    sget-object v0, Lcom/baidu/trace/ServiceState;->STARTED:Lcom/baidu/trace/ServiceState;
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceService;->n:Lcom/baidu/trace/ServiceState;
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
    if-eqz v0, :L1
    invoke-virtual { v0 }, Lcom/baidu/trace/a/d;->f()V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
    sget-object v1, Lcom/baidu/trace/ab;->c:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Lcom/baidu/trace/a/d;->a(Ljava/lang/String;)V
  :L1
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
    const/4 v1, 0
    const/4 v2, 1
    if-eqz v0, :L2
    invoke-virtual { v0, v2, v1 }, Lcom/baidu/trace/bn;->a(ZZ)V
    goto :L3
  :L2
    invoke-direct { p0, v2, v1 }, Lcom/baidu/trace/LBSTraceService;->a(ZZ)V
  :L3
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
    if-eqz v0, :L5
    const/16 v1, 124
  :L4
    invoke-interface { v0, v1 }, Lcom/baidu/trace/IListener;->startTraceCallback(I)V
  :L5
    iget-boolean v0, p0, Lcom/baidu/trace/LBSTraceService;->g:Z
    if-eqz v0, :L6
    invoke-static { }, Lcom/baidu/trace/b/g;->a()I
    move-result v0
    const/4 v1, 0
    const/16 v2, 18
    invoke-virtual { p0, v2, v0, v1 }, Lcom/baidu/trace/LBSTraceService;->a(SILcom/baidu/trace/b/h$a;)Z
  :L6
    return-void
.end method

.method protected final c(I)Z
  .registers 4
    if-gtz p1, :L0
    const/4 p1, 0
    return p1
  :L0
    invoke-static { p1 }, Lcom/baidu/trace/Trace;->b(I)Z
    sput p1, Lcom/baidu/trace/az;->d:I
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    if-eqz v0, :L1
    const-string v1, "loc_time_offset"
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, v1, p1 }, Lcom/baidu/trace/u;->a(Ljava/lang/String;Ljava/lang/String;)V
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    invoke-virtual { p1 }, Lcom/baidu/trace/u;->a()V
  :L1
    const/4 p1, 1
    return p1
.end method

.method protected final d()V
  .registers 4
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/baidu/trace/TraceJniInterface;->socketDisconnection()V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/baidu/trace/a/d;->b()V
  :L0
    const/4 v0, 0
    sput v0, Lcom/baidu/trace/b/g;->d:I
    sget-object v1, Lcom/baidu/trace/ServiceState;->LOGOUTING:Lcom/baidu/trace/ServiceState;
    iget-object v2, p0, Lcom/baidu/trace/LBSTraceService;->n:Lcom/baidu/trace/ServiceState;
    if-ne v1, v2, :L1
    invoke-virtual { p0, v0 }, Lcom/baidu/trace/LBSTraceService;->e(I)V
    return-void
  :L1
    const/4 v1, 1
    invoke-direct { p0, v0, v1 }, Lcom/baidu/trace/LBSTraceService;->b(ZZ)V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->e:Landroid/content/Context;
    invoke-static { v0 }, Lcom/baidu/trace/a/d;->a(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L3
    sget-object v0, Lcom/baidu/trace/ServiceState;->LOGGING:Lcom/baidu/trace/ServiceState;
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceService;->n:Lcom/baidu/trace/ServiceState;
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
    if-nez v0, :L2
    invoke-static { }, Lcom/baidu/trace/a/d;->a()Lcom/baidu/trace/a/d;
    move-result-object v0
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
  :L2
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
    invoke-virtual { v0 }, Lcom/baidu/trace/a/d;->c()V
    return-void
  :L3
    const/16 v0, 19
    invoke-direct { p0, v0 }, Lcom/baidu/trace/LBSTraceService;->f(I)V
    return-void
.end method

.method protected final d(I)Z
  .registers 3
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
    if-eqz v0, :L0
    iget-object v0, v0, Lcom/baidu/trace/bn;->a:Lcom/baidu/trace/az;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
    iget-object v0, v0, Lcom/baidu/trace/bn;->a:Lcom/baidu/trace/az;
    invoke-virtual { v0, p1 }, Lcom/baidu/trace/az;->a(I)V
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method protected final e()V
  .registers 4
    const/4 v0, 0
    invoke-static { v0 }, Lcom/baidu/trace/a/d;->a(Z)V
    sget-object v1, Lcom/baidu/trace/ServiceState;->LOGOUTING:Lcom/baidu/trace/ServiceState;
    iget-object v2, p0, Lcom/baidu/trace/LBSTraceService;->n:Lcom/baidu/trace/ServiceState;
    if-ne v1, v2, :L0
    invoke-virtual { p0, v0 }, Lcom/baidu/trace/LBSTraceService;->e(I)V
    return-void
  :L0
    const/16 v1, 19
    invoke-direct { p0, v1 }, Lcom/baidu/trace/LBSTraceService;->f(I)V
    const/4 v1, 1
    invoke-direct { p0, v0, v1 }, Lcom/baidu/trace/LBSTraceService;->b(ZZ)V
    return-void
.end method

.method protected final e(I)V
  .catch Landroid/os/RemoteException; { :L2 .. :L6 } :L7
  .registers 5
    invoke-virtual { p0 }, Lcom/baidu/trace/LBSTraceService;->g()V
    iget-boolean v0, p0, Lcom/baidu/trace/LBSTraceService;->j:Z
    const/4 v1, 0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->k:Lcom/baidu/trace/a/c;
    invoke-virtual { p0, v0 }, Lcom/baidu/trace/LBSTraceService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    iput-boolean v1, p0, Lcom/baidu/trace/LBSTraceService;->j:Z
  :L0
    sget-object v0, Lcom/baidu/trace/ServiceState;->NOT_START:Lcom/baidu/trace/ServiceState;
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceService;->n:Lcom/baidu/trace/ServiceState;
    sput v1, Lcom/baidu/trace/b/g;->d:I
    invoke-static { }, Lcom/baidu/trace/bn;->e()I
    move-result v0
    const/4 v1, 1
    if-lez v0, :L1
    invoke-static { v1 }, Lcom/baidu/trace/as;->a(Z)V
  :L1
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->e:Landroid/content/Context;
    invoke-static { v0 }, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v2, "same_process"
    invoke-interface { v0, v2, v1 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-nez v0, :L2
    invoke-static { }, Lcom/baidu/trace/as;->a()V
  :L2
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
    if-eqz v0, :L7
    const/16 v0, 143
    if-eq v0, p1, :L5
    sget-boolean v1, Lcom/baidu/trace/bn;->h:Z
    if-eqz v1, :L3
    goto :L5
  :L3
    const/16 v1, 141
    if-ne v1, p1, :L5
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
    const/16 v0, 142
  :L4
    invoke-interface { p1, v0 }, Lcom/baidu/trace/IListener;->stopTraceCallback(I)V
    goto :L7
  :L5
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
  :L6
    goto :L4
  :L7
    invoke-virtual { p0 }, Lcom/baidu/trace/LBSTraceService;->stopSelf()V
    return-void
.end method

.method protected final f()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 4
    sget-object v0, Lcom/baidu/trace/ServiceState;->NOT_START:Lcom/baidu/trace/ServiceState;
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceService;->n:Lcom/baidu/trace/ServiceState;
    if-ne v0, v1, :L1
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
    if-eqz v0, :L0
    const/16 v1, 27
    invoke-interface { v0, v1 }, Lcom/baidu/trace/IListener;->stopTraceCallback(I)V
  :L0
    return-void
  :L1
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
    if-eqz v0, :L2
    invoke-virtual { v0 }, Lcom/baidu/trace/a/d;->e()V
  :L2
    sget-object v0, Lcom/baidu/trace/ServiceState;->LOGOUTING:Lcom/baidu/trace/ServiceState;
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceService;->n:Lcom/baidu/trace/ServiceState;
    const/4 v2, 0
    if-ne v0, v1, :L3
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
    invoke-virtual { v0, v2, v2 }, Lcom/baidu/trace/bn;->a(ZZ)V
    sput-boolean v2, Lcom/baidu/trace/bn;->d:Z
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
    const/16 v1, 182
    invoke-interface { v0, v1 }, Lcom/baidu/trace/IListener;->stopTraceCallback(I)V
  :L3
    sget-object v0, Lcom/baidu/trace/ServiceState;->LOGOUTING:Lcom/baidu/trace/ServiceState;
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceService;->n:Lcom/baidu/trace/ServiceState;
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
    invoke-virtual { v0, v2, v2 }, Lcom/baidu/trace/bn;->a(ZZ)V
    sput-boolean v2, Lcom/baidu/trace/bn;->d:Z
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
    const/4 v1, 1
    iput-boolean v1, v0, Lcom/baidu/trace/bn;->e:Z
    return-void
.end method

.method protected final g()V
  .registers 4
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    if-nez v0, :L0
    return-void
  :L0
    const-string v1, "client"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Lcom/baidu/trace/u;->a(Ljava/lang/String;Ljava/lang/String;)V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    const-string v1, "gather_interval"
    invoke-virtual { v0, v1, v2 }, Lcom/baidu/trace/u;->a(Ljava/lang/String;Ljava/lang/String;)V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    const-string v1, "pack_interval"
    invoke-virtual { v0, v1, v2 }, Lcom/baidu/trace/u;->a(Ljava/lang/String;Ljava/lang/String;)V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    const-string v1, "loc_time_offset"
    invoke-virtual { v0, v1, v2 }, Lcom/baidu/trace/u;->a(Ljava/lang/String;Ljava/lang/String;)V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    invoke-virtual { v0 }, Lcom/baidu/trace/u;->a()V
    return-void
.end method

.method public final getClientListener()Lcom/baidu/trace/IListener;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
    return-object v0
.end method

.method public final getLocationMode()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/LBSTraceService;->l:I
    return v0
.end method

.method public final getServiceContext()Landroid/content/Context;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->e:Landroid/content/Context;
    return-object v0
.end method

.method public final getTraceHandler()Lcom/baidu/trace/LBSTraceService$a;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->a:Lcom/baidu/trace/LBSTraceService$a;
    return-object v0
.end method

.method protected final h()I
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->n:Lcom/baidu/trace/ServiceState;
    invoke-virtual { v0 }, Lcom/baidu/trace/ServiceState;->ordinal()I
    move-result v0
    return v0
.end method

.method protected final i()V
  .registers 3
    sget-object v0, Lcom/baidu/trace/ServiceState;->STARTED:Lcom/baidu/trace/ServiceState;
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceService;->n:Lcom/baidu/trace/ServiceState;
    if-eq v0, v1, :L1
    sget-object v0, Lcom/baidu/trace/ServiceState;->LOGOUTING:Lcom/baidu/trace/ServiceState;
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceService;->n:Lcom/baidu/trace/ServiceState;
    if-ne v0, v1, :L0
    goto :L1
  :L0
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
    if-eqz v0, :L1
    sget-object v0, Lcom/baidu/trace/ServiceState;->LOGGING:Lcom/baidu/trace/ServiceState;
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceService;->n:Lcom/baidu/trace/ServiceState;
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
    invoke-virtual { v0 }, Lcom/baidu/trace/a/d;->b()V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
    invoke-virtual { v0 }, Lcom/baidu/trace/a/d;->c()V
  :L1
    return-void
.end method

.method public final onBind(Landroid/content/Intent;)Landroid/os/IBinder;
  .registers 2
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceService;->b:Lcom/baidu/trace/LBSTraceService$ServiceBinder;
    return-object p1
.end method

.method public final onCreate()V
  .registers 4
    invoke-super { p0 }, Landroid/app/Service;->onCreate()V
    invoke-virtual { p0 }, Lcom/baidu/trace/LBSTraceService;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceService;->e:Landroid/content/Context;
    new-instance v0, Lcom/baidu/trace/u;
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceService;->e:Landroid/content/Context;
    invoke-direct { v0, v1 }, Lcom/baidu/trace/u;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->e:Landroid/content/Context;
    invoke-static { v0 }, Lcom/baidu/trace/bd;->a(Landroid/content/Context;)V
    invoke-static { }, Lcom/baidu/trace/bm;->a()Lcom/baidu/trace/bm;
    move-result-object v0
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceService;->a:Lcom/baidu/trace/LBSTraceService$a;
    invoke-virtual { v0, v1 }, Lcom/baidu/trace/bm;->a(Landroid/os/Handler;)V
    invoke-static { }, Lcom/baidu/trace/a/d;->a()Lcom/baidu/trace/a/d;
    move-result-object v0
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceService;->a:Lcom/baidu/trace/LBSTraceService$a;
    iget-object v2, p0, Lcom/baidu/trace/LBSTraceService;->e:Landroid/content/Context;
    invoke-virtual { v0, v1, v2 }, Lcom/baidu/trace/a/d;->a(Landroid/os/Handler;Landroid/content/Context;)V
    sget-object v0, Lcom/baidu/trace/d;->b:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    if-nez v0, :L0
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->e:Landroid/content/Context;
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->getInstance(Landroid/content/Context;)Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    move-result-object v0
    sput-object v0, Lcom/baidu/trace/d;->b:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
  :L0
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->e:Landroid/content/Context;
    sget-object v1, Lcom/baidu/trace/d;->b:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    invoke-static { v0, v1 }, Lcom/baidu/trace/s;->a(Landroid/content/Context;Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;)V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->e:Landroid/content/Context;
    invoke-static { v0 }, Lcom/baidu/trace/b/g;->a(Landroid/content/Context;)V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->e:Landroid/content/Context;
    invoke-static { v0 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;)V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->e:Landroid/content/Context;
    invoke-static { v0 }, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "cacheSize"
    invoke-interface { v0, v1 }, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L1
    const/4 v2, 0
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v0
    invoke-static { v0 }, Lcom/baidu/trace/as;->a(I)V
  :L1
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->e:Landroid/content/Context;
    sget-object v1, Lcom/baidu/trace/b/g;->c:Ljava/lang/String;
    invoke-static { v0 }, Lcom/baidu/trace/b/j;->a(Landroid/content/Context;)V
    sget-object v0, Lcom/baidu/trace/d;->a:Ljava/lang/String;
    if-nez v0, :L2
    invoke-static { }, Lcom/baidu/trace/d;->a()V
  :L2
    return-void
.end method

.method public final onDestroy()V
  .catch Ljava/lang/Exception; { :L2 .. :L3 } :L3
  .registers 4
    invoke-super { p0 }, Landroid/app/Service;->onDestroy()V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
    if-eqz v0, :L0
    sget-object v0, Lcom/baidu/trace/ServiceState;->LOGOUTING:Lcom/baidu/trace/ServiceState;
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceService;->n:Lcom/baidu/trace/ServiceState;
    if-eq v0, v1, :L0
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
    invoke-virtual { v0 }, Lcom/baidu/trace/a/d;->b()V
  :L0
    iget-boolean v0, p0, Lcom/baidu/trace/LBSTraceService;->j:Z
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService;->k:Lcom/baidu/trace/a/c;
    invoke-virtual { p0, v0 }, Lcom/baidu/trace/LBSTraceService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/baidu/trace/LBSTraceService;->j:Z
  :L1
    const/4 v0, 1
  :L2
    invoke-virtual { p0, v0 }, Lcom/baidu/trace/LBSTraceService;->stopForeground(Z)V
  :L3
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
    const/4 v2, 0
    if-eqz v1, :L5
    invoke-virtual { v1 }, Lcom/baidu/trace/bn;->a()V
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
    iget-object v1, v1, Lcom/baidu/trace/bn;->a:Lcom/baidu/trace/az;
    if-eqz v1, :L4
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
    iget-object v1, v1, Lcom/baidu/trace/bn;->a:Lcom/baidu/trace/az;
    invoke-virtual { v1 }, Lcom/baidu/trace/az;->c()V
  :L4
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
    invoke-virtual { v1 }, Lcom/baidu/trace/bn;->c()V
    iput-object v2, p0, Lcom/baidu/trace/LBSTraceService;->d:Lcom/baidu/trace/bn;
  :L5
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
    if-eqz v1, :L6
    invoke-virtual { v1 }, Lcom/baidu/trace/a/d;->b()V
    iput-object v2, p0, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
  :L6
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    if-eqz v1, :L7
    invoke-virtual { v1 }, Lcom/baidu/trace/u;->b()V
    iput-object v2, p0, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
  :L7
    iget-object v1, p0, Lcom/baidu/trace/LBSTraceService;->e:Landroid/content/Context;
    invoke-static { v1 }, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "same_process"
    invoke-interface { v1, v2, v0 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-nez v0, :L8
    invoke-static { }, Lcom/baidu/trace/d;->b()V
  :L8
    invoke-static { }, Lcom/baidu/trace/bg;->b()V
    invoke-static { }, Lcom/baidu/trace/c;->b()V
    invoke-static { }, Lcom/baidu/trace/h;->b()V
    invoke-static { }, Lcom/baidu/trace/bf;->d()V
    invoke-static { }, Lcom/baidu/trace/bn;->b()V
    return-void
.end method

.method public final onStartCommand(Landroid/content/Intent;II)I
  .catch Ljava/lang/Exception; { :L6 .. :L9 } :L23
  .catchall { :L6 .. :L9 } :L20
  .catch Ljava/lang/Exception; { :L12 .. :L17 } :L24
  .catchall { :L12 .. :L17 } :L18
  .catch Landroid/os/RemoteException; { :L30 .. :L31 } :L31
  .catch Landroid/os/RemoteException; { :L34 .. :L35 } :L35
  .catchall { :L38 .. :L39 } :L42
  .catch Ljava/lang/Exception; { :L39 .. :L40 } :L41
  .catch Landroid/os/RemoteException; { :L43 .. :L44 } :L48
  .catch Landroid/os/RemoteException; { :L46 .. :L47 } :L48
  .catch Landroid/os/RemoteException; { :L58 .. :L59 } :L59
  .catch Landroid/os/RemoteException; { :L63 .. :L64 } :L67
  .catch Ljava/lang/Exception; { :L66 .. :L67 } :L67
  .registers 39
    move-object/from16 v1, p0
    move-object/from16 v0, p1
    const-string v2, "is_gather"
    const/4 v3, 0
    const/4 v4, 1
    const/4 v5, 0
    if-eqz v0, :L6
    const-string v6, "processID"
    invoke-virtual { v0, v6 }, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :L2
    iget-object v7, v1, Lcom/baidu/trace/LBSTraceService;->e:Landroid/content/Context;
    invoke-static { v7 }, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object v7
    invoke-interface { v7 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v7
    invoke-static { }, Landroid/os/Process;->myPid()I
    move-result v8
    invoke-virtual { v0, v6, v8 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v6
    invoke-static { }, Landroid/os/Process;->myPid()I
    move-result v8
    const-string v9, "same_process"
    if-eq v6, v8, :L0
    invoke-interface { v7, v9, v5 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    goto :L1
  :L0
    invoke-interface { v7, v9, v4 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
  :L1
    invoke-interface { v7 }, Landroid/content/SharedPreferences$Editor;->apply()V
  :L2
    const-string v6, "operateType"
    invoke-virtual { v0, v6 }, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :L3
    invoke-virtual { v0, v6, v5 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v6
    goto :L4
  :L3
    move v6, v5
  :L4
    if-nez v6, :L5
    invoke-direct/range { p0 .. p1 }, Lcom/baidu/trace/LBSTraceService;->a(Landroid/content/Intent;)[Z
    move-result-object v0
    aget-boolean v7, v0, v5
    aget-boolean v0, v0, v4
    move/from16 v34, v6
    move v6, v0
    move/from16 v0, v34
    goto/16 :L27
  :L5
    move v7, v5
    move v0, v6
    move v6, v7
    goto/16 :L27
  :L6
    iget-object v0, v1, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    if-eqz v0, :L7
    const-string v6, "client"
    invoke-virtual { v0, v6 }, Lcom/baidu/trace/u;->a(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    goto :L8
  :L7
    move-object v0, v3
  :L8
    if-eqz v0, :L10
    invoke-static { v0 }, Lcom/baidu/trace/LBSTraceService;->a(Ljava/lang/String;)Ljava/util/HashMap;
    move-result-object v0
  :L9
    move-object v6, v0
    goto :L11
  :L10
    move-object v6, v3
  :L11
    if-eqz v6, :L19
  :L12
    invoke-interface { v6 }, Ljava/util/Map;->size()I
    move-result v0
    const/16 v7, 10
    if-lt v0, v7, :L19
    const-string v0, "ak"
    invoke-interface { v6, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    sput-object v0, Lcom/baidu/trace/ab;->a:Ljava/lang/String;
    const-string v0, "serviceId"
    invoke-interface { v6, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-static { v0 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v7
    sput-wide v7, Lcom/baidu/trace/ab;->b:J
    const-string v0, "entityName"
    invoke-interface { v6, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    sput-object v0, Lcom/baidu/trace/ab;->c:Ljava/lang/String;
    const-string v0, "mcode"
    invoke-interface { v6, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    sput-object v0, Lcom/baidu/trace/ab;->d:Ljava/lang/String;
    const-string v0, "pcn"
    invoke-interface { v6, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    sput-object v0, Lcom/baidu/trace/ab;->e:Ljava/lang/String;
    const-string v0, "md"
    invoke-interface { v6, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    sput-object v0, Lcom/baidu/trace/ab;->l:Ljava/lang/String;
    const-string v0, "cpu"
    invoke-interface { v6, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    sput-object v0, Lcom/baidu/trace/ab;->m:Ljava/lang/String;
    const-string v0, "locationMode"
    invoke-interface { v6, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    iput v0, v1, Lcom/baidu/trace/LBSTraceService;->l:I
    const-string v0, "protocolType"
    invoke-interface { v6, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    iput v0, v1, Lcom/baidu/trace/LBSTraceService;->m:I
    if-nez v0, :L13
    sget-object v0, Lcom/baidu/trace/model/ProtocolType;->HTTP:Lcom/baidu/trace/model/ProtocolType;
    goto :L14
  :L13
    sget-object v0, Lcom/baidu/trace/model/ProtocolType;->HTTPS:Lcom/baidu/trace/model/ProtocolType;
  :L14
    sput-object v0, Lcom/baidu/trace/b/a;->b:Lcom/baidu/trace/model/ProtocolType;
    const-string v0, "isNeedObjectStorage"
    invoke-interface { v6, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-static { v0 }, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    iput-boolean v0, v1, Lcom/baidu/trace/LBSTraceService;->g:Z
    iget-object v0, v1, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    invoke-virtual { v0, v2 }, Lcom/baidu/trace/u;->a(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L15
    move v0, v5
    goto :L16
  :L15
    iget-object v0, v1, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    invoke-virtual { v0, v2 }, Lcom/baidu/trace/u;->a(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
  :L16
    sput-boolean v0, Lcom/baidu/trace/bn;->d:Z
    iget-object v0, v1, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    const-string v7, "gather_interval"
    invoke-virtual { v0, v7 }, Lcom/baidu/trace/u;->a(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    iget-object v7, v1, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    const-string v8, "pack_interval"
    invoke-virtual { v7, v8 }, Lcom/baidu/trace/u;->a(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-static { v7 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v7
    invoke-static { v0, v7 }, Lcom/baidu/trace/Trace;->a(II)Z
    iget-object v0, v1, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    const-string v7, "loc_time_offset"
    invoke-virtual { v0, v7 }, Lcom/baidu/trace/u;->a(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    sput v0, Lcom/baidu/trace/az;->d:I
  :L17
    goto :L19
  :L18
    move-exception v0
    move-object v3, v6
    goto :L21
  :L19
    if-eqz v6, :L26
    goto :L25
  :L20
    move-exception v0
  :L21
    if-eqz v3, :L22
    invoke-interface { v3 }, Ljava/util/Map;->clear()V
  :L22
    throw v0
  :L23
    move-object v6, v3
  :L24
    if-eqz v6, :L26
  :L25
    invoke-interface { v6 }, Ljava/util/Map;->clear()V
  :L26
    move v0, v5
    move v6, v0
    move v7, v6
  :L27
    const/4 v8, 2
    if-eqz v0, :L37
    if-eq v0, v4, :L32
    if-eq v0, v8, :L28
    goto/16 :L67
  :L28
    iget-object v0, v1, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
    if-eqz v0, :L31
    sget-boolean v0, Lcom/baidu/trace/bn;->d:Z
    if-eqz v0, :L29
    const/16 v0, 55
    goto :L30
  :L29
    const/16 v0, 57
  :L30
    iget-object v3, v1, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
    invoke-interface { v3, v0 }, Lcom/baidu/trace/IListener;->startGatherCallback(I)V
  :L31
    sput-boolean v5, Lcom/baidu/trace/bn;->d:Z
    iget-object v0, v1, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    if-eqz v0, :L67
    const-string v3, "false"
    goto :L36
  :L32
    iget-object v0, v1, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
    if-eqz v0, :L35
    sget-boolean v0, Lcom/baidu/trace/bn;->d:Z
    if-eqz v0, :L33
    const/16 v0, 54
    goto :L34
  :L33
    const/16 v0, 52
  :L34
    iget-object v3, v1, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
    invoke-interface { v3, v0 }, Lcom/baidu/trace/IListener;->startGatherCallback(I)V
  :L35
    sput-boolean v4, Lcom/baidu/trace/bn;->d:Z
    iget-object v0, v1, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    if-eqz v0, :L67
    const-string v3, "true"
  :L36
    invoke-virtual { v0, v2, v3 }, Lcom/baidu/trace/u;->a(Ljava/lang/String;Ljava/lang/String;)V
    iget-object v0, v1, Lcom/baidu/trace/LBSTraceService;->f:Lcom/baidu/trace/u;
    invoke-virtual { v0 }, Lcom/baidu/trace/u;->a()V
    goto/16 :L67
  :L37
    iget-object v0, v1, Lcom/baidu/trace/LBSTraceService;->e:Landroid/content/Context;
    invoke-static { v0 }, Lcom/baidu/trace/ab;->a(Landroid/content/Context;)V
    invoke-static { }, Lcom/baidu/trace/bd;->a()Lcom/baidu/trace/bd;
    move-result-object v0
    const-string v2, "BaiduTraceSDK_v3_2_2"
    invoke-virtual { v0, v2 }, Lcom/baidu/trace/bd;->a(Ljava/lang/String;)Z
    move-result v0
    const/16 v2, 1241
    if-eqz v0, :L45
  :L38
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v9
    sget-object v0, Lcom/baidu/trace/ab;->a:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->getBytes()[B
    move-result-object v10
    sget-object v0, Lcom/baidu/trace/ab;->c:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->getBytes()[B
    move-result-object v11
    sget-wide v12, Lcom/baidu/trace/ab;->b:J
    sget-object v0, Lcom/baidu/trace/ab;->d:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->getBytes()[B
    move-result-object v14
    sget-object v0, Lcom/baidu/trace/ab;->e:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->getBytes()[B
    move-result-object v15
    invoke-virtual/range { v9 .. v15 }, Lcom/baidu/trace/TraceJniInterface;->setAppInfo([B[BJ[B[B)V
  :L39
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v16
    sget-object v0, Lcom/baidu/trace/ab;->h:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->getBytes()[B
    move-result-object v17
    sget-object v0, Lcom/baidu/trace/ab;->i:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->getBytes()[B
    move-result-object v18
    sget-object v0, Lcom/baidu/trace/ab;->j:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->getBytes()[B
    move-result-object v19
    sget-object v0, Lcom/baidu/trace/ab;->f:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->getBytes()[B
    move-result-object v20
    sget-object v0, Lcom/baidu/trace/ab;->g:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->getBytes()[B
    move-result-object v21
    sget-object v0, Lcom/baidu/trace/ab;->k:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->getBytes()[B
    move-result-object v22
    sget-object v0, Lcom/baidu/trace/ab;->l:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->getBytes()[B
    move-result-object v23
    sget-object v0, Lcom/baidu/trace/ab;->m:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->getBytes()[B
    move-result-object v24
    invoke-virtual/range { v16 .. v24 }, Lcom/baidu/trace/TraceJniInterface;->setDeviceInfo([B[B[B[B[B[B[B[B)V
  :L40
    goto :L49
  :L41
    new-array v0, v5, [B
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v25
    move-object/from16 v26, v0
    move-object/from16 v27, v0
    move-object/from16 v28, v0
    move-object/from16 v29, v0
    move-object/from16 v30, v0
    move-object/from16 v31, v0
    move-object/from16 v32, v0
    move-object/from16 v33, v0
    invoke-virtual/range { v25 .. v33 }, Lcom/baidu/trace/TraceJniInterface;->setDeviceInfo([B[B[B[B[B[B[B[B)V
    goto :L49
  :L42
    iget-object v0, v1, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
    if-eqz v0, :L49
  :L43
    invoke-interface { v0, v2 }, Lcom/baidu/trace/IListener;->startTraceCallback(I)V
  :L44
    goto :L49
  :L45
    iget-object v0, v1, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
    if-eqz v0, :L49
  :L46
    invoke-interface { v0, v2 }, Lcom/baidu/trace/IListener;->startTraceCallback(I)V
  :L47
    goto :L49
  :L48
    move-exception v0
    move-object v2, v0
    invoke-virtual { v2 }, Landroid/os/RemoteException;->printStackTrace()V
  :L49
    sget-object v0, Lcom/baidu/trace/ServiceState;->NOT_START:Lcom/baidu/trace/ServiceState;
    iget-object v2, v1, Lcom/baidu/trace/LBSTraceService;->n:Lcom/baidu/trace/ServiceState;
    if-ne v0, v2, :L51
    invoke-direct { v1, v4, v5 }, Lcom/baidu/trace/LBSTraceService;->b(ZZ)V
    sget-object v0, Lcom/baidu/trace/az;->a:Lcom/baidu/trace/ao;
    if-nez v0, :L50
    new-instance v0, Lcom/baidu/trace/ao;
    iget-object v2, v1, Lcom/baidu/trace/LBSTraceService;->e:Landroid/content/Context;
    invoke-direct { v0, v2 }, Lcom/baidu/trace/ao;-><init>(Landroid/content/Context;)V
    sput-object v0, Lcom/baidu/trace/az;->a:Lcom/baidu/trace/ao;
  :L50
    new-instance v0, Lcom/baidu/trace/as;
    sget-object v2, Lcom/baidu/trace/ab;->c:Ljava/lang/String;
    invoke-direct { v0, v4, v2 }, Lcom/baidu/trace/as;-><init>(ILjava/lang/String;)V
    invoke-virtual { v0 }, Lcom/baidu/trace/as;->start()V
  :L51
    sget-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    if-nez v0, :L52
    goto/16 :L67
  :L52
    if-eqz v7, :L53
    invoke-static { v5 }, Lcom/baidu/trace/bn;->a(Z)V
    sget-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    new-instance v2, Lcom/baidu/trace/ax;
    invoke-direct { v2, v1 }, Lcom/baidu/trace/ax;-><init>(Lcom/baidu/trace/LBSTraceService;)V
    invoke-interface { v0, v2 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
  :L53
    iget-object v0, v1, Lcom/baidu/trace/LBSTraceService;->e:Landroid/content/Context;
    invoke-static { v0 }, Lcom/baidu/trace/a/d;->a(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :L54
    const-string v0, "BaiduTraceSDK"
    const-string v2, "current network is not available"
    invoke-static { v0, v2 }, Lcom/baidu/trace/g;->a(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/LBSTraceService;->e()V
    goto/16 :L67
  :L54
    if-eqz v7, :L56
    sget-object v0, Lcom/baidu/trace/ServiceState;->LOGGING:Lcom/baidu/trace/ServiceState;
    iput-object v0, v1, Lcom/baidu/trace/LBSTraceService;->n:Lcom/baidu/trace/ServiceState;
    iget-object v0, v1, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
    if-eqz v0, :L55
    invoke-virtual { v0 }, Lcom/baidu/trace/a/d;->b()V
  :L55
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/baidu/trace/TraceJniInterface;->socketDisconnection()V
    iget-object v0, v1, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
    if-eqz v0, :L67
    goto :L61
  :L56
    sget-object v0, Lcom/baidu/trace/ay;->a:[I
    iget-object v2, v1, Lcom/baidu/trace/LBSTraceService;->n:Lcom/baidu/trace/ServiceState;
    invoke-virtual { v2 }, Lcom/baidu/trace/ServiceState;->ordinal()I
    move-result v2
    aget v0, v0, v2
    if-eq v0, v4, :L65
    if-eq v0, v8, :L62
    const/4 v2, 3
    if-eq v0, v2, :L60
    const/4 v2, 4
    if-eq v0, v2, :L57
    goto :L67
  :L57
    iget-object v0, v1, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
    if-eqz v0, :L59
    const/16 v2, 25
  :L58
    invoke-interface { v0, v2 }, Lcom/baidu/trace/IListener;->startTraceCallback(I)V
  :L59
    if-eqz v6, :L67
    iget-boolean v0, v1, Lcom/baidu/trace/LBSTraceService;->g:Z
    if-eqz v0, :L67
    const/16 v0, 18
    invoke-static { }, Lcom/baidu/trace/b/g;->a()I
    move-result v2
    invoke-virtual { v1, v0, v2, v3 }, Lcom/baidu/trace/LBSTraceService;->a(SILcom/baidu/trace/b/h$a;)Z
    goto :L67
  :L60
    sget-object v0, Lcom/baidu/trace/ServiceState;->LOGGING:Lcom/baidu/trace/ServiceState;
    iput-object v0, v1, Lcom/baidu/trace/LBSTraceService;->n:Lcom/baidu/trace/ServiceState;
    iget-object v0, v1, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
    if-eqz v0, :L67
    invoke-virtual { v0 }, Lcom/baidu/trace/a/d;->b()V
    iget-object v0, v1, Lcom/baidu/trace/LBSTraceService;->c:Lcom/baidu/trace/a/d;
  :L61
    invoke-virtual { v0 }, Lcom/baidu/trace/a/d;->c()V
    goto :L67
  :L62
    iget-object v0, v1, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
    if-eqz v0, :L67
    const/16 v2, 181
  :L63
    invoke-interface { v0, v2 }, Lcom/baidu/trace/IListener;->startTraceCallback(I)V
  :L64
    goto :L67
  :L65
    iget-object v0, v1, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
    if-eqz v0, :L67
    const/16 v2, 22
  :L66
    invoke-interface { v0, v2 }, Lcom/baidu/trace/IListener;->startTraceCallback(I)V
  :L67
    return v8
.end method

.method public final onUnbind(Landroid/content/Intent;)Z
  .registers 2
    invoke-super { p0, p1 }, Landroid/app/Service;->onUnbind(Landroid/content/Intent;)Z
    move-result p1
    return p1
.end method

.method public final setClientListener(Lcom/baidu/trace/IListener;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/LBSTraceService;->h:Lcom/baidu/trace/IListener;
    return-void
.end method
