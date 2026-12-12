.class final Lcom/blankj/utilcode/util/PermissionUtils$PermissionActivityImpl;
.super Lcom/blankj/utilcode/util/UtilsTransActivity$TransActivityDelegate;
.source "PermissionUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/blankj/utilcode/util/PermissionUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "PermissionActivityImpl"
.end annotation

.field private static INSTANCE:Lcom/blankj/utilcode/util/PermissionUtils$PermissionActivityImpl;

.field private final static TYPE:Ljava/lang/String; = "TYPE"

.field private final static TYPE_DRAW_OVERLAYS:I = 3

.field private final static TYPE_RUNTIME:I = 1

.field private final static TYPE_WRITE_SETTINGS:I = 2

.field private static currentRequestCode:I = -1

.method static constructor <clinit>()V
  .registers 1
  .line 430
    new-instance v0, Lcom/blankj/utilcode/util/PermissionUtils$PermissionActivityImpl;
    invoke-direct { v0 }, Lcom/blankj/utilcode/util/PermissionUtils$PermissionActivityImpl;-><init>()V
    sput-object v0, Lcom/blankj/utilcode/util/PermissionUtils$PermissionActivityImpl;->INSTANCE:Lcom/blankj/utilcode/util/PermissionUtils$PermissionActivityImpl;
    return-void
.end method

.method constructor <init>()V
  .registers 1
  .line 421
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/UtilsTransActivity$TransActivityDelegate;-><init>()V
    return-void
.end method

.method static synthetic access$700(Lcom/blankj/utilcode/util/PermissionUtils$PermissionActivityImpl;Lcom/blankj/utilcode/util/UtilsTransActivity;)V
  .registers 2
  .line 421
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/PermissionUtils$PermissionActivityImpl;->requestPermissions(Lcom/blankj/utilcode/util/UtilsTransActivity;)V
    return-void
.end method

.method private checkRequestCallback(I)V
  .registers 4
    const/4 v0, 2
    const/4 v1, 0
    if-ne p1, v0, :L3
  .line 538
    invoke-static { }, Lcom/blankj/utilcode/util/PermissionUtils;->access$1200()Lcom/blankj/utilcode/util/PermissionUtils$SimpleCallback;
    move-result-object p1
    if-nez p1, :L0
    goto :L7
  :L0
  .line 539
    invoke-static { }, Lcom/blankj/utilcode/util/PermissionUtils;->isGrantedWriteSettings()Z
    move-result p1
    if-eqz p1, :L1
  .line 540
    invoke-static { }, Lcom/blankj/utilcode/util/PermissionUtils;->access$1200()Lcom/blankj/utilcode/util/PermissionUtils$SimpleCallback;
    move-result-object p1
    invoke-interface { p1 }, Lcom/blankj/utilcode/util/PermissionUtils$SimpleCallback;->onGranted()V
    goto :L2
  :L1
  .line 542
    invoke-static { }, Lcom/blankj/utilcode/util/PermissionUtils;->access$1200()Lcom/blankj/utilcode/util/PermissionUtils$SimpleCallback;
    move-result-object p1
    invoke-interface { p1 }, Lcom/blankj/utilcode/util/PermissionUtils$SimpleCallback;->onDenied()V
  :L2
  .line 544
    invoke-static { v1 }, Lcom/blankj/utilcode/util/PermissionUtils;->access$1202(Lcom/blankj/utilcode/util/PermissionUtils$SimpleCallback;)Lcom/blankj/utilcode/util/PermissionUtils$SimpleCallback;
    return-void
  :L3
    const/4 v0, 3
    if-ne p1, v0, :L7
  .line 546
    invoke-static { }, Lcom/blankj/utilcode/util/PermissionUtils;->access$1300()Lcom/blankj/utilcode/util/PermissionUtils$SimpleCallback;
    move-result-object p1
    if-nez p1, :L4
    goto :L7
  :L4
  .line 547
    invoke-static { }, Lcom/blankj/utilcode/util/PermissionUtils;->isGrantedDrawOverlays()Z
    move-result p1
    if-eqz p1, :L5
  .line 548
    invoke-static { }, Lcom/blankj/utilcode/util/PermissionUtils;->access$1300()Lcom/blankj/utilcode/util/PermissionUtils$SimpleCallback;
    move-result-object p1
    invoke-interface { p1 }, Lcom/blankj/utilcode/util/PermissionUtils$SimpleCallback;->onGranted()V
    goto :L6
  :L5
  .line 550
    invoke-static { }, Lcom/blankj/utilcode/util/PermissionUtils;->access$1300()Lcom/blankj/utilcode/util/PermissionUtils$SimpleCallback;
    move-result-object p1
    invoke-interface { p1 }, Lcom/blankj/utilcode/util/PermissionUtils$SimpleCallback;->onDenied()V
  :L6
  .line 552
    invoke-static { v1 }, Lcom/blankj/utilcode/util/PermissionUtils;->access$1302(Lcom/blankj/utilcode/util/PermissionUtils$SimpleCallback;)Lcom/blankj/utilcode/util/PermissionUtils$SimpleCallback;
  :L7
    return-void
