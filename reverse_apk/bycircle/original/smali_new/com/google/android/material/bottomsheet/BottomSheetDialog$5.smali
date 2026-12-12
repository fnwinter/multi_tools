.class Lcom/google/android/material/bottomsheet/BottomSheetDialog$5;
.super Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;
.source "BottomSheetDialog.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/bottomsheet/BottomSheetDialog;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/bottomsheet/BottomSheetDialog;

.method constructor <init>(Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 424
    iput-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetDialog;
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;-><init>()V
    return-void
.end method

.method public onSlide(Landroid/view/View;F)V
  .registers 3
    return-void
.end method

.method public onStateChanged(Landroid/view/View;I)V
  .registers 3
    const/4 p1, 5
    if-ne p2, p1, :L0
  .line 429
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog$5;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetDialog;
    invoke-virtual { p1 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->cancel()V
  :L0
    return-void
.end method
