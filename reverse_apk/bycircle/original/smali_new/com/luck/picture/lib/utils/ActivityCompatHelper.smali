.class public Lcom/luck/picture/lib/utils/ActivityCompatHelper;
.super Ljava/lang/Object;
.source "ActivityCompatHelper.java"

.field private final static MIN_FRAGMENT_COUNT:I = 1

.method public constructor <init>()V
  .registers 1
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static assertValidRequest(Landroid/content/Context;)Z
  .registers 3
  .line 42
    instance-of v0, p0, Landroid/app/Activity;
    const/4 v1, 1
    if-eqz v0, :L0
  .line 43
    check-cast p0, Landroid/app/Activity;
  .line 44
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/ActivityCompatHelper;->isDestroy(Landroid/app/Activity;)Z
    move-result p0
    xor-int/2addr p0, v1
    return p0
  :L0
  .line 45
    instance-of v0, p0, Landroid/content/ContextWrapper;
    if-eqz v0, :L1
  .line 46
    check-cast p0, Landroid/content/ContextWrapper;
  .line 47
    invoke-virtual { p0 }, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;
    move-result-object v0
    instance-of v0, v0, Landroid/app/Activity;
    if-eqz v0, :L1
  .line 48
    invoke-virtual { p0 }, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;
    move-result-object p0
    check-cast p0, Landroid/app/Activity;
  .line 49
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/ActivityCompatHelper;->isDestroy(Landroid/app/Activity;)Z
    move-result p0
    xor-int/2addr p0, v1
    return p0
  :L1
    return v1
.end method

.method public static checkFragmentNonExits(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Z
  .registers 4
  .line 33
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/ActivityCompatHelper;->isDestroy(Landroid/app/Activity;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    return v1
  :L0
  .line 36
    invoke-virtual { p0 }, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;
    move-result-object p0
    invoke-virtual { p0, p1 }, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;
    move-result-object p0
    if-nez p0, :L1
    const/4 p0, 1
    return p0
  :L1
    return v1
.end method

.method public static checkRootFragment(Landroidx/fragment/app/FragmentActivity;)Z
  .registers 3
  .line 62
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/ActivityCompatHelper;->isDestroy(Landroid/app/Activity;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    return v1
  :L0
  .line 65
    invoke-virtual { p0 }, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;
    move-result-object p0
    invoke-virtual { p0 }, Landroidx/fragment/app/FragmentManager;->getBackStackEntryCount()I
    move-result p0
    const/4 v0, 1
    if-ne p0, v0, :L1
    return v0
  :L1
    return v1
.end method

.method public static isDestroy(Landroid/app/Activity;)Z
  .registers 3
    const/4 v0, 1
    if-nez p0, :L0
    return v0
  :L0
  .line 22
    invoke-virtual { p0 }, Landroid/app/Activity;->isFinishing()Z
    move-result v1
    if-nez v1, :L2
    invoke-virtual { p0 }, Landroid/app/Activity;->isDestroyed()Z
    move-result p0
    if-eqz p0, :L1
    goto :L2
  :L1
    const/4 p0, 0
    return p0
  :L2
    return v0
.end method
