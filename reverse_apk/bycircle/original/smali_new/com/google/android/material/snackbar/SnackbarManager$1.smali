.class Lcom/google/android/material/snackbar/SnackbarManager$1;
.super Ljava/lang/Object;
.implements Landroid/os/Handler$Callback;
.source "SnackbarManager.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/snackbar/SnackbarManager;-><init>()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/snackbar/SnackbarManager;

.method constructor <init>(Lcom/google/android/material/snackbar/SnackbarManager;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 54
    iput-object p1, p0, Lcom/google/android/material/snackbar/SnackbarManager$1;->this$0:Lcom/google/android/material/snackbar/SnackbarManager;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)Z
  .registers 3
  .line 57
    iget v0, p1, Landroid/os/Message;->what:I
    if-eqz v0, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 59
    iget-object v0, p0, Lcom/google/android/material/snackbar/SnackbarManager$1;->this$0:Lcom/google/android/material/snackbar/SnackbarManager;
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast p1, Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/snackbar/SnackbarManager;->handleTimeout(Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;)V
    const/4 p1, 1
    return p1
.end method
