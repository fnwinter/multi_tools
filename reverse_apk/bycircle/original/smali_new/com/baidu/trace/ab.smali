.class public Lcom/baidu/trace/ab;
.super Ljava/lang/Object;
.implements Lcom/baidu/trace/b/i;

.field protected static a:Ljava/lang/String; = ""

.field protected static b:J = 0L

.field protected static c:Ljava/lang/String; = ""

.field protected static d:Ljava/lang/String; = ""

.field protected static e:Ljava/lang/String; = ""

.field protected static f:Ljava/lang/String; = ""

.field protected static g:Ljava/lang/String; = ""

.field protected static h:Ljava/lang/String; = ""

.field protected static i:Ljava/lang/String; = ""

.field protected static j:Ljava/lang/String; = ""

.field protected static k:Ljava/lang/String; = ""

.field protected static l:Ljava/lang/String; = ""

.field protected static m:Ljava/lang/String; = ""

.field protected static n:B = 0t

.field protected static o:B = 0t

.field protected static p:B = 15t

.field protected static q:B = 30t

.field protected static r:B = 0t

.field protected static s:B = 1t

.field protected static t:B = 0t

.field protected static u:B = 0t

.field protected static v:B = 0t

.field protected static w:B = 5t

.field public static x:B

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method protected static a(Landroid/content/Context;)V
  .registers 1
    invoke-static { p0 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->getInstance(Landroid/content/Context;)Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->getCUID()Ljava/lang/String;
    move-result-object p0
    sput-object p0, Lcom/baidu/trace/ab;->k:Ljava/lang/String;
    invoke-static { }, Lcom/baidu/trace/b/g;->c()Ljava/lang/String;
    move-result-object p0
    sput-object p0, Lcom/baidu/trace/ab;->j:Ljava/lang/String;
    sget-object p0, Lcom/baidu/trace/b/h;->c:Ljava/lang/String;
    sput-object p0, Lcom/baidu/trace/ab;->f:Ljava/lang/String;
    const-string p0, "3.2.2"
    sput-object p0, Lcom/baidu/trace/ab;->g:Ljava/lang/String;
    sget-object p0, Lcom/baidu/trace/b/h;->a:Ljava/lang/String;
    sput-object p0, Lcom/baidu/trace/ab;->l:Ljava/lang/String;
    sget-object p0, Lcom/baidu/trace/b/h;->b:Ljava/lang/String;
    sput-object p0, Lcom/baidu/trace/ab;->m:Ljava/lang/String;
    return-void
.end method

.method public final a()V
  .registers 1
    return-void
.end method

.method public final a(Lorg/json/JSONObject;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L3
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 5
    const/4 v0, 0
    sput v0, Lcom/baidu/trace/bi;->b:I
    new-instance v1, Lcom/baidu/trace/ae;
    invoke-direct { v1 }, Lcom/baidu/trace/ae;-><init>()V
  :L0
    const-string v2, "operat_result"
    invoke-virtual { p1, v2 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v2
    int-to-byte v2, v2
    iput-byte v2, v1, Lcom/baidu/trace/ae;->a:B
    const-string v2, "is_activated"
    invoke-virtual { p1, v2 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v2
    int-to-byte v2, v2
    iput-byte v2, v1, Lcom/baidu/trace/ae;->i:B
    const-string v2, "heartbeat_period"
    invoke-virtual { p1, v2 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v2
    int-to-byte v2, v2
    iput-byte v2, v1, Lcom/baidu/trace/ae;->b:B
    const-string v2, "packed_data_transmit_period"
    invoke-virtual { p1, v2 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v2
    int-to-byte v2, v2
    iput-byte v2, v1, Lcom/baidu/trace/ae;->c:B
    const-string v2, "packed_data_capacity"
    invoke-virtual { p1, v2 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v2
    int-to-byte v2, v2
    iput-byte v2, v1, Lcom/baidu/trace/ae;->d:B
    const-string v2, "packed_data_need_response"
    invoke-virtual { p1, v2 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v2
    int-to-byte v2, v2
    iput-byte v2, v1, Lcom/baidu/trace/ae;->e:B
    const-string v2, "module_switch"
    invoke-virtual { p1, v2 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v2
    int-to-byte v2, v2
    iput-byte v2, v1, Lcom/baidu/trace/ae;->f:B
    const-string v2, "sensor_wakeup_threshold"
    invoke-virtual { p1, v2 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v2
    int-to-byte v2, v2
    iput-byte v2, v1, Lcom/baidu/trace/ae;->g:B
    const-string/jumbo v2, "volume_size"
    invoke-virtual { p1, v2 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v2
    int-to-byte v2, v2
    iput-byte v2, v1, Lcom/baidu/trace/ae;->h:B
    const-string v2, "location_info_sample_period"
    invoke-virtual { p1, v2 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v2
    int-to-byte v2, v2
    iput-byte v2, v1, Lcom/baidu/trace/ae;->j:B
    const-string v2, "ext_info_wifi_counts"
    invoke-virtual { p1, v2 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result p1
    int-to-byte p1, p1
    iput-byte p1, v1, Lcom/baidu/trace/ae;->k:B
  :L1
    invoke-static { }, Lcom/baidu/trace/bm;->a()Lcom/baidu/trace/bm;
    move-result-object p1
    invoke-virtual { p1, v1 }, Lcom/baidu/trace/bm;->a(Lcom/baidu/trace/ae;)V
    return-void
  :L2
    move-exception p1
    goto :L5
  :L3
    iput-byte v0, v1, Lcom/baidu/trace/ae;->a:B
    const/16 p1, 15
    iput-byte p1, v1, Lcom/baidu/trace/ae;->b:B
    const/16 p1, 31
    iput-byte p1, v1, Lcom/baidu/trace/ae;->f:B
    const/16 p1, 96
    iput-byte p1, v1, Lcom/baidu/trace/ae;->d:B
    const/4 p1, 1
    iput-byte p1, v1, Lcom/baidu/trace/ae;->e:B
    const/16 p1, 30
    iput-byte p1, v1, Lcom/baidu/trace/ae;->c:B
    const/4 p1, 5
    iput-byte p1, v1, Lcom/baidu/trace/ae;->j:B
    iput-byte p1, v1, Lcom/baidu/trace/ae;->g:B
    const/16 p1, 50
    iput-byte p1, v1, Lcom/baidu/trace/ae;->h:B
    const/16 p1, 16
    iput-byte p1, v1, Lcom/baidu/trace/ae;->k:B
  :L4
    goto :L1
  :L5
    invoke-static { }, Lcom/baidu/trace/bm;->a()Lcom/baidu/trace/bm;
    move-result-object v0
    invoke-virtual { v0, v1 }, Lcom/baidu/trace/bm;->a(Lcom/baidu/trace/ae;)V
    throw p1
.end method
