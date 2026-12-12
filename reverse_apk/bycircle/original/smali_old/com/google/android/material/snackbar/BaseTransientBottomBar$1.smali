.class Lcom/google/android/material/snackbar/BaseTransientBottomBar$1;
.super Ljava/lang/Object;
.implements Landroid/os/Handler$Callback;
.source "BaseTransientBottomBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/snackbar/BaseTransientBottomBar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 249
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)Z
  .registers 4
  .line 252
    iget v0, p1, Landroid/os/Message;->what:I
    const/4 v1, 1
    if-eqz v0, :L1
    if-eq v0, v1, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 257
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast v0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;
    iget p1, p1, Landroid/os/Message;->arg1:I
    invoke-virtual { v0, p1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->hideView(I)V
    return v1
  :L1
  .line 254
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast p1, Lcom/google/android/material/snackbar/BaseTransientBottomBar;
    invoke-virtual { p1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->showView()V
    return v1
.end method
