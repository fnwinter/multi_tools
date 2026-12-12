.class public Lcom/baidu/trace/Trace;
.super Ljava/lang/Object;

.field protected static a:I = 5

.field protected static b:I = 30

.field protected static c:I = 0

.field protected static d:I = 600000

.field protected static e:Ljava/lang/String; = ""

.field private f:J

.field private g:Ljava/lang/String;

.field private h:Z

.field private i:Landroid/app/Notification;

.field private j:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>()V
  .registers 3
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const-wide/16 v0, 0
    iput-wide v0, p0, Lcom/baidu/trace/Trace;->f:J
    const-string v0, ""
    iput-object v0, p0, Lcom/baidu/trace/Trace;->g:Ljava/lang/String;
    const/4 v1, 0
    iput-boolean v1, p0, Lcom/baidu/trace/Trace;->h:Z
    const/4 v1, 0
    iput-object v1, p0, Lcom/baidu/trace/Trace;->i:Landroid/app/Notification;
    iput-object v0, p0, Lcom/baidu/trace/Trace;->j:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(JLjava/lang/String;)V
  .registers 6
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const-string v0, ""
    iput-object v0, p0, Lcom/baidu/trace/Trace;->g:Ljava/lang/String;
    const/4 v1, 0
    iput-boolean v1, p0, Lcom/baidu/trace/Trace;->h:Z
    const/4 v1, 0
    iput-object v1, p0, Lcom/baidu/trace/Trace;->i:Landroid/app/Notification;
    iput-object v0, p0, Lcom/baidu/trace/Trace;->j:Ljava/lang/String;
    iput-wide p1, p0, Lcom/baidu/trace/Trace;->f:J
    invoke-virtual { p0, p3 }, Lcom/baidu/trace/Trace;->setEntityName(Ljava/lang/String;)V
    return-void
.end method

.method public constructor <init>(JLjava/lang/String;Z)V
  .registers 7
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const-string v0, ""
    iput-object v0, p0, Lcom/baidu/trace/Trace;->g:Ljava/lang/String;
    const/4 v1, 0
    iput-object v1, p0, Lcom/baidu/trace/Trace;->i:Landroid/app/Notification;
    iput-object v0, p0, Lcom/baidu/trace/Trace;->j:Ljava/lang/String;
    iput-wide p1, p0, Lcom/baidu/trace/Trace;->f:J
    iput-boolean p4, p0, Lcom/baidu/trace/Trace;->h:Z
    invoke-virtual { p0, p3 }, Lcom/baidu/trace/Trace;->setEntityName(Ljava/lang/String;)V
    return-void
.end method

.method public constructor <init>(JLjava/lang/String;ZLandroid/app/Notification;)V
  .registers 7
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const-string v0, ""
    iput-object v0, p0, Lcom/baidu/trace/Trace;->j:Ljava/lang/String;
    iput-wide p1, p0, Lcom/baidu/trace/Trace;->f:J
    iput-object p3, p0, Lcom/baidu/trace/Trace;->g:Ljava/lang/String;
    iput-boolean p4, p0, Lcom/baidu/trace/Trace;->h:Z
    iput-object p5, p0, Lcom/baidu/trace/Trace;->i:Landroid/app/Notification;
    return-void
.end method

.method protected static a(I)Z
  .registers 2
    const/16 v0, 50
    if-ge p0, v0, :L0
    const/4 p0, 0
    return p0
  :L0
    sput p0, Lcom/baidu/trace/Trace;->c:I
    const/4 p0, 1
    return p0
.end method

.method protected static a(II)Z
  .registers 4
    if-lez p0, :L1
    const/16 v0, 300
    if-gt p0, v0, :L1
    if-lt p1, p0, :L1
    const/4 v1, 2
    if-lt p1, v1, :L1
    if-gt p1, v0, :L1
    rem-int v0, p1, p0
    if-eqz v0, :L0
    goto :L1
  :L0
    sput p0, Lcom/baidu/trace/Trace;->a:I
    sput p1, Lcom/baidu/trace/Trace;->b:I
    const/4 p0, 1
    return p0
  :L1
    const/4 p0, 0
    return p0
.end method

.method protected static b(I)Z
  .registers 1
    if-gtz p0, :L0
    const/4 p0, 0
    return p0
  :L0
    sput p0, Lcom/baidu/trace/Trace;->d:I
    const/4 p0, 1
    return p0
.end method

.method public getDynamicAK()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/Trace;->j:Ljava/lang/String;
    return-object v0
.end method

.method public getEntityName()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/Trace;->g:Ljava/lang/String;
    return-object v0
.end method

.method public getNotification()Landroid/app/Notification;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/Trace;->i:Landroid/app/Notification;
    return-object v0
.end method

.method public getServiceId()J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/Trace;->f:J
    return-wide v0
.end method

.method public isNeedObjectStorage()Z
  .registers 2
    iget-boolean v0, p0, Lcom/baidu/trace/Trace;->h:Z
    return v0
.end method

.method public setDynamicAK(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/Trace;->j:Ljava/lang/String;
    return-void
.end method

.method public setEntityName(Ljava/lang/String;)V
  .registers 3
    iput-object p1, p0, Lcom/baidu/trace/Trace;->g:Ljava/lang/String;
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
    sput-object p1, Lcom/baidu/trace/Trace;->e:Ljava/lang/String;
  :L0
    return-void
.end method

.method public setNeedObjectStorage(Z)V
  .registers 2
    iput-boolean p1, p0, Lcom/baidu/trace/Trace;->h:Z
    return-void
.end method

.method public setNotification(Landroid/app/Notification;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/Trace;->i:Landroid/app/Notification;
    return-void
.end method

.method public setServiceId(J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/Trace;->f:J
    return-void
.end method
