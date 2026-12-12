.class public final Lcom/ltwoo/estep/databinding/ActProductListBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ActProductListBinding.java"

.field public final productVp:Landroidx/viewpager/widget/ViewPager;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final tabLayout:Lcom/angcyo/tablayout/DslTabLayout;

.field public final top:Lcom/ltwoo/estep/databinding/ProductTopBarBinding;

.method private constructor <init>(Landroid/widget/LinearLayout;Landroidx/viewpager/widget/ViewPager;Lcom/angcyo/tablayout/DslTabLayout;Lcom/ltwoo/estep/databinding/ProductTopBarBinding;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "rootView",
      "productVp",
      "tabLayout",
      "top"
    }
  .end annotation
  .registers 5
  .line 33
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 34
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ActProductListBinding;->rootView:Landroid/widget/LinearLayout;
  .line 35
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ActProductListBinding;->productVp:Landroidx/viewpager/widget/ViewPager;
  .line 36
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ActProductListBinding;->tabLayout:Lcom/angcyo/tablayout/DslTabLayout;
  .line 37
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ActProductListBinding;->top:Lcom/ltwoo/estep/databinding/ProductTopBarBinding;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActProductListBinding;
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
    sget v0, Lcom/ltwoo/estep/R$id;->product_vp:I
  .line 68
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroidx/viewpager/widget/ViewPager;
    if-eqz v1, :L0
  .line 73
    sget v0, Lcom/ltwoo/estep/R$id;->tabLayout:I
  .line 74
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Lcom/angcyo/tablayout/DslTabLayout;
    if-eqz v2, :L0
  .line 79
    sget v0, Lcom/ltwoo/estep/R$id;->top:I
  .line 80
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :L0
  .line 84
    invoke-static { v3 }, Lcom/ltwoo/estep/databinding/ProductTopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ProductTopBarBinding;
    move-result-object v0
  .line 86
    new-instance v3, Lcom/ltwoo/estep/databinding/ActProductListBinding;
    check-cast p0, Landroid/widget/LinearLayout;
    invoke-direct { v3, p0, v1, v2, v0 }, Lcom/ltwoo/estep/databinding/ActProductListBinding;-><init>(Landroid/widget/LinearLayout;Landroidx/viewpager/widget/ViewPager;Lcom/angcyo/tablayout/DslTabLayout;Lcom/ltwoo/estep/databinding/ProductTopBarBinding;)V
    return-object v3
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

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ActProductListBinding;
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
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ActProductListBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActProductListBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActProductListBinding;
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
    sget v0, Lcom/ltwoo/estep/R$layout;->act_product_list:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 56
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 58
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ActProductListBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActProductListBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 19
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ActProductListBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 43
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ActProductListBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
