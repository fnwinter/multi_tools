.class public Lcom/lxj/xpopup/core/FullScreenDialog;
.super Landroid/app/Dialog;
.source "FullScreenDialog.java"

.field contentView:Lcom/lxj/xpopup/core/BasePopupView;

.method public constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 3
  .line 28
    sget v0, Lcom/lxj/xpopup/R$style;->_XPopup_TransparentDialog:I
    invoke-direct { p0, p1, v0 }, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V
    return-void
.end method

.method private getNavigationBarColor()I
  .registers 2
  .line 88
    iget-object v0, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->navigationBarColor:I
    if-nez v0, :L0
    invoke-static { }, Lcom/lxj/xpopup/XPopup;->getNavigationBarColor()I
    move-result v0
    goto :L1
  :L0
    iget-object v0, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->navigationBarColor:I
  :L1
    return v0
.end method

.method private getResNameById(I)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "id"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 148
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;
    move-result-object p1
  :L1
    return-object p1
  :L2
  .line 150
    const-string p1, ""
    return-object p1
.end method

.method private setStatusBarLightMode()V
  .registers 4
  .line 104
    iget-object v0, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasStatusBar:Ljava/lang/Boolean;
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    if-nez v0, :L0
  .line 105
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
  .line 108
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v1
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getSystemUiVisibility()I
    move-result v0
    or-int/lit16 v0, v0, 1284
    invoke-virtual { v1, v0 }, Landroid/view/View;->setSystemUiVisibility(I)V
    return-void
  :L0
  .line 111
    iget-object v0, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isLightStatusBar:I
    if-nez v0, :L1
    sget v0, Lcom/lxj/xpopup/XPopup;->isLightStatusBar:I
    goto :L2
  :L1
    iget-object v0, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isLightStatusBar:I
  :L2
    if-eqz v0, :L5
  .line 113
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v1
  .line 114
    invoke-virtual { v1 }, Landroid/view/View;->getSystemUiVisibility()I
    move-result v2
    if-lez v0, :L3
    or-int/lit16 v0, v2, 8192
    goto :L4
  :L3
    and-int/lit16 v0, v2, -8193
  :L4
  .line 120
    invoke-virtual { v1, v0 }, Landroid/view/View;->setSystemUiVisibility(I)V
  .line 121
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;
    move-result-object v0
    iget-object v1, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v1, v1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v1, v1, Lcom/lxj/xpopup/core/PopupInfo;->statusBarBgColor:I
    invoke-virtual { v0, v1 }, Landroid/view/Window;->setStatusBarColor(I)V
  :L5
    return-void
.end method

