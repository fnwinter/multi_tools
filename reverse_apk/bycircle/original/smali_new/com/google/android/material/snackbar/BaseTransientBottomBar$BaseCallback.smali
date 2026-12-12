.class public abstract Lcom/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback;
.super Ljava/lang/Object;
.source "BaseTransientBottomBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/snackbar/BaseTransientBottomBar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "BaseCallback"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback$DismissEvent;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<B:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation

.field public final static DISMISS_EVENT_ACTION:I = 1

.field public final static DISMISS_EVENT_CONSECUTIVE:I = 4

.field public final static DISMISS_EVENT_MANUAL:I = 3

.field public final static DISMISS_EVENT_SWIPE:I = 0

.field public final static DISMISS_EVENT_TIMEOUT:I = 2

.method public constructor <init>()V
  .registers 1
  .line 124
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onDismissed(Ljava/lang/Object;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TB;I)V"
    }
  .end annotation
  .registers 3
    return-void
.end method

.method public onShown(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TB;)V"
    }
  .end annotation
  .registers 2
    return-void
.end method
