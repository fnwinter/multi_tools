.class public final Lcom/ltwoo/estep/databinding/ActFeedbackBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ActFeedbackBinding.java"

.field public final cardView:Landroidx/cardview/widget/CardView;

.field public final etFeedbackContent:Landroid/widget/EditText;

.field public final etPhone:Landroid/widget/EditText;

.field public final feedbackSubmit:Landroid/widget/TextView;

.field public final historicalFeedback:Landroid/widget/TextView;

.field public final include6:Lcom/ltwoo/estep/databinding/TopBarBinding;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final rvPic:Landroidx/recyclerview/widget/RecyclerView;

.field public final textView19:Landroid/widget/TextView;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/cardview/widget/CardView;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;)V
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
      "cardView",
      "etFeedbackContent",
      "etPhone",
      "feedbackSubmit",
      "historicalFeedback",
      "include6",
      "rvPic",
      "textView19"
    }
  .end annotation
  .registers 10
  .line 52
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 53
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 54
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;->cardView:Landroidx/cardview/widget/CardView;
  .line 55
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;->etFeedbackContent:Landroid/widget/EditText;
  .line 56
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;->etPhone:Landroid/widget/EditText;
  .line 57
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;->feedbackSubmit:Landroid/widget/TextView;
  .line 58
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;->historicalFeedback:Landroid/widget/TextView;
  .line 59
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;->include6:Lcom/ltwoo/estep/databinding/TopBarBinding;
  .line 60
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;->rvPic:Landroidx/recyclerview/widget/RecyclerView;
  .line 61
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;->textView19:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActFeedbackBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 13
  .line 91
    sget v0, Lcom/ltwoo/estep/R$id;->cardView:I
  .line 92
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroidx/cardview/widget/CardView;
    if-eqz v4, :L0
  .line 97
    sget v0, Lcom/ltwoo/estep/R$id;->et_feedback_content:I
  .line 98
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/EditText;
    if-eqz v5, :L0
  .line 103
    sget v0, Lcom/ltwoo/estep/R$id;->et_phone:I
  .line 104
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/EditText;
    if-eqz v6, :L0
  .line 109
    sget v0, Lcom/ltwoo/estep/R$id;->feedback_submit:I
  .line 110
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/TextView;
    if-eqz v7, :L0
  .line 115
    sget v0, Lcom/ltwoo/estep/R$id;->historical_feedback:I
  .line 116
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/TextView;
    if-eqz v8, :L0
  .line 121
    sget v0, Lcom/ltwoo/estep/R$id;->include6:I
  .line 122
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L0
  .line 126
    invoke-static { v1 }, Lcom/ltwoo/estep/databinding/TopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-result-object v9
  .line 128
    sget v0, Lcom/ltwoo/estep/R$id;->rv_pic:I
  .line 129
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v10, v1
    check-cast v10, Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v10, :L0
  .line 134
    sget v0, Lcom/ltwoo/estep/R$id;->textView19:I
  .line 135
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v11, v1
    check-cast v11, Landroid/widget/TextView;
    if-eqz v11, :L0
  .line 140
    new-instance v0, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;
    move-object v3, p0
    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v11 }, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/cardview/widget/CardView;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;)V
    return-object v0
  :L0
  .line 143
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 144
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ActFeedbackBinding;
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
  .line 72
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActFeedbackBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActFeedbackBinding;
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
  .line 78
    sget v0, Lcom/ltwoo/estep/R$layout;->act_feedback:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 80
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 82
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActFeedbackBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 21
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 67
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ActFeedbackBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
