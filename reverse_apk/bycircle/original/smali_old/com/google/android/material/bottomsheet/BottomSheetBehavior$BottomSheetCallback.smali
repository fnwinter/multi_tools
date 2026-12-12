.class public abstract Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;
.super Ljava/lang/Object;
.source "BottomSheetBehavior.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "BottomSheetCallback"
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 104
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method onLayout(Landroid/view/View;)V
  .registers 2
    return-void
.end method

.method public abstract onSlide(Landroid/view/View;F)V
.end method

.method public abstract onStateChanged(Landroid/view/View;I)V
.end method
