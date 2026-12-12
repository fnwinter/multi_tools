.class public final Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ActInputVertifyBinding.java"

.field public final btnLogin:Landroid/widget/TextView;

.field public final include3:Lcom/ltwoo/estep/databinding/TopBarBinding;

.field public final mCodeView:Lcom/wynsbin/vciv/VerificationCodeInputView;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final textView14:Landroid/widget/TextView;

.field public final textView24:Landroid/widget/TextView;

.field public final tvResend:Landroid/widget/TextView;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/TextView;Lcom/ltwoo/estep/databinding/TopBarBinding;Lcom/wynsbin/vciv/VerificationCodeInputView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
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
      "btnLogin",
      "include3",
      "mCodeView",
      "textView14",
      "textView24",
      "tvResend"
    }
  .end annotation
  .registers 8
  .line 43
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 44
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 45
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->btnLogin:Landroid/widget/TextView;
  .line 46
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->include3:Lcom/ltwoo/estep/databinding/TopBarBinding;
  .line 47
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->mCodeView:Lcom/wynsbin/vciv/VerificationCodeInputView;
  .line 48
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->textView14:Landroid/widget/TextView;
  .line 49
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->textView24:Landroid/widget/TextView;
  .line 50
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->tvResend:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 11
  .line 80
    sget v0, Lcom/ltwoo/estep/R$id;->btn_login:I
  .line 81
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/TextView;
    if-eqz v4, :L0
  .line 86
    sget v0, Lcom/ltwoo/estep/R$id;->include3:I
  .line 87
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L0
  .line 91
    invoke-static { v1 }, Lcom/ltwoo/estep/databinding/TopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-result-object v5
  .line 93
    sget v0, Lcom/ltwoo/estep/R$id;->mCodeView:I
  .line 94
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Lcom/wynsbin/vciv/VerificationCodeInputView;
    if-eqz v6, :L0
  .line 99
    sget v0, Lcom/ltwoo/estep/R$id;->textView14:I
  .line 100
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/TextView;
    if-eqz v7, :L0
  .line 105
    sget v0, Lcom/ltwoo/estep/R$id;->textView24:I
  .line 106
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/TextView;
    if-eqz v8, :L0
  .line 111
    sget v0, Lcom/ltwoo/estep/R$id;->tv_resend:I
  .line 112
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroid/widget/TextView;
    if-eqz v9, :L0
  .line 117
    new-instance v0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    move-object v3, p0
    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v9 }, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/TextView;Lcom/ltwoo/estep/databinding/TopBarBinding;Lcom/wynsbin/vciv/VerificationCodeInputView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    return-object v0
  :L0
  .line 120
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 121
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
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
  .line 61
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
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
  .line 67
    sget v0, Lcom/ltwoo/estep/R$layout;->act_input_vertify:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 69
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 71
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 19
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 56
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ActInputVertifyBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
