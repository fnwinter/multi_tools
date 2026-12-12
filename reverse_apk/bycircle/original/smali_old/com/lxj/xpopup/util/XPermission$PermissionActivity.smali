.class public Lcom/lxj/xpopup/util/XPermission$PermissionActivity;
.super Landroid/app/Activity;
.source "XPermission.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/lxj/xpopup/util/XPermission;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "PermissionActivity"
.end annotation

.field private final static TYPE:Ljava/lang/String; = "TYPE"

.field public final static TYPE_DRAW_OVERLAYS:I = 3

.field public final static TYPE_RUNTIME:I = 1

.field public final static TYPE_WRITE_SETTINGS:I = 2

.method public constructor <init>()V
  .registers 1
  .line 356
    invoke-direct { p0 }, Landroid/app/Activity;-><init>()V
    return-void
.end method

.method public static start(Landroid/content/Context;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16,
      0
    }
    names = {
      "context",
      "type"
    }
  .end annotation
  .registers 4
  .line 364
    new-instance v0, Landroid/content/Intent;
    const-class v1, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;
    invoke-direct { v0, p0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const/high16 v1, 4096
  .line 365
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 366
    const-string v1, "TYPE"
    invoke-virtual { v0, v1, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
  .line 367
    invoke-virtual { p0, v0 }, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "ev"
    }
  .end annotation
  .registers 2
  .line 420
    invoke-virtual { p0 }, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;->finish()V
    const/4 p1, 1
    return p1
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "requestCode",
      "resultCode",
      "data"
    }
  .end annotation
  .registers 4
    const/4 p2, 2
    const/4 p3, 0
    if-ne p1, p2, :L3
  .line 427
    invoke-static { }, Lcom/lxj/xpopup/util/XPermission;->access$900()Lcom/lxj/xpopup/util/XPermission$SimpleCallback;
    move-result-object p1
    if-nez p1, :L0
    return-void
  :L0
  .line 428
    invoke-static { }, Lcom/lxj/xpopup/util/XPermission;->access$200()Lcom/lxj/xpopup/util/XPermission;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/lxj/xpopup/util/XPermission;->isGrantedWriteSettings()Z
    move-result p1
    if-eqz p1, :L1
  .line 429
    invoke-static { }, Lcom/lxj/xpopup/util/XPermission;->access$900()Lcom/lxj/xpopup/util/XPermission$SimpleCallback;
    move-result-object p1
    invoke-interface { p1 }, Lcom/lxj/xpopup/util/XPermission$SimpleCallback;->onGranted()V
    goto :L2
  :L1
  .line 431
    invoke-static { }, Lcom/lxj/xpopup/util/XPermission;->access$900()Lcom/lxj/xpopup/util/XPermission$SimpleCallback;
    move-result-object p1
    invoke-interface { p1 }, Lcom/lxj/xpopup/util/XPermission$SimpleCallback;->onDenied()V
  :L2
  .line 433
    invoke-static { p3 }, Lcom/lxj/xpopup/util/XPermission;->access$902(Lcom/lxj/xpopup/util/XPermission$SimpleCallback;)Lcom/lxj/xpopup/util/XPermission$SimpleCallback;
    goto :L7
  :L3
    const/4 p2, 3
    if-ne p1, p2, :L7
  .line 435
    invoke-static { }, Lcom/lxj/xpopup/util/XPermission;->access$1000()Lcom/lxj/xpopup/util/XPermission$SimpleCallback;
    move-result-object p1
    if-nez p1, :L4
    return-void
  :L4
  .line 436
    invoke-static { }, Lcom/lxj/xpopup/util/XPermission;->access$200()Lcom/lxj/xpopup/util/XPermission;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/lxj/xpopup/util/XPermission;->isGrantedDrawOverlays()Z
    move-result p1
    if-eqz p1, :L5
  .line 437
    invoke-static { }, Lcom/lxj/xpopup/util/XPermission;->access$1000()Lcom/lxj/xpopup/util/XPermission$SimpleCallback;
    move-result-object p1
    invoke-interface { p1 }, Lcom/lxj/xpopup/util/XPermission$SimpleCallback;->onGranted()V
    goto :L6
  :L5
  .line 439
    invoke-static { }, Lcom/lxj/xpopup/util/XPermission;->access$1000()Lcom/lxj/xpopup/util/XPermission$SimpleCallback;
    move-result-object p1
    invoke-interface { p1 }, Lcom/lxj/xpopup/util/XPermission$SimpleCallback;->onDenied()V
  :L6
  .line 441
    invoke-static { p3 }, Lcom/lxj/xpopup/util/XPermission;->access$1002(Lcom/lxj/xpopup/util/XPermission$SimpleCallback;)Lcom/lxj/xpopup/util/XPermission$SimpleCallback;
  :L7
  .line 443
    invoke-virtual { p0 }, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;->finish()V
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "savedInstanceState"
    }
  .end annotation
  .registers 5
  .line 372
    invoke-virtual { p0 }, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    const v1, 262672
    invoke-virtual { v0, v1 }, Landroid/view/Window;->addFlags(I)V
  .line 375
    invoke-virtual { p0 }, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;
    move-result-object v0
    const/4 v1, 0
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->alpha:F
  .line 376
    invoke-virtual { p0 }, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "TYPE"
    const/4 v2, 1
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    if-ne v0, v2, :L4
  .line 378
    invoke-static { }, Lcom/lxj/xpopup/util/XPermission;->access$200()Lcom/lxj/xpopup/util/XPermission;
    move-result-object v0
    if-nez v0, :L0
  .line 379
    invoke-super { p0, p1 }, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
  .line 380
    const-string p1, "XPermission"
    const-string v0, "request permissions failed"
    invoke-static { p1, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 381
    invoke-virtual { p0 }, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;->finish()V
    return-void
  :L0
  .line 384
    invoke-static { }, Lcom/lxj/xpopup/util/XPermission;->access$200()Lcom/lxj/xpopup/util/XPermission;
    move-result-object v0
    invoke-static { v0 }, Lcom/lxj/xpopup/util/XPermission;->access$300(Lcom/lxj/xpopup/util/XPermission;)Lcom/lxj/xpopup/util/XPermission$ThemeCallback;
    move-result-object v0
    if-eqz v0, :L1
  .line 385
    invoke-static { }, Lcom/lxj/xpopup/util/XPermission;->access$200()Lcom/lxj/xpopup/util/XPermission;
    move-result-object v0
    invoke-static { v0 }, Lcom/lxj/xpopup/util/XPermission;->access$300(Lcom/lxj/xpopup/util/XPermission;)Lcom/lxj/xpopup/util/XPermission$ThemeCallback;
    move-result-object v0
    invoke-interface { v0, p0 }, Lcom/lxj/xpopup/util/XPermission$ThemeCallback;->onActivityCreate(Landroid/app/Activity;)V
  :L1
  .line 387
    invoke-super { p0, p1 }, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
  .line 389
    invoke-static { }, Lcom/lxj/xpopup/util/XPermission;->access$200()Lcom/lxj/xpopup/util/XPermission;
    move-result-object p1
    invoke-static { p1, p0 }, Lcom/lxj/xpopup/util/XPermission;->access$400(Lcom/lxj/xpopup/util/XPermission;Landroid/app/Activity;)Z
    move-result p1
    if-eqz p1, :L2
  .line 390
    invoke-virtual { p0 }, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;->finish()V
    return-void
  :L2
  .line 393
    invoke-static { }, Lcom/lxj/xpopup/util/XPermission;->access$200()Lcom/lxj/xpopup/util/XPermission;
    move-result-object p1
    invoke-static { p1 }, Lcom/lxj/xpopup/util/XPermission;->access$500(Lcom/lxj/xpopup/util/XPermission;)Ljava/util/List;
    move-result-object p1
    if-eqz p1, :L6
  .line 394
    invoke-static { }, Lcom/lxj/xpopup/util/XPermission;->access$200()Lcom/lxj/xpopup/util/XPermission;
    move-result-object p1
    invoke-static { p1 }, Lcom/lxj/xpopup/util/XPermission;->access$500(Lcom/lxj/xpopup/util/XPermission;)Ljava/util/List;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result p1
    if-gtz p1, :L3
  .line 396
    invoke-virtual { p0 }, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;->finish()V
    return-void
  :L3
  .line 399
    invoke-static { }, Lcom/lxj/xpopup/util/XPermission;->access$200()Lcom/lxj/xpopup/util/XPermission;
    move-result-object v0
    invoke-static { v0 }, Lcom/lxj/xpopup/util/XPermission;->access$500(Lcom/lxj/xpopup/util/XPermission;)Ljava/util/List;
    move-result-object v0
    new-array p1, p1, [Ljava/lang/String;
    invoke-interface { v0, p1 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p1
    check-cast p1, [Ljava/lang/String;
    invoke-virtual { p0, p1, v2 }, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;->requestPermissions([Ljava/lang/String;I)V
    goto :L6
  :L4
    const/4 v1, 2
    if-ne v0, v1, :L5
  .line 402
    invoke-super { p0, p1 }, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
  .line 403
    invoke-static { }, Lcom/lxj/xpopup/util/XPermission;->access$200()Lcom/lxj/xpopup/util/XPermission;
    move-result-object p1
    invoke-static { p1, p0, v1 }, Lcom/lxj/xpopup/util/XPermission;->access$600(Lcom/lxj/xpopup/util/XPermission;Landroid/app/Activity;I)V
    goto :L6
  :L5
    const/4 v1, 3
    if-ne v0, v1, :L6
  .line 405
    invoke-super { p0, p1 }, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
  .line 406
    invoke-static { }, Lcom/lxj/xpopup/util/XPermission;->access$200()Lcom/lxj/xpopup/util/XPermission;
    move-result-object p1
    invoke-static { p1, p0, v1 }, Lcom/lxj/xpopup/util/XPermission;->access$700(Lcom/lxj/xpopup/util/XPermission;Landroid/app/Activity;I)V
  :L6
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "requestCode",
      "permissions",
      "grantResults"
    }
  .end annotation
  .registers 4
  .line 414
    invoke-static { }, Lcom/lxj/xpopup/util/XPermission;->access$200()Lcom/lxj/xpopup/util/XPermission;
    move-result-object p1
    invoke-static { p1, p0 }, Lcom/lxj/xpopup/util/XPermission;->access$800(Lcom/lxj/xpopup/util/XPermission;Landroid/app/Activity;)V
  .line 415
    invoke-virtual { p0 }, Lcom/lxj/xpopup/util/XPermission$PermissionActivity;->finish()V
    return-void
.end method
