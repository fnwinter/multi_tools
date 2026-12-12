.class Lcom/google/android/material/sidesheet/SideSheetDialog$1;
.super Lcom/google/android/material/sidesheet/SideSheetCallback;
.source "SideSheetDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/sidesheet/SideSheetDialog;->addSheetCancelOnHideCallback(Lcom/google/android/material/sidesheet/Sheet;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/sidesheet/SideSheetDialog;

.method constructor <init>(Lcom/google/android/material/sidesheet/SideSheetDialog;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 57
    iput-object p1, p0, Lcom/google/android/material/sidesheet/SideSheetDialog$1;->this$0:Lcom/google/android/material/sidesheet/SideSheetDialog;
    invoke-direct { p0 }, Lcom/google/android/material/sidesheet/SideSheetCallback;-><init>()V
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
  .line 61
    iget-object p1, p0, Lcom/google/android/material/sidesheet/SideSheetDialog$1;->this$0:Lcom/google/android/material/sidesheet/SideSheetDialog;
    invoke-virtual { p1 }, Lcom/google/android/material/sidesheet/SideSheetDialog;->cancel()V
  :L0
    return-void
.end method
