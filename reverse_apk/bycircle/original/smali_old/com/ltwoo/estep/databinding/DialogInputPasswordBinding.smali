.class public final Lcom/ltwoo/estep/databinding/DialogInputPasswordBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "DialogInputPasswordBinding.java"

.field public final dialogTitle:Landroid/widget/TextView;

.field public final mCodeView:Lcom/wynsbin/vciv/VerificationCodeInputView;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final tvOk:Landroid/widget/TextView;

.field public final tvPwdRemark:Landroid/widget/TextView;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/TextView;Lcom/wynsbin/vciv/VerificationCodeInputView;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
      "dialogTitle",
      "mCodeView",
      "tvOk",
      "tvPwdRemark"
    }
  .end annotation
  .registers 6
  .line 37
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 38
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/DialogInputPasswordBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 39
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/DialogInputPasswordBinding;->dialogTitle:Landroid/widget/TextView;
  .line 40
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/DialogInputPasswordBinding;->mCodeView:Lcom/wynsbin/vciv/VerificationCodeInputView;
  .line 41
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/DialogInputPasswordBinding;->tvOk:Landroid/widget/TextView;
  .line 42
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/DialogInputPasswordBinding;->tvPwdRemark:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/DialogInputPasswordBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 9
  .line 72
    sget v0, Lcom/ltwoo/estep/R$id;->dialog_title:I
  .line 73
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/TextView;
    if-eqz v4, :L0
  .line 78
    sget v0, Lcom/ltwoo/estep/R$id;->mCodeView:I
  .line 79
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Lcom/wynsbin/vciv/VerificationCodeInputView;
    if-eqz v5, :L0
  .line 84
    sget v0, Lcom/ltwoo/estep/R$id;->tv_ok:I
  .line 85
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/TextView;
    if-eqz v6, :L0
  .line 90
    sget v0, Lcom/ltwoo/estep/R$id;->tv_pwd_remark:I
  .line 91
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/TextView;
    if-eqz v7, :L0
  .line 96
    new-instance v0, Lcom/ltwoo/estep/databinding/DialogInputPasswordBinding;
    move-object v3, p0
    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v7 }, Lcom/ltwoo/estep/databinding/DialogInputPasswordBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/TextView;Lcom/wynsbin/vciv/VerificationCodeInputView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    return-object v0
  :L0
  .line 99
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 100
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/DialogInputPasswordBinding;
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
  .line 53
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/DialogInputPasswordBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/DialogInputPasswordBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/DialogInputPasswordBinding;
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
  .line 59
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_input_password:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 61
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 63
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/DialogInputPasswordBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/DialogInputPasswordBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 19
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/DialogInputPasswordBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 48
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/DialogInputPasswordBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
