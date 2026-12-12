.class public final Lcom/ltwoo/estep/databinding/ActBicycleDetailBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ActBicycleDetailBinding.java"

.field public final include:Lcom/ltwoo/estep/databinding/TopBarBinding;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final rvDevice:Landroidx/recyclerview/widget/RecyclerView;

.method private constructor <init>(Landroid/widget/LinearLayout;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroidx/recyclerview/widget/RecyclerView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "rootView",
      "include",
      "rvDevice"
    }
  .end annotation
  .registers 4
  .line 29
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 30
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ActBicycleDetailBinding;->rootView:Landroid/widget/LinearLayout;
  .line 31
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ActBicycleDetailBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
  .line 32
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ActBicycleDetailBinding;->rvDevice:Landroidx/recyclerview/widget/RecyclerView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActBicycleDetailBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 4
  .line 62
    sget v0, Lcom/ltwoo/estep/R$id;->include:I
  .line 63
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L1
  .line 67
    invoke-static { v1 }, Lcom/ltwoo/estep/databinding/TopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-result-object v0
  .line 69
    sget v1, Lcom/ltwoo/estep/R$id;->rv_device:I
  .line 70
    invoke-static { p0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v2, :L0
  .line 75
    new-instance v1, Lcom/ltwoo/estep/databinding/ActBicycleDetailBinding;
    check-cast p0, Landroid/widget/LinearLayout;
    invoke-direct { v1, p0, v0, v2 }, Lcom/ltwoo/estep/databinding/ActBicycleDetailBinding;-><init>(Landroid/widget/LinearLayout;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroidx/recyclerview/widget/RecyclerView;)V
    return-object v1
  :L0
    move v0, v1
  :L1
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

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ActBicycleDetailBinding;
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
  .line 43
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ActBicycleDetailBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActBicycleDetailBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActBicycleDetailBinding;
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
  .line 49
    sget v0, Lcom/ltwoo/estep/R$layout;->act_bicycle_detail:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 51
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 53
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ActBicycleDetailBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActBicycleDetailBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 18
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ActBicycleDetailBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 38
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ActBicycleDetailBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