.method public hideNavigationBar()V
  .registers 7
  .line 129
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
  .line 130
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L2
  .line 131
    invoke-virtual { v0, v2 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 132
    invoke-virtual { v3 }, Landroid/view/View;->getId()I
    move-result v4
    const/4 v5, -1
    if-eq v4, v5, :L1
  .line 134
    invoke-direct { p0, v4 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getResNameById(I)Ljava/lang/String;
    move-result-object v4
  .line 135
    const-string v5, "navigationBarBackground"
    invoke-virtual { v5, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L1
    const/4 v4, 4
  .line 136
    invoke-virtual { v3, v4 }, Landroid/view/View;->setVisibility(I)V
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
  .line 143
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getSystemUiVisibility()I
    move-result v1
    or-int/lit16 v1, v1, 4610
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setSystemUiVisibility(I)V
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
  .registers 4
  .line 33
    invoke-super { p0, p1 }, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V
  .line 34
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;
    move-result-object p1
    if-eqz p1, :L8
    iget-object p1, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;
    if-eqz p1, :L8
    iget-object p1, p1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-nez p1, :L0
    goto/16 :L8
  :L0
  .line 35
    iget-object p1, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-boolean p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->enableShowWhenAppBackground:Z
    const/4 v0, 0
    if-eqz p1, :L1
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getContext()Landroid/content/Context;
    move-result-object p1
    new-array v1, v0, [Ljava/lang/String;
    invoke-static { p1, v1 }, Lcom/lxj/xpopup/util/XPermission;->create(Landroid/content/Context;[Ljava/lang/String;)Lcom/lxj/xpopup/util/XPermission;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/lxj/xpopup/util/XPermission;->isGrantedDrawOverlays()Z
    move-result p1
    if-eqz p1, :L1
  .line 37
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;
    move-result-object p1
    const/16 v1, 2038
    invoke-virtual { p1, v1 }, Landroid/view/Window;->setType(I)V
  :L1
  .line 43
    iget-object p1, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-boolean p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->keepScreenOn:Z
    if-eqz p1, :L2
  .line 44
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;
    move-result-object p1
    const/16 v1, 128
    invoke-virtual { p1, v1 }, Landroid/view/Window;->addFlags(I)V
  :L2
  .line 46
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object p1
    invoke-virtual { p1, v0, v0, v0, v0 }, Landroid/view/View;->setPadding(IIII)V
  .line 47
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;
    move-result-object p1
    const/4 v1, -2
    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->format:I
  .line 48
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;
    move-result-object p1
    const/high16 v1, 256
    invoke-virtual { p1, v1, v1 }, Landroid/view/Window;->setFlags(II)V
  .line 52
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;
    move-result-object p1
    const/16 v1, 16
    invoke-virtual { p1, v1 }, Landroid/view/Window;->setSoftInputMode(I)V
  .line 54
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;
    move-result-object p1
    const/4 v1, -1
    invoke-virtual { p1, v1, v1 }, Landroid/view/Window;->setLayout(II)V
  .line 56
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object p1
    const/16 v1, 1280
    invoke-virtual { p1, v1 }, Landroid/view/View;->setSystemUiVisibility(I)V
  .line 57
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;
    move-result-object p1
    const/4 v1, 0
    invoke-virtual { p1, v1 }, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    const/high16 p1, 3072
  .line 65
    invoke-virtual { p0, p1, v0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->setWindowFlag(IZ)V
  .line 66
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;
    move-result-object p1
    invoke-virtual { p1, v0 }, Landroid/view/Window;->setStatusBarColor(I)V
  .line 67
    invoke-direct { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getNavigationBarColor()I
    move-result p1
    if-eqz p1, :L3
  .line 68
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/view/Window;->setNavigationBarColor(I)V
  :L3
  .line 69
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;
    move-result-object p1
    const/high16 v0, -32768
    invoke-virtual { p1, v0 }, Landroid/view/Window;->addFlags(I)V
  .line 72
    iget-object p1, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-boolean p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->isRequestFocus:Z
    const/4 v0, 1
    if-nez p1, :L6
  .line 74
    iget-object p1, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->isCoverSoftInput:Ljava/lang/Boolean;
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    if-eqz p1, :L4
    const p1, 131080
    goto :L5
  :L4
    const/16 p1, 8
  :L5
  .line 77
    invoke-virtual { p0, p1, v0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->setWindowFlag(IZ)V
    goto :L7
  :L6
  .line 78
    iget-object p1, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->isCoverSoftInput:Ljava/lang/Boolean;
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    if-eqz p1, :L7
    const/high16 p1, 2
  .line 79
    invoke-virtual { p0, p1, v0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->setWindowFlag(IZ)V
  :L7
  .line 82
    invoke-direct { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->setStatusBarLightMode()V
  .line 83
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->setNavBarLightMode()V
  .line 84
    iget-object p1, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-virtual { p0, p1 }, Lcom/lxj/xpopup/core/FullScreenDialog;->setContentView(Landroid/view/View;)V
  :L8
    return-void
.end method

.method public onWindowFocusChanged(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "hasFocus"
    }
  .end annotation
  .registers 3
  .line 183
    invoke-super { p0, p1 }, Landroid/app/Dialog;->onWindowFocusChanged(Z)V
  .line 184
    invoke-direct { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->setStatusBarLightMode()V
  .line 185
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->setNavBarLightMode()V
    if-eqz p1, :L0
  .line 186
    iget-object p1, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;
    if-eqz p1, :L0
    iget-boolean p1, p1, Lcom/lxj/xpopup/core/BasePopupView;->hasMoveUp:Z
    if-eqz p1, :L0
    iget-object p1, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/BasePopupView;->popupStatus:Lcom/lxj/xpopup/enums/PopupStatus;
    sget-object v0, Lcom/lxj/xpopup/enums/PopupStatus;->Show:Lcom/lxj/xpopup/enums/PopupStatus;
    if-ne p1, v0, :L0
  .line 187
    iget-object p1, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-virtual { p1 }, Lcom/lxj/xpopup/core/BasePopupView;->focusAndProcessBackPress()V
  .line 188
    iget-object p1, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;
    invoke-static { p1 }, Lcom/lxj/xpopup/util/KeyboardUtils;->showSoftInput(Landroid/view/View;)V
  :L0
    return-void
.end method

.method public setContent(Lcom/lxj/xpopup/core/BasePopupView;)Lcom/lxj/xpopup/core/FullScreenDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "view"
    }
  .end annotation
  .registers 3
  .line 174
    invoke-virtual { p1 }, Lcom/lxj/xpopup/core/BasePopupView;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :L0
  .line 175
    invoke-virtual { p1 }, Lcom/lxj/xpopup/core/BasePopupView;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    invoke-virtual { v0, p1 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  :L0
  .line 177
    iput-object p1, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;
    return-object p0
.end method

.method public setNavBarLightMode()V
  .registers 4
  .line 156
    iget-object v0, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->hasNavigationBar:Ljava/lang/Boolean;
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    if-nez v0, :L0
  .line 157
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->hideNavigationBar()V
  :L0
  .line 159
    iget-object v0, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isLightNavigationBar:I
    if-nez v0, :L1
    sget v0, Lcom/lxj/xpopup/XPopup;->isLightNavigationBar:I
    goto :L2
  :L1
    iget-object v0, p0, Lcom/lxj/xpopup/core/FullScreenDialog;->contentView:Lcom/lxj/xpopup/core/BasePopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isLightNavigationBar:I
  :L2
    if-eqz v0, :L5
  .line 161
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v1
  .line 162
    invoke-virtual { v1 }, Landroid/view/View;->getSystemUiVisibility()I
    move-result v2
    if-lez v0, :L3
    or-int/lit8 v0, v2, 16
    goto :L4
  :L3
    and-int/lit8 v0, v2, -17
  :L4
  .line 168
    invoke-virtual { v1, v0 }, Landroid/view/View;->setSystemUiVisibility(I)V
  :L5
    return-void
.end method

.method public setWindowFlag(IZ)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16,
      0
    }
    names = {
      "bits",
      "on"
    }
  .end annotation
  .registers 4
  .line 93
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;
    move-result-object v0
    if-eqz p2, :L0
  .line 95
    iget p2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
    or-int/2addr p1, p2
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
    goto :L1
  :L0
  .line 97
    iget p2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
    not-int p1, p1
    and-int/2addr p1, p2
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I
  :L1
  .line 99
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/FullScreenDialog;->getWindow()Landroid/view/Window;
    move-result-object p1
    invoke-virtual { p1, v0 }, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    return-void
.end method
