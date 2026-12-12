.class Lcom/youth/banner/Banner$AutoLoopTask;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "Banner.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/youth/banner/Banner;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "AutoLoopTask"
.end annotation

.field private final reference:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/youth/banner/Banner;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>(Lcom/youth/banner/Banner;)V
  .registers 3
  .line 414
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 415
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/youth/banner/Banner$AutoLoopTask;->reference:Ljava/lang/ref/WeakReference;
    return-void
.end method

.method public run()V
  .registers 5
  .line 420
    iget-object v0, p0, Lcom/youth/banner/Banner$AutoLoopTask;->reference:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/youth/banner/Banner;
    if-eqz v0, :L1
  .line 421
    invoke-static { v0 }, Lcom/youth/banner/Banner;->access$200(Lcom/youth/banner/Banner;)Z
    move-result v1
    if-eqz v1, :L1
  .line 422
    invoke-virtual { v0 }, Lcom/youth/banner/Banner;->getItemCount()I
    move-result v1
    if-nez v1, :L0
    return-void
  :L0
  .line 426
    invoke-virtual { v0 }, Lcom/youth/banner/Banner;->getCurrentItem()I
    move-result v2
    add-int/lit8 v2, v2, 1
    rem-int/2addr v2, v1
  .line 427
    invoke-virtual { v0, v2 }, Lcom/youth/banner/Banner;->setCurrentItem(I)Lcom/youth/banner/Banner;
  .line 428
    invoke-static { v0 }, Lcom/youth/banner/Banner;->access$300(Lcom/youth/banner/Banner;)Lcom/youth/banner/Banner$AutoLoopTask;
    move-result-object v1
    invoke-static { v0 }, Lcom/youth/banner/Banner;->access$400(Lcom/youth/banner/Banner;)J
    move-result-wide v2
    invoke-virtual { v0, v1, v2, v3 }, Lcom/youth/banner/Banner;->postDelayed(Ljava/lang/Runnable;J)Z
  :L1
    return-void
.end method
