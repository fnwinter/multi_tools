.class public final Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ActLimitSettingSecondBinding.java"

.field public final frameLayout2:Landroid/widget/FrameLayout;

.field public final imageView12:Landroid/widget/ImageView;

.field public final include12:Lcom/ltwoo/estep/databinding/TopBarBinding;

.field public final ivAdd:Lcom/ltwoo/estep/view/LongClickImageView;

.field public final ivLimitSettingImg:Landroid/widget/ImageView;

.field public final ivReduce:Lcom/ltwoo/estep/view/LongClickImageView;

.field public final limitLeftArrow:Landroid/widget/ImageView;

.field public final limitRightArrow:Landroid/widget/ImageView;

.field public final linearLayout3:Landroid/widget/LinearLayout;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final sbLimit:Landroidx/appcompat/widget/AppCompatSeekBar;

.field public final tvFinish:Landroid/widget/TextView;

.field public final tvFrontLimitValue:Landroid/widget/TextView;

.field public final tvLimitSettingTip:Landroid/widget/TextView;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/FrameLayout;Landroid/widget/ImageView;Lcom/ltwoo/estep/databinding/TopBarBinding;Lcom/ltwoo/estep/view/LongClickImageView;Landroid/widget/ImageView;Lcom/ltwoo/estep/view/LongClickImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroidx/appcompat/widget/AppCompatSeekBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
      0,
      0
    }
    names = {
      "rootView",
      "frameLayout2",
      "imageView12",
      "include12",
      "ivAdd",
      "ivLimitSettingImg",
      "ivReduce",
      "limitLeftArrow",
      "limitRightArrow",
      "linearLayout3",
      "sbLimit",
      "tvFinish",
      "tvFrontLimitValue",
      "tvLimitSettingTip"
    }
  .end annotation
  .registers 15
  .line 73
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 74
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 75
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->frameLayout2:Landroid/widget/FrameLayout;
  .line 76
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->imageView12:Landroid/widget/ImageView;
  .line 77
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->include12:Lcom/ltwoo/estep/databinding/TopBarBinding;
  .line 78
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->ivAdd:Lcom/ltwoo/estep/view/LongClickImageView;
  .line 79
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->ivLimitSettingImg:Landroid/widget/ImageView;
  .line 80
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->ivReduce:Lcom/ltwoo/estep/view/LongClickImageView;
  .line 81
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->limitLeftArrow:Landroid/widget/ImageView;
  .line 82
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->limitRightArrow:Landroid/widget/ImageView;
  .line 83
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->linearLayout3:Landroid/widget/LinearLayout;
  .line 84
    iput-object p11, p0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->sbLimit:Landroidx/appcompat/widget/AppCompatSeekBar;
  .line 85
    iput-object p12, p0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->tvFinish:Landroid/widget/TextView;
  .line 86
    iput-object p13, p0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->tvFrontLimitValue:Landroid/widget/TextView;
  .line 87
    iput-object p14, p0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->tvLimitSettingTip:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 19
    move-object/from16 v0, p0
  .line 117
    sget v1, Lcom/ltwoo/estep/R$id;->frameLayout2:I
  .line 118
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v5, v2
    check-cast v5, Landroid/widget/FrameLayout;
    if-eqz v5, :L0
  .line 123
    sget v1, Lcom/ltwoo/estep/R$id;->imageView12:I
  .line 124
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v6, v2
    check-cast v6, Landroid/widget/ImageView;
    if-eqz v6, :L0
  .line 129
    sget v1, Lcom/ltwoo/estep/R$id;->include12:I
  .line 130
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :L0
  .line 134
    invoke-static { v2 }, Lcom/ltwoo/estep/databinding/TopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-result-object v7
  .line 136
    sget v1, Lcom/ltwoo/estep/R$id;->iv_add:I
  .line 137
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v8, v2
    check-cast v8, Lcom/ltwoo/estep/view/LongClickImageView;
    if-eqz v8, :L0
  .line 142
    sget v1, Lcom/ltwoo/estep/R$id;->iv_limit_setting_img:I
  .line 143
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v9, v2
    check-cast v9, Landroid/widget/ImageView;
    if-eqz v9, :L0
  .line 148
    sget v1, Lcom/ltwoo/estep/R$id;->iv_reduce:I
  .line 149
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v10, v2
    check-cast v10, Lcom/ltwoo/estep/view/LongClickImageView;
    if-eqz v10, :L0
  .line 154
    sget v1, Lcom/ltwoo/estep/R$id;->limit_left_arrow:I
  .line 155
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v11, v2
    check-cast v11, Landroid/widget/ImageView;
    if-eqz v11, :L0
  .line 160
    sget v1, Lcom/ltwoo/estep/R$id;->limit_right_arrow:I
  .line 161
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v12, v2
    check-cast v12, Landroid/widget/ImageView;
    if-eqz v12, :L0
  .line 166
    sget v1, Lcom/ltwoo/estep/R$id;->linearLayout3:I
  .line 167
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v13, v2
    check-cast v13, Landroid/widget/LinearLayout;
    if-eqz v13, :L0
  .line 172
    sget v1, Lcom/ltwoo/estep/R$id;->sb_limit:I
  .line 173
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v14, v2
    check-cast v14, Landroidx/appcompat/widget/AppCompatSeekBar;
    if-eqz v14, :L0
  .line 178
    sget v1, Lcom/ltwoo/estep/R$id;->tv_finish:I
  .line 179
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v15, v2
    check-cast v15, Landroid/widget/TextView;
    if-eqz v15, :L0
  .line 184
    sget v1, Lcom/ltwoo/estep/R$id;->tv_front_limit_value:I
  .line 185
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v16, v2
    check-cast v16, Landroid/widget/TextView;
    if-eqz v16, :L0
  .line 190
    sget v1, Lcom/ltwoo/estep/R$id;->tv_limit_setting_tip:I
  .line 191
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v17, v2
    check-cast v17, Landroid/widget/TextView;
    if-eqz v17, :L0
  .line 196
    new-instance v1, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    move-object v4, v0
    check-cast v4, Landroidx/constraintlayout/widget/ConstraintLayout;
    move-object v3, v1
    invoke-direct/range { v3 .. v17 }, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/FrameLayout;Landroid/widget/ImageView;Lcom/ltwoo/estep/databinding/TopBarBinding;Lcom/ltwoo/estep/view/LongClickImageView;Landroid/widget/ImageView;Lcom/ltwoo/estep/view/LongClickImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroidx/appcompat/widget/AppCompatSeekBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    return-object v1
  :L0
  .line 200
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object v0
  .line 201
    new-instance v1, Ljava/lang/NullPointerException;
    const-string v2, "Missing required view with ID: "
    invoke-virtual { v2, v0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v1
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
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
  .line 98
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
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
  .line 104
    sget v0, Lcom/ltwoo/estep/R$layout;->act_limit_setting_second:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 106
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 108
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 23
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 93
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
