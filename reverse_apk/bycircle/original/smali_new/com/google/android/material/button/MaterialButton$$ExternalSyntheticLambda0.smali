.class public final synthetic Lcom/google/android/material/button/MaterialButton$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/shape/MaterialShapeDrawable$OnCornerSizeChangeListener;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/google/android/material/button/MaterialButton;

.method public synthetic constructor <init>(Lcom/google/android/material/button/MaterialButton;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/button/MaterialButton$$ExternalSyntheticLambda0;->f$0:Lcom/google/android/material/button/MaterialButton;
    return-void
.end method

.method public final onCornerSizeChange(F)V
  .registers 3
  .line 0
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButton$$ExternalSyntheticLambda0;->f$0:Lcom/google/android/material/button/MaterialButton;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/button/MaterialButton;->lambda$setOpticalCenterEnabled$0$com\u002dgoogle\u002dandroid\u002dmaterial\u002dbutton\u002dMaterialButton(F)V
    return-void
.end method
