.class public final Lcom/ltwoo/estep/databinding/ActProductDetailBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ActProductDetailBinding.java"

.field public final productDetailImg:Landroid/widget/ImageView;

.field public final productDetailTitle:Landroid/widget/TextView;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final rvSpec:Landroidx/recyclerview/widget/RecyclerView;

.field public final top:Lcom/ltwoo/estep/databinding/ProductTopBarBinding;

.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroidx/recyclerview/widget/RecyclerView;Lcom/ltwoo/estep/databinding/ProductTopBarBinding;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "rootView",
      "productDetailImg",
      "productDetailTitle",
      "rvSpec",
      "top"
    }
  .end annotation
  .registers 6
  .line 38
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 39
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ActProductDetailBinding;->rootView:Landroid/widget/LinearLayout;
  .line 40
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ActProductDetailBinding;->productDetailImg:Landroid/widget/ImageView;
  .line 41
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ActProductDetailBinding;->productDetailTitle:Landroid/widget/TextView;
  .line 42
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ActProductDetailBinding;->rvSpec:Landroidx/recyclerview/widget/RecyclerView;
  .line 43
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ActProductDetailBinding;->top:Lcom/ltwoo/estep/databinding/ProductTopBarBinding;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActProductDetailBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 9
  .line 73
    sget v0, Lcom/ltwoo/estep/R$id;->product_detail_img:I
  .line 74
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/ImageView;
    if-eqz v4, :L0
  .line 79
    sget v0, Lcom/ltwoo/estep/R$id;->product_detail_title:I
  .line 80
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/TextView;
    if-eqz v5, :L0
  .line 85
    sget v0, Lcom/ltwoo/estep/R$id;->rv_spec:I
  .line 86
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v6, :L0
  .line 91
    sget v0, Lcom/ltwoo/estep/R$id;->top:I
  .line 92
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L0
  .line 96
    invoke-static { v1 }, Lcom/ltwoo/estep/databinding/ProductTopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ProductTopBarBinding;
    move-result-object v7
  .line 98
    new-instance v0, Lcom/ltwoo/estep/databinding/ActProductDetailBinding;
    move-object v3, p0
    check-cast v3, Landroid/widget/LinearLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v7 }, Lcom/ltwoo/estep/databinding/ActProductDetailBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroidx/recyclerview/widget/RecyclerView;Lcom/ltwoo/estep/databinding/ProductTopBarBinding;)V
    return-object v0
  :L0
  .line 101
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 102
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ActProductDetailBinding;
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
  .line 54
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ActProductDetailBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActProductDetailBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActProductDetailBinding;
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
  .line 60
    sget v0, Lcom/ltwoo/estep/R$layout;->act_product_detail:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 62
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 64
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ActProductDetailBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActProductDetailBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 20
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ActProductDetailBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 49
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ActProductDetailBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
