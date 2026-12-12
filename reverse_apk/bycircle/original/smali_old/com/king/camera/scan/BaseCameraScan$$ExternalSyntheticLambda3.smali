.class public final synthetic Lcom/king/camera/scan/BaseCameraScan$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/king/camera/scan/BaseCameraScan;

.method public synthetic constructor <init>(Lcom/king/camera/scan/BaseCameraScan;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/king/camera/scan/BaseCameraScan$$ExternalSyntheticLambda3;->f$0:Lcom/king/camera/scan/BaseCameraScan;
    return-void
.end method

.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .registers 4
  .line 0
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan$$ExternalSyntheticLambda3;->f$0:Lcom/king/camera/scan/BaseCameraScan;
    invoke-virtual { v0, p1, p2 }, Lcom/king/camera/scan/BaseCameraScan;->lambda$initData$2$com\u002dking\u002dcamera\u002dscan\u002dBaseCameraScan(Landroid/view/View;Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
.end method
