.class public final Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ItemSelectPicBinding.java"

.field public final ivImage:Lcom/ltwoo/estep/view/SquareImageView;

.field public final ivPicDel:Landroid/widget/ImageView;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/ltwoo/estep/view/SquareImageView;Landroid/widget/ImageView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "rootView",
      "ivImage",
      "ivPicDel"
    }
  .end annotation
  .registers 4
  .line 30
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 31
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 32
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;->ivImage:Lcom/ltwoo/estep/view/SquareImageView;
  .line 33
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;->ivPicDel:Landroid/widget/ImageView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 4
  .line 63
    sget v0, Lcom/ltwoo/estep/R$id;->iv_image:I
  .line 64
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/view/SquareImageView;
    if-eqz v1, :L0
  .line 69
    sget v0, Lcom/ltwoo/estep/R$id;->iv_pic_del:I
  .line 70
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/ImageView;
    if-eqz v2, :L0
  .line 75
    new-instance v0, Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;
    check-cast p0, Landroidx/constraintlayout/widget/ConstraintLayout;
    invoke-direct { v0, p0, v1, v2 }, Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/ltwoo/estep/view/SquareImageView;Landroid/widget/ImageView;)V
    return-object v0
  :L0
  .line 77
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 78
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;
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
  .line 44
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;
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
  .line 50
    sget v0, Lcom/ltwoo/estep/R$layout;->item_select_pic:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 52
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 54
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 19
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 39
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ItemSelectPicBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
