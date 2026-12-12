.class Lcom/kongzue/dialogx/style/MaterialStyle$2;
.super Lcom/kongzue/dialogx/interfaces/DialogXStyle$VerticalButtonRes;
.source "MaterialStyle.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/style/MaterialStyle;->overrideVerticalButtonRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$VerticalButtonRes;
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
  .line 85
    iput-object p1, p0, Lcom/kongzue/dialogx/style/MaterialStyle$2;->this$0:Lcom/kongzue/dialogx/style/MaterialStyle;
    invoke-direct { p0, p1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$VerticalButtonRes;-><init>(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)V
    return-void
.end method

.method public overrideVerticalCancelButtonBackgroundRes(IZ)I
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
  .line 93
    sget p1, Lcom/kongzue/dialogx/R$drawable;->button_dialogx_material_light:I
    goto :L1
  :L0
    sget p1, Lcom/kongzue/dialogx/R$drawable;->button_dialogx_material_night:I
  :L1
    return p1
.end method

.method public overrideVerticalOkButtonBackgroundRes(IZ)I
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
  .line 88
    sget p1, Lcom/kongzue/dialogx/R$drawable;->button_dialogx_material_light:I
    goto :L1
  :L0
    sget p1, Lcom/kongzue/dialogx/R$drawable;->button_dialogx_material_night:I
  :L1
    return p1
.end method

.method public overrideVerticalOtherButtonBackgroundRes(IZ)I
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
  .line 98
    sget p1, Lcom/kongzue/dialogx/R$drawable;->button_dialogx_material_light:I
    goto :L1
  :L0
    sget p1, Lcom/kongzue/dialogx/R$drawable;->button_dialogx_material_night:I
  :L1
    return p1
.end method
