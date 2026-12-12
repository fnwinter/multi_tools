.class public final Lcom/ltwoo/estep/databinding/ItemCommunityBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ItemCommunityBinding.java"

.field public final commAddComment:Landroid/widget/ImageView;

.field public final commAddFollow:Landroid/widget/TextView;

.field public final commHead:Landroid/widget/ImageView;

.field public final commItemContent:Landroid/widget/TextView;

.field public final commItemTime:Landroid/widget/TextView;

.field public final commNickname:Landroid/widget/TextView;

.field public final commTvDevice:Landroid/widget/TextView;

.field public final commTvLocation:Landroid/widget/TextView;

.field public final commZan:Landroid/widget/ImageView;

.field public final imageView3:Landroid/widget/ImageView;

.field public final itemRvPostList:Landroidx/recyclerview/widget/RecyclerView;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroidx/recyclerview/widget/RecyclerView;)V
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
      0,
      0
    }
    names = {
      "rootView",
      "commAddComment",
      "commAddFollow",
      "commHead",
      "commItemContent",
      "commItemTime",
      "commNickname",
      "commTvDevice",
      "commTvLocation",
      "commZan",
      "imageView3",
      "itemRvPostList"
    }
  .end annotation
  .registers 13
  .line 62
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 63
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ItemCommunityBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 64
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ItemCommunityBinding;->commAddComment:Landroid/widget/ImageView;
  .line 65
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ItemCommunityBinding;->commAddFollow:Landroid/widget/TextView;
  .line 66
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ItemCommunityBinding;->commHead:Landroid/widget/ImageView;
  .line 67
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ItemCommunityBinding;->commItemContent:Landroid/widget/TextView;
  .line 68
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/ItemCommunityBinding;->commItemTime:Landroid/widget/TextView;
  .line 69
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/ItemCommunityBinding;->commNickname:Landroid/widget/TextView;
  .line 70
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/ItemCommunityBinding;->commTvDevice:Landroid/widget/TextView;
  .line 71
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/ItemCommunityBinding;->commTvLocation:Landroid/widget/TextView;
  .line 72
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/ItemCommunityBinding;->commZan:Landroid/widget/ImageView;
  .line 73
    iput-object p11, p0, Lcom/ltwoo/estep/databinding/ItemCommunityBinding;->imageView3:Landroid/widget/ImageView;
  .line 74
    iput-object p12, p0, Lcom/ltwoo/estep/databinding/ItemCommunityBinding;->itemRvPostList:Landroidx/recyclerview/widget/RecyclerView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemCommunityBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 16
  .line 104
    sget v0, Lcom/ltwoo/estep/R$id;->comm_add_comment:I
  .line 105
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/ImageView;
    if-eqz v4, :L0
  .line 110
    sget v0, Lcom/ltwoo/estep/R$id;->comm_add_follow:I
  .line 111
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/TextView;
    if-eqz v5, :L0
  .line 116
    sget v0, Lcom/ltwoo/estep/R$id;->comm_head:I
  .line 117
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/ImageView;
    if-eqz v6, :L0
  .line 122
    sget v0, Lcom/ltwoo/estep/R$id;->comm_item_content:I
  .line 123
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/TextView;
    if-eqz v7, :L0
  .line 128
    sget v0, Lcom/ltwoo/estep/R$id;->comm_item_time:I
  .line 129
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/TextView;
    if-eqz v8, :L0
  .line 134
    sget v0, Lcom/ltwoo/estep/R$id;->comm_nickname:I
  .line 135
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroid/widget/TextView;
    if-eqz v9, :L0
  .line 140
    sget v0, Lcom/ltwoo/estep/R$id;->comm_tv_device:I
  .line 141
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v10, v1
    check-cast v10, Landroid/widget/TextView;
    if-eqz v10, :L0
  .line 146
    sget v0, Lcom/ltwoo/estep/R$id;->comm_tv_location:I
  .line 147
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v11, v1
    check-cast v11, Landroid/widget/TextView;
    if-eqz v11, :L0
  .line 152
    sget v0, Lcom/ltwoo/estep/R$id;->comm_zan:I
  .line 153
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v12, v1
    check-cast v12, Landroid/widget/ImageView;
    if-eqz v12, :L0
  .line 158
    sget v0, Lcom/ltwoo/estep/R$id;->imageView3:I
  .line 159
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v13, v1
    check-cast v13, Landroid/widget/ImageView;
    if-eqz v13, :L0
  .line 164
    sget v0, Lcom/ltwoo/estep/R$id;->item_rv_post_list:I
  .line 165
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v14, v1
    check-cast v14, Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v14, :L0
  .line 170
    new-instance v0, Lcom/ltwoo/estep/databinding/ItemCommunityBinding;
    move-object v3, p0
    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v14 }, Lcom/ltwoo/estep/databinding/ItemCommunityBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroidx/recyclerview/widget/RecyclerView;)V
    return-object v0
  :L0
  .line 174
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 175
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ItemCommunityBinding;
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
  .line 85
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ItemCommunityBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemCommunityBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemCommunityBinding;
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
  .line 91
    sget v0, Lcom/ltwoo/estep/R$layout;->item_community:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 93
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 95
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ItemCommunityBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemCommunityBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 20
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ItemCommunityBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 80
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ItemCommunityBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
