.class public Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;
.super Ljava/lang/Object;
.source "BottomNavigationItem.java"

.field private inActiveIconAvailable:Z

.field private mActiveColor:I

.field private mActiveColorCode:Ljava/lang/String;

.field private mActiveColorResource:I

.field private mBadgeItem:Lcom/ashokvarma/bottomnavigation/BadgeItem;

.field private mIcon:Landroid/graphics/drawable/Drawable;

.field private mIconResource:I

.field private mInActiveColor:I

.field private mInActiveColorCode:Ljava/lang/String;

.field private mInActiveColorResource:I

.field private mInactiveIcon:Landroid/graphics/drawable/Drawable;

.field private mInactiveIconResource:I

.field private mTitle:Ljava/lang/String;

.field private mTitleResource:I

.method public constructor <init>(II)V
  .registers 4
  .line 76
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 30
    iput-boolean v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->inActiveIconAvailable:Z
  .line 77
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mIconResource:I
  .line 78
    iput p2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mTitleResource:I
    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
  .registers 4
  .line 49
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 30
    iput-boolean v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->inActiveIconAvailable:Z
  .line 50
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mIconResource:I
  .line 51
    iput-object p2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mTitle:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(Landroid/graphics/drawable/Drawable;I)V
  .registers 4
  .line 67
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 30
    iput-boolean v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->inActiveIconAvailable:Z
  .line 68
    iput-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mIcon:Landroid/graphics/drawable/Drawable;
  .line 69
    iput p2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mTitleResource:I
    return-void
.end method

.method public constructor <init>(Landroid/graphics/drawable/Drawable;Ljava/lang/String;)V
  .registers 4
  .line 58
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 30
    iput-boolean v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->inActiveIconAvailable:Z
  .line 59
    iput-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mIcon:Landroid/graphics/drawable/Drawable;
  .line 60
    iput-object p2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mTitle:Ljava/lang/String;
    return-void
.end method

.method getActiveColor(Landroid/content/Context;)I
  .registers 3
  .line 234
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mActiveColorResource:I
    if-eqz v0, :L0
  .line 235
    invoke-static { p1, v0 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result p1
    return p1
  :L0
  .line 236
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mActiveColorCode:Ljava/lang/String;
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p1
    if-nez p1, :L1
  .line 237
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mActiveColorCode:Ljava/lang/String;
    invoke-static { p1 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result p1
    return p1
  :L1
  .line 238
    iget p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mActiveColor:I
    if-eqz p1, :L2
    return p1
  :L2
    const/4 p1, 0
    return p1
.end method

.method getBadgeItem()Lcom/ashokvarma/bottomnavigation/BadgeItem;
  .registers 2
  .line 265
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mBadgeItem:Lcom/ashokvarma/bottomnavigation/BadgeItem;
    return-object v0
.end method

.method getIcon(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
  .registers 3
  .line 191
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mIconResource:I
    if-eqz v0, :L0
  .line 192
    invoke-static { p1, v0 }, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    return-object p1
  :L0
  .line 194
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mIcon:Landroid/graphics/drawable/Drawable;
    return-object p1
.end method

.method getInActiveColor(Landroid/content/Context;)I
  .registers 3
  .line 250
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mInActiveColorResource:I
    if-eqz v0, :L0
  .line 251
    invoke-static { p1, v0 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result p1
    return p1
  :L0
  .line 252
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mInActiveColorCode:Ljava/lang/String;
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p1
    if-nez p1, :L1
  .line 253
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mInActiveColorCode:Ljava/lang/String;
    invoke-static { p1 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result p1
    return p1
  :L1
  .line 254
    iget p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mInActiveColor:I
    if-eqz p1, :L2
    return p1
  :L2
    const/4 p1, 0
    return p1
.end method

.method getInactiveIcon(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
  .registers 3
  .line 215
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mInactiveIconResource:I
    if-eqz v0, :L0
  .line 216
    invoke-static { p1, v0 }, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    return-object p1
  :L0
  .line 218
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mInactiveIcon:Landroid/graphics/drawable/Drawable;
    return-object p1
.end method

.method getTitle(Landroid/content/Context;)Ljava/lang/String;
  .registers 3
  .line 203
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mTitleResource:I
    if-eqz v0, :L0
  .line 204
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L0
  .line 206
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mTitle:Ljava/lang/String;
    return-object p1
.end method

.method isInActiveIconAvailable()Z
  .registers 2
  .line 226
    iget-boolean v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->inActiveIconAvailable:Z
    return v0
.end method

.method public setActiveColor(I)Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;
  .registers 2
  .line 133
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mActiveColor:I
    return-object p0
.end method

.method public setActiveColor(Ljava/lang/String;)Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;
  .registers 2
  .line 124
    iput-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mActiveColorCode:Ljava/lang/String;
    return-object p0
.end method

.method public setActiveColorResource(I)Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;
  .registers 2
  .line 115
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mActiveColorResource:I
    return-object p0
.end method

.method public setBadgeItem(Lcom/ashokvarma/bottomnavigation/ShapeBadgeItem;)Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;
  .registers 2
  .line 169
    iput-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mBadgeItem:Lcom/ashokvarma/bottomnavigation/BadgeItem;
    return-object p0
.end method

.method public setBadgeItem(Lcom/ashokvarma/bottomnavigation/TextBadgeItem;)Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;
  .registers 2
  .line 178
    iput-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mBadgeItem:Lcom/ashokvarma/bottomnavigation/BadgeItem;
    return-object p0
.end method

.method public setInActiveColor(I)Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;
  .registers 2
  .line 160
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mInActiveColor:I
    return-object p0
.end method

.method public setInActiveColor(Ljava/lang/String;)Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;
  .registers 2
  .line 151
    iput-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mInActiveColorCode:Ljava/lang/String;
    return-object p0
.end method

.method public setInActiveColorResource(I)Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;
  .registers 2
  .line 142
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mInActiveColorResource:I
    return-object p0
.end method

.method public setInactiveIcon(Landroid/graphics/drawable/Drawable;)Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;
  .registers 2
    if-eqz p1, :L0
  .line 90
    iput-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mInactiveIcon:Landroid/graphics/drawable/Drawable;
    const/4 p1, 1
  .line 91
    iput-boolean p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->inActiveIconAvailable:Z
  :L0
    return-object p0
.end method

.method public setInactiveIconResource(I)Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;
  .registers 2
  .line 104
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->mInactiveIconResource:I
    const/4 p1, 1
  .line 105
    iput-boolean p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;->inActiveIconAvailable:Z
    return-object p0
.end method
