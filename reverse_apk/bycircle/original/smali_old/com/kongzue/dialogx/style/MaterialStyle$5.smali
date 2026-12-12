.class Lcom/kongzue/dialogx/style/MaterialStyle$5;
.super Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
.source "MaterialStyle.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/style/MaterialStyle;->popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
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
  .line 202
    iput-object p1, p0, Lcom/kongzue/dialogx/style/MaterialStyle$5;->this$0:Lcom/kongzue/dialogx/style/MaterialStyle;
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;-><init>()V
    return-void
.end method

.method public align()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
  .registers 2
  .line 210
    sget-object v0, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;->BOTTOM:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    return-object v0
.end method

.method public enterAnimResId(Z)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "light"
    }
  .end annotation
  .registers 2
  .line 215
    sget p1, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_enter:I
    return p1
.end method

.method public exitAnimResId(Z)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "light"
    }
  .end annotation
  .registers 2
  .line 220
    sget p1, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_exit:I
    return p1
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
  .line 205
    sget p1, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_poptip_material:I
    goto :L1
  :L0
    sget p1, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_poptip_material_dark:I
  :L1
    return p1
.end method

.method public tintIcon()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method
