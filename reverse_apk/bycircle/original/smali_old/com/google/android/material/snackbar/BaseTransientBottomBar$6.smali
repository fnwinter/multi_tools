.class Lcom/google/android/material/snackbar/BaseTransientBottomBar$6;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BaseTransientBottomBar.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/snackbar/BaseTransientBottomBar;->onDetachedFromWindow()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/snackbar/BaseTransientBottomBar;

.method constructor <init>(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 809
    iput-object p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$6;->this$0:Lcom/google/android/material/snackbar/BaseTransientBottomBar;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 812
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$6;->this$0:Lcom/google/android/material/snackbar/BaseTransientBottomBar;
    const/4 v1, 3
    invoke-virtual { v0, v1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->onViewHidden(I)V
    return-void
.end method
