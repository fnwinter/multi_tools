.class public final Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ActAuthVerificationBinding.java"

.field public final include:Lcom/ltwoo/estep/databinding/TopBarBinding;

.field public final ivArrow:Landroid/widget/ImageView;

.field public final llActivate:Landroid/widget/LinearLayout;

.field public final llLocation:Landroid/widget/LinearLayout;

.field public final llTime:Landroid/widget/LinearLayout;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final tvActivateStatus:Landroid/widget/TextView;

.field public final tvLocation:Landroid/widget/TextView;

.field public final tvSellChannel:Landroid/widget/TextView;

.field public final tvSellType:Landroid/widget/TextView;

.field public final tvSerialNum:Landroid/widget/TextView;

.field public final tvSn:Landroid/widget/TextView;

.field public final tvTime:Landroid/widget/TextView;

.method private constructor <init>(Landroid/widget/LinearLayout;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
      0,
      0
    }
    names = {
      "rootView",
      "include",
      "ivArrow",
      "llActivate",
      "llLocation",
      "llTime",
      "tvActivateStatus",
      "tvLocation",
      "tvSellChannel",
      "tvSellType",
      "tvSerialNum",
      "tvSn",
      "tvTime"
    }
  .end annotation
  .registers 14
  .line 64
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 65
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->rootView:Landroid/widget/LinearLayout;
  .line 66
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
  .line 67
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->ivArrow:Landroid/widget/ImageView;
  .line 68
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->llActivate:Landroid/widget/LinearLayout;
  .line 69
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->llLocation:Landroid/widget/LinearLayout;
  .line 70
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->llTime:Landroid/widget/LinearLayout;
  .line 71
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->tvActivateStatus:Landroid/widget/TextView;
  .line 72
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->tvLocation:Landroid/widget/TextView;
  .line 73
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->tvSellChannel:Landroid/widget/TextView;
  .line 74
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->tvSellType:Landroid/widget/TextView;
  .line 75
    iput-object p11, p0, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->tvSerialNum:Landroid/widget/TextView;
  .line 76
    iput-object p12, p0, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->tvSn:Landroid/widget/TextView;
  .line 77
    iput-object p13, p0, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->tvTime:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 18
    move-object/from16 v0, p0
  .line 107
    sget v1, Lcom/ltwoo/estep/R$id;->include:I
  .line 108
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :L0
  .line 112
    invoke-static { v2 }, Lcom/ltwoo/estep/databinding/TopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-result-object v5
  .line 114
    sget v1, Lcom/ltwoo/estep/R$id;->iv_arrow:I
  .line 115
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v6, v2
    check-cast v6, Landroid/widget/ImageView;
    if-eqz v6, :L0
  .line 120
    sget v1, Lcom/ltwoo/estep/R$id;->ll_activate:I
  .line 121
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v7, v2
    check-cast v7, Landroid/widget/LinearLayout;
    if-eqz v7, :L0
  .line 126
    sget v1, Lcom/ltwoo/estep/R$id;->ll_location:I
  .line 127
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v8, v2
    check-cast v8, Landroid/widget/LinearLayout;
    if-eqz v8, :L0
  .line 132
    sget v1, Lcom/ltwoo/estep/R$id;->ll_time:I
  .line 133
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v9, v2
    check-cast v9, Landroid/widget/LinearLayout;
    if-eqz v9, :L0
  .line 138
    sget v1, Lcom/ltwoo/estep/R$id;->tv_activate_status:I
  .line 139
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v10, v2
    check-cast v10, Landroid/widget/TextView;
    if-eqz v10, :L0
  .line 144
    sget v1, Lcom/ltwoo/estep/R$id;->tv_location:I
  .line 145
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v11, v2
    check-cast v11, Landroid/widget/TextView;
    if-eqz v11, :L0
  .line 150
    sget v1, Lcom/ltwoo/estep/R$id;->tv_sellChannel:I
  .line 151
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v12, v2
    check-cast v12, Landroid/widget/TextView;
    if-eqz v12, :L0
  .line 156
    sget v1, Lcom/ltwoo/estep/R$id;->tv_sellType:I
  .line 157
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v13, v2
    check-cast v13, Landroid/widget/TextView;
    if-eqz v13, :L0
  .line 162
    sget v1, Lcom/ltwoo/estep/R$id;->tv_serialNum:I
  .line 163
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v14, v2
    check-cast v14, Landroid/widget/TextView;
    if-eqz v14, :L0
  .line 168
    sget v1, Lcom/ltwoo/estep/R$id;->tv_sn:I
  .line 169
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v15, v2
    check-cast v15, Landroid/widget/TextView;
    if-eqz v15, :L0
  .line 174
    sget v1, Lcom/ltwoo/estep/R$id;->tv_time:I
  .line 175
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v16, v2
    check-cast v16, Landroid/widget/TextView;
    if-eqz v16, :L0
  .line 180
    new-instance v1, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
    move-object v4, v0
    check-cast v4, Landroid/widget/LinearLayout;
    move-object v3, v1
    invoke-direct/range { v3 .. v16 }, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;-><init>(Landroid/widget/LinearLayout;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    return-object v1
  :L0
  .line 184
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object v0
  .line 185
    new-instance v1, Ljava/lang/NullPointerException;
    const-string v2, "Missing required view with ID: "
    invoke-virtual { v2, v0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v1
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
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
  .line 88
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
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
  .line 94
    sget v0, Lcom/ltwoo/estep/R$layout;->act_auth_verification:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 96
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 98
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 19
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 83
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
