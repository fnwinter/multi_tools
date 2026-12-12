.class Lcom/kongzue/dialogx/style/MaterialStyle$7;
.super Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
.source "MaterialStyle.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/style/MaterialStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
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
  .line 262
    iput-object p1, p0, Lcom/kongzue/dialogx/style/MaterialStyle$7;->this$0:Lcom/kongzue/dialogx/style/MaterialStyle;
    invoke-direct { p0, p1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;-><init>(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)V
    return-void
.end method

.method public backgroundMaskColorRes()I
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public blurBackgroundSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
  .registers 2
    const/4 v0, 0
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
  .line 265
    sget p1, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_popmenu_material:I
    goto :L1
  :L0
    sget p1, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_popmenu_material_dark:I
  :L1
    return p1
.end method

.method public overrideMenuDividerDrawableRes(Z)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "b"
    }
  .end annotation
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public overrideMenuDividerHeight(Z)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "b"
    }
  .end annotation
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public overrideMenuItemBackgroundRes(ZIIZ)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "b",
      "i",
      "i1",
      "b1"
    }
  .end annotation
  .registers 5
    const/4 p1, 0
    return p1
.end method

.method public overrideMenuItemLayoutRes(Z)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "b"
    }
  .end annotation
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public overrideMenuTextColor(Z)I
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
  .line 290
    sget p1, Lcom/kongzue/dialogx/R$color;->black90:I
    goto :L1
  :L0
    sget p1, Lcom/kongzue/dialogx/R$color;->white90:I
  :L1
    return p1
.end method

.method public overrideSelectionMenuBackgroundColor(Z)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "b"
    }
  .end annotation
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public paddingVertical()I
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public selectionImageTint(Z)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "b"
    }
  .end annotation
  .registers 2
    const/4 p1, 0
    return p1
.end method
