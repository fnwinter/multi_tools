.class public interface abstract Lcom/lxj/xpopup/widget/SmartDragLayout$OnCloseListener;
.super Ljava/lang/Object;
.source "SmartDragLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/lxj/xpopup/widget/SmartDragLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1545
  name = "OnCloseListener"
.end annotation

.method public abstract onClose()V
.end method

.method public abstract onDrag(IFZ)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "y",
      "percent",
      "isScrollUp"
    }
  .end annotation
.end method

.method public abstract onOpen()V
.end method
