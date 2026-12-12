.class public abstract Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;
.super Ljava/lang/Object;
.source "DialogXStyle.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/kongzue/dialogx/interfaces/DialogXStyle;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1025
  name = "WaitTipRes"
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/interfaces/DialogXStyle;

.method public constructor <init>(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)V
  .registers 2
  .line 261
    iput-object p1, p0, Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;->this$0:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public blurBackground()Z
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public overrideBackgroundColorRes(Z)I
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public overrideRadiusPx()I
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public overrideTextColorRes(Z)I
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public overrideWaitLayout(Z)I
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public overrideWaitView(Landroid/content/Context;Z)Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
  .registers 3
    const/4 p1, 0
    return-object p1
.end method
