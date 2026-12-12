.class public final Lcom/baidu/trace/bm;
.super Ljava/lang/Object;

.field private final static b:Lcom/baidu/trace/bm;

.field private a:Landroid/os/Handler;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/baidu/trace/bm;
    invoke-direct { v0 }, Lcom/baidu/trace/bm;-><init>()V
    sput-object v0, Lcom/baidu/trace/bm;->b:Lcom/baidu/trace/bm;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method protected static a()Lcom/baidu/trace/bm;
  .registers 1
    sget-object v0, Lcom/baidu/trace/bm;->b:Lcom/baidu/trace/bm;
    return-object v0
.end method

.method protected static a(Lcom/baidu/trace/av;)V
  .registers 2
    invoke-static { }, Lcom/baidu/trace/b/g;->a()I
    move-result v0
    sput v0, Lcom/baidu/trace/b/g;->d:I
    iget v0, p0, Lcom/baidu/trace/av;->a:I
    iget p0, p0, Lcom/baidu/trace/av;->b:I
    invoke-static { v0, p0 }, Lcom/baidu/trace/bf;->a(II)V
    return-void
.end method

.method protected final a(I)V
  .registers 4
    iget-object v0, p0, Lcom/baidu/trace/bm;->a:Landroid/os/Handler;
    if-nez v0, :L0
    return-void
  :L0
    const/16 v1, 32
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object v0
    iput p1, v0, Landroid/os/Message;->arg1:I
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
    return-void
.end method

