.class public Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;
.super Landroid/widget/BaseAdapter;
.source "PopMenuArrayAdapter.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;
  }
.end annotation

.field public context:Landroid/content/Context;

.field mInflater:Landroid/view/LayoutInflater;

.field public menuList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;"
    }
  .end annotation
.end field

.field private popMenu:Lcom/kongzue/dialogx/dialogs/PopMenu;

.method public constructor <init>(Lcom/kongzue/dialogx/dialogs/PopMenu;Landroid/content/Context;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "popMenu",
      "context",
      "menuList"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      "Landroid/content/Context;",
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;)V"
    }
  .end annotation
  .registers 4
  .line 37
    invoke-direct { p0 }, Landroid/widget/BaseAdapter;-><init>()V
  .line 38
    iput-object p1, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->popMenu:Lcom/kongzue/dialogx/dialogs/PopMenu;
  .line 39
    iput-object p3, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->menuList:Ljava/util/List;
  .line 40
    iput-object p2, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->context:Landroid/content/Context;
  .line 41
    invoke-static { p2 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->mInflater:Landroid/view/LayoutInflater;
    return-void
.end method

.method private isHaveProperties(II)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "gravity",
      "property"
    }
  .end annotation
  .registers 3
    and-int/2addr p1, p2
    if-ne p1, p2, :L0
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method public getCount()I
  .registers 2
  .line 50
    iget-object v0, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->menuList:Ljava/util/List;
    if-nez v0, :L0
  .line 51
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->menuList:Ljava/util/List;
  :L0
  .line 53
    iget-object v0, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->menuList:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "position"
    }
  .end annotation
  .registers 3
  .line 58
    iget-object v0, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->menuList:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public getItemId(I)J
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "position"
    }
  .end annotation
  .registers 4
    int-to-long v0, p1
    return-wide v0
.end method

