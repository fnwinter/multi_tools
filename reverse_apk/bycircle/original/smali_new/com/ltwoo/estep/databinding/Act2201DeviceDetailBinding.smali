.class public final Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "Act2201DeviceDetailBinding.java"

.field public final batteryTxt:Landroid/widget/TextView;

.field public final deviceName:Landroid/widget/TextView;

.field public final deviceVersion:Landroid/widget/TextView;

.field public final dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;

.field public final guideline4:Landroidx/constraintlayout/widget/Guideline;

.field public final include:Lcom/ltwoo/estep/databinding/TopBarBinding;

.field public final itemDeviceImg:Landroid/widget/ImageView;

.field public final ivBattery:Landroid/widget/ImageView;

.field public final ivManage:Landroid/widget/ImageView;

.field public final llCloud:Landroid/widget/LinearLayout;

.field public final llDownload:Landroid/widget/LinearLayout;

.field public final llUpload:Landroid/widget/LinearLayout;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final textView7:Landroid/widget/TextView;

.field public final tvShifter:Landroid/widget/TextView;

.field public final tvSn:Landroid/widget/TextView;

.field public final vpCtrl:Lcom/ltwoo/estep/view/ViewPagerForScrollView;

.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/angcyo/tablayout/DslTabLayout;Landroidx/constraintlayout/widget/Guideline;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/ltwoo/estep/view/ViewPagerForScrollView;)V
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
      "llCloud",
      "llDownload",
      "llUpload",
      "textView7",
      "tvShifter",
      "tvSn",
      "vpCtrl"
    }
  .end annotation
  .registers 18
  .line 80
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 81
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->rootView:Landroid/widget/LinearLayout;
  .line 82
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->batteryTxt:Landroid/widget/TextView;
  .line 83
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->deviceName:Landroid/widget/TextView;
  .line 84
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->deviceVersion:Landroid/widget/TextView;
  .line 85
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;
  .line 86
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->guideline4:Landroidx/constraintlayout/widget/Guideline;
  .line 87
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
  .line 88
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->itemDeviceImg:Landroid/widget/ImageView;
  .line 89
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
  .line 90
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->ivManage:Landroid/widget/ImageView;
  .line 91
    iput-object p11, p0, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->llCloud:Landroid/widget/LinearLayout;
  .line 92
    iput-object p12, p0, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->llDownload:Landroid/widget/LinearLayout;
  .line 93
    iput-object p13, p0, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->llUpload:Landroid/widget/LinearLayout;
  .line 94
    iput-object p14, p0, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->textView7:Landroid/widget/TextView;
  .line 95
    iput-object p15, p0, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->tvShifter:Landroid/widget/TextView;
    move-object/from16 p1, p16
  .line 96
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->tvSn:Landroid/widget/TextView;
    move-object/from16 p1, p17
  .line 97
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->vpCtrl:Lcom/ltwoo/estep/view/ViewPagerForScrollView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 22
    move-object/from16 v0, p0
  .line 127
    sget v1, Lcom/ltwoo/estep/R$id;->battery_txt:I
  .line 128
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v5, v2
    check-cast v5, Landroid/widget/TextView;
    if-eqz v5, :L0
  .line 133
    sget v1, Lcom/ltwoo/estep/R$id;->device_name:I
  .line 134
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v6, v2
    check-cast v6, Landroid/widget/TextView;
    if-eqz v6, :L0
  .line 139
    sget v1, Lcom/ltwoo/estep/R$id;->device_version:I
  .line 140
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v7, v2
    check-cast v7, Landroid/widget/TextView;
    if-eqz v7, :L0
  .line 145
    sget v1, Lcom/ltwoo/estep/R$id;->dslTabLayout:I
  .line 146
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v8, v2
    check-cast v8, Lcom/angcyo/tablayout/DslTabLayout;
    if-eqz v8, :L0
  .line 151
    sget v1, Lcom/ltwoo/estep/R$id;->guideline4:I
  .line 152
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v9, v2
    check-cast v9, Landroidx/constraintlayout/widget/Guideline;
    if-eqz v9, :L0
  .line 157
    sget v1, Lcom/ltwoo/estep/R$id;->include:I
  .line 158
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :L0
  .line 162
    invoke-static { v2 }, Lcom/ltwoo/estep/databinding/TopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-result-object v10
  .line 164
    sget v1, Lcom/ltwoo/estep/R$id;->item_device_img:I
  .line 165
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v11, v2
    check-cast v11, Landroid/widget/ImageView;
    if-eqz v11, :L0
  .line 170
    sget v1, Lcom/ltwoo/estep/R$id;->iv_battery:I
  .line 171
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v12, v2
    check-cast v12, Landroid/widget/ImageView;
    if-eqz v12, :L0
  .line 176
    sget v1, Lcom/ltwoo/estep/R$id;->iv_manage:I
  .line 177
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v13, v2
    check-cast v13, Landroid/widget/ImageView;
    if-eqz v13, :L0
  .line 182
    sget v1, Lcom/ltwoo/estep/R$id;->ll_cloud:I
  .line 183
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v14, v2
    check-cast v14, Landroid/widget/LinearLayout;
    if-eqz v14, :L0
  .line 188
    sget v1, Lcom/ltwoo/estep/R$id;->ll_download:I
  .line 189
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v15, v2
    check-cast v15, Landroid/widget/LinearLayout;
    if-eqz v15, :L0
  .line 194
    sget v1, Lcom/ltwoo/estep/R$id;->ll_upload:I
  .line 195
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v16, v2
    check-cast v16, Landroid/widget/LinearLayout;
    if-eqz v16, :L0
  .line 200
    sget v1, Lcom/ltwoo/estep/R$id;->textView7:I
  .line 201
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v17, v2
    check-cast v17, Landroid/widget/TextView;
    if-eqz v17, :L0
  .line 206
    sget v1, Lcom/ltwoo/estep/R$id;->tv_shifter:I
  .line 207
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v18, v2
    check-cast v18, Landroid/widget/TextView;
    if-eqz v18, :L0
  .line 212
    sget v1, Lcom/ltwoo/estep/R$id;->tv_sn:I
  .line 213
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v19, v2
    check-cast v19, Landroid/widget/TextView;
    if-eqz v19, :L0
  .line 218
    sget v1, Lcom/ltwoo/estep/R$id;->vp_ctrl:I
  .line 219
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v20, v2
    check-cast v20, Lcom/ltwoo/estep/view/ViewPagerForScrollView;
    if-eqz v20, :L0
  .line 224
    new-instance v3, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
    move-object v4, v0
    check-cast v4, Landroid/widget/LinearLayout;
    invoke-direct/range { v3 .. v20 }, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/angcyo/tablayout/DslTabLayout;Landroidx/constraintlayout/widget/Guideline;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/ltwoo/estep/view/ViewPagerForScrollView;)V
    return-object v3
  :L0
  .line 228
    invoke-virtual { v0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object v0
  .line 229
    new-instance v1, Ljava/lang/NullPointerException;
    const-string v2, "Missing required view with ID: "
    invoke-virtual { v2, v0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v1
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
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
  .line 108
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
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
  .line 114
    sget v0, Lcom/ltwoo/estep/R$layout;->act_2201_device_detail:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 116
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 118
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 22
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 103
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
