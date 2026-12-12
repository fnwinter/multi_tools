.class public Lcom/kongzue/dialogx/style/MaterialStyle;
.super Lcom/kongzue/dialogx/interfaces/DialogXStyle;
.source "MaterialStyle.java"

.method public constructor <init>()V
  .registers 1
  .line 17
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;-><init>()V
    return-void
.end method

.method public static style()Lcom/kongzue/dialogx/style/MaterialStyle;
  .registers 1
  .line 20
    new-instance v0, Lcom/kongzue/dialogx/style/MaterialStyle;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/style/MaterialStyle;-><init>()V
    return-object v0
.end method

.method public enterAnimResId()I
  .registers 2
  .line 30
    sget v0, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_enter:I
    return v0
.end method

.method public exitAnimResId()I
  .registers 2
  .line 35
    sget v0, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_exit:I
    return v0
.end method

.method public horizontalButtonOrder()[I
  .registers 5
    const/4 v0, 2
    const/4 v1, 1
    const/4 v2, 3
    const/4 v3, 4
  .line 45
    filled-new-array { v2, v3, v0, v1 }, [I
    move-result-object v0
    return-object v0
.end method

.method public layout(Z)I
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
  .line 25
    sget p1, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_material:I
    goto :L1
  :L0
    sget p1, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_material_dark:I
  :L1
    return p1
.end method

.method public messageDialogBlurSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
  .registers 2
    const/4 v0, 0
    return-object v0
.end method

.method public overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
  .registers 2
  .line 140
    new-instance v0, Lcom/kongzue/dialogx/style/MaterialStyle$4;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/style/MaterialStyle$4;-><init>(Lcom/kongzue/dialogx/style/MaterialStyle;)V
    return-object v0
.end method

.method public overrideHorizontalButtonRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$HorizontalButtonRes;
  .registers 2
  .line 65
    new-instance v0, Lcom/kongzue/dialogx/style/MaterialStyle$1;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/style/MaterialStyle$1;-><init>(Lcom/kongzue/dialogx/style/MaterialStyle;)V
    return-object v0
.end method

.method public overrideVerticalButtonRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$VerticalButtonRes;
  .registers 2
  .line 85
    new-instance v0, Lcom/kongzue/dialogx/style/MaterialStyle$2;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/style/MaterialStyle$2;-><init>(Lcom/kongzue/dialogx/style/MaterialStyle;)V
    return-object v0
.end method

.method public overrideWaitTipRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;
  .registers 2
  .line 105
    new-instance v0, Lcom/kongzue/dialogx/style/MaterialStyle$3;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/style/MaterialStyle$3;-><init>(Lcom/kongzue/dialogx/style/MaterialStyle;)V
    return-object v0
.end method

.method public popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
  .registers 2
  .line 262
    new-instance v0, Lcom/kongzue/dialogx/style/MaterialStyle$7;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/style/MaterialStyle$7;-><init>(Lcom/kongzue/dialogx/style/MaterialStyle;)V
    return-object v0
.end method

.method public popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
  .registers 2
  .line 232
    new-instance v0, Lcom/kongzue/dialogx/style/MaterialStyle$6;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/style/MaterialStyle$6;-><init>(Lcom/kongzue/dialogx/style/MaterialStyle;)V
    return-object v0
.end method

.method public popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
  .registers 2
  .line 202
    new-instance v0, Lcom/kongzue/dialogx/style/MaterialStyle$5;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/style/MaterialStyle$5;-><init>(Lcom/kongzue/dialogx/style/MaterialStyle;)V
    return-object v0
.end method

.method public splitColorRes(Z)I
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

.method public splitWidthPx()I
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public verticalButtonOrder()[I
  .registers 4
    const/4 v0, 3
    const/4 v1, 2
    const/4 v2, 1
  .line 40
    filled-new-array { v2, v0, v1 }, [I
    move-result-object v0
    return-object v0
.end method
