.class public abstract Lcom/google/android/material/sidesheet/SideSheetCallback;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/sidesheet/SheetCallback;
.source "SideSheetCallback.java"

.method public constructor <init>()V
  .registers 1
  .line 24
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
