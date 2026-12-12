.class public Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/interfaces/DialogConvertViewInterface;
.source "PopMenu.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/kongzue/dialogx/dialogs/PopMenu;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1
  name = "DialogImpl"
.end annotation

.field private blurView:Lcom/kongzue/dialogx/util/views/BlurView;

.field private boxBody:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;

.field private boxCustom:Landroid/widget/RelativeLayout;

.field private boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;

.field private listMenu:Lcom/kongzue/dialogx/util/views/PopMenuListView;

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;

.method public constructor <init>(Lcom/kongzue/dialogx/dialogs/PopMenu;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      0
    }
    names = {
      "this$0",
      "convertView"
    }
  .end annotation
  .registers 3
  .line 279
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 280
    sget p1, Lcom/kongzue/dialogx/R$id;->box_root:I
    invoke-virtual { p2, p1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 281
    sget p1, Lcom/kongzue/dialogx/R$id;->box_body:I
    invoke-virtual { p2, p1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxBody:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  .line 282
    sget p1, Lcom/kongzue/dialogx/R$id;->box_custom:I
    invoke-virtual { p2, p1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Landroid/widget/RelativeLayout;
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
  .line 283
    sget p1, Lcom/kongzue/dialogx/R$id;->listMenu:I
    invoke-virtual { p2, p1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Lcom/kongzue/dialogx/util/views/PopMenuListView;
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->listMenu:Lcom/kongzue/dialogx/util/views/PopMenuListView;
  .line 284
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->init()V
    return-void
.end method

.method static synthetic access$000(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .registers 1
  .line 271
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    return-object p0
.end method

.method static synthetic access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  .registers 1
  .line 271
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxBody:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    return-object p0
.end method

.method static synthetic access$2100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/PopMenuListView;
  .registers 1
  .line 271
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->listMenu:Lcom/kongzue/dialogx/util/views/PopMenuListView;
    return-object p0
.end method

.method static synthetic access$2200(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/BlurView;
  .registers 1
  .line 271
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
    return-object p0
.end method

.method static synthetic access$2202(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;Lcom/kongzue/dialogx/util/views/BlurView;)Lcom/kongzue/dialogx/util/views/BlurView;
  .registers 2
  .line 271
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->blurView:Lcom/kongzue/dialogx/util/views/BlurView;
    return-object p1
.end method

.method static synthetic access$3400(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Landroid/widget/RelativeLayout;
  .registers 1
  .line 271
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    return-object p0
.end method

.method public doDismiss(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "v"
    }
  .end annotation
  .registers 3
    if-eqz p1, :L0
    const/4 v0, 0
  .line 448
    invoke-virtual { p1, v0 }, Landroid/view/View;->setEnabled(Z)V
  :L0
  .line 451
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$1500(Lcom/kongzue/dialogx/dialogs/PopMenu;)Z
    move-result p1
    if-nez p1, :L1
  .line 452
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    const/4 v0, 1
    invoke-static { p1, v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$1602(Lcom/kongzue/dialogx/dialogs/PopMenu;Z)Z
  .line 453
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$7;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$7;-><init>(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)V
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->post(Ljava/lang/Runnable;)Z
  :L1
    return-void
.end method

.method protected getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 473
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    if-nez v0, :L0
  .line 474
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;-><init>(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)V
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  :L0
  .line 703
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object v0
.end method

.method public init()V
  .registers 7
  .line 289
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$202(Lcom/kongzue/dialogx/dialogs/PopMenu;Z)Z
  .line 290
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuListAdapter:Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;
    if-nez v0, :L0
  .line 291
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    new-instance v2, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/PopMenu;->me:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v4
    iget-object v5, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v5, v5, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuList:Ljava/util/List;
    invoke-direct { v2, v3, v4, v5 }, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;-><init>(Lcom/kongzue/dialogx/dialogs/PopMenu;Landroid/content/Context;Ljava/util/List;)V
    iput-object v2, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuListAdapter:Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;
  :L0
  .line 294
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopMenu;->me:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setParentDialog(Lcom/kongzue/dialogx/interfaces/BaseDialog;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 295
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$1;
    invoke-direct { v2, p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$1;-><init>(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)V
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnLifecycleCallBack(Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$OnLifecycleCallBack;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 319
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$2;
    invoke-direct { v2, p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$2;-><init>(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)V
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnBackPressedListener(Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$PrivateBackPressedListener;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 334
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->listMenu:Lcom/kongzue/dialogx/util/views/PopMenuListView;
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getRootFrameLayout()Landroid/widget/FrameLayout;
    move-result-object v2
    if-nez v2, :L1
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    const/high16 v3, 17402
    invoke-virtual { v2, v3 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->dip2px(F)I
    move-result v2
    goto :L2
  :L1
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getRootFrameLayout()Landroid/widget/FrameLayout;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/widget/FrameLayout;->getMeasuredHeight()I
    move-result v2
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    const/high16 v4, 17174
    invoke-virtual { v3, v4 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->dip2px(F)I
    move-result v3
    sub-int/2addr v2, v3
  :L2
    int-to-float v2, v2
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/PopMenuListView;->setMaxHeight(F)Lcom/kongzue/dialogx/util/views/PopMenuListView;
  .line 336
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxBody:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    const/4 v2, 4
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setVisibility(I)V
  .line 337
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxBody:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    new-instance v2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$3;
    invoke-direct { v2, p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$3;-><init>(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)V
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->post(Ljava/lang/Runnable;)Z
  .line 353
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$1000(Lcom/kongzue/dialogx/dialogs/PopMenu;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
    move-result-object v0
    if-eqz v0, :L3
  .line 354
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$1100(Lcom/kongzue/dialogx/dialogs/PopMenu;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
    move-result-object v0
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->isLightTheme()Z
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;->overrideMenuDividerDrawableRes(Z)I
    move-result v0
  .line 355
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$1200(Lcom/kongzue/dialogx/dialogs/PopMenu;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
    move-result-object v2
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->isLightTheme()Z
    move-result v3
    invoke-virtual { v2, v3 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;->overrideMenuDividerHeight(Z)I
    move-result v2
    goto :L4
  :L3
    move v0, v1
    move v2, v0
  :L4
    if-nez v0, :L6
  .line 358
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->isLightTheme()Z
    move-result v0
    if-eqz v0, :L5
    sget v0, Lcom/kongzue/dialogx/R$drawable;->rect_dialogx_material_menu_split_divider:I
    goto :L6
  :L5
    sget v0, Lcom/kongzue/dialogx/R$drawable;->rect_dialogx_material_menu_split_divider_night:I
  :L6
  .line 361
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->listMenu:Lcom/kongzue/dialogx/util/views/PopMenuListView;
    const/4 v4, 2
    invoke-virtual { v3, v4 }, Lcom/kongzue/dialogx/util/views/PopMenuListView;->setOverScrollMode(I)V
  .line 362
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->listMenu:Lcom/kongzue/dialogx/util/views/PopMenuListView;
    invoke-virtual { v3, v1 }, Lcom/kongzue/dialogx/util/views/PopMenuListView;->setVerticalScrollBarEnabled(Z)V
  .line 363
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->listMenu:Lcom/kongzue/dialogx/util/views/PopMenuListView;
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual { v3, v0 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/views/PopMenuListView;->setDivider(Landroid/graphics/drawable/Drawable;)V
  .line 364
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->listMenu:Lcom/kongzue/dialogx/util/views/PopMenuListView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/PopMenuListView;->setDividerHeight(I)V
  .line 366
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->listMenu:Lcom/kongzue/dialogx/util/views/PopMenuListView;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$4;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$4;-><init>(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/PopMenuListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V
  .line 376
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$1300(Lcom/kongzue/dialogx/dialogs/PopMenu;)V
    return-void
.end method

.method public refreshView()V
  .registers 6
  .line 381
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    if-eqz v0, :L13
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-nez v0, :L0
    goto/16 :L13
  :L0
  .line 384
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->listMenu:Lcom/kongzue/dialogx/util/views/PopMenuListView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/PopMenuListView;->getAdapter()Landroid/widget/ListAdapter;
    move-result-object v0
    if-nez v0, :L1
  .line 385
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->listMenu:Lcom/kongzue/dialogx/util/views/PopMenuListView;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuListAdapter:Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/PopMenuListView;->setAdapter(Landroid/widget/ListAdapter;)V
    goto :L3
  :L1
  .line 387
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuListAdapter:Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->getMenuList()Ljava/util/List;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuList:Ljava/util/List;
    if-eq v0, v1, :L2
  .line 388
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    new-instance v1, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopMenu;->me:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v3
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v4, v4, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuList:Ljava/util/List;
    invoke-direct { v1, v2, v3, v4 }, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;-><init>(Lcom/kongzue/dialogx/dialogs/PopMenu;Landroid/content/Context;Ljava/util/List;)V
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuListAdapter:Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;
  .line 389
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->listMenu:Lcom/kongzue/dialogx/util/views/PopMenuListView;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuListAdapter:Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/PopMenuListView;->setAdapter(Landroid/widget/ListAdapter;)V
    goto :L3
  :L2
  .line 391
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuListAdapter:Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->notifyDataSetChanged()V
  :L3
  .line 395
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-boolean v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->bkgInterceptTouch:Z
    const/4 v1, 0
    if-eqz v0, :L5
  .line 396
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->isCancelable()Z
    move-result v0
    if-eqz v0, :L4
  .line 397
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$5;
    invoke-direct { v2, p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$5;-><init>(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)V
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto :L6
  :L4
  .line 406
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    const/4 v2, 0
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto :L6
  :L5
  .line 409
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setClickable(Z)V
  :L6
  .line 412
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->backgroundRadius:F
    const/high16 v2, -16512
    cmpl-float v0, v0, v2
    if-lez v0, :L8
  .line 413
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxBody:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Landroid/graphics/drawable/GradientDrawable;
    if-eqz v0, :L7
  .line 414
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget v2, v2, Lcom/kongzue/dialogx/dialogs/PopMenu;->backgroundRadius:F
    invoke-virtual { v0, v2 }, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
  :L7
  .line 416
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxBody:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    new-instance v2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$6;
    invoke-direct { v2, p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$6;-><init>(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)V
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V
  .line 422
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxBody:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    const/4 v2, 1
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setClipToOutline(Z)V
  :L8
  .line 426
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    if-eqz v0, :L9
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L9
  .line 427
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/PopMenu;->me:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0, v2, v3 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->bindParent(Landroid/view/ViewGroup;Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 428
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/RelativeLayout;->setVisibility(I)V
    goto :L10
  :L9
  .line 430
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/RelativeLayout;->setVisibility(I)V
  :L10
  .line 433
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->width:I
    const/4 v1, -1
    if-eq v0, v1, :L11
  .line 434
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxBody:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget v2, v2, Lcom/kongzue/dialogx/dialogs/PopMenu;->width:I
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setMaxWidth(I)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  .line 435
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxBody:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget v2, v2, Lcom/kongzue/dialogx/dialogs/PopMenu;->width:I
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setMinimumWidth(I)V
  :L11
  .line 438
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->height:I
    if-eq v0, v1, :L12
  .line 439
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxBody:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget v1, v1, Lcom/kongzue/dialogx/dialogs/PopMenu;->height:I
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setMaxHeight(I)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  .line 440
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->boxBody:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget v1, v1, Lcom/kongzue/dialogx/dialogs/PopMenu;->height:I
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setMinimumHeight(I)V
  :L12
  .line 442
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$1400(Lcom/kongzue/dialogx/dialogs/PopMenu;)V
  :L13
    return-void
.end method
