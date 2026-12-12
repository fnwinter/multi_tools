.class public Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;
.super Landroid/widget/BaseAdapter;
.source "BottomMenuArrayAdapter.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;
  }
.end annotation

.field private bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;

.field public context:Landroid/content/Context;

.field defaultMenuTextInfo:Lcom/kongzue/dialogx/util/TextInfo;

.field public objects:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(Lcom/kongzue/dialogx/dialogs/BottomMenu;Landroid/content/Context;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "bottomMenu",
      "context",
      "objects"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/dialogs/BottomMenu;",
      "Landroid/content/Context;",
      "Ljava/util/List<",
      "Ljava/lang/CharSequence;",
      ">;)V"
    }
  .end annotation
  .registers 4
  .line 36
    invoke-direct { p0 }, Landroid/widget/BaseAdapter;-><init>()V
  .line 37
    iput-object p3, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->objects:Ljava/util/List;
  .line 38
    iput-object p2, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->context:Landroid/content/Context;
  .line 39
    iput-object p1, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    return-void
.end method

.method private px2dip(F)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "pxValue"
    }
  .end annotation
  .registers 3
  .line 229
    iget-object v0, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->context:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    div-float/2addr p1, v0
    const/high16 v0, 16128
    add-float/2addr p1, v0
    float-to-int p1, p1
    return p1
.end method

.method public getCount()I
  .registers 2
  .line 51
    iget-object v0, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->objects:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    return v0
.end method

