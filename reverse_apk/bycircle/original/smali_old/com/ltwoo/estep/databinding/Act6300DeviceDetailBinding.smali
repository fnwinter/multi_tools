.class public final Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "Act6300DeviceDetailBinding.java"

.field public final batteryTxt:Landroid/widget/TextView;

.field public final deviceName:Landroid/widget/TextView;

.field public final deviceVersion:Landroid/widget/TextView;

.field public final guideline4:Landroidx/constraintlayout/widget/Guideline;

.field public final itemDeviceImg:Landroid/widget/ImageView;

.field public final ivBattery:Landroid/widget/ImageView;

.field public final ivManage:Landroid/widget/ImageView;

.field public final llGain:Landroid/widget/LinearLayout;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final textView7:Landroid/widget/TextView;

.field public final tvCalibration:Landroid/widget/TextView;

.field public final tvGain:Landroid/widget/TextView;

.field public final tvPower:Landroid/widget/TextView;

.field public final tvRpm:Landroid/widget/TextView;

.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroidx/constraintlayout/widget/Guideline;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
      "guideline4",
      "itemDeviceImg",
      "ivBattery",
      "ivManage",
      "llGain",
      "textView7",
      "tvCalibration",
      "tvGain",
      "tvPower",
      "tvRpm"
    }
  .end annotation
  .registers 15
  .line 67
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 68
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->rootView:Landroid/widget/LinearLayout;
  .line 69
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->batteryTxt:Landroid/widget/TextView;
  .line 70
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->deviceName:Landroid/widget/TextView;
  .line 71
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->deviceVersion:Landroid/widget/TextView;
  .line 72
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->guideline4:Landroidx/constraintlayout/widget/Guideline;
  .line 73
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->itemDeviceImg:Landroid/widget/ImageView;
  .line 74
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
  .line 75
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->ivManage:Landroid/widget/ImageView;
  .line 76
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->llGain:Landroid/widget/LinearLayout;
  .line 77
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->textView7:Landroid/widget/TextView;
  .line 78
    iput-object p11, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->tvCalibration:Landroid/widget/TextView;
  .line 79
    iput-object p12, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->tvGain:Landroid/widget/TextView;
  .line 80
    iput-object p13, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->tvPower:Landroid/widget/TextView;
  .line 81
    iput-object p14, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->tvRpm:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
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
  .line 111
    sget v1, Lcom/ltwoo/estep/R$id;->battery_txt:I
  .line 112
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v5, v2
    check-cast v5, Landroid/widget/TextView;
    if-eqz v5, :L0
  .line 117
    sget v1, Lcom/ltwoo/estep/R$id;->device_name:I
  .line 118
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v6, v2
    check-cast v6, Landroid/widget/TextView;
    if-eqz v6, :L0
  .line 123
    sget v1, Lcom/ltwoo/estep/R$id;->device_version:I
  .line 124
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v7, v2
    check-cast v7, Landroid/widget/TextView;
    if-eqz v7, :L0
  .line 129
    sget v1, Lcom/ltwoo/estep/R$id;->guideline4:I
  .line 130
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v8, v2
    check-cast v8, Landroidx/constraintlayout/widget/Guideline;
    if-eqz v8, :L0
  .line 135
    sget v1, Lcom/ltwoo/estep/R$id;->item_device_img:I
  .line 136
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v9, v2
    check-cast v9, Landroid/widget/ImageView;
    if-eqz v9, :L0
  .line 141
    sget v1, Lcom/ltwoo/estep/R$id;->iv_battery:I
  .line 142
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v10, v2
    check-cast v10, Landroid/widget/ImageView;
    if-eqz v10, :L0
  .line 147
    sget v1, Lcom/ltwoo/estep/R$id;->iv_manage:I
  .line 148
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v11, v2
    check-cast v11, Landroid/widget/ImageView;
    if-eqz v11, :L0
  .line 153
    sget v1, Lcom/ltwoo/estep/R$id;->ll_gain:I
  .line 154
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v12, v2
    check-cast v12, Landroid/widget/LinearLayout;
    if-eqz v12, :L0
  .line 159
    sget v1, Lcom/ltwoo/estep/R$id;->textView7:I
  .line 160
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v13, v2
    check-cast v13, Landroid/widget/TextView;
    if-eqz v13, :L0
  .line 165
    sget v1, Lcom/ltwoo/estep/R$id;->tv_calibration:I
  .line 166
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v14, v2
    check-cast v14, Landroid/widget/TextView;
    if-eqz v14, :L0
  .line 171
    sget v1, Lcom/ltwoo/estep/R$id;->tv_gain:I
  .line 172
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v15, v2
    check-cast v15, Landroid/widget/TextView;
    if-eqz v15, :L0
  .line 177
    sget v1, Lcom/ltwoo/estep/R$id;->tv_power:I
  .line 178
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v16, v2
    check-cast v16, Landroid/widget/TextView;
    if-eqz v16, :L0
  .line 183
    sget v1, Lcom/ltwoo/estep/R$id;->tv_rpm:I
  .line 184
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v17, v2
    check-cast v17, Landroid/widget/TextView;
    if-eqz v17, :L0
  .line 189
    new-instance v1, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    move-object v4, v0
    check-cast v4, Landroid/widget/LinearLayout;
    move-object v3, v1
    invoke-direct/range { v3 .. v17 }, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroidx/constraintlayout/widget/Guideline;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    return-object v1
  :L0
  .line 193
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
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

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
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
  .line 92
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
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
  .line 98
    sget v0, Lcom/ltwoo/estep/R$layout;->act_6300_device_detail:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 100
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 102
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 20
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 87
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
