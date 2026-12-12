.class public final Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ItemUserPostsBinding.java"

.field public final imageView8:Landroid/widget/ImageView;

.field public final itemPostContent:Landroid/widget/TextView;

.field public final itemPostImage:Lcom/ltwoo/estep/view/ImageThumbView;

.field public final itemPostLocation:Landroid/widget/TextView;

.field public final itemPostStatus:Landroid/widget/TextView;

.field public final itemPostTime:Landroid/widget/TextView;

.field public final itemPostType:Landroid/widget/TextView;

.field private final rootView:Landroid/widget/LinearLayout;

.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Lcom/ltwoo/estep/view/ImageThumbView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
      "imageView8",
      "itemPostContent",
      "itemPostImage",
      "itemPostLocation",
      "itemPostStatus",
      "itemPostTime",
      "itemPostType"
    }
  .end annotation
  .registers 9
  .line 48
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 49
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;->rootView:Landroid/widget/LinearLayout;
  .line 50
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;->imageView8:Landroid/widget/ImageView;
  .line 51
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;->itemPostContent:Landroid/widget/TextView;
  .line 52
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;->itemPostImage:Lcom/ltwoo/estep/view/ImageThumbView;
  .line 53
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;->itemPostLocation:Landroid/widget/TextView;
  .line 54
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;->itemPostStatus:Landroid/widget/TextView;
  .line 55
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;->itemPostTime:Landroid/widget/TextView;
  .line 56
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;->itemPostType:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 12
  .line 86
    sget v0, Lcom/ltwoo/estep/R$id;->imageView8:I
  .line 87
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/ImageView;
    if-eqz v4, :L0
  .line 92
    sget v0, Lcom/ltwoo/estep/R$id;->item_post_content:I
  .line 93
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/TextView;
    if-eqz v5, :L0
  .line 98
    sget v0, Lcom/ltwoo/estep/R$id;->item_post_image:I
  .line 99
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Lcom/ltwoo/estep/view/ImageThumbView;
    if-eqz v6, :L0
  .line 104
    sget v0, Lcom/ltwoo/estep/R$id;->item_post_location:I
  .line 105
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/TextView;
    if-eqz v7, :L0
  .line 110
    sget v0, Lcom/ltwoo/estep/R$id;->item_post_status:I
  .line 111
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/TextView;
    if-eqz v8, :L0
  .line 116
    sget v0, Lcom/ltwoo/estep/R$id;->item_post_time:I
  .line 117
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroid/widget/TextView;
    if-eqz v9, :L0
  .line 122
    sget v0, Lcom/ltwoo/estep/R$id;->item_post_type:I
  .line 123
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v10, v1
    check-cast v10, Landroid/widget/TextView;
    if-eqz v10, :L0
  .line 128
    new-instance v0, Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;
    move-object v3, p0
    check-cast v3, Landroid/widget/LinearLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v10 }, Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Lcom/ltwoo/estep/view/ImageThumbView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    return-object v0
  :L0
  .line 131
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 132
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;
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
  .line 67
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;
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
  .line 73
    sget v0, Lcom/ltwoo/estep/R$layout;->item_user_posts:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 75
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 77
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 20
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 62
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ItemUserPostsBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
