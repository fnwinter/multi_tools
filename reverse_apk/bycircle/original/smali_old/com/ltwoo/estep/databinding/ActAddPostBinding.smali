.class public final Lcom/ltwoo/estep/databinding/ActAddPostBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ActAddPostBinding.java"

.field public final addPost:Landroid/widget/TextView;

.field public final etPostContent:Landroid/widget/EditText;

.field public final include6:Lcom/ltwoo/estep/databinding/TopBarBinding;

.field public final linearLayout13:Landroid/widget/LinearLayout;

.field public final llDeviceType:Landroid/widget/LinearLayout;

.field public final llLocation:Landroid/widget/LinearLayout;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final rvPic:Landroidx/recyclerview/widget/RecyclerView;

.field public final tvDeviceType:Landroid/widget/TextView;

.field public final tvLocation:Landroid/widget/TextView;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/TextView;Landroid/widget/EditText;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
      0
    }
    names = {
      "rootView",
      "addPost",
      "etPostContent",
      "include6",
      "linearLayout13",
      "llDeviceType",
      "llLocation",
      "rvPic",
      "tvDeviceType",
      "tvLocation"
    }
  .end annotation
  .registers 11
  .line 56
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 57
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ActAddPostBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 58
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ActAddPostBinding;->addPost:Landroid/widget/TextView;
  .line 59
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ActAddPostBinding;->etPostContent:Landroid/widget/EditText;
  .line 60
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ActAddPostBinding;->include6:Lcom/ltwoo/estep/databinding/TopBarBinding;
  .line 61
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ActAddPostBinding;->linearLayout13:Landroid/widget/LinearLayout;
  .line 62
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/ActAddPostBinding;->llDeviceType:Landroid/widget/LinearLayout;
  .line 63
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/ActAddPostBinding;->llLocation:Landroid/widget/LinearLayout;
  .line 64
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/ActAddPostBinding;->rvPic:Landroidx/recyclerview/widget/RecyclerView;
  .line 65
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/ActAddPostBinding;->tvDeviceType:Landroid/widget/TextView;
  .line 66
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/ActAddPostBinding;->tvLocation:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActAddPostBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 14
  .line 96
    sget v0, Lcom/ltwoo/estep/R$id;->add_post:I
  .line 97
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/TextView;
    if-eqz v4, :L0
  .line 102
    sget v0, Lcom/ltwoo/estep/R$id;->et_post_content:I
  .line 103
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/EditText;
    if-eqz v5, :L0
  .line 108
    sget v0, Lcom/ltwoo/estep/R$id;->include6:I
  .line 109
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L0
  .line 113
    invoke-static { v1 }, Lcom/ltwoo/estep/databinding/TopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-result-object v6
  .line 115
    sget v0, Lcom/ltwoo/estep/R$id;->linearLayout13:I
  .line 116
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/LinearLayout;
    if-eqz v7, :L0
  .line 121
    sget v0, Lcom/ltwoo/estep/R$id;->ll_device_type:I
  .line 122
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/LinearLayout;
    if-eqz v8, :L0
  .line 127
    sget v0, Lcom/ltwoo/estep/R$id;->ll_location:I
  .line 128
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroid/widget/LinearLayout;
    if-eqz v9, :L0
  .line 133
    sget v0, Lcom/ltwoo/estep/R$id;->rv_pic:I
  .line 134
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v10, v1
    check-cast v10, Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v10, :L0
  .line 139
    sget v0, Lcom/ltwoo/estep/R$id;->tv_device_type:I
  .line 140
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v11, v1
    check-cast v11, Landroid/widget/TextView;
    if-eqz v11, :L0
  .line 145
    sget v0, Lcom/ltwoo/estep/R$id;->tv_location:I
  .line 146
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v12, v1
    check-cast v12, Landroid/widget/TextView;
    if-eqz v12, :L0
  .line 151
    new-instance v0, Lcom/ltwoo/estep/databinding/ActAddPostBinding;
    move-object v3, p0
    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v12 }, Lcom/ltwoo/estep/databinding/ActAddPostBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/TextView;Landroid/widget/EditText;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    return-object v0
  :L0
  .line 155
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 156
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ActAddPostBinding;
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
  .line 77
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ActAddPostBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActAddPostBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActAddPostBinding;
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
  .line 83
    sget v0, Lcom/ltwoo/estep/R$layout;->act_add_post:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 85
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 87
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ActAddPostBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActAddPostBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 21
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ActAddPostBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 72
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ActAddPostBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
