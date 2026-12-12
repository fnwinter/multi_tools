.class public Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
.super Ljava/lang/Object;

.field public final static CODE_AUTHENTICATE_SUCC:I = 0

.field public final static CODE_AUTHENTICATING:I = 602

.field public final static CODE_INNER_ERROR:I = -1

.field public final static CODE_KEY_NOT_EXIST:I = 101

.field public final static CODE_NETWORK_FAILED:I = -11

.field public final static CODE_NETWORK_INVALID:I = -10

.field public final static CODE_UNAUTHENTICATE:I = 601

.field public final static VERSION:Ljava/lang/String; = "1.0.25"

.field private static a:Landroid/content/Context;

.field private static d:Lcom/baidu/lbsapi/auth/tracesdk/n;

.field private static e:I

.field private static f:Ljava/util/Hashtable;

.field private static g:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;

.field private static i:Ljava/lang/String;

.field private static j:Ljava/lang/String;

.field private static k:Ljava/lang/String;

.field private static l:[Ljava/lang/String;

.field private static m:Z

.field private static n:Ljava/lang/String;

.field private static o:Ljava/lang/String;

.field private b:Lcom/baidu/lbsapi/auth/tracesdk/d;

.field private c:Lcom/baidu/lbsapi/auth/tracesdk/f;

.field private h:Z

.field private final p:Landroid/os/Handler;

.method static constructor <clinit>()V
  .registers 3
    new-instance v0, Ljava/util/Hashtable;
    invoke-direct { v0 }, Ljava/util/Hashtable;-><init>()V
    sput-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->f:Ljava/util/Hashtable;
    const-string v0, ""
    sput-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->i:Ljava/lang/String;
    sput-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->j:Ljava/lang/String;
    sput-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->k:Ljava/lang/String;
    const/4 v1, 0
    sput-object v1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->l:[Ljava/lang/String;
    const/4 v2, 0
    sput-boolean v2, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->m:Z
    sput-object v1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->n:Ljava/lang/String;
    sput-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->o:Ljava/lang/String;
    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
  .registers 5
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->b:Lcom/baidu/lbsapi/auth/tracesdk/d;
    iput-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->c:Lcom/baidu/lbsapi/auth/tracesdk/f;
    const/4 v1, 0
    iput-boolean v1, p0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->h:Z
    new-instance v1, Lcom/baidu/lbsapi/auth/tracesdk/j;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v2
    invoke-direct { v1, p0, v2 }, Lcom/baidu/lbsapi/auth/tracesdk/j;-><init>(Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;Landroid/os/Looper;)V
    iput-object v1, p0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->p:Landroid/os/Handler;
    sput-object p1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    sget-object p1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->d:Lcom/baidu/lbsapi/auth/tracesdk/n;
    if-eqz p1, :L0
    invoke-virtual { p1 }, Lcom/baidu/lbsapi/auth/tracesdk/n;->isAlive()Z
    move-result p1
    if-nez p1, :L0
    sput-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->d:Lcom/baidu/lbsapi/auth/tracesdk/n;
  :L0
    const-string p1, "BaiduApiAuth SDK Version:1.0.25"
    invoke-static { p1 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->b(Ljava/lang/String;)V
    invoke-direct { p0 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->e()V
    return-void
.end method

.method private a(Ljava/lang/String;)I
  .catch Lorg/json/JSONException; { :L0 .. :L5 } :L7
  .registers 14
    const-string v0, "status"
    const-string v1, "current"
    const/4 v2, -1
  :L0
    new-instance v3, Lorg/json/JSONObject;
    invoke-direct { v3, p1 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result p1
    if-nez p1, :L1
    invoke-virtual { v3, v0, v2 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
  :L1
    invoke-virtual { v3, v0 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v3, v1 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result p1
    const/16 v0, 601
    if-eqz p1, :L4
    if-nez v2, :L4
    invoke-virtual { v3, v1 }, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J
    move-result-wide v4
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v6
    sub-long v8, v6, v4
    long-to-double v8, v8
    const-wide v10, 4704985352480227328L
    div-double/2addr v8, v10
    const-wide/high16 v10, 16440
    cmpl-double p1, v8, v10
    if-ltz p1, :L3
  :L2
    move v2, v0
    goto :L4
  :L3
    iget-boolean p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->h:Z
    if-eqz p1, :L4
    new-instance p1, Ljava/text/SimpleDateFormat;
    const-string/jumbo v8, "yyyy-MM-dd"
    invoke-direct { p1, v8 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V
    invoke-static { v6, v7 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v6
    invoke-virtual { p1, v6 }, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v6
    invoke-static { v4, v5 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v4
    invoke-virtual { p1, v4 }, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v6, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L4
    goto :L2
  :L4
    invoke-virtual { v3, v1 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result p1
    if-eqz p1, :L6
    const/16 p1, 602
    if-ne v2, p1, :L6
    invoke-virtual { v3, v1 }, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J
    move-result-wide v3
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v5
    sub-long/2addr v5, v3
    const-wide/16 v3, 1000
    div-long/2addr v5, v3
  :L5
    long-to-double v3, v5
    const-wide v5, 4640537203540230144L
    cmpl-double p1, v3, v5
    if-lez p1, :L6
    return v0
  :L6
    return v2
  :L7
    move-exception p1
    invoke-virtual { p1 }, Lorg/json/JSONException;->printStackTrace()V
    return v2
.end method

.method private a(I)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L11
  .catchall { :L2 .. :L5 } :L10
  .catch Ljava/io/IOException; { :L5 .. :L6 } :L7
  .catch Ljava/io/IOException; { :L8 .. :L9 } :L16
  .catchall { :L12 .. :L13 } :L18
  .catch Ljava/io/IOException; { :L14 .. :L15 } :L16
  .catch Ljava/io/IOException; { :L19 .. :L20 } :L21
  .registers 9
    const/4 v0, 0
  :L0
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "/proc/"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, "/cmdline"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    new-instance v1, Ljava/io/FileInputStream;
    invoke-direct { v1, p1 }, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
  :L1
    const/16 p1, 256
  :L2
    new-array v2, p1, [B
    const/4 v3, 0
    move v4, v3
  :L3
    invoke-virtual { v1 }, Ljava/io/FileInputStream;->read()I
    move-result v5
    if-lez v5, :L4
    if-ge v4, p1, :L4
    add-int/lit8 v6, v4, 1
    int-to-byte v5, v5
    aput-byte v5, v2, v4
    move v4, v6
    goto :L3
  :L4
    if-lez v4, :L8
    new-instance p1, Ljava/lang/String;
    const-string v5, "UTF-8"
    invoke-direct { p1, v2, v3, v4, v5 }, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
  :L5
    invoke-virtual { v1 }, Ljava/io/FileInputStream;->close()V
  :L6
    return-object p1
  :L7
    move-exception v0
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
    return-object p1
  :L8
    invoke-virtual { v1 }, Ljava/io/FileInputStream;->close()V
  :L9
    return-object v0
  :L10
    move-exception p1
    goto :L12
  :L11
    move-exception p1
    move-object v1, v0
  :L12
    invoke-virtual { p1 }, Ljava/lang/Throwable;->printStackTrace()V
  :L13
    if-eqz v1, :L17
  :L14
    invoke-virtual { v1 }, Ljava/io/FileInputStream;->close()V
  :L15
    goto :L17
  :L16
    move-exception p1
    invoke-virtual { p1 }, Ljava/io/IOException;->printStackTrace()V
  :L17
    return-object v0
  :L18
    move-exception p1
    if-eqz v1, :L22
  :L19
    invoke-virtual { v1 }, Ljava/io/FileInputStream;->close()V
  :L20
    goto :L22
  :L21
    move-exception v0
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L22
    throw p1
.end method

.method private a(Landroid/content/Context;)Ljava/lang/String;
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L3
  .registers 4
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 28
    if-lt v0, v1, :L0
    invoke-static { }, Landroid/app/Application;->getProcessName()Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L0
    invoke-static { }, Landroid/os/Process;->myPid()I
    move-result v0
  :L1
    invoke-direct { p0, v0 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a(I)Ljava/lang/String;
    move-result-object v0
  :L2
    goto :L4
  :L3
    const/4 v0, 0
  :L4
    if-eqz v0, :L5
    return-object v0
  :L5
    if-nez p1, :L6
    const-string p1, ""
    return-object p1
  :L6
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L1 .. :L4 } :L9
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L5 .. :L7 } :L8
  .registers 8
    const-string/jumbo v0, "\u65e0\u6cd5\u5728AndroidManifest.xml\u4e2d\u83b7\u53d6com.baidu.android.lbs.API_KEY\u7684\u503c"
    const-string v1, ""
    sget-object v2, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->i:Ljava/lang/String;
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :L0
    sget-object p1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->i:Ljava/lang/String;
    return-object p1
  :L0
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const/16 v3, 101
  :L1
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object p1
    const/16 v4, 128
    invoke-virtual { p1, v2, v4 }, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    move-result-object p1
    iget-object v2, p1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;
    if-nez v2, :L3
    sget-object p1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->f:Ljava/util/Hashtable;
    invoke-virtual { p1, p2 }, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManagerListener;
    if-eqz p1, :L2
    const-string v2, "AndroidManifest.xml\u7684application\u4e2d\u6ca1\u6709meta-data\u6807\u7b7e"
    invoke-static { v3, v2 }, Lcom/baidu/lbsapi/auth/tracesdk/ErrorMessage;->a(ILjava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-interface { p1, v3, v2 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManagerListener;->onAuthResult(ILjava/lang/String;)V
  :L2
    return-object v1
  :L3
    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;
    const-string v2, "com.baidu.lbsapi.API_KEY"
    invoke-virtual { p1, v2 }, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
  :L4
    if-eqz p1, :L6
  :L5
    invoke-virtual { p1, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L7
  :L6
    sget-object v1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->f:Ljava/util/Hashtable;
    invoke-virtual { v1, p2 }, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManagerListener;
    if-eqz v1, :L7
    invoke-static { v3, v0 }, Lcom/baidu/lbsapi/auth/tracesdk/ErrorMessage;->a(ILjava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-interface { v1, v3, v2 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManagerListener;->onAuthResult(ILjava/lang/String;)V
  :L7
    return-object p1
  :L8
    move-object v1, p1
  :L9
    sget-object p1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->f:Ljava/util/Hashtable;
    invoke-virtual { p1, p2 }, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManagerListener;
    if-eqz p1, :L10
    invoke-static { v3, v0 }, Lcom/baidu/lbsapi/auth/tracesdk/ErrorMessage;->a(ILjava/lang/String;)Ljava/lang/String;
    move-result-object p2
    invoke-interface { p1, v3, p2 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManagerListener;->onAuthResult(ILjava/lang/String;)V
  :L10
    return-object v1
.end method

.method static synthetic a()Ljava/util/Hashtable;
  .registers 1
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->f:Ljava/util/Hashtable;
    return-object v0
.end method

.method static synthetic a(Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;Ljava/lang/String;Ljava/lang/String;)V
  .registers 3
    invoke-direct { p0, p1, p2 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method static synthetic a(Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;ZLjava/lang/String;Ljava/util/Hashtable;Ljava/lang/String;)V
  .registers 5
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a(ZLjava/lang/String;Ljava/util/Hashtable;Ljava/lang/String;)V
    return-void
.end method

.method static synthetic a(Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;ZLjava/lang/String;Ljava/util/Hashtable;[Ljava/lang/String;Ljava/lang/String;)V
  .registers 6
    invoke-direct/range { p0 .. p5 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a(ZLjava/lang/String;Ljava/util/Hashtable;[Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method private declared-synchronized a(Ljava/lang/String;Ljava/lang/String;)V
  .catchall { :L0 .. :L2 } :L13
  .catch Lorg/json/JSONException; { :L3 .. :L7 } :L8
  .catchall { :L3 .. :L7 } :L13
  .catchall { :L9 .. :L12 } :L13
  .catchall { :L14 .. :L15 } :L13
  .registers 8
    monitor-enter p0
    if-nez p1, :L1
  :L0
    invoke-direct { p0 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->g()Ljava/lang/String;
    move-result-object p1
  :L1
    iget-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->p:Landroid/os/Handler;
    invoke-virtual { v0 }, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;
    move-result-object v0
  :L2
    const/4 v1, -1
  :L3
    new-instance v2, Lorg/json/JSONObject;
    invoke-direct { v2, p1 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    const-string p1, "status"
    invoke-virtual { v2, p1 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result p1
    if-nez p1, :L4
    const-string p1, "status"
    invoke-virtual { v2, p1, v1 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
  :L4
    const-string p1, "current"
    invoke-virtual { v2, p1 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result p1
    if-nez p1, :L5
    const-string p1, "current"
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v3
    invoke-virtual { v2, p1, v3, v4 }, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
  :L5
    invoke-virtual { v2 }, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->c(Ljava/lang/String;)V
    const-string p1, "current"
    invoke-virtual { v2, p1 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result p1
    if-eqz p1, :L6
    const-string p1, "current"
    invoke-virtual { v2, p1 }, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;
  :L6
    const-string p1, "status"
    invoke-virtual { v2, p1 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v1
    iput v1, v0, Landroid/os/Message;->what:I
    invoke-virtual { v2 }, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    move-result-object p1
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;
    new-instance p1, Landroid/os/Bundle;
    invoke-direct { p1 }, Landroid/os/Bundle;-><init>()V
    const-string v2, "listenerKey"
    invoke-virtual { p1, v2, p2 }, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Landroid/os/Message;->setData(Landroid/os/Bundle;)V
    iget-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->p:Landroid/os/Handler;
    invoke-virtual { p1, v0 }, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
  :L7
    goto :L10
  :L8
    move-exception p1
  :L9
    invoke-virtual { p1 }, Lorg/json/JSONException;->printStackTrace()V
    iput v1, v0, Landroid/os/Message;->what:I
    new-instance p1, Lorg/json/JSONObject;
    invoke-direct { p1 }, Lorg/json/JSONObject;-><init>()V
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;
    new-instance p1, Landroid/os/Bundle;
    invoke-direct { p1 }, Landroid/os/Bundle;-><init>()V
    const-string v1, "listenerKey"
    invoke-virtual { p1, v1, p2 }, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Landroid/os/Message;->setData(Landroid/os/Bundle;)V
    iget-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->p:Landroid/os/Handler;
    invoke-virtual { p1, v0 }, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
  :L10
    sget-object p1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->d:Lcom/baidu/lbsapi/auth/tracesdk/n;
    if-eqz p1, :L11
    invoke-virtual { p1 }, Lcom/baidu/lbsapi/auth/tracesdk/n;->c()V
  :L11
    sget p1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->e:I
    add-int/lit8 p1, p1, -1
    sput p1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->e:I
    new-instance p1, Ljava/lang/StringBuilder;
    const-string p2, "httpRequest called mAuthCounter-- = "
    invoke-direct { p1, p2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    sget p2, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->e:I
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    sget p1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->e:I
    if-nez p1, :L12
    sget-object p1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->d:Lcom/baidu/lbsapi/auth/tracesdk/n;
    if-eqz p1, :L12
    invoke-virtual { p1 }, Lcom/baidu/lbsapi/auth/tracesdk/n;->a()V
    const/4 p1, 0
    sput-object p1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->d:Lcom/baidu/lbsapi/auth/tracesdk/n;
  :L12
    monitor-exit p0
    return-void
  :L13
    move-exception p1
  :L14
    monitor-exit p0
  :L15
    throw p1
.end method

.method private a(ZLjava/lang/String;Ljava/util/Hashtable;Ljava/lang/String;)V
  .catch Ljava/lang/Exception; { :L9 .. :L10 } :L11
  .registers 10
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    invoke-direct { p0, v0, p4 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L21
    const-string v1, ""
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L0
    goto/16 :L21
  :L0
    new-instance v2, Ljava/util/HashMap;
    invoke-direct { v2 }, Ljava/util/HashMap;-><init>()V
    const-string/jumbo v3, "url"
    const-string v4, "https://api.map.baidu.com/sdkcs/verify"
    invoke-virtual { v2, v3, v4 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string/jumbo v3, "url:https://api.map.baidu.com/sdkcs/verify"
    invoke-static { v3 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    const-string v3, "output"
    const-string v4, "json"
    invoke-virtual { v2, v3, v4 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string v3, "ak"
    invoke-virtual { v2, v3, v0 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "ak:"
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->k:Ljava/lang/String;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    const-string v3, "mcode"
    if-nez v0, :L1
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->k:Ljava/lang/String;
    goto :L2
  :L1
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/c;->a(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
  :L2
    invoke-virtual { v2, v3, v0 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string v0, "from"
    const-string v3, "lbs_yunsdk"
    invoke-virtual { v2, v0, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    if-eqz p3, :L4
    invoke-virtual { p3 }, Ljava/util/Hashtable;->size()I
    move-result v0
    if-lez v0, :L4
    invoke-virtual { p3 }, Ljava/util/Hashtable;->entrySet()Ljava/util/Set;
    move-result-object p3
    invoke-interface { p3 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p3
  :L3
    invoke-interface { p3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L4
    invoke-interface { p3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-static { v3 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v4
    if-nez v4, :L3
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v4
    if-nez v4, :L3
    invoke-virtual { v2, v3, v0 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L3
  :L4
    sget-object p3, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->o:Ljava/lang/String;
    invoke-static { p3 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p3
    if-nez p3, :L5
    invoke-virtual { p0 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->getCUID()Ljava/lang/String;
    move-result-object p3
    goto :L6
  :L5
    sget-object p3, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->n:Ljava/lang/String;
  :L6
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v3, "cuid:"
    invoke-direct { v0, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    invoke-static { p3 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    const-string v3, "cuid"
    if-nez v0, :L7
    invoke-virtual { v2, v3, p3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L8
  :L7
    invoke-virtual { v2, v3, v1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L8
    sget-object p3, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    invoke-virtual { p3 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object p3
    const-string v0, "pcn"
    invoke-virtual { v2, v0, p3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string/jumbo p3, "version"
    const-string v0, "1.0.25"
    invoke-virtual { v2, p3, v0 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string p3, "macaddr"
    invoke-virtual { v2, p3, v1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L9
    invoke-static { }, Lcom/baidu/lbsapi/auth/tracesdk/c;->a()Ljava/lang/String;
    move-result-object p3
  :L10
    goto :L12
  :L11
    move-object p3, v1
  :L12
    invoke-static { p3 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    const-string v3, "language"
    if-nez v0, :L13
    invoke-virtual { v2, v3, p3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L14
  :L13
    invoke-virtual { v2, v3, v1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L14
    if-eqz p1, :L17
    if-eqz p1, :L15
    const-string p1, "1"
    goto :L16
  :L15
    const-string p1, "0"
  :L16
    const-string p3, "force"
    invoke-virtual { v2, p3, p1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L17
    const-string p1, "from_service"
    if-nez p2, :L18
    invoke-virtual { v2, p1, v1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L19
  :L18
    invoke-virtual { v2, p1, p2 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L19
    invoke-direct { p0 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->f()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p2
    if-nez p2, :L20
    const-string p2, "extend"
    invoke-virtual { v2, p2, p1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L20
    new-instance p1, Lcom/baidu/lbsapi/auth/tracesdk/d;
    sget-object p2, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    invoke-direct { p1, p2 }, Lcom/baidu/lbsapi/auth/tracesdk/d;-><init>(Landroid/content/Context;)V
    iput-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->b:Lcom/baidu/lbsapi/auth/tracesdk/d;
    new-instance p2, Lcom/baidu/lbsapi/auth/tracesdk/l;
    invoke-direct { p2, p0, p4 }, Lcom/baidu/lbsapi/auth/tracesdk/l;-><init>(Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;Ljava/lang/String;)V
    invoke-virtual { p1, v2, p2 }, Lcom/baidu/lbsapi/auth/tracesdk/d;->a(Ljava/util/HashMap;Lcom/baidu/lbsapi/auth/tracesdk/d$a;)V
  :L21
    return-void
.end method

.method private a(ZLjava/lang/String;Ljava/util/Hashtable;[Ljava/lang/String;Ljava/lang/String;)V
  .catch Ljava/lang/Exception; { :L7 .. :L8 } :L9
  .registers 11
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    invoke-direct { p0, v0, p5 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L23
    const-string v1, ""
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L0
    goto/16 :L23
  :L0
    new-instance v2, Ljava/util/HashMap;
    invoke-direct { v2 }, Ljava/util/HashMap;-><init>()V
    const-string/jumbo v3, "url"
    const-string v4, "https://api.map.baidu.com/sdkcs/verify"
    invoke-virtual { v2, v3, v4 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string v3, "output"
    const-string v4, "json"
    invoke-virtual { v2, v3, v4 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string v3, "ak"
    invoke-virtual { v2, v3, v0 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string v0, "from"
    const-string v3, "lbs_yunsdk"
    invoke-virtual { v2, v0, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    if-eqz p3, :L2
    invoke-virtual { p3 }, Ljava/util/Hashtable;->size()I
    move-result v0
    if-lez v0, :L2
    invoke-virtual { p3 }, Ljava/util/Hashtable;->entrySet()Ljava/util/Set;
    move-result-object p3
    invoke-interface { p3 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p3
  :L1
    invoke-interface { p3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { p3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-static { v3 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v4
    if-nez v4, :L1
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v4
    if-nez v4, :L1
    invoke-virtual { v2, v3, v0 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L1
  :L2
    sget-object p3, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->o:Ljava/lang/String;
    invoke-static { p3 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p3
    if-nez p3, :L3
    invoke-virtual { p0 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->getCUID()Ljava/lang/String;
    move-result-object p3
    goto :L4
  :L3
    sget-object p3, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->n:Ljava/lang/String;
  :L4
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v3, "sendAuthRequests : cuid: "
    invoke-direct { v0, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    invoke-static { p3 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    const-string v3, "cuid"
    if-nez v0, :L5
    invoke-virtual { v2, v3, p3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L6
  :L5
    invoke-virtual { v2, v3, v1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L6
    sget-object p3, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    invoke-virtual { p3 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object p3
    const-string v0, "pcn"
    invoke-virtual { v2, v0, p3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string/jumbo p3, "version"
    const-string v0, "1.0.25"
    invoke-virtual { v2, p3, v0 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-string p3, "macaddr"
    invoke-virtual { v2, p3, v1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L7
    invoke-static { }, Lcom/baidu/lbsapi/auth/tracesdk/c;->a()Ljava/lang/String;
    move-result-object p3
  :L8
    goto :L10
  :L9
    move-object p3, v1
  :L10
    invoke-static { p3 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    const-string v3, "language"
    if-nez v0, :L11
    invoke-virtual { v2, v3, p3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L12
  :L11
    invoke-virtual { v2, v3, v1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L12
    if-eqz p1, :L15
    if-eqz p1, :L13
    const-string p1, "1"
    goto :L14
  :L13
    const-string p1, "0"
  :L14
    const-string p3, "force"
    invoke-virtual { v2, p3, p1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L15
    const-string p1, "from_service"
    if-nez p2, :L16
    invoke-virtual { v2, p1, v1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L17
  :L16
    invoke-virtual { v2, p1, p2 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L17
    invoke-direct { p0 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->f()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p2
    if-nez p2, :L18
    const-string p2, "extend"
    invoke-virtual { v2, p2, p1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L18
    array-length p1, p4
    new-array p1, p1, [Ljava/lang/String;
    const/4 p2, 0
  :L19
    if-eqz p4, :L22
    array-length p3, p4
    if-ge p2, p3, :L22
    aget-object p3, p4, p2
    invoke-static { p3 }, Lcom/baidu/lbsapi/auth/tracesdk/p;->a(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p3
    if-eqz p3, :L20
    invoke-virtual { p3 }, Ljava/lang/String;->length()I
    move-result v0
    if-lez v0, :L20
    aput-object p3, p1, p2
    goto :L21
  :L20
    aget-object p3, p4, p2
    aput-object p3, p1, p2
  :L21
    add-int/lit8 p2, p2, 1
    goto :L19
  :L22
    new-instance p2, Lcom/baidu/lbsapi/auth/tracesdk/f;
    sget-object p3, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    invoke-direct { p2, p3 }, Lcom/baidu/lbsapi/auth/tracesdk/f;-><init>(Landroid/content/Context;)V
    iput-object p2, p0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->c:Lcom/baidu/lbsapi/auth/tracesdk/f;
    new-instance p3, Lcom/baidu/lbsapi/auth/tracesdk/m;
    invoke-direct { p3, p0, p5 }, Lcom/baidu/lbsapi/auth/tracesdk/m;-><init>(Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;Ljava/lang/String;)V
    invoke-virtual { p2, v2, p1, p3 }, Lcom/baidu/lbsapi/auth/tracesdk/f;->a(Ljava/util/HashMap;[Ljava/lang/String;Lcom/baidu/lbsapi/auth/tracesdk/f$a;)V
  :L23
    return-void
.end method

.method static synthetic a(Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;Ljava/lang/String;)Z
  .registers 2
    invoke-direct { p0, p1 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->b(Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method private b(Ljava/lang/String;)Z
  .catch Lorg/json/JSONException; { :L0 .. :L2 } :L3
  .registers 6
    const-string v0, "ak"
    sget-object v1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    invoke-direct { p0, v1, p1 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->g()Ljava/lang/String;
    move-result-object v1
    const/4 v2, 1
  :L0
    new-instance v3, Lorg/json/JSONObject;
    invoke-direct { v3, v1 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :L1
    return v2
  :L1
    invoke-virtual { v3, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  :L2
    goto :L4
  :L3
    move-exception v0
    invoke-virtual { v0 }, Lorg/json/JSONException;->printStackTrace()V
    const-string v0, ""
  :L4
    if-eqz p1, :L5
    if-eqz v0, :L5
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L5
    return v2
  :L5
    const/4 p1, 0
    return p1
.end method

.method static synthetic b()[Ljava/lang/String;
  .registers 1
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->l:[Ljava/lang/String;
    return-object v0
.end method

.method static synthetic c()Landroid/content/Context;
  .registers 1
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    return-object v0
.end method

.method private c(Ljava/lang/String;)V
  .registers 5
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "authStatus_"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    sget-object v2, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    invoke-direct { p0, v2 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "status"
    invoke-interface { v0, v1, p1 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object p1
    invoke-interface { p1 }, Landroid/content/SharedPreferences$Editor;->commit()Z
    return-void
.end method

.method static synthetic d()Lcom/baidu/lbsapi/auth/tracesdk/n;
  .registers 1
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->d:Lcom/baidu/lbsapi/auth/tracesdk/n;
    return-object v0
.end method

.method private e()V
  .catchall { :L0 .. :L2 } :L9
  .catch Ljava/lang/InterruptedException; { :L3 .. :L4 } :L5
  .catchall { :L3 .. :L4 } :L9
  .catchall { :L6 .. :L8 } :L9
  .registers 4
    const-class v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    monitor-enter v0
  :L0
    sget-object v1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->d:Lcom/baidu/lbsapi/auth/tracesdk/n;
    if-nez v1, :L7
    new-instance v1, Lcom/baidu/lbsapi/auth/tracesdk/n;
    const-string v2, "auth"
    invoke-direct { v1, v2 }, Lcom/baidu/lbsapi/auth/tracesdk/n;-><init>(Ljava/lang/String;)V
    sput-object v1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->d:Lcom/baidu/lbsapi/auth/tracesdk/n;
    invoke-virtual { v1 }, Lcom/baidu/lbsapi/auth/tracesdk/n;->start()V
  :L1
    sget-object v1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->d:Lcom/baidu/lbsapi/auth/tracesdk/n;
    iget-object v1, v1, Lcom/baidu/lbsapi/auth/tracesdk/n;->a:Landroid/os/Handler;
  :L2
    if-nez v1, :L7
  :L3
    const-string/jumbo v1, "wait for create auth thread."
    invoke-static { v1 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    const-wide/16 v1, 3
    invoke-static { v1, v2 }, Ljava/lang/Thread;->sleep(J)V
  :L4
    goto :L1
  :L5
    move-exception v1
  :L6
    invoke-virtual { v1 }, Ljava/lang/InterruptedException;->printStackTrace()V
    goto :L1
  :L7
    monitor-exit v0
  :L8
    return-void
  :L9
    move-exception v1
    monitor-exit v0
    throw v1
.end method

.method private f()Ljava/lang/String;
  .catch Lorg/json/JSONException; { :L0 .. :L2 } :L3
  .registers 5
    const-string v0, "extend"
    const-string v1, ""
    invoke-direct { p0 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->g()Ljava/lang/String;
    move-result-object v2
  :L0
    new-instance v3, Lorg/json/JSONObject;
    invoke-direct { v3, v2 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :L1
    return-object v1
  :L1
    invoke-virtual { v3, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  :L2
    return-object v0
  :L3
    return-object v1
.end method

.method private g()Ljava/lang/String;
  .registers 4
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "authStatus_"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    sget-object v2, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    invoke-direct { p0, v2 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "status"
    const-string/jumbo v2, "{\"status\":601}"
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
  .catchall { :L0 .. :L2 } :L3
  .registers 3
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->g:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    if-nez v0, :L4
    const-class v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    monitor-enter v0
  :L0
    sget-object v1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->g:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    if-nez v1, :L1
    new-instance v1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    invoke-direct { v1, p0 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;-><init>(Landroid/content/Context;)V
    sput-object v1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->g:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
  :L1
    monitor-exit v0
  :L2
    goto :L6
  :L3
    move-exception p0
    monitor-exit v0
    throw p0
  :L4
    if-nez p0, :L5
    sget-boolean p0, Lcom/baidu/lbsapi/auth/tracesdk/a;->a:Z
    if-eqz p0, :L6
    const-string p0, "input context is null"
    invoke-static { p0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->c(Ljava/lang/String;)V
    new-instance p0, Ljava/lang/RuntimeException;
    const-string v0, "here"
    invoke-direct { p0, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/RuntimeException;->printStackTrace()V
    goto :L6
  :L5
    sput-object p0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
  :L6
    sget-object p0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->g:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    return-object p0
.end method

.method public authenticate(ZLjava/lang/String;Ljava/util/Hashtable;Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManagerListener;)I
  .catchall { :L0 .. :L5 } :L15
  .catch Lorg/json/JSONException; { :L6 .. :L7 } :L8
  .catchall { :L6 .. :L7 } :L15
  .catchall { :L9 .. :L14 } :L15
  .registers 15
    const-class v1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    monitor-enter v1
    const/4 v0, 0
    const/4 v2, 1
    if-eqz p3, :L2
  :L0
    const-string/jumbo v3, "zero_auth"
    invoke-virtual { p3, v3 }, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    if-nez v3, :L1
    goto :L2
  :L1
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/Integer;->intValue()I
    move-result v3
    if-ne v3, v2, :L2
    move v0, v2
  :L2
    iput-boolean v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->h:Z
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v3
    invoke-virtual { v0, v3, v4 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    if-eqz p4, :L3
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->f:Ljava/util/Hashtable;
    invoke-virtual { v0, v7, p4 }, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L3
    sget-object p4, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    invoke-direct { p0, p4, v7 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p4
    if-eqz p4, :L13
    const-string v0, ""
    invoke-virtual { p4, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p4
    if-eqz p4, :L4
    goto/16 :L13
  :L4
    sget p4, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->e:I
    add-int/2addr p4, v2
    sput p4, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->e:I
    new-instance p4, Ljava/lang/StringBuilder;
    const-string v0, " mAuthCounter  ++ = "
    invoke-direct { p4, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    sget v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->e:I
    invoke-virtual { p4, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p4
    invoke-virtual { p4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p4
    invoke-static { p4 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    invoke-direct { p0 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->g()Ljava/lang/String;
    move-result-object p4
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v2, "getAuthMessage from cache:"
    invoke-direct { v0, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    invoke-direct { p0, p4 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a(Ljava/lang/String;)I
    move-result v5
  :L5
    const/16 p4, 601
    if-ne v5, p4, :L10
  :L6
    new-instance p4, Lorg/json/JSONObject;
    invoke-direct { p4 }, Lorg/json/JSONObject;-><init>()V
    const-string v0, "status"
    const/16 v2, 602
    invoke-virtual { p4, v0, v2 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object p4
    invoke-virtual { p4 }, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    move-result-object p4
    invoke-direct { p0, p4 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->c(Ljava/lang/String;)V
  :L7
    goto :L10
  :L8
    move-exception v0
    move-object p4, v0
  :L9
    invoke-virtual { p4 }, Lorg/json/JSONException;->printStackTrace()V
  :L10
    invoke-direct { p0 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->e()V
    sget-object p4, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->d:Lcom/baidu/lbsapi/auth/tracesdk/n;
    if-eqz p4, :L12
    iget-object p4, p4, Lcom/baidu/lbsapi/auth/tracesdk/n;->a:Landroid/os/Handler;
    if-nez p4, :L11
    goto :L12
  :L11
    new-instance p4, Ljava/lang/StringBuilder;
    const-string v0, "mThreadLooper.mHandler = "
    invoke-direct { p4, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->d:Lcom/baidu/lbsapi/auth/tracesdk/n;
    iget-object v0, v0, Lcom/baidu/lbsapi/auth/tracesdk/n;->a:Landroid/os/Handler;
    invoke-virtual { p4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p4
    invoke-virtual { p4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p4
    invoke-static { p4 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    sget-object p4, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->d:Lcom/baidu/lbsapi/auth/tracesdk/n;
    iget-object p4, p4, Lcom/baidu/lbsapi/auth/tracesdk/n;->a:Landroid/os/Handler;
    new-instance v3, Lcom/baidu/lbsapi/auth/tracesdk/k;
    move-object v4, p0
    move v6, p1
    move-object v8, p2
    move-object v9, p3
    invoke-direct/range { v3 .. v9 }, Lcom/baidu/lbsapi/auth/tracesdk/k;-><init>(Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;IZLjava/lang/String;Ljava/lang/String;Ljava/util/Hashtable;)V
    invoke-virtual { p4, v3 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    monitor-exit v1
    return v5
  :L12
    monitor-exit v1
    const/4 p1, -1
    return p1
  :L13
    const/16 p1, 101
    monitor-exit v1
  :L14
    return p1
  :L15
    move-exception v0
    move-object p1, v0
    monitor-exit v1
    throw p1
.end method

.method public getCUID()Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L1 .. :L7 } :L8
  .registers 6
    const-string v0, "cuid"
    sget-object v1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->n:Ljava/lang/String;
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L0
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->n:Ljava/lang/String;
    return-object v0
  :L0
    sget-object v1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    const-string v2, ""
    if-nez v1, :L1
    return-object v2
  :L1
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v3, "mIsPrivacyMode "
    invoke-direct { v1, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    sget-boolean v3, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->m:Z
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    sget-boolean v1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->m:Z
    if-eqz v1, :L5
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->o:Ljava/lang/String;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L3
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->o:Ljava/lang/String;
  :L2
    invoke-static { v0 }, Lcom/baidu/android/bbalbs/common/util/DeviceId;->setAndroidId(Ljava/lang/String;)V
    goto :L4
  :L3
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    const-string v1, "android_id"
    invoke-static { v0, v1 }, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    goto :L2
  :L4
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    invoke-static { v0 }, Lcom/baidu/android/bbalbs/common/util/DeviceId;->getCUID(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v2
    sput-object v2, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->n:Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "getCUID: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    return-object v2
  :L5
    sget-object v1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    const-string v3, "Map_Privacy"
    const/4 v4, 0
    invoke-virtual { v1, v3, v4 }, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface { v1, v0 }, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L6
    invoke-interface { v1, v0, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L6
    invoke-static { }, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/String;->getBytes()[B
    move-result-object v3
    const/4 v4, 1
    invoke-static { v3, v4 }, Lcom/baidu/lbsapi/auth/tracesdk/o;->a([BZ)Ljava/lang/String;
    move-result-object v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string/jumbo v4, "|MAPSDK001"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-interface { v1 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface { v1, v0, v2 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    invoke-interface { v1 }, Landroid/content/SharedPreferences$Editor;->apply()V
  :L7
    return-object v2
  :L8
    move-exception v0
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
    return-object v2
.end method

.method public getKey()Ljava/lang/String;
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L0 .. :L1 } :L2
  .registers 3
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    const-string v1, ""
    if-nez v0, :L0
    return-object v1
  :L0
    invoke-virtual { p0, v0 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->getPublicKey(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
  :L1
    return-object v0
  :L2
    move-exception v0
    invoke-virtual { v0 }, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V
    return-object v1
.end method

.method public getMCode()Ljava/lang/String;
  .registers 2
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    if-nez v0, :L0
    const-string v0, ""
    return-object v0
  :L0
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->k:Ljava/lang/String;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L1
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->k:Ljava/lang/String;
    return-object v0
  :L1
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/c;->a(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getPrivacyMode()Z
  .registers 2
    sget-boolean v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->m:Z
    return v0
.end method

.method public getPublicKey(Landroid/content/Context;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/content/pm/PackageManager$NameNotFoundException;
    }
  .end annotation
  .registers 4
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->i:Ljava/lang/String;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
    sget-object p1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->i:Ljava/lang/String;
    return-object p1
  :L0
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object p1
    const/16 v1, 128
    invoke-virtual { p1, v0, v1 }, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    move-result-object p1
    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;
    const-string v0, "com.baidu.lbsapi.API_KEY"
    invoke-virtual { p1, v0 }, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public setAndroidId(Ljava/lang/String;)V
  .registers 3
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    if-eqz v0, :L1
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
    sput-object p1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->o:Ljava/lang/String;
  :L1
    return-void
.end method

.method public setKey(Ljava/lang/String;)V
  .registers 3
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    if-eqz v0, :L1
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
    sput-object p1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->i:Ljava/lang/String;
  :L1
    return-void
.end method

.method public setMCode(Ljava/lang/String;)V
  .registers 2
    sput-object p1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->k:Ljava/lang/String;
    return-void
.end method

.method public setMCodes([Ljava/lang/String;)V
  .registers 2
    sput-object p1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->l:[Ljava/lang/String;
    return-void
.end method

.method public setPackageName(Ljava/lang/String;)V
  .registers 2
    sput-object p1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->j:Ljava/lang/String;
    return-void
.end method

.method public setPrivacyMode(Z)V
  .registers 6
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a:Landroid/content/Context;
    if-nez v0, :L0
    return-void
  :L0
    const-string v1, "Map_Privacy"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v3, "privacyMode"
    if-eqz p1, :L2
    invoke-interface { v1, v3, p1 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    invoke-interface { v1 }, Landroid/content/SharedPreferences$Editor;->apply()V
  :L1
    sput-boolean p1, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->m:Z
    return-void
  :L2
    invoke-interface { v0, v3, v2 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result p1
    goto :L1
.end method
