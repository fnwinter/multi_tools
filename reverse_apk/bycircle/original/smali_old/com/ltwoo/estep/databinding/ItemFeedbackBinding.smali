.class public final Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ItemFeedbackBinding.java"

.field public final replyContent:Landroid/widget/TextView;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final rvPic:Landroidx/recyclerview/widget/RecyclerView;

.field public final tvContent:Landroid/widget/TextView;

.field public final tvTime1:Landroid/widget/TextView;

.field public final tvTime2:Landroid/widget/TextView;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/TextView;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "rootView",
      "replyContent",
      "rvPic",
      "tvContent",
      "tvTime1",
      "tvTime2"
    }
  .end annotation
  .registers 7
  .line 40
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 41
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 42
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;->replyContent:Landroid/widget/TextView;
  .line 43
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;->rvPic:Landroidx/recyclerview/widget/RecyclerView;
  .line 44
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;->tvContent:Landroid/widget/TextView;
  .line 45
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;->tvTime1:Landroid/widget/TextView;
  .line 46
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;->tvTime2:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 10
  .line 76
    sget v0, Lcom/ltwoo/estep/R$id;->reply_content:I
  .line 77
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/TextView;
    if-eqz v4, :L0
  .line 82
    sget v0, Lcom/ltwoo/estep/R$id;->rv_pic:I
  .line 83
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v5, :L0
  .line 88
    sget v0, Lcom/ltwoo/estep/R$id;->tv_content:I
  .line 89
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/TextView;
    if-eqz v6, :L0
  .line 94
    sget v0, Lcom/ltwoo/estep/R$id;->tv_time_1:I
  .line 95
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/TextView;
    if-eqz v7, :L0
  .line 100
    sget v0, Lcom/ltwoo/estep/R$id;->tv_time_2:I
  .line 101
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/TextView;
    if-eqz v8, :L0
  .line 106
    new-instance v0, Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;
    move-object v3, p0
    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v8 }, Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/TextView;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    return-object v0
  :L0
  .line 109
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 110
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;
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
  .line 57
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;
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
  .line 63
    sget v0, Lcom/ltwoo/estep/R$layout;->item_feedback:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 65
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 67
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 19
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 52
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ItemFeedbackBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
