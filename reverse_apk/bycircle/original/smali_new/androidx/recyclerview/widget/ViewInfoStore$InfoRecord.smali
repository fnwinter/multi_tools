.class Landroidx/recyclerview/widget/ViewInfoStore$InfoRecord;
.super Ljava/lang/Object;
.source "ViewInfoStore.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/ViewInfoStore;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "InfoRecord"
.end annotation

.field final static FLAG_APPEAR:I = 2

.field final static FLAG_APPEAR_AND_DISAPPEAR:I = 3

.field final static FLAG_APPEAR_PRE_AND_POST:I = 14

.field final static FLAG_DISAPPEARED:I = 1

.field final static FLAG_POST:I = 8

.field final static FLAG_PRE:I = 4

.field final static FLAG_PRE_AND_POST:I = 12

.field static sPool:Landroidx/core/util/Pools$Pool;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/core/util/Pools$Pool<",
      "Landroidx/recyclerview/widget/ViewInfoStore$InfoRecord;",
      ">;"
    }
  .end annotation
.end field

.field flags:I

.field postInfo:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;

.field preInfo:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;

.method static constructor <clinit>()V
  .registers 2
  .line 307
    new-instance v0, Landroidx/core/util/Pools$SimplePool;
    const/16 v1, 20
    invoke-direct { v0, v1 }, Landroidx/core/util/Pools$SimplePool;-><init>(I)V
    sput-object v0, Landroidx/recyclerview/widget/ViewInfoStore$InfoRecord;->sPool:Landroidx/core/util/Pools$Pool;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 309
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static drainCache()V
  .registers 1
  :L0
  .line 326
    sget-object v0, Landroidx/recyclerview/widget/ViewInfoStore$InfoRecord;->sPool:Landroidx/core/util/Pools$Pool;
    invoke-interface { v0 }, Landroidx/core/util/Pools$Pool;->acquire()Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :L1
    goto :L0
  :L1
    return-void
.end method

.method static obtain()Landroidx/recyclerview/widget/ViewInfoStore$InfoRecord;
  .registers 1
  .line 313
    sget-object v0, Landroidx/recyclerview/widget/ViewInfoStore$InfoRecord;->sPool:Landroidx/core/util/Pools$Pool;
    invoke-interface { v0 }, Landroidx/core/util/Pools$Pool;->acquire()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/recyclerview/widget/ViewInfoStore$InfoRecord;
    if-nez v0, :L0
  .line 314
    new-instance v0, Landroidx/recyclerview/widget/ViewInfoStore$InfoRecord;
    invoke-direct { v0 }, Landroidx/recyclerview/widget/ViewInfoStore$InfoRecord;-><init>()V
  :L0
    return-object v0
.end method

.method static recycle(Landroidx/recyclerview/widget/ViewInfoStore$InfoRecord;)V
  .registers 2
    const/4 v0, 0
  .line 318
    iput v0, p0, Landroidx/recyclerview/widget/ViewInfoStore$InfoRecord;->flags:I
    const/4 v0, 0
  .line 319
    iput-object v0, p0, Landroidx/recyclerview/widget/ViewInfoStore$InfoRecord;->preInfo:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;
  .line 320
    iput-object v0, p0, Landroidx/recyclerview/widget/ViewInfoStore$InfoRecord;->postInfo:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;
  .line 321
    sget-object v0, Landroidx/recyclerview/widget/ViewInfoStore$InfoRecord;->sPool:Landroidx/core/util/Pools$Pool;
    invoke-interface { v0, p0 }, Landroidx/core/util/Pools$Pool;->release(Ljava/lang/Object;)Z
    return-void
.end method
