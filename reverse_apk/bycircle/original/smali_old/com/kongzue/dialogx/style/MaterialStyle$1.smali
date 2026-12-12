.class Lcom/kongzue/dialogx/style/MaterialStyle$1;
.super Lcom/kongzue/dialogx/interfaces/DialogXStyle$HorizontalButtonRes;
.source "MaterialStyle.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/style/MaterialStyle;->overrideHorizontalButtonRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$HorizontalButtonRes;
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
  .line 65
    iput-object p1, p0, Lcom/kongzue/dialogx/style/MaterialStyle$1;->this$0:Lcom/kongzue/dialogx/style/MaterialStyle;
    invoke-direct { p0, p1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$HorizontalButtonRes;-><init>(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)V
    return-void
.end method

.method public overrideHorizontalCancelButtonBackgroundRes(IZ)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "visibleButtonCount",
      "light"
    }
  .end annotation
  .registers 3
    if-eqz p2, :L0
  .line 73
    sget p1, Lcom/kongzue/dialogx/R$drawable;->button_dialogx_material_light:I
    goto :L1
  :L0
    sget p1, Lcom/kongzue/dialogx/R$drawable;->button_dialogx_material_night:I
  :L1
    return p1
.end method

.method public overrideHorizontalOkButtonBackgroundRes(IZ)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "visibleButtonCount",
      "light"
    }
  .end annotation
  .registers 3
    if-eqz p2, :L0
  .line 68
    sget p1, Lcom/kongzue/dialogx/R$drawable;->button_dialogx_material_light:I
    goto :L1
  :L0
    sget p1, Lcom/kongzue/dialogx/R$drawable;->button_dialogx_material_night:I
  :L1
    return p1
.end method

.method public overrideHorizontalOtherButtonBackgroundRes(IZ)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "visibleButtonCount",
      "light"
    }
  .end annotation
  .registers 3
    if-eqz p2, :L0
  .line 78
    sget p1, Lcom/kongzue/dialogx/R$drawable;->button_dialogx_material_light:I
    goto :L1
  :L0
    sget p1, Lcom/kongzue/dialogx/R$drawable;->button_dialogx_material_night:I
  :L1
    return p1
.end method
