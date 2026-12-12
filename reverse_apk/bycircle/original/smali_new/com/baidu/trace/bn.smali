.class public final Lcom/baidu/trace/bn;
.super Ljava/lang/Thread;

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/trace/bn$b;,
    Lcom/baidu/trace/bn$a;
  }
.end annotation

.field protected static b:I = 0

.field protected static c:Ljava/util/Deque;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Deque<",
      "Lcom/baidu/trace/az$a;",
      ">;"
    }
  .end annotation
.end field

.field protected static d:Z = false

.field protected static f:I = 0

.field protected static g:Z = false

.field protected static h:Z = false

.field protected static i:I = 30000

.field private static n:Landroid/os/Handler;

.field private static q:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private static r:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/util/Queue<",
      "Lcom/baidu/trace/az$a;",
      ">;>;"
    }
  .end annotation
.end field

.field protected a:Lcom/baidu/trace/az;

.field protected e:Z

.field private j:Landroid/content/Context;

.field private k:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/baidu/trace/LBSTraceService;",
      ">;"
    }
  .end annotation
.end field

.field private l:Lcom/baidu/trace/bn$a;

.field private m:Lcom/baidu/trace/bn$b;

.field private o:I

.field private p:J

.field private s:Z

.field private t:Z

.field private u:J

.field private v:J

.field private w:J

.method static bridge synthetic \u002d$$Nest$fgetj(Lcom/baidu/trace/bn;)Landroid/content/Context;
  .registers 1
    iget-object p0, p0, Lcom/baidu/trace/bn;->j:Landroid/content/Context;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetl(Lcom/baidu/trace/bn;)Lcom/baidu/trace/bn$a;
  .registers 1
    iget-object p0, p0, Lcom/baidu/trace/bn;->l:Lcom/baidu/trace/bn$a;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgeto(Lcom/baidu/trace/bn;)I
  .registers 1
    iget p0, p0, Lcom/baidu/trace/bn;->o:I
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetp(Lcom/baidu/trace/bn;)J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/bn;->p:J
    return-wide v0
.end method

.method static bridge synthetic \u002d$$Nest$fgets(Lcom/baidu/trace/bn;)Z
  .registers 1
    iget-boolean p0, p0, Lcom/baidu/trace/bn;->s:Z
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$fgett(Lcom/baidu/trace/bn;)Z
  .registers 1
    iget-boolean p0, p0, Lcom/baidu/trace/bn;->t:Z
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetu(Lcom/baidu/trace/bn;)J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/bn;->u:J
    return-wide v0
.end method

.method static bridge synthetic \u002d$$Nest$fgetv(Lcom/baidu/trace/bn;)J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/bn;->v:J
    return-wide v0
.end method

.method static bridge synthetic \u002d$$Nest$fgetw(Lcom/baidu/trace/bn;)J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/bn;->w:J
    return-wide v0
.end method

