.class public final Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "Act2601DeviceDetailBinding.java"

.field public final batteryTxt:Landroid/widget/TextView;

.field public final deviceName:Landroid/widget/TextView;

.field public final deviceVersion:Landroid/widget/TextView;

.field public final dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;

.field public final guideline4:Landroidx/constraintlayout/widget/Guideline;

.field public final include:Lcom/ltwoo/estep/databinding/TopBarBinding;

.field public final itemDeviceImg:Landroid/widget/ImageView;

.field public final ivBattery:Landroid/widget/ImageView;

.field public final ivManage:Landroid/widget/ImageView;

.field public final llDd:Landroid/widget/LinearLayout;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final textView7:Landroid/widget/TextView;

.field public final tvSn:Landroid/widget/TextView;

.field public final vpCtrl:Lcom/ltwoo/estep/view/ViewPagerForScrollView;

.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/angcyo/tablayout/DslTabLayout;Landroidx/constraintlayout/widget/Guideline;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/ltwoo/estep/view/ViewPagerForScrollView;)V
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
      "batteryTxt",
      "deviceName",
      "deviceVersion",
      "dslTabLayout",
      "guideline4",
      "include",
      "itemDeviceImg",
      "ivBattery",
      "ivManage",
      "llDd",
      "textView7",
      "tvSn",
      "vpCtrl"
    }
  .end annotation
  .registers 15
  .line 70
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 71
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->rootView:Landroid/widget/LinearLayout;
  .line 72
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->batteryTxt:Landroid/widget/TextView;
  .line 73
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->deviceName:Landroid/widget/TextView;
  .line 74
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->deviceVersion:Landroid/widget/TextView;
  .line 75
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;
  .line 76
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->guideline4:Landroidx/constraintlayout/widget/Guideline;
  .line 77
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
  .line 78
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->itemDeviceImg:Landroid/widget/ImageView;
  .line 79
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
  .line 80
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->ivManage:Landroid/widget/ImageView;
  .line 81
    iput-object p11, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->llDd:Landroid/widget/LinearLayout;
  .line 82
    iput-object p12, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->textView7:Landroid/widget/TextView;
  .line 83
    iput-object p13, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->tvSn:Landroid/widget/TextView;
  .line 84
    iput-object p14, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->vpCtrl:Lcom/ltwoo/estep/view/ViewPagerForScrollView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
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
  .line 114
    sget v1, Lcom/ltwoo/estep/R$id;->battery_txt:I
  .line 115
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v5, v2
    check-cast v5, Landroid/widget/TextView;
    if-eqz v5, :L0
  .line 120
    sget v1, Lcom/ltwoo/estep/R$id;->device_name:I
  .line 121
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v6, v2
    check-cast v6, Landroid/widget/TextView;
    if-eqz v6, :L0
  .line 126
    sget v1, Lcom/ltwoo/estep/R$id;->device_version:I
  .line 127
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v7, v2
    check-cast v7, Landroid/widget/TextView;
    if-eqz v7, :L0
  .line 132
    sget v1, Lcom/ltwoo/estep/R$id;->dslTabLayout:I
  .line 133
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v8, v2
    check-cast v8, Lcom/angcyo/tablayout/DslTabLayout;
    if-eqz v8, :L0
  .line 138
    sget v1, Lcom/ltwoo/estep/R$id;->guideline4:I
  .line 139
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v9, v2
    check-cast v9, Landroidx/constraintlayout/widget/Guideline;
    if-eqz v9, :L0
  .line 144
    sget v1, Lcom/ltwoo/estep/R$id;->include:I
  .line 145
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :L0
  .line 149
    invoke-static { v2 }, Lcom/ltwoo/estep/databinding/TopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-result-object v10
  .line 151
    sget v1, Lcom/ltwoo/estep/R$id;->item_device_img:I
  .line 152
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v11, v2
    check-cast v11, Landroid/widget/ImageView;
    if-eqz v11, :L0
  .line 157
    sget v1, Lcom/ltwoo/estep/R$id;->iv_battery:I
  .line 158
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v12, v2
    check-cast v12, Landroid/widget/ImageView;
    if-eqz v12, :L0
  .line 163
    sget v1, Lcom/ltwoo/estep/R$id;->iv_manage:I
  .line 164
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v13, v2
    check-cast v13, Landroid/widget/ImageView;
    if-eqz v13, :L0
  .line 169
    move-object v4, v0
    check-cast v4, Landroid/widget/LinearLayout;
  .line 171
    sget v1, Lcom/ltwoo/estep/R$id;->textView7:I
  .line 172
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v15, v2
    check-cast v15, Landroid/widget/TextView;
    if-eqz v15, :L0
  .line 177
    sget v1, Lcom/ltwoo/estep/R$id;->tv_sn:I
  .line 178
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v16, v2
    check-cast v16, Landroid/widget/TextView;
    if-eqz v16, :L0
  .line 183
    sget v1, Lcom/ltwoo/estep/R$id;->vp_ctrl:I
  .line 184
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v17, v2
    check-cast v17, Lcom/ltwoo/estep/view/ViewPagerForScrollView;
    if-eqz v17, :L0
  .line 189
    new-instance v3, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    move-object v14, v4
    invoke-direct/range { v3 .. v17 }, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/angcyo/tablayout/DslTabLayout;Landroidx/constraintlayout/widget/Guideline;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/ltwoo/estep/view/ViewPagerForScrollView;)V
    return-object v3
  :L0
  .line 193
    invoke-virtual { v0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object v0
  .line 194
    new-instance v1, Ljava/lang/NullPointerException;
    const-string v2, "Missing required view with ID: "
    invoke-virtual { v2, v0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v1
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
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
  .line 95
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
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
  .line 101
    sget v0, Lcom/ltwoo/estep/R$layout;->act_2601_device_detail:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 103
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 105
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 22
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 90
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
