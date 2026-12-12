.class public Lcom/bumptech/glide/util/ViewPreloadSizeProvider;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/ListPreloader$PreloadSizeProvider;
.implements Lcom/bumptech/glide/request/target/SizeReadyCallback;
.source "ViewPreloadSizeProvider.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/util/ViewPreloadSizeProvider$SizeViewTarget;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/ListPreloader$PreloadSizeProvider<",
    "TT;>;",
    "Lcom/bumptech/glide/request/target/SizeReadyCallback;"
  }
.end annotation

.field private size:[I

.field private viewTarget:Lcom/bumptech/glide/util/ViewPreloadSizeProvider$SizeViewTarget;

.method public constructor <init>()V
  .registers 1
  .line 33
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
  .registers 3
  .line 45
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 46
    new-instance v0, Lcom/bumptech/glide/util/ViewPreloadSizeProvider$SizeViewTarget;
    invoke-direct { v0, p1 }, Lcom/bumptech/glide/util/ViewPreloadSizeProvider$SizeViewTarget;-><init>(Landroid/view/View;)V
    iput-object v0, p0, Lcom/bumptech/glide/util/ViewPreloadSizeProvider;->viewTarget:Lcom/bumptech/glide/util/ViewPreloadSizeProvider$SizeViewTarget;
  .line 47
    invoke-virtual { v0, p0 }, Lcom/bumptech/glide/util/ViewPreloadSizeProvider$SizeViewTarget;->getSize(Lcom/bumptech/glide/request/target/SizeReadyCallback;)V
    return-void
.end method

.method public getPreloadSize(Ljava/lang/Object;II)[I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;II)[I"
    }
  .end annotation
  .registers 4
  .line 53
    iget-object p1, p0, Lcom/bumptech/glide/util/ViewPreloadSizeProvider;->size:[I
    if-nez p1, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 56
    array-length p2, p1
    invoke-static { p1, p2 }, Ljava/util/Arrays;->copyOf([II)[I
    move-result-object p1
    return-object p1
.end method

.method public onSizeReady(II)V
  .registers 3
  .line 62
    filled-new-array { p1, p2 }, [I
    move-result-object p1
    iput-object p1, p0, Lcom/bumptech/glide/util/ViewPreloadSizeProvider;->size:[I
    const/4 p1, 0
  .line 63
    iput-object p1, p0, Lcom/bumptech/glide/util/ViewPreloadSizeProvider;->viewTarget:Lcom/bumptech/glide/util/ViewPreloadSizeProvider$SizeViewTarget;
    return-void
.end method

.method public setView(Landroid/view/View;)V
  .registers 3
  .line 76
    iget-object v0, p0, Lcom/bumptech/glide/util/ViewPreloadSizeProvider;->size:[I
    if-nez v0, :L1
    iget-object v0, p0, Lcom/bumptech/glide/util/ViewPreloadSizeProvider;->viewTarget:Lcom/bumptech/glide/util/ViewPreloadSizeProvider$SizeViewTarget;
    if-eqz v0, :L0
    goto :L1
  :L0
  .line 79
    new-instance v0, Lcom/bumptech/glide/util/ViewPreloadSizeProvider$SizeViewTarget;
    invoke-direct { v0, p1 }, Lcom/bumptech/glide/util/ViewPreloadSizeProvider$SizeViewTarget;-><init>(Landroid/view/View;)V
    iput-object v0, p0, Lcom/bumptech/glide/util/ViewPreloadSizeProvider;->viewTarget:Lcom/bumptech/glide/util/ViewPreloadSizeProvider$SizeViewTarget;
  .line 80
    invoke-virtual { v0, p0 }, Lcom/bumptech/glide/util/ViewPreloadSizeProvider$SizeViewTarget;->getSize(Lcom/bumptech/glide/request/target/SizeReadyCallback;)V
  :L1
    return-void
.end method
