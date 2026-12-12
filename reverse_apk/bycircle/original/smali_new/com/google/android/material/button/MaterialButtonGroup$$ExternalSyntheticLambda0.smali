.class public final synthetic Lcom/google/android/material/button/MaterialButtonGroup$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.implements Ljava/util/Comparator;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/google/android/material/button/MaterialButtonGroup;

.method public synthetic constructor <init>(Lcom/google/android/material/button/MaterialButtonGroup;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonGroup$$ExternalSyntheticLambda0;->f$0:Lcom/google/android/material/button/MaterialButtonGroup;
    return-void
.end method

.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
  .registers 4
  .line 0
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonGroup$$ExternalSyntheticLambda0;->f$0:Lcom/google/android/material/button/MaterialButtonGroup;
    check-cast p1, Lcom/google/android/material/button/MaterialButton;
    check-cast p2, Lcom/google/android/material/button/MaterialButton;
    invoke-virtual { v0, p1, p2 }, Lcom/google/android/material/button/MaterialButtonGroup;->lambda$new$0$com\u002dgoogle\u002dandroid\u002dmaterial\u002dbutton\u002dMaterialButtonGroup(Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;)I
    move-result p1
    return p1
.end method
