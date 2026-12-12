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

.field public final tvSn:Landroid/widget/TextView;

.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroidx/constraintlayout/widget/Guideline;Lcom/ltwoo/estep/view/GearView;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
      "tvBackGear",
      "tvSn"
    }
  .end annotation
  .registers 19
  .line 82
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 83
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->rootView:Landroid/widget/LinearLayout;
  .line 84
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->batteryTxt:Landroid/widget/TextView;
  .line 85
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->deviceName:Landroid/widget/TextView;
  .line 86
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->deviceVersion:Landroid/widget/TextView;
  .line 87
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->gearDown:Landroid/widget/ImageView;
  .line 88
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->gearUp:Landroid/widget/ImageView;
  .line 89
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->guideline4:Landroidx/constraintlayout/widget/Guideline;
  .line 90
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->gvBack:Lcom/ltwoo/estep/view/GearView;
  .line 91
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
  .line 92
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->itemDeviceImg:Landroid/widget/ImageView;
  .line 93
    iput-object p11, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
  .line 94
    iput-object p12, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->ivManage:Landroid/widget/ImageView;
  .line 95
    iput-object p13, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->ivRevoke:Landroid/widget/ImageView;
  .line 96
    iput-object p14, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->textView28:Landroid/widget/TextView;
  .line 97
    iput-object p15, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->textView29:Landroid/widget/TextView;
    move-object/from16 p1, p16
  .line 98
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->textView7:Landroid/widget/TextView;
    move-object/from16 p1, p17
  .line 99
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->tvBackGear:Landroid/widget/TextView;
    move-object/from16 p1, p18
  .line 100
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->tvSn:Landroid/widget/TextView;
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
  .registers 23
    move-object/from16 v0, p0
  .line 130
    sget v1, Lcom/ltwoo/estep/R$id;->battery_txt:I
  .line 131
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v5, v2
    check-cast v5, Landroid/widget/TextView;
    if-eqz v5, :L0
  .line 136
    sget v1, Lcom/ltwoo/estep/R$id;->device_name:I
  .line 137
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v6, v2
    check-cast v6, Landroid/widget/TextView;
    if-eqz v6, :L0
  .line 142
    sget v1, Lcom/ltwoo/estep/R$id;->device_version:I
  .line 143
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v7, v2
    check-cast v7, Landroid/widget/TextView;
    if-eqz v7, :L0
  .line 148
    sget v1, Lcom/ltwoo/estep/R$id;->gear_down:I
  .line 149
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v8, v2
    check-cast v8, Landroid/widget/ImageView;
    if-eqz v8, :L0
  .line 154
    sget v1, Lcom/ltwoo/estep/R$id;->gear_up:I
  .line 155
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v9, v2
    check-cast v9, Landroid/widget/ImageView;
    if-eqz v9, :L0
  .line 160
    sget v1, Lcom/ltwoo/estep/R$id;->guideline4:I
  .line 161
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v10, v2
    check-cast v10, Landroidx/constraintlayout/widget/Guideline;
    if-eqz v10, :L0
  .line 166
    sget v1, Lcom/ltwoo/estep/R$id;->gv_back:I
  .line 167
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v11, v2
    check-cast v11, Lcom/ltwoo/estep/view/GearView;
    if-eqz v11, :L0
  .line 172
    sget v1, Lcom/ltwoo/estep/R$id;->include:I
  .line 173
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :L0
  .line 177
    invoke-static { v2 }, Lcom/ltwoo/estep/databinding/TopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-result-object v12
  .line 179
    sget v1, Lcom/ltwoo/estep/R$id;->item_device_img:I
  .line 180
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v13, v2
    check-cast v13, Landroid/widget/ImageView;
    if-eqz v13, :L0
  .line 185
    sget v1, Lcom/ltwoo/estep/R$id;->iv_battery:I
  .line 186
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v14, v2
    check-cast v14, Landroid/widget/ImageView;
    if-eqz v14, :L0
  .line 191
    sget v1, Lcom/ltwoo/estep/R$id;->iv_manage:I
  .line 192
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v15, v2
    check-cast v15, Landroid/widget/ImageView;
    if-eqz v15, :L0
  .line 197
    sget v1, Lcom/ltwoo/estep/R$id;->iv_revoke:I
  .line 198
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v16, v2
    check-cast v16, Landroid/widget/ImageView;
    if-eqz v16, :L0
  .line 203
    sget v1, Lcom/ltwoo/estep/R$id;->textView28:I
  .line 204
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v17, v2
    check-cast v17, Landroid/widget/TextView;
    if-eqz v17, :L0
  .line 209
    sget v1, Lcom/ltwoo/estep/R$id;->textView29:I
  .line 210
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v18, v2
    check-cast v18, Landroid/widget/TextView;
    if-eqz v18, :L0
  .line 215
    sget v1, Lcom/ltwoo/estep/R$id;->textView7:I
  .line 216
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v19, v2
    check-cast v19, Landroid/widget/TextView;
    if-eqz v19, :L0
  .line 221
    sget v1, Lcom/ltwoo/estep/R$id;->tv_back_gear:I
  .line 222
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v20, v2
    check-cast v20, Landroid/widget/TextView;
    if-eqz v20, :L0
  .line 227
    sget v1, Lcom/ltwoo/estep/R$id;->tv_sn:I
  .line 228
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v21, v2
    check-cast v21, Landroid/widget/TextView;
    if-eqz v21, :L0
  .line 233
    new-instance v3, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
    move-object v4, v0
    check-cast v4, Landroid/widget/LinearLayout;
    invoke-direct/range { v3 .. v21 }, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroidx/constraintlayout/widget/Guideline;Lcom/ltwoo/estep/view/GearView;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    return-object v3
  :L0
  .line 237
    invoke-virtual { v0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object v0
  .line 238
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
  .line 111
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
  .line 117
    sget v0, Lcom/ltwoo/estep/R$layout;->act_7402_device_detail:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 119
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 121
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
  .line 106
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
