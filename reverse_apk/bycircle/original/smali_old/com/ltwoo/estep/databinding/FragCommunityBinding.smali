.class public final Lcom/ltwoo/estep/databinding/FragCommunityBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "FragCommunityBinding.java"

.field public final dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;

.field public final flCommContent:Landroid/widget/FrameLayout;

.field public final ivCommMenu:Landroid/widget/ImageView;

.field public final ivCommPost:Landroid/widget/ImageView;

.field private final rootView:Landroid/widget/LinearLayout;

.method private constructor <init>(Landroid/widget/LinearLayout;Lcom/angcyo/tablayout/DslTabLayout;Landroid/widget/FrameLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "rootView",
      "dslTabLayout",
      "flCommContent",
      "ivCommMenu",
      "ivCommPost"
    }
  .end annotation
  .registers 6
  .line 38
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 39
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/FragCommunityBinding;->rootView:Landroid/widget/LinearLayout;
  .line 40
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/FragCommunityBinding;->dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;
  .line 41
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/FragCommunityBinding;->flCommContent:Landroid/widget/FrameLayout;
  .line 42
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/FragCommunityBinding;->ivCommMenu:Landroid/widget/ImageView;
  .line 43
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/FragCommunityBinding;->ivCommPost:Landroid/widget/ImageView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/FragCommunityBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 9
  .line 73
    sget v0, Lcom/ltwoo/estep/R$id;->dslTabLayout:I
  .line 74
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Lcom/angcyo/tablayout/DslTabLayout;
    if-eqz v4, :L0
  .line 79
    sget v0, Lcom/ltwoo/estep/R$id;->fl_comm_content:I
  .line 80
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/FrameLayout;
    if-eqz v5, :L0
  .line 85
    sget v0, Lcom/ltwoo/estep/R$id;->iv_comm_menu:I
  .line 86
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/ImageView;
    if-eqz v6, :L0
  .line 91
    sget v0, Lcom/ltwoo/estep/R$id;->iv_comm_post:I
  .line 92
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/ImageView;
    if-eqz v7, :L0
  .line 97
    new-instance v0, Lcom/ltwoo/estep/databinding/FragCommunityBinding;
    move-object v3, p0
    check-cast v3, Landroid/widget/LinearLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v7 }, Lcom/ltwoo/estep/databinding/FragCommunityBinding;-><init>(Landroid/widget/LinearLayout;Lcom/angcyo/tablayout/DslTabLayout;Landroid/widget/FrameLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;)V
    return-object v0
  :L0
  .line 100
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 101
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/FragCommunityBinding;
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
  .line 54
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/FragCommunityBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragCommunityBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragCommunityBinding;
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
  .line 60
    sget v0, Lcom/ltwoo/estep/R$layout;->frag_community:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 62
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 64
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/FragCommunityBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/FragCommunityBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 20
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/FragCommunityBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 49
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/FragCommunityBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
