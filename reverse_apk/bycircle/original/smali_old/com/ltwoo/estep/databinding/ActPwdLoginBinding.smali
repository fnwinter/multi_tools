.class public final Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ActPwdLoginBinding.java"

.field public final btnLogin:Landroid/widget/TextView;

.field public final etAccount:Landroid/widget/EditText;

.field public final etPassword:Landroid/widget/EditText;

.field public final include3:Lcom/ltwoo/estep/databinding/TopBarBinding;

.field public final ivCheck:Landroid/widget/ImageView;

.field public final linearLayout4:Landroidx/constraintlayout/widget/ConstraintLayout;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final term:Lcom/ltwoo/estep/databinding/LoginTermLayoutBinding;

.field public final textView11:Landroid/widget/TextView;

.field public final textView14:Landroid/widget/TextView;

.field public final textView16:Landroid/widget/TextView;

.field public final tvSkip:Landroid/widget/TextView;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/EditText;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/ImageView;Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/ltwoo/estep/databinding/LoginTermLayoutBinding;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
      "btnLogin",
      "etAccount",
      "etPassword",
      "include3",
      "ivCheck",
      "linearLayout4",
      "term",
      "textView11",
      "textView14",
      "textView16",
      "tvSkip"
    }
  .end annotation
  .registers 13
  .line 61
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 62
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 63
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->btnLogin:Landroid/widget/TextView;
  .line 64
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->etAccount:Landroid/widget/EditText;
  .line 65
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->etPassword:Landroid/widget/EditText;
  .line 66
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->include3:Lcom/ltwoo/estep/databinding/TopBarBinding;
  .line 67
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->ivCheck:Landroid/widget/ImageView;
  .line 68
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->linearLayout4:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 69
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->term:Lcom/ltwoo/estep/databinding/LoginTermLayoutBinding;
  .line 70
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->textView11:Landroid/widget/TextView;
  .line 71
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->textView14:Landroid/widget/TextView;
  .line 72
    iput-object p11, p0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->textView16:Landroid/widget/TextView;
  .line 73
    iput-object p12, p0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->tvSkip:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 16
  .line 103
    sget v0, Lcom/ltwoo/estep/R$id;->btn_login:I
  .line 104
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/TextView;
    if-eqz v4, :L0
  .line 109
    sget v0, Lcom/ltwoo/estep/R$id;->et_account:I
  .line 110
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/EditText;
    if-eqz v5, :L0
  .line 115
    sget v0, Lcom/ltwoo/estep/R$id;->et_password:I
  .line 116
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/EditText;
    if-eqz v6, :L0
  .line 121
    sget v0, Lcom/ltwoo/estep/R$id;->include3:I
  .line 122
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L0
  .line 126
    invoke-static { v1 }, Lcom/ltwoo/estep/databinding/TopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-result-object v7
  .line 128
    sget v0, Lcom/ltwoo/estep/R$id;->iv_check:I
  .line 129
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/ImageView;
    if-eqz v8, :L0
  .line 134
    sget v0, Lcom/ltwoo/estep/R$id;->linearLayout4:I
  .line 135
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroidx/constraintlayout/widget/ConstraintLayout;
    if-eqz v9, :L0
  .line 140
    sget v0, Lcom/ltwoo/estep/R$id;->term:I
  .line 141
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L0
  .line 145
    invoke-static { v1 }, Lcom/ltwoo/estep/databinding/LoginTermLayoutBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/LoginTermLayoutBinding;
    move-result-object v10
  .line 147
    sget v0, Lcom/ltwoo/estep/R$id;->textView11:I
  .line 148
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v11, v1
    check-cast v11, Landroid/widget/TextView;
    if-eqz v11, :L0
  .line 153
    sget v0, Lcom/ltwoo/estep/R$id;->textView14:I
  .line 154
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v12, v1
    check-cast v12, Landroid/widget/TextView;
    if-eqz v12, :L0
  .line 159
    sget v0, Lcom/ltwoo/estep/R$id;->textView16:I
  .line 160
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v13, v1
    check-cast v13, Landroid/widget/TextView;
    if-eqz v13, :L0
  .line 165
    sget v0, Lcom/ltwoo/estep/R$id;->tv_skip:I
  .line 166
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v14, v1
    check-cast v14, Landroid/widget/TextView;
    if-eqz v14, :L0
  .line 171
    new-instance v0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    move-object v3, p0
    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v14 }, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/EditText;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/ImageView;Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/ltwoo/estep/databinding/LoginTermLayoutBinding;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    return-object v0
  :L0
  .line 175
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 176
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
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
  .line 84
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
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
  .line 90
    sget v0, Lcom/ltwoo/estep/R$layout;->act_pwd_login:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 92
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 94
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 20
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 79
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ActPwdLoginBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
