.class public final Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ActFindDeviceBinding.java"

.field public final include:Lcom/ltwoo/estep/databinding/TopBarBinding;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final rvDevice:Landroidx/recyclerview/widget/RecyclerView;

.field public final smartLayout:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

.method private constructor <init>(Landroid/widget/LinearLayout;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroidx/recyclerview/widget/RecyclerView;Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "rootView",
      "include",
      "rvDevice",
      "smartLayout"
    }
  .end annotation
  .registers 5
  .line 33
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 34
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;->rootView:Landroid/widget/LinearLayout;
  .line 35
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
  .line 36
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;->rvDevice:Landroidx/recyclerview/widget/RecyclerView;
  .line 37
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;->smartLayout:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;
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
    sget v0, Lcom/ltwoo/estep/R$id;->include:I
  .line 68
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L1
  .line 72
    invoke-static { v1 }, Lcom/ltwoo/estep/databinding/TopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-result-object v0
  .line 74
    sget v1, Lcom/ltwoo/estep/R$id;->rv_device:I
  .line 75
    invoke-static { p0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v2, :L0
  .line 80
    sget v1, Lcom/ltwoo/estep/R$id;->smartLayout:I
  .line 81
    invoke-static { p0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    if-eqz v3, :L0
  .line 86
    new-instance v1, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;
    check-cast p0, Landroid/widget/LinearLayout;
    invoke-direct { v1, p0, v0, v2, v3 }, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;-><init>(Landroid/widget/LinearLayout;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroidx/recyclerview/widget/RecyclerView;Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;)V
    return-object v1
  :L0
    move v0, v1
  :L1
  .line 89
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 90
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;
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
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;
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
    sget v0, Lcom/ltwoo/estep/R$layout;->act_find_device:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 56
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 58
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 19
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 43
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
