.class public abstract Lcom/kongzue/dialogx/impl/AnimatorListenerEndCallBack;
.super Ljava/lang/Object;
.implements Landroid/animation/Animator$AnimatorListener;
.source "AnimatorListenerEndCallBack.java"

.method public constructor <init>()V
  .registers 1
  .line 12
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "animation"
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public abstract onAnimationEnd(Landroid/animation/Animator;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "animation"
    }
  .end annotation
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "animation"
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "animation"
    }
  .end annotation
  .registers 2
    return-void
.end method