.method static bridge synthetic \u002d$$Nest$fputo(Lcom/baidu/trace/bn;I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/bn;->o:I
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$fputp(Lcom/baidu/trace/bn;J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/bn;->p:J
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$fputu(Lcom/baidu/trace/bn;J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/bn;->u:J
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$fputv(Lcom/baidu/trace/bn;J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/bn;->v:J
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$fputw(Lcom/baidu/trace/bn;J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/bn;->w:J
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$sfgetn()Landroid/os/Handler;
  .registers 1
    sget-object v0, Lcom/baidu/trace/bn;->n:Landroid/os/Handler;
    return-object v0
.end method

.method static bridge synthetic \u002d$$Nest$smf()V
  .registers 0
    invoke-static { }, Lcom/baidu/trace/bn;->f()V
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$smg()Z
  .registers 1
    invoke-static { }, Lcom/baidu/trace/bn;->g()Z
    move-result v0
    return v0
.end method

.method static constructor <clinit>()V
  .registers 1
    sget v0, Lcom/baidu/trace/az;->b:I
    sput v0, Lcom/baidu/trace/bn;->b:I
    return-void
.end method

.method public constructor <init>(Lcom/baidu/trace/LBSTraceService;)V
  .registers 6
    invoke-direct { p0 }, Ljava/lang/Thread;-><init>()V
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/bn;->j:Landroid/content/Context;
    iput-object v0, p0, Lcom/baidu/trace/bn;->k:Ljava/lang/ref/WeakReference;
    iput-object v0, p0, Lcom/baidu/trace/bn;->l:Lcom/baidu/trace/bn$a;
    iput-object v0, p0, Lcom/baidu/trace/bn;->m:Lcom/baidu/trace/bn$b;
    const/4 v1, 0
    iput v1, p0, Lcom/baidu/trace/bn;->o:I
    const-wide/16 v2, 0
    iput-wide v2, p0, Lcom/baidu/trace/bn;->p:J
    iput-object v0, p0, Lcom/baidu/trace/bn;->a:Lcom/baidu/trace/az;
    iput-boolean v1, p0, Lcom/baidu/trace/bn;->s:Z
    iput-boolean v1, p0, Lcom/baidu/trace/bn;->t:Z
    iput-boolean v1, p0, Lcom/baidu/trace/bn;->e:Z
    iput-wide v2, p0, Lcom/baidu/trace/bn;->u:J
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v1
    iput-wide v1, p0, Lcom/baidu/trace/bn;->v:J
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v1
    iput-wide v1, p0, Lcom/baidu/trace/bn;->w:J
    new-instance v1, Ljava/lang/ref/WeakReference;
    invoke-direct { v1, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v1, p0, Lcom/baidu/trace/bn;->k:Ljava/lang/ref/WeakReference;
    invoke-virtual { v1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/baidu/trace/LBSTraceService;
    invoke-virtual { p1 }, Lcom/baidu/trace/LBSTraceService;->getTraceHandler()Lcom/baidu/trace/LBSTraceService$a;
    move-result-object p1
    sput-object p1, Lcom/baidu/trace/bn;->n:Landroid/os/Handler;
    iget-object p1, p0, Lcom/baidu/trace/bn;->k:Ljava/lang/ref/WeakReference;
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/baidu/trace/LBSTraceService;
    invoke-virtual { p1 }, Lcom/baidu/trace/LBSTraceService;->getServiceContext()Landroid/content/Context;
    move-result-object p1
    iput-object p1, p0, Lcom/baidu/trace/bn;->j:Landroid/content/Context;
    new-instance p1, Lcom/baidu/trace/az;
    iget-object v1, p0, Lcom/baidu/trace/bn;->k:Ljava/lang/ref/WeakReference;
    sget-object v2, Lcom/baidu/trace/bn;->n:Landroid/os/Handler;
    invoke-direct { p1, v1, v2 }, Lcom/baidu/trace/az;-><init>(Ljava/lang/ref/WeakReference;Landroid/os/Handler;)V
    iput-object p1, p0, Lcom/baidu/trace/bn;->a:Lcom/baidu/trace/az;
    new-instance p1, Lcom/baidu/trace/bn$b;
    invoke-direct { p1, p0, v0 }, Lcom/baidu/trace/bn$b;-><init>(Lcom/baidu/trace/bn;Lcom/baidu/trace/bn-IA;)V
    iput-object p1, p0, Lcom/baidu/trace/bn;->m:Lcom/baidu/trace/bn$b;
    new-instance p1, Ljava/util/LinkedHashMap;
    invoke-direct { p1 }, Ljava/util/LinkedHashMap;-><init>()V
    sput-object p1, Lcom/baidu/trace/bn;->q:Ljava/util/Map;
    new-instance p1, Ljava/util/LinkedHashMap;
    invoke-direct { p1 }, Ljava/util/LinkedHashMap;-><init>()V
    sput-object p1, Lcom/baidu/trace/bn;->r:Ljava/util/Map;
    new-instance p1, Ljava/util/LinkedList;
    invoke-direct { p1 }, Ljava/util/LinkedList;-><init>()V
    sput-object p1, Lcom/baidu/trace/bn;->c:Ljava/util/Deque;
    return-void
.end method

.method protected static a(I)V
  .registers 3
    sget-object v0, Lcom/baidu/trace/bn;->r:Ljava/util/Map;
    invoke-static { p0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    sget-object v0, Lcom/baidu/trace/bn;->q:Ljava/util/Map;
    invoke-static { p0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p0
    invoke-interface { v0, p0 }, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method protected static a(II)V
  .registers 5
    sget-object v0, Lcom/baidu/trace/bn;->n:Landroid/os/Handler;
    if-nez v0, :L0
    return-void
  :L0
    new-instance v0, Landroid/os/Bundle;
    invoke-direct { v0 }, Landroid/os/Bundle;-><init>()V
    sget-object v1, Lcom/baidu/trace/bn;->n:Landroid/os/Handler;
    if-gtz p0, :L1
    const/16 v2, 192
    goto :L2
  :L1
    const/16 v2, 191
  :L2
    invoke-virtual { v1, v2 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object v1
    iput v2, v1, Landroid/os/Message;->arg1:I
    const-string v2, "length"
    invoke-virtual { v0, v2, p1 }, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    const-string/jumbo p1, "time"
    invoke-virtual { v0, p1, p0 }, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    invoke-virtual { v1, v0 }, Landroid/os/Message;->setData(Landroid/os/Bundle;)V
    invoke-virtual { v1 }, Landroid/os/Message;->sendToTarget()V
    return-void
.end method

.method protected static a(ILjava/util/Queue;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/util/Queue<",
      "Lcom/baidu/trace/az$a;",
      ">;)V"
    }
  .end annotation
  .registers 4
    sget-object v0, Lcom/baidu/trace/bn;->r:Ljava/util/Map;
    invoke-static { p0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface { v0, v1, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    sget-object p1, Lcom/baidu/trace/bn;->q:Ljava/util/Map;
    invoke-static { p0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p0
    invoke-static { }, Lcom/baidu/trace/b/g;->a()I
    move-result v0
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-interface { p1, p0, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method protected static a(Landroid/os/Handler;)V
  .registers 3
    sget v0, Lcom/baidu/trace/b/g;->d:I
    if-lez v0, :L0
    sget-byte v0, Lcom/baidu/trace/ab;->s:B
    const/4 v1, 1
    if-ne v0, v1, :L0
    invoke-static { }, Lcom/baidu/trace/b/g;->a()I
    move-result v0
    sget v1, Lcom/baidu/trace/b/g;->d:I
    sub-int/2addr v0, v1
    const/16 v1, 60
    if-le v0, v1, :L0
    if-eqz p0, :L0
    const/4 v0, 4
    invoke-virtual { p0, v0 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/os/Message;->sendToTarget()V
  :L0
    return-void
.end method

.method protected static a(Z)V
  .catch Ljava/lang/Exception; { :L6 .. :L7 } :L1
  .registers 8
    sget-object v0, Lcom/baidu/trace/bn;->r:Ljava/util/Map;
    if-eqz v0, :L8
    invoke-interface { v0 }, Ljava/util/Map;->size()I
    move-result v0
    if-nez v0, :L0
    goto :L8
  :L0
    sget-object v0, Lcom/baidu/trace/bn;->r:Ljava/util/Map;
    invoke-interface { v0 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L8
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map$Entry;
    if-nez v1, :L2
    goto :L1
  :L2
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/Queue;
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Integer;
    if-eqz v2, :L1
    if-nez v1, :L3
    goto :L1
  :L3
    sget-object v3, Lcom/baidu/trace/bn;->q:Ljava/util/Map;
    invoke-interface { v3, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Integer;
    if-nez v3, :L4
    goto :L1
  :L4
    invoke-static { }, Lcom/baidu/trace/b/g;->a()I
    move-result v4
    if-eqz p0, :L5
    invoke-virtual { v3 }, Ljava/lang/Integer;->intValue()I
    move-result v3
    sub-int/2addr v4, v3
    int-to-long v3, v4
    sget-wide v5, Lcom/baidu/trace/bf;->b:J
    cmp-long v3, v3, v5
    if-gez v3, :L5
    invoke-interface { v2 }, Ljava/util/Queue;->clear()V
    return-void
  :L5
    invoke-interface { v2 }, Ljava/util/Queue;->size()I
    move-result v3
    if-lez v3, :L6
    invoke-interface { v2 }, Ljava/util/Queue;->poll()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/baidu/trace/az$a;
    sget-object v4, Lcom/baidu/trace/bf;->a:Ljava/util/Deque;
    invoke-interface { v4, v3 }, Ljava/util/Deque;->offerLast(Ljava/lang/Object;)Z
    goto :L5
  :L6
    sget-object v2, Lcom/baidu/trace/bn;->q:Ljava/util/Map;
    invoke-interface { v2, v1 }, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    invoke-interface { v0 }, Ljava/util/Iterator;->remove()V
  :L7
    goto :L1
  :L8
    return-void
.end method

.method protected static b()V
  .registers 2
    sget-object v0, Lcom/baidu/trace/bn;->q:Ljava/util/Map;
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-interface { v0 }, Ljava/util/Map;->clear()V
    sput-object v1, Lcom/baidu/trace/bn;->q:Ljava/util/Map;
  :L0
    sget-object v0, Lcom/baidu/trace/bn;->r:Ljava/util/Map;
    if-eqz v0, :L1
    invoke-interface { v0 }, Ljava/util/Map;->clear()V
    sput-object v1, Lcom/baidu/trace/bn;->r:Ljava/util/Map;
  :L1
    sget-object v0, Lcom/baidu/trace/bn;->c:Ljava/util/Deque;
    if-eqz v0, :L2
    invoke-interface { v0 }, Ljava/util/Deque;->clear()V
    sput-object v1, Lcom/baidu/trace/bn;->c:Ljava/util/Deque;
  :L2
    return-void
.end method

.method protected static d()V
  .registers 4
    sget v0, Lcom/baidu/trace/bn;->i:I
    sget v1, Lcom/baidu/trace/az;->b:I
    div-int/2addr v0, v1
    sget v1, Lcom/baidu/trace/az;->b:I
    sget-byte v2, Lcom/baidu/trace/ab;->p:B
    mul-int/lit16 v2, v2, 1000
    if-gt v1, v2, :L1
    sget v1, Lcom/baidu/trace/az;->b:I
  :L0
    sput v1, Lcom/baidu/trace/bn;->b:I
    goto :L3
  :L1
    sget v1, Lcom/baidu/trace/az;->b:I
    const/16 v2, 5000
    div-int/2addr v1, v2
    mul-int/2addr v1, v2
    sput v1, Lcom/baidu/trace/az;->b:I
    sget-byte v3, Lcom/baidu/trace/ab;->p:B
    mul-int/lit16 v3, v3, 1000
    rem-int/2addr v1, v3
    if-nez v1, :L2
    sget-byte v1, Lcom/baidu/trace/ab;->p:B
    mul-int/lit16 v1, v1, 1000
    goto :L0
  :L2
    sput v2, Lcom/baidu/trace/bn;->b:I
  :L3
    sget v1, Lcom/baidu/trace/az;->b:I
    mul-int/2addr v1, v0
    sput v1, Lcom/baidu/trace/bn;->i:I
    return-void
.end method

.method protected static e()I
  .registers 2
    sget-object v0, Lcom/baidu/trace/bn;->c:Ljava/util/Deque;
    if-eqz v0, :L0
    invoke-interface { v0 }, Ljava/util/Deque;->size()I
    move-result v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    sget-object v1, Lcom/baidu/trace/bf;->a:Ljava/util/Deque;
    if-eqz v1, :L2
    sget-object v1, Lcom/baidu/trace/bf;->a:Ljava/util/Deque;
    invoke-interface { v1 }, Ljava/util/Deque;->size()I
    move-result v1
    add-int/2addr v0, v1
  :L2
    return v0
.end method

.method private static f()V
  .registers 2
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/baidu/trace/TraceJniInterface;->buildHeartbeatData()[B
    move-result-object v0
    if-eqz v0, :L0
    sget-object v1, Lcom/baidu/trace/bn;->n:Landroid/os/Handler;
    invoke-static { v0, v1 }, Lcom/baidu/trace/a/a;->a([BLandroid/os/Handler;)V
  :L0
    return-void
.end method

.method private static g()Z
  .registers 3
    invoke-static { }, Lcom/baidu/trace/b/g;->a()I
    move-result v0
    const/16 v1, 9
    invoke-static { v1, v0 }, Lcom/baidu/trace/bg;->a(SI)[B
    move-result-object v1
    if-eqz v1, :L0
    array-length v2, v1
    if-lez v2, :L0
    invoke-static { v0 }, Lcom/baidu/trace/bf;->a(I)V
    sget-object v0, Lcom/baidu/trace/bn;->n:Landroid/os/Handler;
    invoke-static { v1, v0 }, Lcom/baidu/trace/a/a;->a([BLandroid/os/Handler;)V
    const/4 v0, 1
    return v0
  :L0
    invoke-static { }, Lcom/baidu/trace/bf;->c()V
    const/4 v0, 0
    return v0
.end method

.method protected final a()V
  .registers 2
    const/4 v0, 0
    sput v0, Lcom/baidu/trace/bn;->f:I
    sput-boolean v0, Lcom/baidu/trace/bn;->g:Z
    sput-boolean v0, Lcom/baidu/trace/bn;->h:Z
    sput-boolean v0, Lcom/baidu/trace/bn;->d:Z
    iput-boolean v0, p0, Lcom/baidu/trace/bn;->t:Z
    iput-boolean v0, p0, Lcom/baidu/trace/bn;->s:Z
    iput-boolean v0, p0, Lcom/baidu/trace/bn;->e:Z
    return-void
.end method

.method protected final a(J)V
  .registers 3
    const-wide/16 p1, 0
    iput-wide p1, p0, Lcom/baidu/trace/bn;->p:J
    return-void
.end method

.method protected final a(ZZ)V
  .registers 3
    iput-boolean p1, p0, Lcom/baidu/trace/bn;->t:Z
    iput-boolean p2, p0, Lcom/baidu/trace/bn;->s:Z
    if-nez p2, :L0
    const/4 p1, 0
    iput p1, p0, Lcom/baidu/trace/bn;->o:I
  :L0
    return-void
.end method

.method protected final c()V
  .registers 3
    iget-object v0, p0, Lcom/baidu/trace/bn;->l:Lcom/baidu/trace/bn$a;
    if-eqz v0, :L0
    iget-object v1, p0, Lcom/baidu/trace/bn;->m:Lcom/baidu/trace/bn$b;
    if-eqz v1, :L0
    invoke-virtual { v0, v1 }, Lcom/baidu/trace/bn$a;->removeCallbacks(Ljava/lang/Runnable;)V
    iget-object v0, p0, Lcom/baidu/trace/bn;->l:Lcom/baidu/trace/bn$a;
    invoke-virtual { v0 }, Lcom/baidu/trace/bn$a;->getLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Looper;->quitSafely()V
  :L0
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/bn;->m:Lcom/baidu/trace/bn$b;
    iput-object v0, p0, Lcom/baidu/trace/bn;->l:Lcom/baidu/trace/bn$a;
    return-void
.end method

.method public final run()V
  .registers 3
    invoke-static { }, Landroid/os/Looper;->prepare()V
    new-instance v0, Lcom/baidu/trace/bn$a;
    invoke-direct { v0 }, Lcom/baidu/trace/bn$a;-><init>()V
    iput-object v0, p0, Lcom/baidu/trace/bn;->l:Lcom/baidu/trace/bn$a;
    iget-object v1, p0, Lcom/baidu/trace/bn;->m:Lcom/baidu/trace/bn$b;
    invoke-virtual { v0, v1 }, Lcom/baidu/trace/bn$a;->post(Ljava/lang/Runnable;)Z
    invoke-static { }, Landroid/os/Looper;->loop()V
    return-void
.end method
