.class public abstract Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
.super Ljava/lang/Object;
.source "DialogXAnimInterface.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<D:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 14
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public doExitAnim(Ljava/lang/Object;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "dialog",
      "animProgress"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TD;",
      "Lcom/kongzue/dialogx/util/ObjectRunnable<",
      "Ljava/lang/Float;",
      ">;)V"
    }
  .end annotation
  .registers 3
    return-void
.end method

.method public doShowAnim(Ljava/lang/Object;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "dialog",
      "animProgress"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TD;",
      "Lcom/kongzue/dialogx/util/ObjectRunnable<",
      "Ljava/lang/Float;",
      ">;)V"
    }
  .end annotation
  .registers 3
    return-void
.end method
