.class public final Lcom/ltwoo/estep/databinding/DialogGainBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "DialogGainBinding.java"

.field public final dialogTitle:Landroid/widget/TextView;

.field public final frameLayout2:Landroid/widget/FrameLayout;

.field public final imageView12:Landroid/widget/ImageView;

.field public final ivAdd:Lcom/ltwoo/estep/view/LongClickImageView;

.field public final ivReduce:Lcom/ltwoo/estep/view/LongClickImageView;

.field public final llFdFineTuning:Landroid/widget/LinearLayout;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final sbPower:Landroidx/appcompat/widget/AppCompatSeekBar;

.field public final tvCancel:Landroid/widget/TextView;

.field public final tvContent:Landroid/widget/TextView;

.field public final tvOk:Landroid/widget/TextView;

.field public final tvPowerOutput:Landroid/widget/TextView;

.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/FrameLayout;Landroid/widget/ImageView;Lcom/ltwoo/estep/view/LongClickImageView;Lcom/ltwoo/estep/view/LongClickImageView;Landroid/widget/LinearLayout;Landroidx/appcompat/widget/AppCompatSeekBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
      "dialogTitle",
      "frameLayout2",
      "imageView12",
      "ivAdd",
      "ivReduce",
      "llFdFineTuning",
      "sbPower",
      "tvCancel",
      "tvContent",
      "tvOk",
      "tvPowerOutput"
    }
  .end annotation
  .registers 13
  .line 64
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 65
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/DialogGainBinding;->rootView:Landroid/widget/LinearLayout;
  .line 66
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/DialogGainBinding;->dialogTitle:Landroid/widget/TextView;
  .line 67
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/DialogGainBinding;->frameLayout2:Landroid/widget/FrameLayout;
  .line 68
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/DialogGainBinding;->imageView12:Landroid/widget/ImageView;
  .line 69
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/DialogGainBinding;->ivAdd:Lcom/ltwoo/estep/view/LongClickImageView;
  .line 70
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/DialogGainBinding;->ivReduce:Lcom/ltwoo/estep/view/LongClickImageView;
  .line 71
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/DialogGainBinding;->llFdFineTuning:Landroid/widget/LinearLayout;
  .line 72
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/DialogGainBinding;->sbPower:Landroidx/appcompat/widget/AppCompatSeekBar;
  .line 73
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/DialogGainBinding;->tvCancel:Landroid/widget/TextView;
  .line 74
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/DialogGainBinding;->tvContent:Landroid/widget/TextView;
  .line 75
    iput-object p11, p0, Lcom/ltwoo/estep/databinding/DialogGainBinding;->tvOk:Landroid/widget/TextView;
  .line 76
    iput-object p12, p0, Lcom/ltwoo/estep/databinding/DialogGainBinding;->tvPowerOutput:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/DialogGainBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 16
  .line 106
    sget v0, Lcom/ltwoo/estep/R$id;->dialog_title:I
  .line 107
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/TextView;
    if-eqz v4, :L0
  .line 112
    sget v0, Lcom/ltwoo/estep/R$id;->frameLayout2:I
  .line 113
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/FrameLayout;
    if-eqz v5, :L0
  .line 118
    sget v0, Lcom/ltwoo/estep/R$id;->imageView12:I
  .line 119
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/ImageView;
    if-eqz v6, :L0
  .line 124
    sget v0, Lcom/ltwoo/estep/R$id;->iv_add:I
  .line 125
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Lcom/ltwoo/estep/view/LongClickImageView;
    if-eqz v7, :L0
  .line 130
    sget v0, Lcom/ltwoo/estep/R$id;->iv_reduce:I
  .line 131
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Lcom/ltwoo/estep/view/LongClickImageView;
    if-eqz v8, :L0
  .line 136
    sget v0, Lcom/ltwoo/estep/R$id;->ll_fd_fineTuning:I
  .line 137
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroid/widget/LinearLayout;
    if-eqz v9, :L0
  .line 142
    sget v0, Lcom/ltwoo/estep/R$id;->sb_power:I
  .line 143
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v10, v1
    check-cast v10, Landroidx/appcompat/widget/AppCompatSeekBar;
    if-eqz v10, :L0
  .line 148
    sget v0, Lcom/ltwoo/estep/R$id;->tv_cancel:I
  .line 149
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v11, v1
    check-cast v11, Landroid/widget/TextView;
    if-eqz v11, :L0
  .line 154
    sget v0, Lcom/ltwoo/estep/R$id;->tv_content:I
  .line 155
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v12, v1
    check-cast v12, Landroid/widget/TextView;
    if-eqz v12, :L0
  .line 160
    sget v0, Lcom/ltwoo/estep/R$id;->tv_ok:I
  .line 161
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v13, v1
    check-cast v13, Landroid/widget/TextView;
    if-eqz v13, :L0
  .line 166
    sget v0, Lcom/ltwoo/estep/R$id;->tv_power_output:I
  .line 167
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v14, v1
    check-cast v14, Landroid/widget/TextView;
    if-eqz v14, :L0
  .line 172
    new-instance v0, Lcom/ltwoo/estep/databinding/DialogGainBinding;
    move-object v3, p0
    check-cast v3, Landroid/widget/LinearLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v14 }, Lcom/ltwoo/estep/databinding/DialogGainBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/FrameLayout;Landroid/widget/ImageView;Lcom/ltwoo/estep/view/LongClickImageView;Lcom/ltwoo/estep/view/LongClickImageView;Landroid/widget/LinearLayout;Landroidx/appcompat/widget/AppCompatSeekBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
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

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/DialogGainBinding;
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
  .line 87
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/DialogGainBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/DialogGainBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/DialogGainBinding;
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
  .line 93
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_gain:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 95
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 97
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/DialogGainBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/DialogGainBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 22
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/DialogGainBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 82
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/DialogGainBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
