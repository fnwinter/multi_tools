.class public Lcom/ltwoo/estep/view/SwipeRevealLayout$SimpleSwipeListener;
.super Ljava/lang/Object;
.implements Lcom/ltwoo/estep/view/SwipeRevealLayout$SwipeListener;
.source "SwipeRevealLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/view/SwipeRevealLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "SimpleSwipeListener"
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 164
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClosed(Lcom/ltwoo/estep/view/SwipeRevealLayout;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "view"
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public onOpened(Lcom/ltwoo/estep/view/SwipeRevealLayout;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "view"
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public onSlide(Lcom/ltwoo/estep/view/SwipeRevealLayout;F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "view",
      "slideOffset"
    }
  .end annotation
  .registers 3
    return-void
.end method