.end method

.method private requestPermissions(Lcom/blankj/utilcode/util/UtilsTransActivity;)V
  .registers 4
  .line 493
    invoke-static { }, Lcom/blankj/utilcode/util/PermissionUtils;->access$300()Lcom/blankj/utilcode/util/PermissionUtils;
    move-result-object v0
    new-instance v1, Lcom/blankj/utilcode/util/PermissionUtils$PermissionActivityImpl$3;
    invoke-direct { v1, p0, p1 }, Lcom/blankj/utilcode/util/PermissionUtils$PermissionActivityImpl$3;-><init>(Lcom/blankj/utilcode/util/PermissionUtils$PermissionActivityImpl;Lcom/blankj/utilcode/util/UtilsTransActivity;)V
    invoke-static { v0, p1, v1 }, Lcom/blankj/utilcode/util/PermissionUtils;->access$1000(Lcom/blankj/utilcode/util/PermissionUtils;Lcom/blankj/utilcode/util/UtilsTransActivity;Ljava/lang/Runnable;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 501
    invoke-static { }, Lcom/blankj/utilcode/util/PermissionUtils;->access$300()Lcom/blankj/utilcode/util/PermissionUtils;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/PermissionUtils;->access$400(Lcom/blankj/utilcode/util/PermissionUtils;)Ljava/util/List;
    move-result-object v0
    const/4 v1, 0
    new-array v1, v1, [Ljava/lang/String;
    invoke-interface { v0, v1 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/lang/String;
    const/4 v1, 1
    invoke-virtual { p1, v0, v1 }, Lcom/blankj/utilcode/util/UtilsTransActivity;->requestPermissions([Ljava/lang/String;I)V
    return-void
.end method

.method public static start(I)V
  .registers 2
  .line 433
    new-instance v0, Lcom/blankj/utilcode/util/PermissionUtils$PermissionActivityImpl$1;
    invoke-direct { v0, p0 }, Lcom/blankj/utilcode/util/PermissionUtils$PermissionActivityImpl$1;-><init>(I)V
    sget-object p0, Lcom/blankj/utilcode/util/PermissionUtils$PermissionActivityImpl;->INSTANCE:Lcom/blankj/utilcode/util/PermissionUtils$PermissionActivityImpl;
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/UtilsTransActivity;->start(Lcom/blankj/utilcode/util/Utils$Consumer;Lcom/blankj/utilcode/util/UtilsTransActivity$TransActivityDelegate;)V
    return-void
.end method

.method public dispatchTouchEvent(Lcom/blankj/utilcode/util/UtilsTransActivity;Landroid/view/MotionEvent;)Z
  .registers 3
  .line 518
    invoke-virtual { p1 }, Lcom/blankj/utilcode/util/UtilsTransActivity;->finish()V
    const/4 p1, 1
    return p1
.end method

.method public onActivityResult(Lcom/blankj/utilcode/util/UtilsTransActivity;IILandroid/content/Intent;)V
  .registers 5
  .line 533
    invoke-virtual { p1 }, Lcom/blankj/utilcode/util/UtilsTransActivity;->finish()V
    return-void
.end method

.method public onCreated(Lcom/blankj/utilcode/util/UtilsTransActivity;Landroid/os/Bundle;)V
  .registers 5
  .line 443
    invoke-virtual { p1 }, Lcom/blankj/utilcode/util/UtilsTransActivity;->getWindow()Landroid/view/Window;
    move-result-object p2
    const v0, 262160
    invoke-virtual { p2, v0 }, Landroid/view/Window;->addFlags(I)V
  .line 445
    invoke-virtual { p1 }, Lcom/blankj/utilcode/util/UtilsTransActivity;->getIntent()Landroid/content/Intent;
    move-result-object p2
    const-string v0, "TYPE"
    const/4 v1, -1
    invoke-virtual { p2, v0, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result p2
    const/4 v0, 1
  .line 446
    const-string v1, "PermissionUtils"
    if-ne p2, v0, :L5
  .line 447
    invoke-static { }, Lcom/blankj/utilcode/util/PermissionUtils;->access$300()Lcom/blankj/utilcode/util/PermissionUtils;
    move-result-object p2
    if-nez p2, :L0
  .line 448
    const-string p2, "sInstance is null."
    invoke-static { v1, p2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 449
    invoke-virtual { p1 }, Lcom/blankj/utilcode/util/UtilsTransActivity;->finish()V
    return-void
  :L0
  .line 452
    invoke-static { }, Lcom/blankj/utilcode/util/PermissionUtils;->access$300()Lcom/blankj/utilcode/util/PermissionUtils;
    move-result-object p2
    invoke-static { p2 }, Lcom/blankj/utilcode/util/PermissionUtils;->access$400(Lcom/blankj/utilcode/util/PermissionUtils;)Ljava/util/List;
    move-result-object p2
    if-nez p2, :L1
  .line 453
    const-string p2, "mPermissionsRequest is null."
    invoke-static { v1, p2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 454
    invoke-virtual { p1 }, Lcom/blankj/utilcode/util/UtilsTransActivity;->finish()V
    return-void
  :L1
  .line 457
    invoke-static { }, Lcom/blankj/utilcode/util/PermissionUtils;->access$300()Lcom/blankj/utilcode/util/PermissionUtils;
    move-result-object p2
    invoke-static { p2 }, Lcom/blankj/utilcode/util/PermissionUtils;->access$400(Lcom/blankj/utilcode/util/PermissionUtils;)Ljava/util/List;
    move-result-object p2
    invoke-interface { p2 }, Ljava/util/List;->size()I
    move-result p2
    if-gtz p2, :L2
  .line 458
    const-string p2, "mPermissionsRequest's size is no more than 0."
    invoke-static { v1, p2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 459
    invoke-virtual { p1 }, Lcom/blankj/utilcode/util/UtilsTransActivity;->finish()V
    return-void
  :L2
  .line 462
    invoke-static { }, Lcom/blankj/utilcode/util/PermissionUtils;->access$300()Lcom/blankj/utilcode/util/PermissionUtils;
    move-result-object p2
    invoke-static { p2 }, Lcom/blankj/utilcode/util/PermissionUtils;->access$500(Lcom/blankj/utilcode/util/PermissionUtils;)Lcom/blankj/utilcode/util/PermissionUtils$ThemeCallback;
    move-result-object p2
    if-eqz p2, :L3
  .line 463
    invoke-static { }, Lcom/blankj/utilcode/util/PermissionUtils;->access$300()Lcom/blankj/utilcode/util/PermissionUtils;
    move-result-object p2
    invoke-static { p2 }, Lcom/blankj/utilcode/util/PermissionUtils;->access$500(Lcom/blankj/utilcode/util/PermissionUtils;)Lcom/blankj/utilcode/util/PermissionUtils$ThemeCallback;
    move-result-object p2
    invoke-interface { p2, p1 }, Lcom/blankj/utilcode/util/PermissionUtils$ThemeCallback;->onActivityCreate(Landroid/app/Activity;)V
  :L3
  .line 465
    invoke-static { }, Lcom/blankj/utilcode/util/PermissionUtils;->access$300()Lcom/blankj/utilcode/util/PermissionUtils;
    move-result-object p2
    invoke-static { p2 }, Lcom/blankj/utilcode/util/PermissionUtils;->access$600(Lcom/blankj/utilcode/util/PermissionUtils;)Lcom/blankj/utilcode/util/PermissionUtils$OnExplainListener;
    move-result-object p2
    if-eqz p2, :L4
  .line 466
    invoke-static { }, Lcom/blankj/utilcode/util/PermissionUtils;->access$300()Lcom/blankj/utilcode/util/PermissionUtils;
    move-result-object p2
    invoke-static { p2 }, Lcom/blankj/utilcode/util/PermissionUtils;->access$600(Lcom/blankj/utilcode/util/PermissionUtils;)Lcom/blankj/utilcode/util/PermissionUtils$OnExplainListener;
    move-result-object p2
    invoke-static { }, Lcom/blankj/utilcode/util/PermissionUtils;->access$300()Lcom/blankj/utilcode/util/PermissionUtils;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/PermissionUtils;->access$400(Lcom/blankj/utilcode/util/PermissionUtils;)Ljava/util/List;
    move-result-object v0
    new-instance v1, Lcom/blankj/utilcode/util/PermissionUtils$PermissionActivityImpl$2;
    invoke-direct { v1, p0, p1 }, Lcom/blankj/utilcode/util/PermissionUtils$PermissionActivityImpl$2;-><init>(Lcom/blankj/utilcode/util/PermissionUtils$PermissionActivityImpl;Lcom/blankj/utilcode/util/UtilsTransActivity;)V
    invoke-interface { p2, p1, v0, v1 }, Lcom/blankj/utilcode/util/PermissionUtils$OnExplainListener;->explain(Lcom/blankj/utilcode/util/UtilsTransActivity;Ljava/util/List;Lcom/blankj/utilcode/util/PermissionUtils$OnExplainListener$ShouldRequest;)V
  .line 476
    invoke-static { }, Lcom/blankj/utilcode/util/PermissionUtils;->access$300()Lcom/blankj/utilcode/util/PermissionUtils;
    move-result-object p1
    const/4 p2, 0
    invoke-static { p1, p2 }, Lcom/blankj/utilcode/util/PermissionUtils;->access$602(Lcom/blankj/utilcode/util/PermissionUtils;Lcom/blankj/utilcode/util/PermissionUtils$OnExplainListener;)Lcom/blankj/utilcode/util/PermissionUtils$OnExplainListener;
    return-void
  :L4
  .line 479
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/PermissionUtils$PermissionActivityImpl;->requestPermissions(Lcom/blankj/utilcode/util/UtilsTransActivity;)V
    return-void
  :L5
    const/4 v0, 2
    if-ne p2, v0, :L6
  .line 481
    sput v0, Lcom/blankj/utilcode/util/PermissionUtils$PermissionActivityImpl;->currentRequestCode:I
  .line 482
    invoke-static { p1, v0 }, Lcom/blankj/utilcode/util/PermissionUtils;->access$800(Landroid/app/Activity;I)V
    return-void
  :L6
    const/4 v0, 3
    if-ne p2, v0, :L7
  .line 484
    sput v0, Lcom/blankj/utilcode/util/PermissionUtils$PermissionActivityImpl;->currentRequestCode:I
  .line 485
    invoke-static { p1, v0 }, Lcom/blankj/utilcode/util/PermissionUtils;->access$900(Landroid/app/Activity;I)V
    return-void
  :L7
  .line 487
    invoke-virtual { p1 }, Lcom/blankj/utilcode/util/UtilsTransActivity;->finish()V
  .line 488
    const-string/jumbo p1, "type is wrong."
    invoke-static { v1, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method public onDestroy(Lcom/blankj/utilcode/util/UtilsTransActivity;)V
  .registers 4
  .line 524
    sget v0, Lcom/blankj/utilcode/util/PermissionUtils$PermissionActivityImpl;->currentRequestCode:I
    const/4 v1, -1
    if-eq v0, v1, :L0
  .line 525
    invoke-direct { p0, v0 }, Lcom/blankj/utilcode/util/PermissionUtils$PermissionActivityImpl;->checkRequestCallback(I)V
  .line 526
    sput v1, Lcom/blankj/utilcode/util/PermissionUtils$PermissionActivityImpl;->currentRequestCode:I
  :L0
  .line 528
    invoke-super { p0, p1 }, Lcom/blankj/utilcode/util/UtilsTransActivity$TransActivityDelegate;->onDestroy(Lcom/blankj/utilcode/util/UtilsTransActivity;)V
    return-void
.end method

.method public onRequestPermissionsResult(Lcom/blankj/utilcode/util/UtilsTransActivity;I[Ljava/lang/String;[I)V
  .registers 5
  .line 509
    invoke-virtual { p1 }, Lcom/blankj/utilcode/util/UtilsTransActivity;->finish()V
  .line 510
    invoke-static { }, Lcom/blankj/utilcode/util/PermissionUtils;->access$300()Lcom/blankj/utilcode/util/PermissionUtils;
    move-result-object p2
    if-eqz p2, :L0
    invoke-static { }, Lcom/blankj/utilcode/util/PermissionUtils;->access$300()Lcom/blankj/utilcode/util/PermissionUtils;
    move-result-object p2
    invoke-static { p2 }, Lcom/blankj/utilcode/util/PermissionUtils;->access$400(Lcom/blankj/utilcode/util/PermissionUtils;)Ljava/util/List;
    move-result-object p2
    if-eqz p2, :L0
  .line 511
    invoke-static { }, Lcom/blankj/utilcode/util/PermissionUtils;->access$300()Lcom/blankj/utilcode/util/PermissionUtils;
    move-result-object p2
    invoke-static { p2, p1 }, Lcom/blankj/utilcode/util/PermissionUtils;->access$1100(Lcom/blankj/utilcode/util/PermissionUtils;Landroid/app/Activity;)V
  :L0
    return-void
.end method
