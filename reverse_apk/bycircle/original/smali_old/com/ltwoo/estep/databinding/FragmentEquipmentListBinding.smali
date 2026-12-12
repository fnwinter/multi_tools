.class public final Lcom/ltwoo/estep/databinding/FragmentEquipmentListBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "FragmentEquipmentListBinding.java"

.field public final bikeSmart:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final rvDevice:Landroidx/recyclerview/widget/RecyclerView;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;Landroidx/recyclerview/widget/RecyclerView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "rootView",
      "bikeSmart",
      "rvDevice"
    }
  .end annotation
  .registers 4
  .line 30
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 31
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/FragmentEquipmentListBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 32
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/FragmentEquipmentListBinding;->bikeSmart:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
  .line 33
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/FragmentEquipmentListBinding;->rvDevice:Landroidx/recyclerview/widget/RecyclerView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/FragmentEquipmentListBinding;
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
    sget v0, Lcom/ltwoo/estep/R$id;->bike_smart:I
  .line 64
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    if-eqz v1, :L0
  .line 69
    sget v0, Lcom/ltwoo/estep/R$id;->rv_device:I
  .line 70
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v2, :L0
  .line 75
    new-instance v0, Lcom/ltwoo/estep/databinding/FragmentEquipmentListBinding;
    check-cast p0, Landroidx/constraintlayout/widget/ConstraintLayout;
    invoke-direct { v0, p0, v1, v2 }, Lcom/ltwoo/estep/databinding/FragmentEquipmentListBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;Landroidx/recyclerview/widget/RecyclerView;)V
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

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/FragmentEquipmentListBinding;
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
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/FragmentEquipmentListBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragmentEquipmentListBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragmentEquipmentListBinding;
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
    sget v0, Lcom/ltwoo/estep/R$layout;->fragment_equipment_list:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 52
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 54
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/FragmentEquipmentListBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/FragmentEquipmentListBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 19
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/FragmentEquipmentListBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 39
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/FragmentEquipmentListBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
