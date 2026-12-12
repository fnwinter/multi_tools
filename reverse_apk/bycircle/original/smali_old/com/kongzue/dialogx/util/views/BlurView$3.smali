.class final Lcom/kongzue/dialogx/util/views/BlurView$3;
.super Ljava/lang/Thread;
.source "BlurView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/kongzue/dialogx/util/views/BlurView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 494
    invoke-direct { p0 }, Ljava/lang/Thread;-><init>()V
    return-void
.end method

.method public run()V
  .catchall { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 498
    const-class v0, Lcom/kongzue/dialogx/util/views/BlurView;
    invoke-virtual { v0 }, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;
    move-result-object v0
    const-class v1, Landroidx/renderscript/RenderScript;
    invoke-virtual { v1 }, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;
    const/4 v0, 1
  .line 499
    invoke-static { v0 }, Lcom/kongzue/dialogx/util/views/BlurView;->access$902(Z)Z
  :L1
    goto :L4
  :L2
    move-exception v0
  .line 501
    invoke-static { }, Lcom/kongzue/dialogx/util/views/BlurView;->isDebug()Z
    move-result v1
    if-eqz v1, :L3
  .line 502
    invoke-virtual { v0 }, Ljava/lang/Throwable;->printStackTrace()V
  :L3
    const/4 v0, 0
  .line 504
    invoke-static { v0 }, Lcom/kongzue/dialogx/util/views/BlurView;->access$902(Z)Z
  :L4
    return-void
.end method
