.class public Lcom/baidu/trace/bf;
.super Ljava/lang/Object;
.implements Lcom/baidu/trace/b/i;

.field public static a:Ljava/util/Deque;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Deque<",
      "Lcom/baidu/trace/az$a;",
      ">;"
    }
  .end annotation
.end field

.field protected static b:J = 2L

.field protected static c:I = 0

.field private static d:B = 1t

.field private static e:Ljava/util/Deque;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Deque<",
      "Lcom/baidu/trace/az$a;",
      ">;"
    }
  .end annotation
.end field

.field private static f:I = 0

.field private static g:Ljava/lang/String; = ""

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static a(I)V
  .registers 3
    sget-byte v0, Lcom/baidu/trace/ab;->s:B
    const/4 v1, 1
    if-ne v0, v1, :L2
    new-instance v0, Ljava/util/LinkedList;
    invoke-direct { v0 }, Ljava/util/LinkedList;-><init>()V
  :L0
    sget-object v1, Lcom/baidu/trace/bf;->e:Ljava/util/Deque;
    invoke-interface { v1 }, Ljava/util/Deque;->size()I
    move-result v1
    if-lez v1, :L1
    sget-object v1, Lcom/baidu/trace/bf;->e:Ljava/util/Deque;
    invoke-interface { v1 }, Ljava/util/Deque;->poll()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/baidu/trace/az$a;
    invoke-interface { v0, v1 }, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z
    goto :L0
  :L1
    invoke-static { p0, v0 }, Lcom/baidu/trace/bn;->a(ILjava/util/Queue;)V
  :L2
    const/4 p0, 0
    sput p0, Lcom/baidu/trace/bf;->f:I
    return-void
.end method

.method public static a(II)V
  .registers 3
    invoke-static { p0, p1 }, Lcom/baidu/trace/bn;->a(II)V
    if-gtz p0, :L0
    return-void
  :L0
    sget-boolean p1, Lcom/baidu/trace/bn;->g:Z
    if-nez p1, :L1
    sget-boolean p1, Lcom/baidu/trace/bn;->d:Z
    if-nez p1, :L2
    sget-boolean p1, Lcom/baidu/trace/bn;->h:Z
    if-eqz p1, :L2
  :L1
    sget p1, Lcom/baidu/trace/bf;->c:I
    if-lez p1, :L2
    sget-object p1, Lcom/baidu/trace/bf;->g:Ljava/lang/String;
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p1
    if-nez p1, :L2
    sget-object p1, Lcom/baidu/trace/bf;->g:Ljava/lang/String;
    sget v0, Lcom/baidu/trace/bf;->c:I
    invoke-static { p1, v0 }, Lcom/baidu/trace/as;->a(Ljava/lang/String;I)V
  :L2
    invoke-static { p0 }, Lcom/baidu/trace/bn;->a(I)V
    return-void
.end method

