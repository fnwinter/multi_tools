.class public final Lcom/ltwoo/estep/databinding/DialogMenuBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "DialogMenuBinding.java"

.field public final ivCancel:Landroid/widget/ImageView;

.field public final ivConfirm:Landroid/widget/ImageView;

.field public final menuTitle:Landroid/widget/TextView;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final view5:Landroid/view/View;

.field public final wpMenu:Lcom/aigestudio/wheelpicker/WheelPicker;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/view/View;Lcom/aigestudio/wheelpicker/WheelPicker;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "rootView",
      "ivCancel",
      "ivConfirm",
      "menuTitle",
      "view5",
      "wpMenu"
    }
  .end annotation
  .registers 7
  .line 41
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 42
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/DialogMenuBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 43
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/DialogMenuBinding;->ivCancel:Landroid/widget/ImageView;
  .line 44
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/DialogMenuBinding;->ivConfirm:Landroid/widget/ImageView;
  .line 45
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/DialogMenuBinding;->menuTitle:Landroid/widget/TextView;
  .line 46
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/DialogMenuBinding;->view5:Landroid/view/View;
  .line 47
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/DialogMenuBinding;->wpMenu:Lcom/aigestudio/wheelpicker/WheelPicker;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/DialogMenuBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 10
  .line 77
    sget v0, Lcom/ltwoo/estep/R$id;->iv_cancel:I
  .line 78
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/ImageView;
    if-eqz v4, :L0
  .line 83
    sget v0, Lcom/ltwoo/estep/R$id;->iv_confirm:I
  .line 84
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/ImageView;
    if-eqz v5, :L0
  .line 89
    sget v0, Lcom/ltwoo/estep/R$id;->menu_title:I
  .line 90
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/TextView;
    if-eqz v6, :L0
  .line 95
    sget v0, Lcom/ltwoo/estep/R$id;->view5:I
  .line 96
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v7
    if-eqz v7, :L0
  .line 101
    sget v0, Lcom/ltwoo/estep/R$id;->wp_menu:I
  .line 102
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Lcom/aigestudio/wheelpicker/WheelPicker;
    if-eqz v8, :L0
  .line 107
    new-instance v0, Lcom/ltwoo/estep/databinding/DialogMenuBinding;
    move-object v3, p0
    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v8 }, Lcom/ltwoo/estep/databinding/DialogMenuBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/view/View;Lcom/aigestudio/wheelpicker/WheelPicker;)V
    return-object v0
  :L0
  .line 110
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 111
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/DialogMenuBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "inflater"
    }
  .end annotation
  .registers 3
    const/4 v0, 0
    const/4 v1, 0
  .line 58
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/DialogMenuBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/DialogMenuBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/DialogMenuBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "inflater",
      "parent",
      "attachToParent"
    }
  .end annotation
  .registers 5
  .line 64
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_menu:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 66
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 68
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/DialogMenuBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/DialogMenuBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 20
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/DialogMenuBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 53
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/DialogMenuBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
