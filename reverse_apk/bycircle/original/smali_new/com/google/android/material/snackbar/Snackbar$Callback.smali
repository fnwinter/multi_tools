.class public Lcom/google/android/material/snackbar/Snackbar$Callback;
.super Lcom/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback;
.source "Snackbar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/snackbar/Snackbar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Callback"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback<",
    "Lcom/google/android/material/snackbar/Snackbar;",
    ">;"
  }
.end annotation

.field public final static DISMISS_EVENT_ACTION:I = 1

.field public final static DISMISS_EVENT_CONSECUTIVE:I = 4

.field public final static DISMISS_EVENT_MANUAL:I = 3

.field public final static DISMISS_EVENT_SWIPE:I = 0

.field public final static DISMISS_EVENT_TIMEOUT:I = 2

.method public constructor <init>()V
  .registers 1
  .line 88
    invoke-direct { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback;-><init>()V
    return-void
.end method

.method public onDismissed(Lcom/google/android/material/snackbar/Snackbar;I)V
  .registers 3
    return-void
.end method

.method public bridge synthetic onDismissed(Ljava/lang/Object;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      null,
      null
    }
  .end annotation
  .registers 3
  .line 88
    check-cast p1, Lcom/google/android/material/snackbar/Snackbar;
    invoke-virtual { p0, p1, p2 }, Lcom/google/android/material/snackbar/Snackbar$Callback;->onDismissed(Lcom/google/android/material/snackbar/Snackbar;I)V
    return-void
.end method

.method public onShown(Lcom/google/android/material/snackbar/Snackbar;)V
  .registers 2
    return-void
.end method

.method public bridge synthetic onShown(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 88
    check-cast p1, Lcom/google/android/material/snackbar/Snackbar;
    invoke-virtual { p0, p1 }, Lcom/google/android/material/snackbar/Snackbar$Callback;->onShown(Lcom/google/android/material/snackbar/Snackbar;)V
    return-void
.end method
