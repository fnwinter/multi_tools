.class Lcom/bumptech/glide/load/engine/prefill/BitmapPreFillRunner$Clock;
.super Ljava/lang/Object;
.source "BitmapPreFillRunner.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/engine/prefill/BitmapPreFillRunner;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "Clock"
.end annotation

.method constructor <init>()V
  .registers 1
  .line 182
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method now()J
  .registers 3
  .line 184
    invoke-static { }, Landroid/os/SystemClock;->currentThreadTimeMillis()J
    move-result-wide v0
    return-wide v0
.end method
