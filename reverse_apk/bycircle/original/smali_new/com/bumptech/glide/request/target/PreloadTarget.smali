.class public final Lcom/bumptech/glide/request/target/PreloadTarget;
.super Lcom/bumptech/glide/request/target/CustomTarget;
.source "PreloadTarget.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<Z:",
    "Ljava/lang/Object;",
    ">",
    "Lcom/bumptech/glide/request/target/CustomTarget<",
    "TZ;>;"
  }
.end annotation

.field private final static HANDLER:Landroid/os/Handler;

.field private final static MESSAGE_CLEAR:I = 1

.field private final requestManager:Lcom/bumptech/glide/RequestManager;

.method static constructor <clinit>()V
  .registers 3
  .line 22
    new-instance v0, Landroid/os/Handler;
  .line 24
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    new-instance v2, Lcom/bumptech/glide/request/target/PreloadTarget$1;
    invoke-direct { v2 }, Lcom/bumptech/glide/request/target/PreloadTarget$1;-><init>()V
    invoke-direct { v0, v1, v2 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V
    sput-object v0, Lcom/bumptech/glide/request/target/PreloadTarget;->HANDLER:Landroid/os/Handler;
    return-void
.end method

.method private constructor <init>(Lcom/bumptech/glide/RequestManager;II)V
  .registers 4
  .line 50
    invoke-direct { p0, p2, p3 }, Lcom/bumptech/glide/request/target/CustomTarget;-><init>(II)V
  .line 51
    iput-object p1, p0, Lcom/bumptech/glide/request/target/PreloadTarget;->requestManager:Lcom/bumptech/glide/RequestManager;
    return-void
.end method

.method public static obtain(Lcom/bumptech/glide/RequestManager;II)Lcom/bumptech/glide/request/target/PreloadTarget;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<Z:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/bumptech/glide/RequestManager;",
      "II)",
      "Lcom/bumptech/glide/request/target/PreloadTarget<",
      "TZ;>;"
    }
  .end annotation
  .registers 4
  .line 46
    new-instance v0, Lcom/bumptech/glide/request/target/PreloadTarget;
    invoke-direct { v0, p0, p1, p2 }, Lcom/bumptech/glide/request/target/PreloadTarget;-><init>(Lcom/bumptech/glide/RequestManager;II)V
    return-object v0
.end method

.method clear()V
  .registers 2
  .line 67
    iget-object v0, p0, Lcom/bumptech/glide/request/target/PreloadTarget;->requestManager:Lcom/bumptech/glide/RequestManager;
    invoke-virtual { v0, p0 }, Lcom/bumptech/glide/RequestManager;->clear(Lcom/bumptech/glide/request/target/Target;)V
    return-void
.end method

.method public onLoadCleared(Landroid/graphics/drawable/Drawable;)V
  .registers 2
    return-void
.end method

.method public onResourceReady(Ljava/lang/Object;Lcom/bumptech/glide/request/transition/Transition;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TZ;",
      "Lcom/bumptech/glide/request/transition/Transition<",
      "-TZ;>;)V"
    }
  .end annotation
  .registers 3
  .line 56
    sget-object p1, Lcom/bumptech/glide/request/target/PreloadTarget;->HANDLER:Landroid/os/Handler;
    const/4 p2, 1
    invoke-virtual { p1, p2, p0 }, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/os/Message;->sendToTarget()V
    return-void
.end method
