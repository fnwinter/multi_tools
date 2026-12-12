.class public final Lcom/ltwoo/estep/databinding/FragProductBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "FragProductBinding.java"

.field public final banner:Lcom/youth/banner/Banner;

.field private final rootView:Landroidx/core/widget/NestedScrollView;

.field public final rvProductCate:Landroidx/recyclerview/widget/RecyclerView;

.field public final rvProductList:Landroidx/recyclerview/widget/RecyclerView;

.method private constructor <init>(Landroidx/core/widget/NestedScrollView;Lcom/youth/banner/Banner;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "rootView",
      "banner",
      "rvProductCate",
      "rvProductList"
    }
  .end annotation
  .registers 5
  .line 33
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 34
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/FragProductBinding;->rootView:Landroidx/core/widget/NestedScrollView;
  .line 35
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/FragProductBinding;->banner:Lcom/youth/banner/Banner;
  .line 36
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/FragProductBinding;->rvProductCate:Landroidx/recyclerview/widget/RecyclerView;
  .line 37
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/FragProductBinding;->rvProductList:Landroidx/recyclerview/widget/RecyclerView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/FragProductBinding;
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
    sget v0, Lcom/ltwoo/estep/R$id;->banner:I
  .line 68
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Lcom/youth/banner/Banner;
    if-eqz v1, :L0
  .line 73
    sget v0, Lcom/ltwoo/estep/R$id;->rv_product_cate:I
  .line 74
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v2, :L0
  .line 79
    sget v0, Lcom/ltwoo/estep/R$id;->rv_product_list:I
  .line 80
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v3, :L0
  .line 85
    new-instance v0, Lcom/ltwoo/estep/databinding/FragProductBinding;
    check-cast p0, Landroidx/core/widget/NestedScrollView;
    invoke-direct { v0, p0, v1, v2, v3 }, Lcom/ltwoo/estep/databinding/FragProductBinding;-><init>(Landroidx/core/widget/NestedScrollView;Lcom/youth/banner/Banner;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView;)V
    return-object v0
  :L0
  .line 88
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 89
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/FragProductBinding;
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
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/FragProductBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragProductBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragProductBinding;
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
    sget v0, Lcom/ltwoo/estep/R$layout;->frag_product:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 56
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 58
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/FragProductBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/FragProductBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 19
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/FragProductBinding;->getRoot()Landroidx/core/widget/NestedScrollView;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/core/widget/NestedScrollView;
  .registers 2
  .line 43
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/FragProductBinding;->rootView:Landroidx/core/widget/NestedScrollView;
    return-object v0
.end method
