.class public final Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ActFeedbackListBinding.java"

.field public final feedbackSmart:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

.field public final include8:Lcom/ltwoo/estep/databinding/TopBarBinding;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final rvFeedback:Landroidx/recyclerview/widget/RecyclerView;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroidx/recyclerview/widget/RecyclerView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "rootView",
      "feedbackSmart",
      "include8",
      "rvFeedback"
    }
  .end annotation
  .registers 5
  .line 34
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 35
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 36
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;->feedbackSmart:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
  .line 37
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;->include8:Lcom/ltwoo/estep/databinding/TopBarBinding;
  .line 38
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;->rvFeedback:Landroidx/recyclerview/widget/RecyclerView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 5
  .line 68
    sget v0, Lcom/ltwoo/estep/R$id;->feedback_smart:I
  .line 69
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    if-eqz v1, :L1
  .line 74
    sget v0, Lcom/ltwoo/estep/R$id;->include8:I
  .line 75
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :L1
  .line 79
    invoke-static { v2 }, Lcom/ltwoo/estep/databinding/TopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-result-object v0
  .line 81
    sget v2, Lcom/ltwoo/estep/R$id;->rv_feedback:I
  .line 82
    invoke-static { p0, v2 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v3, :L0
  .line 87
    new-instance v2, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;
    check-cast p0, Landroidx/constraintlayout/widget/ConstraintLayout;
    invoke-direct { v2, p0, v1, v0, v3 }, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroidx/recyclerview/widget/RecyclerView;)V
    return-object v2
  :L0
    move v0, v2
  :L1
  .line 90
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 91
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;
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
  .line 49
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;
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
  .line 55
    sget v0, Lcom/ltwoo/estep/R$layout;->act_feedback_list:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 57
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 59
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 19
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 44
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
