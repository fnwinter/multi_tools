.class Lcom/kongzue/dialogx/style/MaterialStyle$4;
.super Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
.source "MaterialStyle.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/style/MaterialStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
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
  .line 140
    iput-object p1, p0, Lcom/kongzue/dialogx/style/MaterialStyle$4;->this$0:Lcom/kongzue/dialogx/style/MaterialStyle;
    invoke-direct { p0, p1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;-><init>(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)V
    return-void
.end method

.method public overrideBottomDialogMaxHeight()F
  .registers 2
    const v0, 1058642330
    return v0
.end method

.method public overrideDialogLayout(Z)I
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
  .line 149
    sget p1, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_bottom_material:I
    goto :L1
  :L0
    sget p1, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_bottom_material_dark:I
  :L1
    return p1
.end method

.method public overrideMenuDividerDrawableRes(Z)I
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
  .line 154
    sget p1, Lcom/kongzue/dialogx/R$drawable;->rect_dialogx_material_menu_split_divider:I
    goto :L1
  :L0
    sget p1, Lcom/kongzue/dialogx/R$drawable;->rect_dialogx_material_menu_split_divider_night:I
  :L1
    return p1
.end method

.method public overrideMenuDividerHeight(Z)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "light"
    }
  .end annotation
  .registers 2
    const/4 p1, 1
    return p1
.end method

.method public overrideMenuItemLayout(ZIIZ)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "light",
      "index",
      "count",
      "isContentVisibility"
    }
  .end annotation
  .registers 5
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
  .line 164
    sget p1, Lcom/kongzue/dialogx/R$color;->black90:I
    goto :L1
  :L0
    sget p1, Lcom/kongzue/dialogx/R$color;->white90:I
  :L1
    return p1
.end method

.method public overrideMultiSelectionImage(ZZ)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "light",
      "isSelected"
    }
  .end annotation
  .registers 3
    if-eqz p2, :L0
  .line 194
    sget p1, Lcom/kongzue/dialogx/R$mipmap;->img_dialogx_bottom_menu_material_item_multi_selection:I
    goto :L1
  :L0
    sget p1, Lcom/kongzue/dialogx/R$mipmap;->img_dialogx_bottom_menu_material_item_non_multi_select:I
  :L1
    return p1
.end method

.method public overrideSelectionImage(ZZ)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "light",
      "isSelected"
    }
  .end annotation
  .registers 3
    if-eqz p2, :L0
  .line 189
    sget p1, Lcom/kongzue/dialogx/R$mipmap;->img_dialogx_bottom_menu_material_item_selection:I
    goto :L1
  :L0
    sget p1, Lcom/kongzue/dialogx/R$mipmap;->img_dialogx_bottom_menu_material_item_non_select:I
  :L1
    return p1
.end method

.method public overrideSelectionMenuBackgroundColor(Z)I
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

.method public selectionImageTint(Z)Z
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

.method public touchSlide()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method
