.class public final Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ActResetpasswordBinding.java"

.field public final btnConfirm:Landroid/widget/TextView;

.field public final btnSendCode:Landroid/widget/TextView;

.field public final countryPicker:Lcom/hbb20/CountryCodePicker;

.field public final etAccount:Landroid/widget/EditText;

.field public final etCode:Landroid/widget/EditText;

.field public final etPassword:Landroid/widget/EditText;

.field public final include3:Lcom/ltwoo/estep/databinding/TopBarBinding;

.field public final mCodeView:Lcom/wynsbin/vciv/VerificationCodeInputView;

.field private final rootView:Landroid/widget/LinearLayout;

.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/hbb20/CountryCodePicker;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Lcom/ltwoo/estep/databinding/TopBarBinding;Lcom/wynsbin/vciv/VerificationCodeInputView;)V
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
      "btnConfirm",
      "btnSendCode",
      "countryPicker",
      "etAccount",
      "etCode",
      "etPassword",
      "include3",
      "mCodeView"
    }
  .end annotation
  .registers 10
  .line 52
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 53
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->rootView:Landroid/widget/LinearLayout;
  .line 54
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->btnConfirm:Landroid/widget/TextView;
  .line 55
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->btnSendCode:Landroid/widget/TextView;
  .line 56
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->countryPicker:Lcom/hbb20/CountryCodePicker;
  .line 57
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->etAccount:Landroid/widget/EditText;
  .line 58
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->etCode:Landroid/widget/EditText;
  .line 59
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->etPassword:Landroid/widget/EditText;
  .line 60
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->include3:Lcom/ltwoo/estep/databinding/TopBarBinding;
  .line 61
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->mCodeView:Lcom/wynsbin/vciv/VerificationCodeInputView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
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
    sget v0, Lcom/ltwoo/estep/R$id;->btn_confirm:I
  .line 92
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/TextView;
    if-eqz v4, :L0
  .line 97
    sget v0, Lcom/ltwoo/estep/R$id;->btn_send_code:I
  .line 98
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/TextView;
    if-eqz v5, :L0
  .line 103
    sget v0, Lcom/ltwoo/estep/R$id;->country_picker:I
  .line 104
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Lcom/hbb20/CountryCodePicker;
    if-eqz v6, :L0
  .line 109
    sget v0, Lcom/ltwoo/estep/R$id;->et_account:I
  .line 110
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/EditText;
    if-eqz v7, :L0
  .line 115
    sget v0, Lcom/ltwoo/estep/R$id;->et_code:I
  .line 116
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/EditText;
    if-eqz v8, :L0
  .line 121
    sget v0, Lcom/ltwoo/estep/R$id;->et_password:I
  .line 122
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroid/widget/EditText;
    if-eqz v9, :L0
  .line 127
    sget v0, Lcom/ltwoo/estep/R$id;->include3:I
  .line 128
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L0
  .line 132
    invoke-static { v1 }, Lcom/ltwoo/estep/databinding/TopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-result-object v10
  .line 134
    sget v0, Lcom/ltwoo/estep/R$id;->mCodeView:I
  .line 135
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v11, v1
    check-cast v11, Lcom/wynsbin/vciv/VerificationCodeInputView;
    if-eqz v11, :L0
  .line 140
    new-instance v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
    move-object v3, p0
    check-cast v3, Landroid/widget/LinearLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v11 }, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/hbb20/CountryCodePicker;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Lcom/ltwoo/estep/databinding/TopBarBinding;Lcom/wynsbin/vciv/VerificationCodeInputView;)V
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

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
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
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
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
    sget v0, Lcom/ltwoo/estep/R$layout;->act_resetpassword:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 80
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 82
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 21
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 67
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
