.class public Lcom/lxj/xpopup/interfaces/SimpleCallback;
.super Ljava/lang/Object;
.implements Lcom/lxj/xpopup/interfaces/XPopupCallback;
.source "SimpleCallback.java"

.method public constructor <init>()V
  .registers 1
  .line 9
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public beforeDismiss(Lcom/lxj/xpopup/core/BasePopupView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "popupView"
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public beforeShow(Lcom/lxj/xpopup/core/BasePopupView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "popupView"
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public onBackPressed(Lcom/lxj/xpopup/core/BasePopupView;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "popupView"
    }
  .end annotation
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public onClickOutside(Lcom/lxj/xpopup/core/BasePopupView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "popupView"
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public onCreated(Lcom/lxj/xpopup/core/BasePopupView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "popupView"
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public onDismiss(Lcom/lxj/xpopup/core/BasePopupView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "popupView"
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public onDrag(Lcom/lxj/xpopup/core/BasePopupView;IFZ)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "popupView",
      "value",
      "percent",
      "upOrLeft"
    }
  .end annotation
  .registers 5
    return-void
.end method

.method public onKeyBoardStateChanged(Lcom/lxj/xpopup/core/BasePopupView;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "popupView",
      "height"
    }
  .end annotation
  .registers 3
    return-void
.end method

.method public onShow(Lcom/lxj/xpopup/core/BasePopupView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "popupView"
    }
  .end annotation
  .registers 2
    return-void
.end method
