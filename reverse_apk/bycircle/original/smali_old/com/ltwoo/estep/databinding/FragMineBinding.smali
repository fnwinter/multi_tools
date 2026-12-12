.class public final Lcom/ltwoo/estep/databinding/FragMineBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "FragMineBinding.java"

.field public final cardView2:Landroidx/cardview/widget/CardView;

.field public final clGoLogin:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final include:Lcom/ltwoo/estep/databinding/TopBarBinding;

.field public final ivHead:Landroid/widget/ImageView;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final rvProfile:Landroidx/recyclerview/widget/RecyclerView;

.field public final tvUserAccount:Landroid/widget/TextView;

.field public final tvUsername:Landroid/widget/TextView;

.method private constructor <init>(Landroid/widget/LinearLayout;Landroidx/cardview/widget/CardView;Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/ImageView;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/TextView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "rootView",
      "cardView2",
      "clGoLogin",
      "include",
      "ivHead",
      "rvProfile",
      "tvUserAccount",
      "tvUsername"
    }
  .end annotation
  .registers 9
  .line 50
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 51
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/FragMineBinding;->rootView:Landroid/widget/LinearLayout;
  .line 52
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/FragMineBinding;->cardView2:Landroidx/cardview/widget/CardView;
  .line 53
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/FragMineBinding;->clGoLogin:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 54
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/FragMineBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
  .line 55
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/FragMineBinding;->ivHead:Landroid/widget/ImageView;
  .line 56
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/FragMineBinding;->rvProfile:Landroidx/recyclerview/widget/RecyclerView;
  .line 57
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/FragMineBinding;->tvUserAccount:Landroid/widget/TextView;
  .line 58
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/FragMineBinding;->tvUsername:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/FragMineBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 12
  .line 88
    sget v0, Lcom/ltwoo/estep/R$id;->cardView2:I
  .line 89
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroidx/cardview/widget/CardView;
    if-eqz v4, :L0
  .line 94
    sget v0, Lcom/ltwoo/estep/R$id;->cl_go_login:I
  .line 95
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroidx/constraintlayout/widget/ConstraintLayout;
    if-eqz v5, :L0
  .line 100
    sget v0, Lcom/ltwoo/estep/R$id;->include:I
  .line 101
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L0
  .line 105
    invoke-static { v1 }, Lcom/ltwoo/estep/databinding/TopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-result-object v6
  .line 107
    sget v0, Lcom/ltwoo/estep/R$id;->iv_head:I
  .line 108
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/ImageView;
    if-eqz v7, :L0
  .line 113
    sget v0, Lcom/ltwoo/estep/R$id;->rv_profile:I
  .line 114
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v8, :L0
  .line 119
    sget v0, Lcom/ltwoo/estep/R$id;->tv_user_account:I
  .line 120
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroid/widget/TextView;
    if-eqz v9, :L0
  .line 125
    sget v0, Lcom/ltwoo/estep/R$id;->tv_username:I
  .line 126
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v10, v1
    check-cast v10, Landroid/widget/TextView;
    if-eqz v10, :L0
  .line 131
    new-instance v0, Lcom/ltwoo/estep/databinding/FragMineBinding;
    move-object v3, p0
    check-cast v3, Landroid/widget/LinearLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v10 }, Lcom/ltwoo/estep/databinding/FragMineBinding;-><init>(Landroid/widget/LinearLayout;Landroidx/cardview/widget/CardView;Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/ImageView;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    return-object v0
  :L0
  .line 134
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 135
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/FragMineBinding;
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
  .line 69
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/FragMineBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragMineBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragMineBinding;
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
  .line 75
    sget v0, Lcom/ltwoo/estep/R$layout;->frag_mine:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 77
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 79
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/FragMineBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/FragMineBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 22
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/FragMineBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 64
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/FragMineBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