.method public getMenuList()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 45
    iget-object v0, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->menuList:Ljava/util/List;
    return-object v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "position",
      "convertView",
      "parent"
    }
  .end annotation
  .registers 12
    if-nez p2, :L1
  .line 70
    new-instance p2, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;
    invoke-direct { p2, p0 }, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;-><init>(Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;)V
  .line 71
    sget p3, Lcom/kongzue/dialogx/R$layout;->item_dialogx_material_context_menu_normal_text:I
  .line 72
    iget-object v0, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->popMenu:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
    move-result-object v0
    if-eqz v0, :L0
  .line 73
    iget-object v0, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->popMenu:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->popMenu:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->isLightTheme()Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;->overrideMenuItemLayoutRes(Z)I
    move-result v0
    if-eqz v0, :L0
    move p3, v0
  :L0
  .line 79
    iget-object v0, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->mInflater:Landroid/view/LayoutInflater;
    const/4 v1, 0
    invoke-virtual { v0, p3, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object p3
  .line 81
    sget v0, Lcom/kongzue/dialogx/R$id;->img_dialogx_menu_icon:I
    invoke-virtual { p3, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    iput-object v0, p2, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;->imgDialogxMenuIcon:Landroid/widget/ImageView;
  .line 82
    sget v0, Lcom/kongzue/dialogx/R$id;->txt_dialogx_menu_text:I
    invoke-virtual { p3, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p2, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;->txtDialogxMenuText:Landroid/widget/TextView;
  .line 83
    sget v0, Lcom/kongzue/dialogx/R$id;->space_dialogx_right_padding:I
    invoke-virtual { p3, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/Space;
    iput-object v0, p2, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;->spaceRightPadding:Landroid/widget/Space;
  .line 85
    invoke-virtual { p3, p2 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    move-object v7, p3
    move-object p3, p2
    move-object p2, v7
    goto :L2
  :L1
  .line 87
    invoke-virtual { p2 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object p3
    check-cast p3, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;
  :L2
  .line 89
    iget-object v0, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->popMenu:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
    move-result-object v0
    const/4 v1, 0
    if-nez v0, :L3
    move v0, v1
    goto :L4
  :L3
    iget-object v0, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->popMenu:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
    move-result-object v0
    iget-object v2, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->popMenu:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->isLightTheme()Z
    move-result v2
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->getCount()I
    move-result v3
    invoke-virtual { v0, v2, p1, v3, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;->overrideMenuItemBackgroundRes(ZIIZ)I
    move-result v0
  :L4
    if-eqz v0, :L5
  .line 91
    invoke-virtual { p2, v0 }, Landroid/view/View;->setBackgroundResource(I)V
  :L5
  .line 93
    iget-object v0, p3, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;->imgDialogxMenuIcon:Landroid/widget/ImageView;
    const/16 v2, 8
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 94
    iget-object v0, p3, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;->txtDialogxMenuText:Landroid/widget/TextView;
    iget-object v3, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->menuList:Ljava/util/List;
    invoke-interface { v3, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 95
    iget-object v0, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->popMenu:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
    move-result-object v0
    const/4 v3, 1
    if-eqz v0, :L8
    iget-object v0, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->popMenu:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;->paddingVertical()I
    move-result v0
    if-eqz v0, :L8
    if-nez p1, :L6
  .line 97
    iget-object v0, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->popMenu:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;->paddingVertical()I
    move-result v0
    invoke-virtual { p2, v1, v0, v1, v1 }, Landroid/view/View;->setPadding(IIII)V
    goto :L8
  :L6
  .line 98
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->getCount()I
    move-result v0
    sub-int/2addr v0, v3
    if-ne p1, v0, :L7
  .line 99
    iget-object v0, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->popMenu:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;->paddingVertical()I
    move-result v0
    invoke-virtual { p2, v1, v1, v1, v0 }, Landroid/view/View;->setPadding(IIII)V
    goto :L8
  :L7
  .line 101
    invoke-virtual { p2, v1, v1, v1, v1 }, Landroid/view/View;->setPadding(IIII)V
  :L8
  .line 105
    iget-object v0, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->popMenu:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getMenuTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v0
    if-eqz v0, :L9
  .line 106
    iget-object v0, p3, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;->txtDialogxMenuText:Landroid/widget/TextView;
    iget-object v4, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->popMenu:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getMenuTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v4
    invoke-static { v0, v4 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->useTextInfo(Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
  :L9
  .line 109
    iget-object v0, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->popMenu:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->isLightTheme()Z
    move-result v0
    if-eqz v0, :L10
    sget v0, Lcom/kongzue/dialogx/R$color;->black90:I
    goto :L11
  :L10
    sget v0, Lcom/kongzue/dialogx/R$color;->white90:I
  :L11
  .line 110
    iget-object v4, p3, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;->txtDialogxMenuText:Landroid/widget/TextView;
    iget-object v5, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->context:Landroid/content/Context;
    invoke-virtual { v5 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v5
    invoke-virtual { v5, v0 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v5
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 112
    iget-object v4, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->popMenu:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getOnIconChangeCallBack()Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack;
    move-result-object v4
    if-eqz v4, :L15
  .line 113
    iget-object v4, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->popMenu:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getOnIconChangeCallBack()Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack;
    move-result-object v4
    iget-object v5, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->popMenu:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v6, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->menuList:Ljava/util/List;
    invoke-interface { v6, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/CharSequence;
    invoke-virtual { v6 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v4, v5, p1, v6 }, Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack;->getIcon(Lcom/kongzue/dialogx/interfaces/BaseDialog;ILjava/lang/String;)I
    move-result p1
  .line 114
    iget-object v4, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->popMenu:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getOnIconChangeCallBack()Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack;
    move-result-object v4
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack;->isAutoTintIconInLightOrDarkMode()Z
    move-result v4
    if-eqz p1, :L14
  .line 117
    iget-object v2, p3, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;->imgDialogxMenuIcon:Landroid/widget/ImageView;
    invoke-virtual { v2, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 118
    iget-object v2, p3, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;->imgDialogxMenuIcon:Landroid/widget/ImageView;
    invoke-virtual { v2, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 119
    iget-object p1, p3, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;->txtDialogxMenuText:Landroid/widget/TextView;
    invoke-virtual { p1 }, Landroid/widget/TextView;->getGravity()I
    move-result p1
    const/16 v2, 17
    invoke-direct { p0, p1, v2 }, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->isHaveProperties(II)Z
    move-result p1
    if-nez p1, :L12
    iget-object p1, p3, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;->txtDialogxMenuText:Landroid/widget/TextView;
    invoke-virtual { p1 }, Landroid/widget/TextView;->getGravity()I
    move-result p1
    invoke-direct { p0, p1, v3 }, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->isHaveProperties(II)Z
    move-result p1
    if-eqz p1, :L13
  :L12
  .line 120
    iget-object p1, p3, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;->spaceRightPadding:Landroid/widget/Space;
    if-eqz p1, :L13
  .line 121
    iget-object p1, p3, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;->spaceRightPadding:Landroid/widget/Space;
    invoke-virtual { p1, v1 }, Landroid/widget/Space;->setVisibility(I)V
  :L13
    if-eqz v4, :L16
  .line 126
    iget-object p1, p3, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;->imgDialogxMenuIcon:Landroid/widget/ImageView;
    iget-object p3, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;->context:Landroid/content/Context;
    invoke-virtual { p3 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p3
    invoke-virtual { p3, v0 }, Landroid/content/res/Resources;->getColor(I)I
    move-result p3
    invoke-static { p3 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object p3
    invoke-virtual { p1, p3 }, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V
    return-object p2
  :L14
  .line 130
    iget-object p1, p3, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;->imgDialogxMenuIcon:Landroid/widget/ImageView;
    invoke-virtual { p1, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 131
    iget-object p1, p3, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;->spaceRightPadding:Landroid/widget/Space;
    if-eqz p1, :L16
  .line 132
    iget-object p1, p3, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;->spaceRightPadding:Landroid/widget/Space;
    invoke-virtual { p1, v2 }, Landroid/widget/Space;->setVisibility(I)V
    return-object p2
  :L15
  .line 136
    iget-object p1, p3, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;->imgDialogxMenuIcon:Landroid/widget/ImageView;
    invoke-virtual { p1, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 137
    iget-object p1, p3, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;->spaceRightPadding:Landroid/widget/Space;
    if-eqz p1, :L16
  .line 138
    iget-object p1, p3, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;->spaceRightPadding:Landroid/widget/Space;
    invoke-virtual { p1, v2 }, Landroid/widget/Space;->setVisibility(I)V
  :L16
    return-object p2
.end method
