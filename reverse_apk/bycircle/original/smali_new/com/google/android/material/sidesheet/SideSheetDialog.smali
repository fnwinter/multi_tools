.class public Lcom/google/android/material/sidesheet/SideSheetDialog;
.super Lcom/google/android/material/sidesheet/SheetDialog;
.source "SideSheetDialog.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/google/android/material/sidesheet/SheetDialog<",
    "Lcom/google/android/material/sidesheet/SideSheetCallback;",
    ">;"
  }
.end annotation

.field private final static SIDE_SHEET_DIALOG_DEFAULT_THEME_RES:I

.field private final static SIDE_SHEET_DIALOG_THEME_ATTR:I

.method static constructor <clinit>()V
  .registers 1
  .line 41
    sget v0, Lcom/google/android/material/R$attr;->sideSheetDialogTheme:I
    sput v0, Lcom/google/android/material/sidesheet/SideSheetDialog;->SIDE_SHEET_DIALOG_THEME_ATTR:I
  .line 42
    sget v0, Lcom/google/android/material/R$style;->Theme_Material3_Light_SideSheetDialog:I
    sput v0, Lcom/google/android/material/sidesheet/SideSheetDialog;->SIDE_SHEET_DIALOG_DEFAULT_THEME_RES:I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 46
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/sidesheet/SideSheetDialog;-><init>(Landroid/content/Context;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
  .registers 5
  .line 50
    sget v0, Lcom/google/android/material/sidesheet/SideSheetDialog;->SIDE_SHEET_DIALOG_THEME_ATTR:I
    sget v1, Lcom/google/android/material/sidesheet/SideSheetDialog;->SIDE_SHEET_DIALOG_DEFAULT_THEME_RES:I
    invoke-direct { p0, p1, p2, v0, v1 }, Lcom/google/android/material/sidesheet/SheetDialog;-><init>(Landroid/content/Context;III)V
    return-void
.end method

.method addSheetCancelOnHideCallback(Lcom/google/android/material/sidesheet/Sheet;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/android/material/sidesheet/Sheet<",
      "Lcom/google/android/material/sidesheet/SideSheetCallback;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 56
    new-instance v0, Lcom/google/android/material/sidesheet/SideSheetDialog$1;
    invoke-direct { v0, p0 }, Lcom/google/android/material/sidesheet/SideSheetDialog$1;-><init>(Lcom/google/android/material/sidesheet/SideSheetDialog;)V
    invoke-interface { p1, v0 }, Lcom/google/android/material/sidesheet/Sheet;->addCallback(Lcom/google/android/material/sidesheet/SheetCallback;)V
    return-void
.end method

.method public bridge synthetic cancel()V
  .registers 1
  .line 39
    invoke-super { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->cancel()V
    return-void
.end method

.method public bridge synthetic getBehavior()Lcom/google/android/material/sidesheet/Sheet;
  .registers 2
  .line 39
    invoke-virtual { p0 }, Lcom/google/android/material/sidesheet/SideSheetDialog;->getBehavior()Lcom/google/android/material/sidesheet/SideSheetBehavior;
    move-result-object v0
    return-object v0
.end method

.method public getBehavior()Lcom/google/android/material/sidesheet/SideSheetBehavior;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/google/android/material/sidesheet/SideSheetBehavior<",
      "+",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 102
    invoke-super { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->getBehavior()Lcom/google/android/material/sidesheet/Sheet;
    move-result-object v0
  .line 103
    instance-of v1, v0, Lcom/google/android/material/sidesheet/SideSheetBehavior;
    if-eqz v1, :L0
  .line 106
    check-cast v0, Lcom/google/android/material/sidesheet/SideSheetBehavior;
    return-object v0
  :L0
  .line 104
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "The view is not associated with SideSheetBehavior"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method getBehaviorFromSheet(Landroid/widget/FrameLayout;)Lcom/google/android/material/sidesheet/Sheet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/widget/FrameLayout;",
      ")",
      "Lcom/google/android/material/sidesheet/Sheet<",
      "Lcom/google/android/material/sidesheet/SideSheetCallback;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 85
    invoke-static { p1 }, Lcom/google/android/material/sidesheet/SideSheetBehavior;->from(Landroid/view/View;)Lcom/google/android/material/sidesheet/SideSheetBehavior;
    move-result-object p1
    return-object p1
.end method

.method getDialogId()I
  .registers 2
  .line 79
    sget v0, Lcom/google/android/material/R$id;->m3_side_sheet:I
    return v0
.end method

.method getLayoutResId()I
  .registers 2
  .line 73
    sget v0, Lcom/google/android/material/R$layout;->m3_side_sheet_dialog:I
    return v0
.end method

.method getStateOnStart()I
  .registers 2
    const/4 v0, 3
    return v0
.end method

.method public bridge synthetic isDismissWithSheetAnimationEnabled()Z
  .registers 2
  .line 39
    invoke-super { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->isDismissWithSheetAnimationEnabled()Z
    move-result v0
    return v0
.end method

.method public bridge synthetic onAttachedToWindow()V
  .registers 1
  .line 39
    invoke-super { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->onAttachedToWindow()V
    return-void
.end method

.method public bridge synthetic onDetachedFromWindow()V
  .registers 1
  .line 39
    invoke-super { p0 }, Lcom/google/android/material/sidesheet/SheetDialog;->onDetachedFromWindow()V
    return-void
.end method

.method public bridge synthetic setCancelable(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 39
    invoke-super { p0, p1 }, Lcom/google/android/material/sidesheet/SheetDialog;->setCancelable(Z)V
    return-void
.end method

.method public bridge synthetic setCanceledOnTouchOutside(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 39
    invoke-super { p0, p1 }, Lcom/google/android/material/sidesheet/SheetDialog;->setCanceledOnTouchOutside(Z)V
    return-void
.end method

.method public bridge synthetic setContentView(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 39
    invoke-super { p0, p1 }, Lcom/google/android/material/sidesheet/SheetDialog;->setContentView(I)V
    return-void
.end method

.method public bridge synthetic setContentView(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 39
    invoke-super { p0, p1 }, Lcom/google/android/material/sidesheet/SheetDialog;->setContentView(Landroid/view/View;)V
    return-void
.end method

.method public bridge synthetic setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      null,
      null
    }
  .end annotation
  .registers 3
  .line 39
    invoke-super { p0, p1, p2 }, Lcom/google/android/material/sidesheet/SheetDialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method public bridge synthetic setDismissWithSheetAnimationEnabled(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 39
    invoke-super { p0, p1 }, Lcom/google/android/material/sidesheet/SheetDialog;->setDismissWithSheetAnimationEnabled(Z)V
    return-void
.end method

.method public bridge synthetic setSheetEdge(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 39
    invoke-super { p0, p1 }, Lcom/google/android/material/sidesheet/SheetDialog;->setSheetEdge(I)V
    return-void
.end method
