.class public final Lcom/ltwoo/estep/databinding/ActStartUpBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ActStartUpBinding.java"

.field public final clRoot:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final ivBg:Landroid/widget/ImageView;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final textView31:Landroid/widget/TextView;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/TextView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "rootView",
      "clRoot",
      "ivBg",
      "textView31"
    }
  .end annotation
  .registers 5
  .line 33
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 34
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ActStartUpBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 35
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ActStartUpBinding;->clRoot:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 36
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ActStartUpBinding;->ivBg:Landroid/widget/ImageView;
  .line 37
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ActStartUpBinding;->textView31:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActStartUpBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 5
  .line 67
    move-object v0, p0
    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 69
    sget v1, Lcom/ltwoo/estep/R$id;->iv_bg:I
  .line 70
    invoke-static { p0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/ImageView;
    if-eqz v2, :L0
  .line 75
    sget v1, Lcom/ltwoo/estep/R$id;->textView31:I
  .line 76
    invoke-static { p0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/TextView;
    if-eqz v3, :L0
  .line 81
    new-instance p0, Lcom/ltwoo/estep/databinding/ActStartUpBinding;
    invoke-direct { p0, v0, v0, v2, v3 }, Lcom/ltwoo/estep/databinding/ActStartUpBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/TextView;)V
    return-object p0
  :L0
  .line 83
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v1 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 84
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ActStartUpBinding;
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
  .line 48
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ActStartUpBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActStartUpBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActStartUpBinding;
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
  .line 54
    sget v0, Lcom/ltwoo/estep/R$layout;->act_start_up:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 56
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 58
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ActStartUpBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActStartUpBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 19
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ActStartUpBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 43
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ActStartUpBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
