.class public Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/interfaces/DialogConvertViewInterface;
.source "CustomDialog.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/kongzue/dialogx/dialogs/CustomDialog;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1
  name = "DialogImpl"
.end annotation

.field alignCache:Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;

.field public boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;

.field public boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;

.field exitAnimDurationTemp:J

.field initSetCustomViewLayoutListener:Z

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;

.method public constructor <init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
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
  .registers 5
  .line 162
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 239
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->initSetCustomViewLayoutListener:Z
    const-wide/16 v0, -1
  .line 403
    iput-wide v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->exitAnimDurationTemp:J
    if-nez p2, :L0
    return-void
  :L0
  .line 164
    sget v0, Lcom/kongzue/dialogx/R$id;->box_root:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 165
    sget v0, Lcom/kongzue/dialogx/R$id;->box_custom:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  .line 167
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->init()V
  .line 168
    iput-object p0, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
  .line 169
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->refreshView()V
    return-void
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
  .line 407
    invoke-virtual { p1, v0 }, Landroid/view/View;->setEnabled(Z)V
  :L0
  .line 408
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->access$900(Lcom/kongzue/dialogx/dialogs/CustomDialog;)Z
    move-result p1
    if-nez p1, :L1
  .line 409
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    const/4 v0, 1
    invoke-static { p1, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->access$1002(Lcom/kongzue/dialogx/dialogs/CustomDialog;Z)Z
  .line 410
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    new-instance v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$7;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$7;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;)V
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->post(Ljava/lang/Runnable;)Z
  :L1
    return-void
.end method

.method protected getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 433
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    if-nez v0, :L0
  .line 434
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;)V
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  :L0
  .line 540
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object v0
.end method

