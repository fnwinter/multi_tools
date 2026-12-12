.class public final synthetic Lcom/google/android/material/button/MaterialButton$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/google/android/material/button/MaterialButton;

.method public synthetic constructor <init>(Lcom/google/android/material/button/MaterialButton;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/button/MaterialButton$$ExternalSyntheticLambda1;->f$0:Lcom/google/android/material/button/MaterialButton;
    return-void
.end method

.method public final run()V
  .registers 2
  .line 0
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButton$$ExternalSyntheticLambda1;->f$0:Lcom/google/android/material/button/MaterialButton;
    invoke-virtual { v0 }, Lcom/google/android/material/button/MaterialButton;->lambda$setOpticalCenterEnabled$1$com\u002dgoogle\u002dandroid\u002dmaterial\u002dbutton\u002dMaterialButton()V
    return-void
.end method
