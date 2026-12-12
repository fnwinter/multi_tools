.class final Lcom/bumptech/glide/load/model/ModelCache$ModelKey;
.super Ljava/lang/Object;
.source "ModelCache.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/model/ModelCache;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "ModelKey"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<A:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation

.field private final static KEY_QUEUE:Ljava/util/Queue;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Queue<",
      "Lcom/bumptech/glide/load/model/ModelCache$ModelKey<",
      "*>;>;"
    }
  .end annotation
.end field

.field private height:I

.field private model:Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "TA;"
    }
  .end annotation
.end field

.field private width:I

.method static constructor <clinit>()V
  .registers 1
    const/4 v0, 0
  .line 75
    invoke-static { v0 }, Lcom/bumptech/glide/util/Util;->createQueue(I)Ljava/util/Queue;
    move-result-object v0
    sput-object v0, Lcom/bumptech/glide/load/model/ModelCache$ModelKey;->KEY_QUEUE:Ljava/util/Queue;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 95
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static get(Ljava/lang/Object;II)Lcom/bumptech/glide/load/model/ModelCache$ModelKey;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<A:",
      "Ljava/lang/Object;",
      ">(TA;II)",
      "Lcom/bumptech/glide/load/model/ModelCache$ModelKey<",
      "TA;>;"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 5
  .line 84
    sget-object v0, Lcom/bumptech/glide/load/model/ModelCache$ModelKey;->KEY_QUEUE:Ljava/util/Queue;
    monitor-enter v0
  :L0
  .line 85
    invoke-interface { v0 }, Ljava/util/Queue;->poll()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/load/model/ModelCache$ModelKey;
  .line 86
    monitor-exit v0
  :L1
    if-nez v1, :L2
  .line 88
    new-instance v1, Lcom/bumptech/glide/load/model/ModelCache$ModelKey;
    invoke-direct { v1 }, Lcom/bumptech/glide/load/model/ModelCache$ModelKey;-><init>()V
  :L2
  .line 91
    invoke-direct { v1, p0, p1, p2 }, Lcom/bumptech/glide/load/model/ModelCache$ModelKey;->init(Ljava/lang/Object;II)V
    return-object v1
  :L3
    move-exception p0
  :L4
  .line 86
    monitor-exit v0
  :L5
    throw p0
.end method

.method private init(Ljava/lang/Object;II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TA;II)V"
    }
  .end annotation
  .registers 4
  .line 98
    iput-object p1, p0, Lcom/bumptech/glide/load/model/ModelCache$ModelKey;->model:Ljava/lang/Object;
  .line 99
    iput p2, p0, Lcom/bumptech/glide/load/model/ModelCache$ModelKey;->width:I
  .line 100
    iput p3, p0, Lcom/bumptech/glide/load/model/ModelCache$ModelKey;->height:I
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 5
  .line 111
    instance-of v0, p1, Lcom/bumptech/glide/load/model/ModelCache$ModelKey;
    const/4 v1, 0
    if-eqz v0, :L0
  .line 113
    check-cast p1, Lcom/bumptech/glide/load/model/ModelCache$ModelKey;
  .line 114
    iget v0, p0, Lcom/bumptech/glide/load/model/ModelCache$ModelKey;->width:I
    iget v2, p1, Lcom/bumptech/glide/load/model/ModelCache$ModelKey;->width:I
    if-ne v0, v2, :L0
    iget v0, p0, Lcom/bumptech/glide/load/model/ModelCache$ModelKey;->height:I
    iget v2, p1, Lcom/bumptech/glide/load/model/ModelCache$ModelKey;->height:I
    if-ne v0, v2, :L0
    iget-object v0, p0, Lcom/bumptech/glide/load/model/ModelCache$ModelKey;->model:Ljava/lang/Object;
    iget-object p1, p1, Lcom/bumptech/glide/load/model/ModelCache$ModelKey;->model:Ljava/lang/Object;
    invoke-virtual { v0, p1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
    return p1
  :L0
    return v1
.end method

.method public hashCode()I
  .registers 3
  .line 121
    iget v0, p0, Lcom/bumptech/glide/load/model/ModelCache$ModelKey;->height:I
    mul-int/lit8 v0, v0, 31
  .line 122
    iget v1, p0, Lcom/bumptech/glide/load/model/ModelCache$ModelKey;->width:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 123
    iget-object v1, p0, Lcom/bumptech/glide/load/model/ModelCache$ModelKey;->model:Ljava/lang/Object;
    invoke-virtual { v1 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    add-int/2addr v0, v1
    return v0
.end method

.method public release()V
  .catchall { :L0 .. :L2 } :L1
  .registers 3
  .line 104
    sget-object v0, Lcom/bumptech/glide/load/model/ModelCache$ModelKey;->KEY_QUEUE:Ljava/util/Queue;
    monitor-enter v0
  :L0
  .line 105
    invoke-interface { v0, p0 }, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z
  .line 106
    monitor-exit v0
    return-void
  :L1
    move-exception v1
    monitor-exit v0
  :L2
    throw v1
.end method
