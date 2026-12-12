.class Lcom/kongzue/dialogx/style/MaterialStyle$3;
.super Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;
.source "MaterialStyle.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/style/MaterialStyle;->overrideWaitTipRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/style/MaterialStyle;

.method constructor <init>(Lcom/kongzue/dialogx/style/MaterialStyle;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 105
    iput-object p1, p0, Lcom/kongzue/dialogx/style/MaterialStyle$3;->this$0:Lcom/kongzue/dialogx/style/MaterialStyle;
    invoke-direct { p0, p1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;-><init>(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)V
    return-void
.end method

.method public blurBackground()Z
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public overrideBackgroundColorRes(Z)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "light"
    }
  .end annotation
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public overrideRadiusPx()I
  .registers 2
    const/4 v0, -1
    return v0
.end method

.method public overrideTextColorRes(Z)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "light"
    }
  .end annotation
  .registers 2
    if-eqz p1, :L0
  .line 128
    sget p1, Lcom/kongzue/dialogx/R$color;->white:I
    goto :L1
  :L0
    sget p1, Lcom/kongzue/dialogx/R$color;->black:I
  :L1
    return p1
.end method

.method public overrideWaitLayout(Z)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "light"
    }
  .end annotation
  .registers 2
  .line 108
    sget p1, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_wait:I
    return p1
.end method

.method public overrideWaitView(Landroid/content/Context;Z)Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "light"
    }
  .end annotation
  .registers 3
  .line 133
    new-instance p2, Lcom/kongzue/dialogx/util/views/ProgressView;
    invoke-direct { p2, p1 }, Lcom/kongzue/dialogx/util/views/ProgressView;-><init>(Landroid/content/Context;)V
    return-object p2
.end method
