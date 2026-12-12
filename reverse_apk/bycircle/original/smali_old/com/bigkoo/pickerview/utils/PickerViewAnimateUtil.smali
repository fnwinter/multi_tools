.class public Lcom/bigkoo/pickerview/utils/PickerViewAnimateUtil;
.super Ljava/lang/Object;
.source "PickerViewAnimateUtil.java"

.field private final static INVALID:I = -1

.method public constructor <init>()V
  .registers 1
  .line 10
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static getAnimationResource(IZ)I
  .registers 3
    const/16 v0, 80
    if-eq p0, v0, :L0
    const/4 p0, -1
    return p0
  :L0
    if-eqz p1, :L1
  .line 22
    sget p0, Lcom/bigkoo/pickerview/R$anim;->pickerview_slide_in_bottom:I
    goto :L2
  :L1
    sget p0, Lcom/bigkoo/pickerview/R$anim;->pickerview_slide_out_bottom:I
  :L2
    return p0
.end method
