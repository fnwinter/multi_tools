.class public final Lcom/ltwoo/estep/databinding/ItemPicBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ItemPicBinding.java"

.field public final ivImage:Lcom/ltwoo/estep/view/SquareImageView;

.field private final rootView:Lcom/ltwoo/estep/view/SquareImageView;

.method private constructor <init>(Lcom/ltwoo/estep/view/SquareImageView;Lcom/ltwoo/estep/view/SquareImageView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "rootView",
      "ivImage"
    }
  .end annotation
  .registers 3
  .line 22
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 23
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ItemPicBinding;->rootView:Lcom/ltwoo/estep/view/SquareImageView;
  .line 24
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ItemPicBinding;->ivImage:Lcom/ltwoo/estep/view/SquareImageView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemPicBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 2
    if-eqz p0, :L0
  .line 54
    check-cast p0, Lcom/ltwoo/estep/view/SquareImageView;
  .line 56
    new-instance v0, Lcom/ltwoo/estep/databinding/ItemPicBinding;
    invoke-direct { v0, p0, p0 }, Lcom/ltwoo/estep/databinding/ItemPicBinding;-><init>(Lcom/ltwoo/estep/view/SquareImageView;Lcom/ltwoo/estep/view/SquareImageView;)V
    return-object v0
  :L0
  .line 51
    new-instance p0, Ljava/lang/NullPointerException;
    const-string v0, "rootView"
    invoke-direct { p0, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ItemPicBinding;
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
  .line 35
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ItemPicBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemPicBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemPicBinding;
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
  .line 41
    sget v0, Lcom/ltwoo/estep/R$layout;->item_pic:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 43
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 45
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ItemPicBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemPicBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 15
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ItemPicBinding;->getRoot()Lcom/ltwoo/estep/view/SquareImageView;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Lcom/ltwoo/estep/view/SquareImageView;
  .registers 2
  .line 30
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ItemPicBinding;->rootView:Lcom/ltwoo/estep/view/SquareImageView;
    return-object v0
.end method