.method protected final a(Landroid/os/Handler;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/bm;->a:Landroid/os/Handler;
    return-void
.end method

.method protected final a(Lcom/baidu/trace/a;)V
  .registers 3
    invoke-static { }, Lcom/baidu/trace/b/g;->a()I
    move-result v0
    sput v0, Lcom/baidu/trace/b/g;->d:I
    iget-byte p1, p1, Lcom/baidu/trace/a;->a:B
    sput-byte p1, Lcom/baidu/trace/b;->a:B
    iget-object p1, p0, Lcom/baidu/trace/bm;->a:Landroid/os/Handler;
    if-eqz p1, :L0
    const/16 v0, 141
    invoke-virtual { p1, v0 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object p1
    iput v0, p1, Landroid/os/Message;->arg1:I
    invoke-virtual { p1 }, Landroid/os/Message;->sendToTarget()V
  :L0
    return-void
.end method

.method protected final a(Lcom/baidu/trace/ae;)V
  .registers 6
    iget-byte v0, p1, Lcom/baidu/trace/ae;->a:B
    sput-byte v0, Lcom/baidu/trace/ab;->n:B
    iget-byte v0, p1, Lcom/baidu/trace/ae;->i:B
    sput-byte v0, Lcom/baidu/trace/ab;->o:B
    iget-byte v0, p1, Lcom/baidu/trace/ae;->j:B
    sput-byte v0, Lcom/baidu/trace/ab;->w:B
    iget-byte v0, p1, Lcom/baidu/trace/ae;->c:B
    sput-byte v0, Lcom/baidu/trace/ab;->q:B
    iget-byte v0, p1, Lcom/baidu/trace/ae;->k:B
    sput-byte v0, Lcom/baidu/trace/ab;->x:B
    iget-byte v0, p1, Lcom/baidu/trace/ae;->k:B
    sput v0, Lcom/baidu/trace/aa;->a:I
    sget v0, Lcom/baidu/trace/Trace;->a:I
    const/4 v1, 5
    if-ne v0, v1, :L0
    sget-byte v0, Lcom/baidu/trace/ab;->w:B
    sget v2, Lcom/baidu/trace/az;->c:I
    if-le v0, v2, :L0
    sget-byte v0, Lcom/baidu/trace/ab;->w:B
    mul-int/lit16 v0, v0, 1000
    sput v0, Lcom/baidu/trace/az;->b:I
  :L0
    sget v0, Lcom/baidu/trace/Trace;->b:I
    const/16 v2, 30
    if-ne v0, v2, :L1
    sget-byte v0, Lcom/baidu/trace/ab;->q:B
    mul-int/lit16 v0, v0, 1000
    sget v3, Lcom/baidu/trace/az;->b:I
    if-lt v0, v3, :L1
    sget-byte v0, Lcom/baidu/trace/ab;->q:B
    mul-int/lit16 v0, v0, 1000
    sput v0, Lcom/baidu/trace/bn;->i:I
  :L1
    iget-byte v0, p1, Lcom/baidu/trace/ae;->b:B
    if-lt v0, v1, :L2
    iget-byte v0, p1, Lcom/baidu/trace/ae;->b:B
    sput-byte v0, Lcom/baidu/trace/ab;->p:B
  :L2
    iget-byte v0, p1, Lcom/baidu/trace/ae;->d:B
    sput-byte v0, Lcom/baidu/trace/ab;->r:B
    iget-byte v0, p1, Lcom/baidu/trace/ae;->e:B
    sput-byte v0, Lcom/baidu/trace/ab;->s:B
    iget-byte v0, p1, Lcom/baidu/trace/ae;->f:B
    sput-byte v0, Lcom/baidu/trace/ab;->t:B
    iget-byte v0, p1, Lcom/baidu/trace/ae;->g:B
    sput-byte v0, Lcom/baidu/trace/ab;->u:B
    iget-byte p1, p1, Lcom/baidu/trace/ae;->h:B
    sput-byte p1, Lcom/baidu/trace/ab;->v:B
    invoke-static { }, Lcom/baidu/trace/b/g;->a()I
    move-result p1
    sput p1, Lcom/baidu/trace/b/g;->d:I
    const/4 p1, 1
    sget-byte v0, Lcom/baidu/trace/ab;->n:B
    if-ne p1, v0, :L4
    iget-object p1, p0, Lcom/baidu/trace/bm;->a:Landroid/os/Handler;
    if-eqz p1, :L6
    const/16 v0, 29
    invoke-virtual { p1, v0 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object p1
  :L3
    invoke-virtual { p1 }, Landroid/os/Message;->sendToTarget()V
    return-void
  :L4
    const/4 p1, 2
    sget-byte v0, Lcom/baidu/trace/ab;->n:B
    if-ne p1, v0, :L5
    iget-object p1, p0, Lcom/baidu/trace/bm;->a:Landroid/os/Handler;
    if-eqz p1, :L6
    invoke-virtual { p1, v2 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object p1
    const/16 v0, 1242
    iput v0, p1, Landroid/os/Message;->arg1:I
    goto :L3
  :L5
    iget-object p1, p0, Lcom/baidu/trace/bm;->a:Landroid/os/Handler;
    if-eqz p1, :L6
    invoke-virtual { p1, v2 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object p1
    const/16 v0, 1241
    iput v0, p1, Landroid/os/Message;->arg1:I
    invoke-virtual { p1 }, Landroid/os/Message;->sendToTarget()V
  :L6
    return-void
.end method

.method protected final a(Lcom/baidu/trace/bl;J)V
  .registers 10
    invoke-static { }, Lcom/baidu/trace/b/g;->a()I
    move-result v0
    sput v0, Lcom/baidu/trace/b/g;->d:I
    iget-object v0, p1, Lcom/baidu/trace/bl;->a:Ljava/lang/String;
    invoke-static { v0 }, Lcom/baidu/trace/b/f;->a(Ljava/lang/String;)[B
    move-result-object v0
    const/4 v1, 0
    move v2, v1
    move v3, v2
  :L0
    sget-object v4, Lcom/baidu/trace/bh;->c:[B
    array-length v4, v4
    if-ge v2, v4, :L1
    array-length v4, v0
    if-ge v2, v4, :L1
    sget-object v4, Lcom/baidu/trace/bh;->c:[B
    aget-byte v5, v0, v2
    aput-byte v5, v4, v2
    add-int/lit8 v3, v3, 1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
    sget-object v0, Lcom/baidu/trace/bh;->c:[B
    array-length v0, v0
    if-ge v3, v0, :L2
    sget-object v0, Lcom/baidu/trace/bh;->c:[B
    aput-byte v1, v0, v3
    add-int/lit8 v3, v3, 1
    goto :L1
  :L2
    iget-byte v0, p1, Lcom/baidu/trace/bl;->c:B
    sput-byte v0, Lcom/baidu/trace/bh;->d:B
    iget-object v0, p1, Lcom/baidu/trace/bl;->d:Ljava/lang/String;
    sput-object v0, Lcom/baidu/trace/bh;->e:Ljava/lang/String;
    iget p1, p1, Lcom/baidu/trace/bl;->b:I
    sput p1, Lcom/baidu/trace/bh;->b:I
    const/4 p1, 1
    sput-byte p1, Lcom/baidu/trace/bh;->a:B
    sget-byte v0, Lcom/baidu/trace/bh;->d:B
    if-ne v0, p1, :L3
    sget-object p1, Lcom/baidu/trace/bh;->e:Ljava/lang/String;
    invoke-static { p1 }, Lcom/baidu/trace/t;->a(Ljava/lang/String;)V
    const/4 p1, 0
    sput-object p1, Lcom/baidu/trace/bh;->e:Ljava/lang/String;
  :L3
    iget-object p1, p0, Lcom/baidu/trace/bm;->a:Landroid/os/Handler;
    if-eqz p1, :L4
    const/16 v0, 161
    invoke-virtual { p1, v0 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object p1
    new-instance v0, Landroid/os/Bundle;
    invoke-direct { v0 }, Landroid/os/Bundle;-><init>()V
    const-string v1, "ak"
    sget-object v2, Lcom/baidu/trace/bh;->c:[B
    invoke-virtual { v0, v1, v2 }, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V
    const-string v1, "pushId"
    sget v2, Lcom/baidu/trace/bh;->b:I
    invoke-virtual { v0, v1, v2 }, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    const-string v1, "timeStamp"
    invoke-virtual { v0, v1, p2, p3 }, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V
    const-string p2, "infoType"
    sget-byte p3, Lcom/baidu/trace/bh;->d:B
    invoke-virtual { v0, p2, p3 }, Landroid/os/Bundle;->putByte(Ljava/lang/String;B)V
    const-string p2, "infoContent"
    sget-object p3, Lcom/baidu/trace/bh;->e:Ljava/lang/String;
    invoke-virtual { v0, p2, p3 }, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Landroid/os/Message;->setData(Landroid/os/Bundle;)V
    invoke-virtual { p1 }, Landroid/os/Message;->sendToTarget()V
  :L4
    return-void
.end method

.method protected final a(Lcom/baidu/trace/t;)V
  .registers 4
    invoke-static { }, Lcom/baidu/trace/b/g;->a()I
    move-result v0
    sput v0, Lcom/baidu/trace/b/g;->d:I
    iget-object v0, p0, Lcom/baidu/trace/bm;->a:Landroid/os/Handler;
    if-eqz v0, :L3
    const/4 v0, 1
    iget-byte v1, p1, Lcom/baidu/trace/t;->a:B
    if-ne v0, v1, :L1
    iget-object p1, p0, Lcom/baidu/trace/bm;->a:Landroid/os/Handler;
    const/16 v0, 28
    invoke-virtual { p1, v0 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object p1
  :L0
    invoke-virtual { p1 }, Landroid/os/Message;->sendToTarget()V
    return-void
  :L1
    const/4 v0, 2
    iget-byte p1, p1, Lcom/baidu/trace/t;->a:B
    const/16 v1, 30
    if-ne v0, p1, :L2
    iget-object p1, p0, Lcom/baidu/trace/bm;->a:Landroid/os/Handler;
    invoke-virtual { p1, v1 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object p1
    const/16 v0, 1242
    iput v0, p1, Landroid/os/Message;->arg1:I
    goto :L0
  :L2
    iget-object p1, p0, Lcom/baidu/trace/bm;->a:Landroid/os/Handler;
    invoke-virtual { p1, v1 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object p1
    const/16 v0, 1241
    iput v0, p1, Landroid/os/Message;->arg1:I
    invoke-virtual { p1 }, Landroid/os/Message;->sendToTarget()V
  :L3
    return-void
.end method

.method protected final b()Z
  .registers 3
    iget-object v0, p0, Lcom/baidu/trace/bm;->a:Landroid/os/Handler;
    if-nez v0, :L0
    const/4 v0, 0
    return v0
  :L0
    invoke-static { }, Lcom/baidu/trace/h;->b()V
    iget-object v0, p0, Lcom/baidu/trace/bm;->a:Landroid/os/Handler;
    const/16 v1, 31
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
    const/4 v0, 1
    return v0
.end method
