.class public final Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ActPersonalHomepageBinding.java"

.field public final cardView2:Landroidx/cardview/widget/CardView;

.field public final ivBack:Landroid/widget/ImageView;

.field public final ivHead:Landroid/widget/ImageView;

.field private final rootView:Landroidx/core/widget/NestedScrollView;

.field public final rvUserPosts:Landroidx/recyclerview/widget/RecyclerView;

.field public final textView20:Landroid/widget/TextView;

.field public final textView23:Landroid/widget/TextView;

.field public final tvFollowNum:Landroid/widget/TextView;

.field public final tvNickname:Landroid/widget/TextView;

.field public final tvTrendsNum:Landroid/widget/TextView;

.field public final userHomeBg:Landroid/widget/ImageView;

.method private constructor <init>(Landroidx/core/widget/NestedScrollView;Landroidx/cardview/widget/CardView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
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
      "ivBack",
      "ivHead",
      "rvUserPosts",
      "textView20",
      "textView23",
      "tvFollowNum",
      "tvNickname",
      "tvTrendsNum",
      "userHomeBg"
    }
  .end annotation
  .registers 12
  .line 59
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 60
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;->rootView:Landroidx/core/widget/NestedScrollView;
  .line 61
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;->cardView2:Landroidx/cardview/widget/CardView;
  .line 62
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;->ivBack:Landroid/widget/ImageView;
  .line 63
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;->ivHead:Landroid/widget/ImageView;
  .line 64
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;->rvUserPosts:Landroidx/recyclerview/widget/RecyclerView;
  .line 65
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;->textView20:Landroid/widget/TextView;
  .line 66
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;->textView23:Landroid/widget/TextView;
  .line 67
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;->tvFollowNum:Landroid/widget/TextView;
  .line 68
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;->tvNickname:Landroid/widget/TextView;
  .line 69
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;->tvTrendsNum:Landroid/widget/TextView;
  .line 70
    iput-object p11, p0, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;->userHomeBg:Landroid/widget/ImageView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 15
  .line 100
    sget v0, Lcom/ltwoo/estep/R$id;->cardView2:I
  .line 101
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroidx/cardview/widget/CardView;
    if-eqz v4, :L0
  .line 106
    sget v0, Lcom/ltwoo/estep/R$id;->iv_back:I
  .line 107
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/ImageView;
    if-eqz v5, :L0
  .line 112
    sget v0, Lcom/ltwoo/estep/R$id;->iv_head:I
  .line 113
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/ImageView;
    if-eqz v6, :L0
  .line 118
    sget v0, Lcom/ltwoo/estep/R$id;->rv_user_posts:I
  .line 119
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v7, :L0
  .line 124
    sget v0, Lcom/ltwoo/estep/R$id;->textView20:I
  .line 125
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/TextView;
    if-eqz v8, :L0
  .line 130
    sget v0, Lcom/ltwoo/estep/R$id;->textView23:I
  .line 131
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroid/widget/TextView;
    if-eqz v9, :L0
  .line 136
    sget v0, Lcom/ltwoo/estep/R$id;->tv_follow_num:I
  .line 137
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v10, v1
    check-cast v10, Landroid/widget/TextView;
    if-eqz v10, :L0
  .line 142
    sget v0, Lcom/ltwoo/estep/R$id;->tv_nickname:I
  .line 143
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v11, v1
    check-cast v11, Landroid/widget/TextView;
    if-eqz v11, :L0
  .line 148
    sget v0, Lcom/ltwoo/estep/R$id;->tv_trends_num:I
  .line 149
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v12, v1
    check-cast v12, Landroid/widget/TextView;
    if-eqz v12, :L0
  .line 154
    sget v0, Lcom/ltwoo/estep/R$id;->user_home_bg:I
  .line 155
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v13, v1
    check-cast v13, Landroid/widget/ImageView;
    if-eqz v13, :L0
  .line 160
    new-instance v0, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;
    move-object v3, p0
    check-cast v3, Landroidx/core/widget/NestedScrollView;
    move-object v2, v0
    invoke-direct/range { v2 .. v13 }, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;-><init>(Landroidx/core/widget/NestedScrollView;Landroidx/cardview/widget/CardView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;)V
    return-object v0
  :L0
  .line 163
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 164
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;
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
  .line 81
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;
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
  .line 87
    sget v0, Lcom/ltwoo/estep/R$layout;->act_personal_homepage:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 89
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 91
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 21
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;->getRoot()Landroidx/core/widget/NestedScrollView;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/core/widget/NestedScrollView;
  .registers 2
  .line 76
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ActPersonalHomepageBinding;->rootView:Landroidx/core/widget/NestedScrollView;
    return-object v0
.end method
