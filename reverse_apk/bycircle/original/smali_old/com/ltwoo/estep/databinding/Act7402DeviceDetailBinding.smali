.class public final Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "Act7402DeviceDetailBinding.java"

.field public final batteryTxt:Landroid/widget/TextView;

.field public final deviceName:Landroid/widget/TextView;

.field public final deviceVersion:Landroid/widget/TextView;

.field public final gearDown:Landroid/widget/ImageView;

.field public final gearUp:Landroid/widget/ImageView;

.field public final guideline4:Landroidx/constraintlayout/widget/Guideline;

.field public final gvBack:Lcom/ltwoo/estep/view/GearView;

.field public final include:Lcom/ltwoo/estep/databinding/TopBarBinding;

.field public final itemDeviceImg:Landroid/widget/ImageView;

.field public final ivBattery:Landroid/widget/ImageView;

.field public final ivManage:Landroid/widget/ImageView;

.field public final ivRevoke:Landroid/widget/ImageView;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final textView28:Landroid/widget/TextView;

.field public final textView29:Landroid/widget/TextView;

.field public final textView7:Landroid/widget/TextView;

.field public final tvBackGear:Landroid/widget/TextView;

.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroidx/constraintlayout/widget/Guideline;Lcom/ltwoo/estep/view/GearView;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
      "gearDown",
      "gearUp",
      "guideline4",
      "gvBack",
      "include",
      "itemDeviceImg",
      "ivBattery",
      "ivManage",
      "ivRevoke",
      "textView28",
      "textView29",
      "textView7",
      "tvBackGear"
    }
  .end annotation
  .registers 20
    move-object v0, p0
  .line 79
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    move-object v1, p1
  .line 80
    iput-object v1, v0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->rootView:Landroid/widget/LinearLayout;
    move-object v1, p2
  .line 81
    iput-object v1, v0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->batteryTxt:Landroid/widget/TextView;
    move-object v1, p3
  .line 82
    iput-object v1, v0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->deviceName:Landroid/widget/TextView;
    move-object v1, p4
  .line 83
    iput-object v1, v0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->deviceVersion:Landroid/widget/TextView;
    move-object v1, p5
  .line 84
    iput-object v1, v0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->gearDown:Landroid/widget/ImageView;
    move-object v1, p6
  .line 85
    iput-object v1, v0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->gearUp:Landroid/widget/ImageView;
    move-object v1, p7
  .line 86
    iput-object v1, v0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->guideline4:Landroidx/constraintlayout/widget/Guideline;
    move-object v1, p8
  .line 87
    iput-object v1, v0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->gvBack:Lcom/ltwoo/estep/view/GearView;
    move-object v1, p9
  .line 88
    iput-object v1, v0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-object v1, p10
  .line 89
    iput-object v1, v0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->itemDeviceImg:Landroid/widget/ImageView;
    move-object v1, p11
  .line 90
    iput-object v1, v0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    move-object v1, p12
  .line 91
    iput-object v1, v0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->ivManage:Landroid/widget/ImageView;
    move-object v1, p13
  .line 92
    iput-object v1, v0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->ivRevoke:Landroid/widget/ImageView;
    move-object/from16 v1, p14
  .line 93
    iput-object v1, v0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->textView28:Landroid/widget/TextView;
    move-object/from16 v1, p15
  .line 94
    iput-object v1, v0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->textView29:Landroid/widget/TextView;
    move-object/from16 v1, p16
  .line 95
    iput-object v1, v0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->textView7:Landroid/widget/TextView;
    move-object/from16 v1, p17
  .line 96
    iput-object v1, v0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->tvBackGear:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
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
  .line 126
    sget v1, Lcom/ltwoo/estep/R$id;->battery_txt:I
  .line 127
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v5, v2
    check-cast v5, Landroid/widget/TextView;
    if-eqz v5, :L0
  .line 132
    sget v1, Lcom/ltwoo/estep/R$id;->device_name:I
  .line 133
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v6, v2
    check-cast v6, Landroid/widget/TextView;
    if-eqz v6, :L0
  .line 138
    sget v1, Lcom/ltwoo/estep/R$id;->device_version:I
  .line 139
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v7, v2
    check-cast v7, Landroid/widget/TextView;
    if-eqz v7, :L0
  .line 144
    sget v1, Lcom/ltwoo/estep/R$id;->gear_down:I
  .line 145
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v8, v2
    check-cast v8, Landroid/widget/ImageView;
    if-eqz v8, :L0
  .line 150
    sget v1, Lcom/ltwoo/estep/R$id;->gear_up:I
  .line 151
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v9, v2
    check-cast v9, Landroid/widget/ImageView;
    if-eqz v9, :L0
  .line 156
    sget v1, Lcom/ltwoo/estep/R$id;->guideline4:I
  .line 157
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v10, v2
    check-cast v10, Landroidx/constraintlayout/widget/Guideline;
    if-eqz v10, :L0
  .line 162
    sget v1, Lcom/ltwoo/estep/R$id;->gv_back:I
  .line 163
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v11, v2
    check-cast v11, Lcom/ltwoo/estep/view/GearView;
    if-eqz v11, :L0
  .line 168
    sget v1, Lcom/ltwoo/estep/R$id;->include:I
  .line 169
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :L0
  .line 173
    invoke-static { v2 }, Lcom/ltwoo/estep/databinding/TopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-result-object v12
  .line 175
    sget v1, Lcom/ltwoo/estep/R$id;->item_device_img:I
  .line 176
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v13, v2
    check-cast v13, Landroid/widget/ImageView;
    if-eqz v13, :L0
  .line 181
    sget v1, Lcom/ltwoo/estep/R$id;->iv_battery:I
  .line 182
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v14, v2
    check-cast v14, Landroid/widget/ImageView;
    if-eqz v14, :L0
  .line 187
    sget v1, Lcom/ltwoo/estep/R$id;->iv_manage:I
  .line 188
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v15, v2
    check-cast v15, Landroid/widget/ImageView;
    if-eqz v15, :L0
  .line 193
    sget v1, Lcom/ltwoo/estep/R$id;->iv_revoke:I
  .line 194
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v16, v2
    check-cast v16, Landroid/widget/ImageView;
    if-eqz v16, :L0
  .line 199
    sget v1, Lcom/ltwoo/estep/R$id;->textView28:I
  .line 200
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v17, v2
    check-cast v17, Landroid/widget/TextView;
    if-eqz v17, :L0
  .line 205
    sget v1, Lcom/ltwoo/estep/R$id;->textView29:I
  .line 206
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v18, v2
    check-cast v18, Landroid/widget/TextView;
    if-eqz v18, :L0
  .line 211
    sget v1, Lcom/ltwoo/estep/R$id;->textView7:I
  .line 212
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v19, v2
    check-cast v19, Landroid/widget/TextView;
    if-eqz v19, :L0
  .line 217
    sget v1, Lcom/ltwoo/estep/R$id;->tv_back_gear:I
  .line 218
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v20, v2
    check-cast v20, Landroid/widget/TextView;
    if-eqz v20, :L0
  .line 223
    new-instance v1, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
    move-object v3, v1
    move-object v4, v0
    check-cast v4, Landroid/widget/LinearLayout;
    invoke-direct/range { v3 .. v20 }, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroidx/constraintlayout/widget/Guideline;Lcom/ltwoo/estep/view/GearView;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    return-object v1
  :L0
  .line 227
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object v0
  .line 228
    new-instance v1, Ljava/lang/NullPointerException;
    const-string v2, "Missing required view with ID: "
    invoke-virtual { v2, v0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v1
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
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
  .line 107
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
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
  .line 113
    sget v0, Lcom/ltwoo/estep/R$layout;->act_7402_device_detail:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 115
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 117
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 21
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 102
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
