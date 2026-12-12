.class public Lcom/luck/picture/lib/basic/FragmentInjectManager;
.super Ljava/lang/Object;
.source "FragmentInjectManager.java"

.method public constructor <init>()V
  .registers 1
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static injectFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;Landroidx/fragment/app/Fragment;)V
  .registers 4
  .line 24
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/utils/ActivityCompatHelper;->checkFragmentNonExits(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
  .line 25
    invoke-virtual { p0 }, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;
    move-result-object p0
    invoke-virtual { p0 }, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;
    move-result-object p0
    sget v0, Lcom/luck/picture/lib/R$id;->fragment_container:I
  .line 26
    invoke-virtual { p0, v0, p2, p1 }, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;
    move-result-object p0
  .line 27
    invoke-virtual { p0, p1 }, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;
    move-result-object p0
  .line 28
    invoke-virtual { p0 }, Landroidx/fragment/app/FragmentTransaction;->commitAllowingStateLoss()I
  :L0
    return-void
.end method

.method public static injectSystemRoomFragment(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;Landroidx/fragment/app/Fragment;)V
  .registers 4
  .line 40
    invoke-virtual { p0 }, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;
    move-result-object p0
    const v0, 16908290
  .line 41
    invoke-virtual { p0, v0, p2, p1 }, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;
    move-result-object p0
  .line 42
    invoke-virtual { p0, p1 }, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;
    move-result-object p0
  .line 43
    invoke-virtual { p0 }, Landroidx/fragment/app/FragmentTransaction;->commitAllowingStateLoss()I
    return-void
.end method
