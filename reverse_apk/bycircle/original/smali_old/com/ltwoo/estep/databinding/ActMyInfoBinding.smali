.class public final Lcom/ltwoo/estep/databinding/ActMyInfoBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ActMyInfoBinding.java"

.field public final cardView2:Landroidx/cardview/widget/CardView;

.field public final etNickname:Lcom/ltwoo/estep/utils/ContainsEmojiEditText;

.field public final include:Lcom/ltwoo/estep/databinding/TopBarBinding;

.field public final ivHead:Landroid/widget/ImageView;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final rvProfile:Landroidx/recyclerview/widget/RecyclerView;

.field public final tvAccount:Landroid/widget/TextView;

.field public final tvSave:Landroid/widget/TextView;

.field public final view2:Landroid/view/View;

.method private constructor <init>(Landroid/widget/LinearLayout;Landroidx/cardview/widget/CardView;Lcom/ltwoo/estep/utils/ContainsEmojiEditText;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/ImageView;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;)V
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
      0
    }
    names = {
      "rootView",
      "cardView2",
      "etNickname",
      "include",
      "ivHead",
      "rvProfile",
      "tvAccount",
      "tvSave",
      "view2"
    }
  .end annotation
  .registers 10
  .line 53
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 54
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;->rootView:Landroid/widget/LinearLayout;
  .line 55
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;->cardView2:Landroidx/cardview/widget/CardView;
  .line 56
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;->etNickname:Lcom/ltwoo/estep/utils/ContainsEmojiEditText;
  .line 57
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
  .line 58
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;->ivHead:Landroid/widget/ImageView;
  .line 59
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;->rvProfile:Landroidx/recyclerview/widget/RecyclerView;
  .line 60
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;->tvAccount:Landroid/widget/TextView;
  .line 61
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;->tvSave:Landroid/widget/TextView;
  .line 62
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;->view2:Landroid/view/View;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActMyInfoBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 13
  .line 92
    sget v0, Lcom/ltwoo/estep/R$id;->cardView2:I
  .line 93
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroidx/cardview/widget/CardView;
    if-eqz v4, :L0
  .line 98
    sget v0, Lcom/ltwoo/estep/R$id;->et_nickname:I
  .line 99
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Lcom/ltwoo/estep/utils/ContainsEmojiEditText;
    if-eqz v5, :L0
  .line 104
    sget v0, Lcom/ltwoo/estep/R$id;->include:I
  .line 105
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L0
  .line 109
    invoke-static { v1 }, Lcom/ltwoo/estep/databinding/TopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-result-object v6
  .line 111
    sget v0, Lcom/ltwoo/estep/R$id;->iv_head:I
  .line 112
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/ImageView;
    if-eqz v7, :L0
  .line 117
    sget v0, Lcom/ltwoo/estep/R$id;->rv_profile:I
  .line 118
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v8, :L0
  .line 123
    sget v0, Lcom/ltwoo/estep/R$id;->tv_account:I
  .line 124
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroid/widget/TextView;
    if-eqz v9, :L0
  .line 129
    sget v0, Lcom/ltwoo/estep/R$id;->tv_save:I
  .line 130
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v10, v1
    check-cast v10, Landroid/widget/TextView;
    if-eqz v10, :L0
  .line 135
    sget v0, Lcom/ltwoo/estep/R$id;->view2:I
  .line 136
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v11
    if-eqz v11, :L0
  .line 141
    new-instance v0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;
    move-object v3, p0
    check-cast v3, Landroid/widget/LinearLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v11 }, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;-><init>(Landroid/widget/LinearLayout;Landroidx/cardview/widget/CardView;Lcom/ltwoo/estep/utils/ContainsEmojiEditText;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/ImageView;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;)V
    return-object v0
  :L0
  .line 144
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 145
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ActMyInfoBinding;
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
  .line 73
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActMyInfoBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActMyInfoBinding;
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
  .line 79
    sget v0, Lcom/ltwoo/estep/R$layout;->act_my_info:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 81
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 83
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActMyInfoBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 22
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 68
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ActMyInfoBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