.method public getItem(I)Ljava/lang/CharSequence;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "position"
    }
  .end annotation
  .registers 3
  .line 56
    iget-object v0, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->objects:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "position"
    }
  .end annotation
  .registers 2
  .line 30
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->getItem(I)Ljava/lang/CharSequence;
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
  .registers 14
    const/4 p3, 0
    const/4 v0, 1
    const/4 v1, 0
    if-nez p2, :L3
  .line 70
    new-instance p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;
    invoke-direct { p2, p0 }, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;-><init>(Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;)V
  .line 71
    iget-object v2, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->context:Landroid/content/Context;
    invoke-static { v2 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v2
  .line 73
    sget v3, Lcom/kongzue/dialogx/R$layout;->item_dialogx_material_bottom_menu_normal_text:I
  .line 74
    iget-object v4, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v4
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v4
    if-eqz v4, :L2
  .line 75
    iget-object v3, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v3
    iget-object v4, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->isLightTheme()Z
    move-result v4
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->getCount()I
    move-result v5
    invoke-virtual { v3, v4, p1, v5, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;->overrideMenuItemLayout(ZIIZ)I
    move-result v3
    if-nez v3, :L0
  .line 77
    sget v3, Lcom/kongzue/dialogx/R$layout;->item_dialogx_material_bottom_menu_normal_text:I
    goto :L2
  :L0
  .line 79
    iget-object v4, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getTitle()Ljava/lang/CharSequence;
    move-result-object v4
    invoke-static { v4 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->isNull(Ljava/lang/CharSequence;)Z
    move-result v4
    if-eqz v4, :L1
    iget-object v4, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getMessage()Ljava/lang/CharSequence;
    move-result-object v4
    invoke-static { v4 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->isNull(Ljava/lang/CharSequence;)Z
    move-result v4
    if-eqz v4, :L1
    iget-object v4, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
  .line 80
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getCustomView()Landroid/view/View;
    move-result-object v4
    if-eqz v4, :L2
  :L1
    if-nez p1, :L2
  .line 82
    iget-object v3, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v3
    iget-object v4, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->isLightTheme()Z
    move-result v4
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->getCount()I
    move-result v5
    invoke-virtual { v3, v4, p1, v5, v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;->overrideMenuItemLayout(ZIIZ)I
    move-result v3
  :L2
  .line 87
    invoke-virtual { v2, v3, p3 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v2
  .line 89
    sget v3, Lcom/kongzue/dialogx/R$id;->img_dialogx_menu_icon:I
    invoke-virtual { v2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/ImageView;
    iput-object v3, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->imgDialogxMenuIcon:Landroid/widget/ImageView;
  .line 90
    sget v3, Lcom/kongzue/dialogx/R$id;->img_dialogx_menu_selection:I
    invoke-virtual { v2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/ImageView;
    iput-object v3, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->imgDialogxMenuSelection:Landroid/widget/ImageView;
  .line 91
    sget v3, Lcom/kongzue/dialogx/R$id;->txt_dialogx_menu_text:I
    invoke-virtual { v2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/TextView;
    iput-object v3, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->txtDialogxMenuText:Landroid/widget/TextView;
  .line 92
    sget v3, Lcom/kongzue/dialogx/R$id;->space_dialogx_right_padding:I
    invoke-virtual { v2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/Space;
    iput-object v3, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->spaceDialogxRightPadding:Landroid/widget/Space;
  .line 94
    invoke-virtual { v2, p2 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    goto :L4
  :L3
  .line 96
    invoke-virtual { p2 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;
    move-object v9, v2
    move-object v2, p2
    move-object p2, v9
  :L4
  .line 98
    iget-object v3, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getSelectMode()Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    move-result-object v3
    sget-object v4, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;->SINGLE:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    const/4 v5, 4
    const/16 v6, 8
    if-ne v3, v4, :L7
  .line 99
    iget-object v3, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->imgDialogxMenuSelection:Landroid/widget/ImageView;
    if-eqz v3, :L11
  .line 100
    iget-object v3, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getSelection()I
    move-result v3
    if-ne v3, p1, :L5
  .line 101
    iget-object v3, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->imgDialogxMenuSelection:Landroid/widget/ImageView;
    invoke-virtual { v3, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 102
    iget-object v3, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v3
    iget-object v4, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->isLightTheme()Z
    move-result v4
    invoke-virtual { v3, v4, v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;->overrideSelectionImage(ZZ)I
    move-result v3
    if-eqz v3, :L11
  .line 104
    iget-object v4, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->imgDialogxMenuSelection:Landroid/widget/ImageView;
    invoke-virtual { v4, v3 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto/16 :L11
  :L5
  .line 107
    iget-object v3, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v3
    iget-object v4, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->isLightTheme()Z
    move-result v4
    invoke-virtual { v3, v4, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;->overrideSelectionImage(ZZ)I
    move-result v3
    if-eqz v3, :L6
  .line 109
    iget-object v4, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->imgDialogxMenuSelection:Landroid/widget/ImageView;
    invoke-virtual { v4, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 110
    iget-object v4, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->imgDialogxMenuSelection:Landroid/widget/ImageView;
    invoke-virtual { v4, v3 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto/16 :L11
  :L6
  .line 112
    iget-object v3, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->imgDialogxMenuSelection:Landroid/widget/ImageView;
    invoke-virtual { v3, v5 }, Landroid/widget/ImageView;->setVisibility(I)V
    goto :L11
  :L7
  .line 116
    iget-object v3, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getSelectMode()Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    move-result-object v3
    sget-object v4, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;->MULTIPLE:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    if-ne v3, v4, :L10
  .line 117
    iget-object v3, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->imgDialogxMenuSelection:Landroid/widget/ImageView;
    if-eqz v3, :L11
  .line 118
    iget-object v3, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getSelectionList()Ljava/util/ArrayList;
    move-result-object v3
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-virtual { v3, v4 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L8
  .line 119
    iget-object v3, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->imgDialogxMenuSelection:Landroid/widget/ImageView;
    invoke-virtual { v3, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 120
    iget-object v3, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v3
    iget-object v4, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->isLightTheme()Z
    move-result v4
    invoke-virtual { v3, v4, v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;->overrideMultiSelectionImage(ZZ)I
    move-result v3
    if-eqz v3, :L11
  .line 122
    iget-object v4, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->imgDialogxMenuSelection:Landroid/widget/ImageView;
    invoke-virtual { v4, v3 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto :L11
  :L8
  .line 125
    iget-object v3, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v3
    iget-object v4, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->isLightTheme()Z
    move-result v4
    invoke-virtual { v3, v4, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;->overrideMultiSelectionImage(ZZ)I
    move-result v3
    if-eqz v3, :L9
  .line 127
    iget-object v4, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->imgDialogxMenuSelection:Landroid/widget/ImageView;
    invoke-virtual { v4, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 128
    iget-object v4, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->imgDialogxMenuSelection:Landroid/widget/ImageView;
    invoke-virtual { v4, v3 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto :L11
  :L9
  .line 130
    iget-object v3, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->imgDialogxMenuSelection:Landroid/widget/ImageView;
    invoke-virtual { v3, v5 }, Landroid/widget/ImageView;->setVisibility(I)V
    goto :L11
  :L10
  .line 135
    iget-object v3, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->imgDialogxMenuSelection:Landroid/widget/ImageView;
    invoke-virtual { v3, v6 }, Landroid/widget/ImageView;->setVisibility(I)V
  :L11
  .line 138
    iget-object v3, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v3
    if-eqz v3, :L12
  .line 139
    iget-object v3, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v3
    iget-object v4, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->isLightTheme()Z
    move-result v4
    invoke-virtual { v3, v4 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;->overrideSelectionMenuBackgroundColor(Z)I
    move-result v3
    goto :L13
  :L12
    move v3, v1
  :L13
  .line 141
    iget-object v4, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getSelection()I
    move-result v4
    if-ne v4, p1, :L14
    if-eqz v3, :L14
  .line 145
    iget-object v4, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->context:Landroid/content/Context;
    invoke-virtual { v4 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v4
    invoke-virtual { v4, v3 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v3
    invoke-static { v3 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v3
    invoke-virtual { v2, v3 }, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V
  :L14
  .line 149
    iget-object v3, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->objects:Ljava/util/List;
    invoke-interface { v3, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
  .line 151
    iget-object v4, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->isLightTheme()Z
    move-result v4
    if-eqz v4, :L15
    sget v4, Lcom/kongzue/dialogx/R$color;->black90:I
    goto :L16
  :L15
    sget v4, Lcom/kongzue/dialogx/R$color;->white90:I
  :L16
  .line 152
    iget-object v5, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v5 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v5
    invoke-virtual { v5 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v5
    if-eqz v5, :L17
  .line 153
    iget-object v5, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v5 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v5
    invoke-virtual { v5 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v5
    iget-object v7, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v7 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->isLightTheme()Z
    move-result v7
    invoke-virtual { v5, v7 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;->overrideMenuTextColor(Z)I
    move-result v5
    if-eqz v5, :L17
  .line 154
    iget-object v4, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v4
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v4
    iget-object v5, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v5 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->isLightTheme()Z
    move-result v5
    invoke-virtual { v4, v5 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;->overrideMenuTextColor(Z)I
    move-result v4
  :L17
    if-eqz v3, :L30
  .line 159
    iget-object v5, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->defaultMenuTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    if-nez v5, :L20
  .line 160
    new-instance v5, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v5 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    iget-object v7, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->txtDialogxMenuText:Landroid/widget/TextView;
  .line 161
    invoke-virtual { v7 }, Landroid/widget/TextView;->getEllipsize()Landroid/text/TextUtils$TruncateAt;
    move-result-object v7
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;
    if-ne v7, v8, :L18
    goto :L19
  :L18
    move v0, v1
  :L19
    invoke-virtual { v5, v0 }, Lcom/kongzue/dialogx/util/TextInfo;->setShowEllipsis(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v0
    iget-object v5, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->txtDialogxMenuText:Landroid/widget/TextView;
  .line 162
    invoke-virtual { v5 }, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;
    move-result-object v5
    invoke-virtual { v5 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result v5
    invoke-virtual { v0, v5 }, Lcom/kongzue/dialogx/util/TextInfo;->setFontColor(I)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v0
    iget-object v5, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->txtDialogxMenuText:Landroid/widget/TextView;
  .line 163
    invoke-virtual { v5 }, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;
    move-result-object v5
    invoke-virtual { v5 }, Landroid/text/TextPaint;->isFakeBoldText()Z
    move-result v5
    invoke-virtual { v0, v5 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v0
    iget-object v5, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->txtDialogxMenuText:Landroid/widget/TextView;
  .line 164
    invoke-virtual { v5 }, Landroid/widget/TextView;->getTextSize()F
    move-result v5
    invoke-direct { p0, v5 }, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->px2dip(F)I
    move-result v5
    invoke-virtual { v0, v5 }, Lcom/kongzue/dialogx/util/TextInfo;->setFontSize(I)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v0
    iget-object v5, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->txtDialogxMenuText:Landroid/widget/TextView;
  .line 165
    invoke-virtual { v5 }, Landroid/widget/TextView;->getGravity()I
    move-result v5
    invoke-virtual { v0, v5 }, Lcom/kongzue/dialogx/util/TextInfo;->setGravity(I)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v0
    iget-object v5, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->txtDialogxMenuText:Landroid/widget/TextView;
  .line 166
    invoke-virtual { v5 }, Landroid/widget/TextView;->getMaxLines()I
    move-result v5
    invoke-virtual { v0, v5 }, Lcom/kongzue/dialogx/util/TextInfo;->setMaxLines(I)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->defaultMenuTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  :L20
  .line 168
    iget-object v0, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->txtDialogxMenuText:Landroid/widget/TextView;
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 169
    iget-object v0, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->txtDialogxMenuText:Landroid/widget/TextView;
    iget-object v5, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->context:Landroid/content/Context;
    invoke-virtual { v5 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v5
    invoke-virtual { v5, v4 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v5
    invoke-virtual { v0, v5 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 170
    iget-object v0, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getMenuItemTextInfoInterceptor()Lcom/kongzue/dialogx/interfaces/MenuItemTextInfoInterceptor;
    move-result-object v0
    if-eqz v0, :L23
  .line 171
    iget-object v0, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getMenuItemTextInfoInterceptor()Lcom/kongzue/dialogx/interfaces/MenuItemTextInfoInterceptor;
    move-result-object v0
    iget-object v5, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v3 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v0, v5, p1, v7 }, Lcom/kongzue/dialogx/interfaces/MenuItemTextInfoInterceptor;->menuItemTextInfo(Lcom/kongzue/dialogx/interfaces/BaseDialog;ILjava/lang/String;)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v0
    if-eqz v0, :L21
  .line 173
    iget-object v5, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->txtDialogxMenuText:Landroid/widget/TextView;
    invoke-static { v5, v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->useTextInfo(Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
    goto :L24
  :L21
  .line 175
    iget-object v0, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getMenuTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v0
    if-eqz v0, :L22
  .line 176
    iget-object v0, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->txtDialogxMenuText:Landroid/widget/TextView;
    iget-object v5, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v5 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getMenuTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v5
    invoke-static { v0, v5 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->useTextInfo(Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
    goto :L24
  :L22
  .line 178
    iget-object v0, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->txtDialogxMenuText:Landroid/widget/TextView;
    iget-object v5, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->defaultMenuTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    invoke-static { v0, v5 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->useTextInfo(Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
    goto :L24
  :L23
  .line 182
    iget-object v0, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getMenuTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v0
    if-eqz v0, :L24
  .line 183
    iget-object v0, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->txtDialogxMenuText:Landroid/widget/TextView;
    iget-object v5, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v5 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getMenuTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v5
    invoke-static { v0, v5 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->useTextInfo(Landroid/widget/TextView;Lcom/kongzue/dialogx/util/TextInfo;)V
  :L24
  .line 187
    iget-object v0, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->imgDialogxMenuSelection:Landroid/widget/ImageView;
    if-eqz v0, :L26
  .line 188
    iget-object v0, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v0
    if-eqz v0, :L25
    iget-object v0, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
    move-result-object v0
    iget-object v5, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v5 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->isLightTheme()Z
    move-result v5
    invoke-virtual { v0, v5 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;->selectionImageTint(Z)Z
    move-result v0
    if-eqz v0, :L25
  .line 189
    iget-object p3, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->imgDialogxMenuSelection:Landroid/widget/ImageView;
    iget-object v0, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->context:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, v4 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v0
    invoke-static { v0 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v0
    invoke-virtual { p3, v0 }, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V
    goto :L26
  :L25
  .line 191
    iget-object v0, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->imgDialogxMenuSelection:Landroid/widget/ImageView;
    invoke-virtual { v0, p3 }, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V
  :L26
  .line 196
    iget-object p3, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { p3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getOnIconChangeCallBack()Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack;
    move-result-object p3
    if-eqz p3, :L29
  .line 197
    iget-object p3, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { p3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getOnIconChangeCallBack()Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack;
    move-result-object p3
    iget-object v0, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v3 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { p3, v0, p1, v3 }, Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack;->getIcon(Lcom/kongzue/dialogx/interfaces/BaseDialog;ILjava/lang/String;)I
    move-result p1
  .line 198
    iget-object p3, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->bottomMenu:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { p3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getOnIconChangeCallBack()Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack;
    move-result-object p3
    invoke-virtual { p3 }, Lcom/kongzue/dialogx/interfaces/OnIconChangeCallBack;->isAutoTintIconInLightOrDarkMode()Z
    move-result p3
    if-eqz p1, :L28
  .line 201
    iget-object v0, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->imgDialogxMenuIcon:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 202
    iget-object v0, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->imgDialogxMenuIcon:Landroid/widget/ImageView;
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 203
    iget-object p1, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->spaceDialogxRightPadding:Landroid/widget/Space;
    if-eqz p1, :L27
  .line 204
    iget-object p1, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->spaceDialogxRightPadding:Landroid/widget/Space;
    invoke-virtual { p1, v1 }, Landroid/widget/Space;->setVisibility(I)V
  :L27
    if-eqz p3, :L30
  .line 208
    iget-object p1, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->imgDialogxMenuIcon:Landroid/widget/ImageView;
    iget-object p2, p0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;->context:Landroid/content/Context;
    invoke-virtual { p2 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p2
    invoke-virtual { p2, v4 }, Landroid/content/res/Resources;->getColor(I)I
    move-result p2
    invoke-static { p2 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object p2
    invoke-virtual { p1, p2 }, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V
    return-object v2
  :L28
  .line 212
    iget-object p1, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->imgDialogxMenuIcon:Landroid/widget/ImageView;
    invoke-virtual { p1, v6 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 213
    iget-object p1, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->spaceDialogxRightPadding:Landroid/widget/Space;
    if-eqz p1, :L30
  .line 214
    iget-object p1, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->spaceDialogxRightPadding:Landroid/widget/Space;
    invoke-virtual { p1, v6 }, Landroid/widget/Space;->setVisibility(I)V
    return-object v2
  :L29
  .line 218
    iget-object p1, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->imgDialogxMenuIcon:Landroid/widget/ImageView;
    invoke-virtual { p1, v6 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 219
    iget-object p1, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->spaceDialogxRightPadding:Landroid/widget/Space;
    if-eqz p1, :L30
  .line 220
    iget-object p1, p2, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter$ViewHolder;->spaceDialogxRightPadding:Landroid/widget/Space;
    invoke-virtual { p1, v6 }, Landroid/widget/Space;->setVisibility(I)V
  :L30
    return-object v2
.end method
