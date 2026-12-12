.class public Lcom/ltwoo/estep/view/CusWheelViewPicker$OnWheelViewListener;
.super Ljava/lang/Object;
.source "CusWheelViewPicker.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/view/CusWheelViewPicker;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "OnWheelViewListener"
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 36
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onSelected(ILjava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "selectedIndex",
      "item"
    }
  .end annotation
  .registers 3
    return-void
.end method
