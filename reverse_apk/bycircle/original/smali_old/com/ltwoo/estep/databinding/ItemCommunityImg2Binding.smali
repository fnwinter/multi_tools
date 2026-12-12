.class public final Lcom/ltwoo/estep/databinding/ItemCommunityImg2Binding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ItemCommunityImg2Binding.java"

.field public final commContentImg:Landroid/widget/ImageView;

.field private final rootView:Landroid/widget/LinearLayout;

.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/ImageView;)V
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
  .line 26
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 27
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ItemCommunityImg2Binding;->rootView:Landroid/widget/LinearLayout;
  .line 28
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ItemCommunityImg2Binding;->commContentImg:Landroid/widget/ImageView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemCommunityImg2Binding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 3
  .line 58
    sget v0, Lcom/ltwoo/estep/R$id;->comm_content_img:I
  .line 59
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/ImageView;
    if-eqz v1, :L0
  .line 64
    new-instance v0, Lcom/ltwoo/estep/databinding/ItemCommunityImg2Binding;
    check-cast p0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p0, v1 }, Lcom/ltwoo/estep/databinding/ItemCommunityImg2Binding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/ImageView;)V
    return-object v0
  :L0
  .line 66
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 67
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ItemCommunityImg2Binding;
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
  .line 39
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ItemCommunityImg2Binding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemCommunityImg2Binding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemCommunityImg2Binding;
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
  .line 45
    sget v0, Lcom/ltwoo/estep/R$layout;->item_community_img_2:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 47
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 49
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ItemCommunityImg2Binding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemCommunityImg2Binding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 18
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ItemCommunityImg2Binding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 34
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ItemCommunityImg2Binding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
