.class public final synthetic Lcom/google/android/material/snackbar/Snackbar$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/google/android/material/snackbar/Snackbar;

.field public final synthetic f$1:Landroid/view/View$OnClickListener;

.method public synthetic constructor <init>(Lcom/google/android/material/snackbar/Snackbar;Landroid/view/View$OnClickListener;)V
  .registers 3
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/snackbar/Snackbar$$ExternalSyntheticLambda0;->f$0:Lcom/google/android/material/snackbar/Snackbar;
    iput-object p2, p0, Lcom/google/android/material/snackbar/Snackbar$$ExternalSyntheticLambda0;->f$1:Landroid/view/View$OnClickListener;
    return-void
.end method

.method public final onClick(Landroid/view/View;)V
  .registers 4
  .line 0
    iget-object v0, p0, Lcom/google/android/material/snackbar/Snackbar$$ExternalSyntheticLambda0;->f$0:Lcom/google/android/material/snackbar/Snackbar;
    iget-object v1, p0, Lcom/google/android/material/snackbar/Snackbar$$ExternalSyntheticLambda0;->f$1:Landroid/view/View$OnClickListener;
    invoke-virtual { v0, v1, p1 }, Lcom/google/android/material/snackbar/Snackbar;->lambda$setAction$0$com\u002dgoogle\u002dandroid\u002dmaterial\u002dsnackbar\u002dSnackbar(Landroid/view/View$OnClickListener;Landroid/view/View;)V
    return-void
.end method
