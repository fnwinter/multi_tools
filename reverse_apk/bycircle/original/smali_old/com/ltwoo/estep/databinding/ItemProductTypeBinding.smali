.class public final Lcom/ltwoo/estep/databinding/ItemProductTypeBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ItemProductTypeBinding.java"

.field public final content1:Landroid/widget/TextView;

.field public final content2:Landroid/widget/TextView;

.field public final ll:Landroid/widget/LinearLayout;

.field private final rootView:Landroid/widget/LinearLayout;

.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "rootView",
      "content1",
      "content2",
      "ll"
    }
  .end annotation
  .registers 5
  .line 32
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 33
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ItemProductTypeBinding;->rootView:Landroid/widget/LinearLayout;
  .line 34
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ItemProductTypeBinding;->content1:Landroid/widget/TextView;
  .line 35
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ItemProductTypeBinding;->content2:Landroid/widget/TextView;
  .line 36
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ItemProductTypeBinding;->ll:Landroid/widget/LinearLayout;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemProductTypeBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 4
  .line 66
    sget v0, Lcom/ltwoo/estep/R$id;->content_1:I
  .line 67
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
    if-eqz v1, :L0
  .line 72
    sget v0, Lcom/ltwoo/estep/R$id;->content_2:I
  .line 73
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/TextView;
    if-eqz v2, :L0
  .line 78
    check-cast p0, Landroid/widget/LinearLayout;
  .line 80
    new-instance v0, Lcom/ltwoo/estep/databinding/ItemProductTypeBinding;
    invoke-direct { v0, p0, v1, v2, p0 }, Lcom/ltwoo/estep/databinding/ItemProductTypeBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V
    return-object v0
  :L0
  .line 82
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 83
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ItemProductTypeBinding;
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
  .line 47
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ItemProductTypeBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemProductTypeBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemProductTypeBinding;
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
  .line 53
    sget v0, Lcom/ltwoo/estep/R$layout;->item_product_type:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 55
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 57
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ItemProductTypeBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemProductTypeBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 18
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ItemProductTypeBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 42
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ItemProductTypeBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