.method private a(Ljava/util/Deque;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Deque<",
      "Lcom/baidu/trace/az$a;",
      ">;)V"
    }
  .end annotation
  .registers 7
    invoke-static { }, Lcom/baidu/trace/bf;->f()I
    move-result v0
    invoke-interface { p1 }, Ljava/util/Deque;->size()I
    move-result v1
  :L0
    sget v2, Lcom/baidu/trace/bf;->f:I
    if-ge v2, v0, :L3
    if-lez v1, :L3
    sget-object v2, Lcom/baidu/trace/bf;->e:Ljava/util/Deque;
    invoke-interface { v2 }, Ljava/util/Deque;->size()I
    move-result v2
    const/16 v3, 10
    if-ge v2, v3, :L3
    invoke-interface { p1 }, Ljava/util/Deque;->poll()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/baidu/trace/az$a;
    add-int/lit8 v1, v1, -1
    if-eqz v2, :L0
    iget-object v3, v2, Lcom/baidu/trace/az$a;->b:[B
    if-nez v3, :L1
    goto :L0
  :L1
    sget v3, Lcom/baidu/trace/bf;->f:I
    sub-int v3, v0, v3
    iget-object v4, v2, Lcom/baidu/trace/az$a;->b:[B
    array-length v4, v4
    if-lt v3, v4, :L2
    sget-object v3, Lcom/baidu/trace/bf;->e:Ljava/util/Deque;
    invoke-interface { v3, v2 }, Ljava/util/Deque;->offer(Ljava/lang/Object;)Z
    sget v3, Lcom/baidu/trace/bf;->f:I
    iget-object v2, v2, Lcom/baidu/trace/az$a;->b:[B
    array-length v2, v2
    add-int/2addr v3, v2
    sput v3, Lcom/baidu/trace/bf;->f:I
    goto :L0
  :L2
    invoke-interface { p1, v2 }, Ljava/util/Deque;->offerFirst(Ljava/lang/Object;)Z
  :L3
    return-void
.end method

.method protected static b()V
  .registers 1
    sget-object v0, Lcom/baidu/trace/bf;->e:Ljava/util/Deque;
    if-nez v0, :L0
    new-instance v0, Ljava/util/LinkedList;
    invoke-direct { v0 }, Ljava/util/LinkedList;-><init>()V
    sput-object v0, Lcom/baidu/trace/bf;->e:Ljava/util/Deque;
  :L0
    sget-object v0, Lcom/baidu/trace/bf;->a:Ljava/util/Deque;
    if-nez v0, :L1
    new-instance v0, Ljava/util/LinkedList;
    invoke-direct { v0 }, Ljava/util/LinkedList;-><init>()V
    sput-object v0, Lcom/baidu/trace/bf;->a:Ljava/util/Deque;
  :L1
    return-void
.end method

.method public static c()V
  .registers 2
  :L0
    sget-object v0, Lcom/baidu/trace/bf;->e:Ljava/util/Deque;
    invoke-interface { v0 }, Ljava/util/Deque;->size()I
    move-result v0
    if-lez v0, :L1
    sget-object v0, Lcom/baidu/trace/bf;->e:Ljava/util/Deque;
    invoke-interface { v0 }, Ljava/util/Deque;->poll()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/baidu/trace/az$a;
    sget-object v1, Lcom/baidu/trace/bf;->a:Ljava/util/Deque;
    invoke-interface { v1, v0 }, Ljava/util/Deque;->offerLast(Ljava/lang/Object;)Z
    goto :L0
  :L1
    const/4 v0, 0
    sput v0, Lcom/baidu/trace/bf;->f:I
    return-void
.end method

.method protected static d()V
  .registers 2
    sget-object v0, Lcom/baidu/trace/bf;->e:Ljava/util/Deque;
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-interface { v0 }, Ljava/util/Deque;->clear()V
    sput-object v1, Lcom/baidu/trace/bf;->e:Ljava/util/Deque;
  :L0
    sget-object v0, Lcom/baidu/trace/bf;->a:Ljava/util/Deque;
    if-eqz v0, :L1
    invoke-interface { v0 }, Ljava/util/Deque;->clear()V
    sput-object v1, Lcom/baidu/trace/bf;->a:Ljava/util/Deque;
  :L1
    return-void
.end method

.method private static e()[B
  .registers 10
    sget v0, Lcom/baidu/trace/bf;->f:I
    new-array v1, v0, [B
    sget-object v2, Lcom/baidu/trace/bf;->e:Ljava/util/Deque;
    invoke-interface { v2 }, Ljava/util/Deque;->size()I
    move-result v2
    const/4 v3, 0
    move v4, v3
    move v5, v4
  :L0
    if-ge v4, v2, :L6
    sget-object v6, Lcom/baidu/trace/bf;->e:Ljava/util/Deque;
    invoke-interface { v6 }, Ljava/util/Deque;->poll()Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Lcom/baidu/trace/az$a;
    if-eqz v6, :L5
    iget-object v7, v6, Lcom/baidu/trace/az$a;->b:[B
    if-nez v7, :L1
    goto :L5
  :L1
    iget-object v7, v6, Lcom/baidu/trace/az$a;->b:[B
    array-length v7, v7
    add-int/2addr v7, v5
    if-le v7, v0, :L2
    return-object v1
  :L2
    move v7, v3
  :L3
    iget-object v8, v6, Lcom/baidu/trace/az$a;->b:[B
    array-length v8, v8
    if-ge v7, v8, :L4
    add-int v8, v5, v7
    iget-object v9, v6, Lcom/baidu/trace/az$a;->b:[B
    aget-byte v9, v9, v7
    aput-byte v9, v1, v8
    add-int/lit8 v7, v7, 1
    goto :L3
  :L4
    iget-object v7, v6, Lcom/baidu/trace/az$a;->b:[B
    array-length v7, v7
    add-int/2addr v5, v7
    sget-object v7, Lcom/baidu/trace/bf;->e:Ljava/util/Deque;
    invoke-interface { v7, v6 }, Ljava/util/Deque;->offer(Ljava/lang/Object;)Z
  :L5
    add-int/lit8 v4, v4, 1
    goto :L0
  :L6
    return-object v1
.end method

.method private static f()I
  .registers 2
    sget-byte v0, Lcom/baidu/trace/bf;->d:B
    const/4 v1, 1
    if-ne v0, v1, :L0
    sget-byte v0, Lcom/baidu/trace/ab;->r:B
    shl-int/lit8 v0, v0, 5
    mul-int/lit8 v0, v0, 3
    return v0
  :L0
    sget-byte v0, Lcom/baidu/trace/ab;->r:B
    shl-int/lit8 v0, v0, 5
    return v0
.end method

.method public final a()V
  .registers 4
    invoke-static { }, Lcom/baidu/trace/bf;->b()V
    const/4 v0, 0
    sput v0, Lcom/baidu/trace/bf;->f:I
    sget-object v0, Lcom/baidu/trace/bf;->a:Ljava/util/Deque;
    invoke-interface { v0 }, Ljava/util/Deque;->size()I
    move-result v0
    if-lez v0, :L1
    sget-object v0, Lcom/baidu/trace/bf;->a:Ljava/util/Deque;
  :L0
    invoke-direct { p0, v0 }, Lcom/baidu/trace/bf;->a(Ljava/util/Deque;)V
    goto :L4
  :L1
    sget-boolean v0, Lcom/baidu/trace/bn;->g:Z
    if-nez v0, :L2
    sget-boolean v0, Lcom/baidu/trace/bn;->d:Z
    if-nez v0, :L3
    sget-boolean v0, Lcom/baidu/trace/bn;->h:Z
    if-eqz v0, :L3
  :L2
    new-instance v0, Ljava/util/LinkedList;
    invoke-direct { v0 }, Ljava/util/LinkedList;-><init>()V
    sget-object v1, Lcom/baidu/trace/ab;->c:Ljava/lang/String;
    const/16 v2, 10
    invoke-static { v1, v2, v0 }, Lcom/baidu/trace/as;->a(Ljava/lang/String;ILjava/util/Deque;)Ljava/lang/String;
    move-result-object v1
    sput-object v1, Lcom/baidu/trace/bf;->g:Ljava/lang/String;
    sget v1, Lcom/baidu/trace/bf;->c:I
    if-lez v1, :L3
    goto :L0
  :L3
    sget-object v0, Lcom/baidu/trace/ab;->c:Ljava/lang/String;
    sput-object v0, Lcom/baidu/trace/bf;->g:Ljava/lang/String;
    sget-object v0, Lcom/baidu/trace/bn;->c:Ljava/util/Deque;
    goto :L0
  :L4
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v0
    sget-byte v1, Lcom/baidu/trace/bf;->d:B
    invoke-static { }, Lcom/baidu/trace/bf;->e()[B
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Lcom/baidu/trace/TraceJniInterface;->setPackData(B[B)V
    return-void
.end method

.method public final a(Lorg/json/JSONObject;)V
  .catch Ljava/lang/Exception; { :L0 .. :L3 } :L5
  .catchall { :L0 .. :L3 } :L4
  .registers 8
    new-instance v0, Lcom/baidu/trace/av;
    invoke-direct { v0 }, Lcom/baidu/trace/av;-><init>()V
  :L0
    const-string v1, "msg_flag"
    invoke-virtual { p1, v1 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v1
    iput v1, v0, Lcom/baidu/trace/av;->a:I
    const-string v1, "upload_length"
    invoke-virtual { p1, v1 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v1
    const/4 v2, 0
    move v3, v2
  :L1
    if-ge v2, v1, :L2
    add-int/lit8 v2, v2, 1
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { p1, v4 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v4
    if-eqz v4, :L1
    iget-object v5, v0, Lcom/baidu/trace/av;->c:Ljava/util/ArrayList;
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-virtual { v5, v4 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 v3, v3, 1
    goto :L1
  :L2
    iput v3, v0, Lcom/baidu/trace/av;->b:I
    invoke-static { }, Lcom/baidu/trace/bm;->a()Lcom/baidu/trace/bm;
    invoke-static { v0 }, Lcom/baidu/trace/bm;->a(Lcom/baidu/trace/av;)V
  :L3
    return-void
  :L4
    move-exception p1
    throw p1
  :L5
    return-void
.end method
