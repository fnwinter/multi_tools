.class public final Lcom/ltwoo/estep/databinding/ItemCommunityImg1Binding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ItemCommunityImg1Binding.java"

.field public final commContentImg:Landroid/widget/ImageView;

.field private final rootView:Landroid/widget/ImageView;

.method private constructor <init>(Landroid/widget/ImageView;Landroid/widget/ImageView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "rootView",
      "commContentImg"
    }
  .end annotation
  .registers 3
  .line 22
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 23
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ItemCommunityImg1Binding;->rootView:Landroid/widget/ImageView;
  .line 24
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ItemCommunityImg1Binding;->commContentImg:Landroid/widget/ImageView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemCommunityImg1Binding;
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
    check-cast p0, Landroid/widget/ImageView;
  .line 56
    new-instance v0, Lcom/ltwoo/estep/databinding/ItemCommunityImg1Binding;
    invoke-direct { v0, p0, p0 }, Lcom/ltwoo/estep/databinding/ItemCommunityImg1Binding;-><init>(Landroid/widget/ImageView;Landroid/widget/ImageView;)V
    return-object v0
  :L0
  .line 51
    new-instance p0, Ljava/lang/NullPointerException;
    const-string v0, "rootView"
    invoke-direct { p0, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ItemCommunityImg1Binding;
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
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ItemCommunityImg1Binding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemCommunityImg1Binding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemCommunityImg1Binding;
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
    sget v0, Lcom/ltwoo/estep/R$layout;->item_community_img_1:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 43
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 45
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ItemCommunityImg1Binding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemCommunityImg1Binding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 15
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ItemCommunityImg1Binding;->getRoot()Landroid/widget/ImageView;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/ImageView;
  .registers 2
  .line 30
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ItemCommunityImg1Binding;->rootView:Landroid/widget/ImageView;
    return-object v0
.end method