.method public init()V
  .registers 3
  .line 174
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseViewLoc:[I
    if-nez v0, :L0
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseView:Landroid/view/View;
    if-eqz v0, :L0
  .line 175
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    const/4 v1, 4
    new-array v1, v1, [I
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseViewLoc:[I
  .line 176
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseView:Landroid/view/View;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseViewLoc:[I
    invoke-virtual { v0, v1 }, Landroid/view/View;->getLocationOnScreen([I)V
  :L0
  .line 178
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->me:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setParentDialog(Lcom/kongzue/dialogx/interfaces/BaseDialog;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 179
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$1;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$1;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnLifecycleCallBack(Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$OnLifecycleCallBack;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 204
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$2;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$2;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnBackPressedListener(Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$PrivateBackPressedListener;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 220
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$3;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$3;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->post(Ljava/lang/Runnable;)Z
  .line 236
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->access$700(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    return-void
.end method

.method public refreshView()V
  .registers 9
  .line 244
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    if-eqz v0, :L21
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-nez v0, :L0
    goto/16 :L21
  :L0
  .line 247
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseView:Landroid/view/View;
    const/4 v1, -2
    if-eqz v0, :L1
  .line 248
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->initSetCustomViewLayoutListener:Z
    if-nez v0, :L14
  .line 250
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;
    invoke-direct { v0, v1, v1 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 251
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 253
    new-instance v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$4;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;)V
  .line 294
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v1
    new-instance v2, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$5;
    invoke-direct { v2, p0, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$5;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;Ljava/lang/Runnable;)V
    invoke-virtual { v1, v2 }, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
    const/4 v0, 1
  .line 300
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->initSetCustomViewLayoutListener:Z
    goto/16 :L14
  :L1
  .line 304
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;
    if-eqz v0, :L2
  .line 305
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->alignCache:Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
    if-eqz v2, :L3
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/CustomDialog;->align:Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
    if-eq v2, v3, :L3
  :L2
  .line 306
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;
    invoke-direct { v0, v1, v1 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  :L3
  .line 308
    sget-object v1, Lcom/kongzue/dialogx/dialogs/CustomDialog$6;->$SwitchMap$com$kongzue$dialogx$dialogs$CustomDialog$ALIGN:[I
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/CustomDialog;->align:Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;->ordinal()I
    move-result v2
    aget v1, v1, v2
    const/16 v2, 15
    const/16 v3, 14
    const/16 v4, 11
    const/16 v5, 12
    const/16 v6, 10
    const/16 v7, 13
    packed-switch v1, :L22
    goto :L13
  :L4
  .line 357
    invoke-virtual { v0, v7 }, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V
  .line 358
    invoke-virtual { v0, v4 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 359
    invoke-virtual { v0, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
    goto :L13
  :L5
  .line 351
    invoke-virtual { v0, v7 }, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V
  .line 352
    invoke-virtual { v0, v6 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 353
    invoke-virtual { v0, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
    goto :L13
  :L6
  .line 345
    invoke-virtual { v0, v6 }, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V
  .line 346
    invoke-virtual { v0, v5 }, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V
  .line 347
    invoke-virtual { v0, v7 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
    goto :L13
  :L7
  .line 340
    invoke-virtual { v0, v7 }, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V
  .line 341
    invoke-virtual { v0, v5 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 342
    invoke-virtual { v0, v4 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
    goto :L13
  :L8
  .line 334
    invoke-virtual { v0, v7 }, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V
  .line 335
    invoke-virtual { v0, v5 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 336
    invoke-virtual { v0, v3 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
    goto :L13
  :L9
  .line 329
    invoke-virtual { v0, v7 }, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V
  .line 330
    invoke-virtual { v0, v5 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
    goto :L13
  :L10
  .line 323
    invoke-virtual { v0, v7 }, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V
  .line 324
    invoke-virtual { v0, v6 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 325
    invoke-virtual { v0, v4 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
    goto :L13
  :L11
  .line 317
    invoke-virtual { v0, v7 }, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V
  .line 318
    invoke-virtual { v0, v6 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 319
    invoke-virtual { v0, v3 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
    goto :L13
  :L12
  .line 311
    invoke-virtual { v0, v7 }, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V
  .line 312
    invoke-virtual { v0, v6 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
    const/16 v1, 9
  .line 313
    invoke-virtual { v0, v1 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  :L13
  .line 362
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->align:Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->alignCache:Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
  .line 363
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L14
  .line 366
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-boolean v1, v1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->autoUnsafePlacePadding:Z
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setAutoUnsafePlacePadding(Z)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 367
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-boolean v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->bkgInterceptTouch:Z
    if-eqz v0, :L16
  .line 368
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->isCancelable()Z
    move-result v0
    if-eqz v0, :L15
  .line 369
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$6;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$6;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;)V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto :L17
  :L15
  .line 378
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto :L17
  :L16
  .line 381
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setClickable(Z)V
  :L17
  .line 384
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    if-eqz v0, :L18
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L18
  .line 385
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/CustomDialog;->me:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { v0, v1, v2 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->bindParent(Landroid/view/ViewGroup;Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  :L18
  .line 388
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->width:I
    const/4 v1, -1
    if-eq v0, v1, :L19
  .line 389
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget v2, v2, Lcom/kongzue/dialogx/dialogs/CustomDialog;->width:I
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setMaxWidth(I)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  .line 390
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget v2, v2, Lcom/kongzue/dialogx/dialogs/CustomDialog;->width:I
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setMinimumWidth(I)V
  :L19
  .line 393
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->height:I
    if-eq v0, v1, :L20
  .line 394
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget v1, v1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->height:I
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setMaxHeight(I)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
  .line 395
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget v1, v1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->height:I
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setMinimumHeight(I)V
  :L20
  .line 398
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getMaskColor()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setBackgroundColor(I)V
  .line 400
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->access$800(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
  :L21
    return-void
  :L22
  .packed-switch 1
    :L12
    :L12
    :L11
    :L11
    :L10
    :L10
    :L9
    :L9
    :L8
    :L8
    :L7
    :L7
    :L6
    :L5
    :L5
    :L4
    :L4
  .end packed-switch
.end method
