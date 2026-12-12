.class public Lcom/lxj/xpopup/util/XPopupUtils;
.super Ljava/lang/Object;
.source "XPopupUtils.java"

.field private final static HEX_DIGITS_LOWER:[C

.field private final static HEX_DIGITS_UPPER:[C

.field private static preKeyboardHeight:I

.field private static sDecorViewDelta:I

.method static constructor <clinit>()V
  .registers 2
    const/16 v0, 16
  .line 721
    new-array v1, v0, [C
    fill-array-data v1, :L0
    sput-object v1, Lcom/lxj/xpopup/util/XPopupUtils;->HEX_DIGITS_UPPER:[C
  .line 723
    new-array v0, v0, [C
    fill-array-data v0, :L1
    sput-object v0, Lcom/lxj/xpopup/util/XPopupUtils;->HEX_DIGITS_LOWER:[C
    return-void
  :L0
  .array-data 2
    48t 0t
    49t 0t
    50t 0t
    51t 0t
    52t 0t
    53t 0t
    54t 0t
    55t 0t
    56t 0t
    57t 0t
    65t 0t
    66t 0t
    67t 0t
    68t 0t
    69t 0t
    70t 0t
  .end array-data
  :L1
  .array-data 2
    48t 0t
    49t 0t
    50t 0t
    51t 0t
    52t 0t
    53t 0t
    54t 0t
    55t 0t
    56t 0t
    57t 0t
    97t 0t
    98t 0t
    99t 0t
    100t 0t
    101t 0t
    102t 0t
  .end array-data
.end method

.method public constructor <init>()V
  .registers 1
  .line 83
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic access$000()I
  .registers 1
  .line 83
    sget v0, Lcom/lxj/xpopup/util/XPopupUtils;->preKeyboardHeight:I
    return v0
.end method

.method static synthetic access$100(ILcom/lxj/xpopup/core/BasePopupView;)V
  .registers 2
  .line 83
    invoke-static { p0, p1 }, Lcom/lxj/xpopup/util/XPopupUtils;->moveUpToKeyboardInternal(ILcom/lxj/xpopup/core/BasePopupView;)V
    return-void
.end method

.method static synthetic access$200(Landroid/content/Context;Ljava/lang/String;)V
  .registers 2
  .line 83
    invoke-static { p0, p1 }, Lcom/lxj/xpopup/util/XPopupUtils;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method

.method static synthetic access$300(Ljava/io/OutputStream;Ljava/io/InputStream;)Z
  .registers 2
  .line 83
    invoke-static { p0, p1 }, Lcom/lxj/xpopup/util/XPopupUtils;->writeFileFromIS(Ljava/io/OutputStream;Ljava/io/InputStream;)Z
    move-result p0
    return p0
.end method

.method public static applyPopupSize(Landroid/view/ViewGroup;IIIILjava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16,
      16,
      16,
      16,
      16,
      16
    }
    names = {
      "content",
      "maxWidth",
      "maxHeight",
      "popupWidth",
      "popupHeight",
      "afterApplySize"
    }
  .end annotation
  .registers 14
  .line 173
    new-instance v7, Lcom/lxj/xpopup/util/XPopupUtils$$ExternalSyntheticLambda1;
    move-object v0, v7
    move-object v1, p0
    move v2, p1
    move v3, p3
    move v4, p2
    move v5, p4
    move-object v6, p5
    invoke-direct/range { v0 .. v6 }, Lcom/lxj/xpopup/util/XPopupUtils$$ExternalSyntheticLambda1;-><init>(Landroid/view/ViewGroup;IIIILjava/lang/Runnable;)V
    invoke-virtual { p0, v7 }, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public static bytes2HexString([BZ)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16,
      0
    }
    names = {
      "bytes",
      "isUpperCase"
    }
  .end annotation
  .registers 9
  .line 727
    const-string v0, ""
    if-nez p0, :L0
    return-object v0
  :L0
    if-eqz p1, :L1
  .line 728
    sget-object p1, Lcom/lxj/xpopup/util/XPopupUtils;->HEX_DIGITS_UPPER:[C
    goto :L2
  :L1
    sget-object p1, Lcom/lxj/xpopup/util/XPopupUtils;->HEX_DIGITS_LOWER:[C
  :L2
  .line 729
    array-length v1, p0
    if-gtz v1, :L3
    return-object v0
  :L3
    shl-int/lit8 v0, v1, 1
  .line 731
    new-array v0, v0, [C
    const/4 v2, 0
    move v3, v2
  :L4
    if-ge v2, v1, :L5
    add-int/lit8 v4, v3, 1
  .line 733
    aget-byte v5, p0, v2
    shr-int/lit8 v6, v5, 4
    and-int/lit8 v6, v6, 15
    aget-char v6, p1, v6
    aput-char v6, v0, v3
    add-int/lit8 v3, v3, 2
    and-int/lit8 v5, v5, 15
  .line 734
    aget-char v5, p1, v5
    aput-char v5, v0, v4
    add-int/lit8 v2, v2, 1
    goto :L4
  :L5
  .line 736
    new-instance p0, Ljava/lang/String;
    invoke-direct { p0, v0 }, Ljava/lang/String;-><init>([C)V
    return-object p0
.end method

.method public static calculateInSampleSize(Landroid/graphics/BitmapFactory$Options;II)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16,
      16,
      16
    }
    names = {
      "options",
      "maxWidth",
      "maxHeight"
    }
  .end annotation
  .registers 5
  .line 654
    iget v0, p0, Landroid/graphics/BitmapFactory$Options;->outHeight:I
  .line 655
    iget p0, p0, Landroid/graphics/BitmapFactory$Options;->outWidth:I
    const/4 v1, 1
  :L0
    if-gt v0, p2, :L2
    if-le p0, p1, :L1
    goto :L2
  :L1
    return v1
  :L2
    shr-int/lit8 v0, v0, 1
    shr-int/lit8 p0, p0, 1
    shl-int/lit8 v1, v1, 1
    goto :L0
.end method

.method public static context2Activity(Landroid/content/Context;)Landroid/app/Activity;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "ctx"
    }
  .end annotation
  .registers 2
  :L0
  .line 597
    instance-of v0, p0, Landroid/content/ContextWrapper;
    if-eqz v0, :L2
  .line 598
    instance-of v0, p0, Landroid/app/Activity;
    if-eqz v0, :L1
  .line 599
    check-cast p0, Landroid/app/Activity;
    return-object p0
  :L1
  .line 601
    check-cast p0, Landroid/content/ContextWrapper;
    invoke-virtual { p0 }, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;
    move-result-object p0
    goto :L0
  :L2
    const/4 p0, 0
    return-object p0
.end method

.method public static context2Activity(Landroid/view/View;)Landroid/app/Activity;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "view"
    }
  .end annotation
  .registers 1
  .line 607
    invoke-virtual { p0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object p0
    invoke-static { p0 }, Lcom/lxj/xpopup/util/XPopupUtils;->context2Activity(Landroid/content/Context;)Landroid/app/Activity;
    move-result-object p0
    return-object p0
.end method

.method public static createBitmapDrawable(Landroid/content/Context;II)Landroid/graphics/drawable/BitmapDrawable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "context",
      "width",
      "color"
    }
  .end annotation
  .registers 9
    const/high16 v0, 16320
  .line 232
    invoke-static { p0, v0 }, Lcom/lxj/xpopup/util/XPopupUtils;->dp2px(Landroid/content/Context;F)I
    move-result v0
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;
    invoke-static { p1, v0, v1 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object p1
  .line 233
    new-instance v0, Landroid/graphics/Canvas;
    invoke-direct { v0, p1 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
  .line 234
    new-instance v5, Landroid/graphics/Paint;
    invoke-direct { v5 }, Landroid/graphics/Paint;-><init>()V
  .line 235
    invoke-virtual { v5, p2 }, Landroid/graphics/Paint;->setColor(I)V
  .line 236
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result p2
    int-to-float v3, p2
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result p2
    int-to-float v4, p2
    const/4 v1, 0
    const/4 v2, 0
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  .line 237
    new-instance p2, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-direct { p2, p0, p1 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    const/16 p0, 80
  .line 238
    invoke-virtual { p2, p0 }, Landroid/graphics/drawable/BitmapDrawable;->setGravity(I)V
    return-object p2
.end method

.method public static createDrawable(IF)Landroid/graphics/drawable/Drawable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "color",
      "radius"
    }
  .end annotation
  .registers 4
  .line 611
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct { v0 }, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/4 v1, 0
  .line 612
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
  .line 613
    invoke-virtual { v0, p0 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
  .line 614
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    return-object v0
.end method

.method public static createDrawable(IFFFF)Landroid/graphics/drawable/Drawable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "color",
      "tlRadius",
      "trRadius",
      "brRadius",
      "blRadius"
    }
  .end annotation
  .registers 7
  .line 620
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct { v0 }, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/4 v1, 0
  .line 621
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
  .line 622
    invoke-virtual { v0, p0 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    const/16 p0, 8
  .line 623
    new-array p0, p0, [F
    aput p1, p0, v1
    const/4 v1, 1
    aput p1, p0, v1
    const/4 p1, 2
    aput p2, p0, p1
    const/4 p1, 3
    aput p2, p0, p1
    const/4 p1, 4
    aput p3, p0, p1
    const/4 p1, 5
    aput p3, p0, p1
    const/4 p1, 6
    aput p4, p0, p1
    const/4 p1, 7
    aput p4, p0, p1
    invoke-virtual { v0, p0 }, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V
    return-object v0
.end method

.method public static createSelector(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "defaultDrawable",
      "focusDrawable"
    }
  .end annotation
  .registers 4
  .line 243
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;
    invoke-direct { v0 }, Landroid/graphics/drawable/StateListDrawable;-><init>()V
    const v1, 16842908
  .line 244
    filled-new-array { v1 }, [I
    move-result-object v1
    invoke-virtual { v0, v1, p1 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
    const/4 p1, 0
  .line 245
    new-array p1, p1, [I
    invoke-virtual { v0, p1, p0 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
    return-object v0
.end method

.method public static dp2px(Landroid/content/Context;F)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "dipValue"
    }
  .end annotation
  .registers 2
  .line 120
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p0
    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr p1, p0
    const/high16 p0, 16128
    add-float/2addr p1, p0
    float-to-int p0, p1
    return p0
.end method

.method public static findAllEditText(Ljava/util/ArrayList;Landroid/view/ViewGroup;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "list",
      "group"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList<",
      "Landroid/widget/EditText;",
      ">;",
      "Landroid/view/ViewGroup;",
      ")V"
    }
  .end annotation
  .registers 5
    const/4 v0, 0
  :L0
  .line 402
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    if-ge v0, v1, :L3
  .line 403
    invoke-virtual { p1, v0 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 404
    instance-of v2, v1, Landroid/widget/EditText;
    if-eqz v2, :L1
    invoke-virtual { v1 }, Landroid/view/View;->getVisibility()I
    move-result v2
    if-nez v2, :L1
  .line 405
    check-cast v1, Landroid/widget/EditText;
    invoke-virtual { p0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L2
  :L1
  .line 406
    instance-of v2, v1, Landroid/view/ViewGroup;
    if-eqz v2, :L2
  .line 407
    check-cast v1, Landroid/view/ViewGroup;
    invoke-static { p0, v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->findAllEditText(Ljava/util/ArrayList;Landroid/view/ViewGroup;)V
  :L2
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
    return-void
.end method

.method public static getActionBarHeight(Landroid/content/Context;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 3
  .line 153
    invoke-static { p0 }, Lcom/lxj/xpopup/util/XPopupUtils;->context2Activity(Landroid/content/Context;)Landroid/app/Activity;
    move-result-object p0
    const/4 v0, 0
    if-nez p0, :L0
    return v0
  :L0
  .line 155
    instance-of v1, p0, Landroidx/appcompat/app/AppCompatActivity;
    if-eqz v1, :L3
  .line 156
    check-cast p0, Landroidx/appcompat/app/AppCompatActivity;
    invoke-virtual { p0 }, Landroidx/appcompat/app/AppCompatActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;
    move-result-object p0
    if-nez p0, :L1
    goto :L2
  :L1
  .line 157
    invoke-virtual { p0 }, Landroidx/appcompat/app/ActionBar;->getHeight()I
    move-result v0
  :L2
    return v0
  :L3
  .line 159
    invoke-virtual { p0 }, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;
    move-result-object p0
    if-nez p0, :L4
    goto :L5
  :L4
  .line 160
    invoke-virtual { p0 }, Landroid/app/ActionBar;->getHeight()I
    move-result v0
  :L5
    return v0
.end method

.method public static getAppHeight(Landroid/content/Context;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 2
  .line 87
    const-string v0, "window"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/view/WindowManager;
    if-nez p0, :L0
    const/4 p0, -1
    return p0
  :L0
  .line 89
    new-instance v0, Landroid/graphics/Point;
    invoke-direct { v0 }, Landroid/graphics/Point;-><init>()V
  .line 90
    invoke-interface { p0 }, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V
  .line 91
    iget p0, v0, Landroid/graphics/Point;->y:I
    return p0
.end method

.method public static getAppWidth(Landroid/content/Context;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 2
  .line 95
    const-string v0, "window"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/view/WindowManager;
    if-nez p0, :L0
    const/4 p0, -1
    return p0
  :L0
  .line 97
    new-instance v0, Landroid/graphics/Point;
    invoke-direct { v0 }, Landroid/graphics/Point;-><init>()V
  .line 98
    invoke-interface { p0 }, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V
  .line 99
    iget p0, v0, Landroid/graphics/Point;->x:I
    return p0
.end method

.method public static getBitmap(Ljava/io/File;II)Landroid/graphics/Bitmap;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16,
      16,
      16
    }
    names = {
      "file",
      "maxWidth",
      "maxHeight"
    }
  .end annotation
  .registers 5
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 667
    new-instance v0, Landroid/graphics/BitmapFactory$Options;
    invoke-direct { v0 }, Landroid/graphics/BitmapFactory$Options;-><init>()V
    const/4 v1, 1
  .line 668
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
  .line 669
    invoke-virtual { p0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v0 }, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
  .line 670
    invoke-static { v0, p1, p2 }, Lcom/lxj/xpopup/util/XPopupUtils;->calculateInSampleSize(Landroid/graphics/BitmapFactory$Options;II)I
    move-result p1
    iput p1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
    const/4 p1, 0
  .line 671
    iput-boolean p1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
  .line 672
    invoke-virtual { p0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v0 }, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static getDecorViewInvisibleHeight(Landroid/view/Window;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16
    }
    names = {
      "window"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
    if-nez p0, :L0
    return v0
  :L0
  .line 257
    invoke-virtual { p0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v1
    if-nez v1, :L1
    return v0
  :L1
  .line 259
    new-instance v2, Landroid/graphics/Rect;
    invoke-direct { v2 }, Landroid/graphics/Rect;-><init>()V
  .line 260
    invoke-virtual { v1, v2 }, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V
  .line 261
    invoke-virtual { v1 }, Landroid/view/View;->getBottom()I
    move-result v1
    iget v2, v2, Landroid/graphics/Rect;->bottom:I
    sub-int/2addr v1, v2
    invoke-static { v1 }, Ljava/lang/Math;->abs(I)I
    move-result v1
  .line 262
    invoke-static { p0 }, Lcom/lxj/xpopup/util/XPopupUtils;->getNavBarHeight(Landroid/view/Window;)I
    move-result p0
    if-gt v1, p0, :L2
  .line 263
    sput v1, Lcom/lxj/xpopup/util/XPopupUtils;->sDecorViewDelta:I
    return v0
  :L2
  .line 266
    sget p0, Lcom/lxj/xpopup/util/XPopupUtils;->sDecorViewDelta:I
    sub-int/2addr v1, p0
    return v1
.end method

.method public static getImageSize(Ljava/io/File;)[I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "file"
    }
  .end annotation
  .registers 3
    if-nez p0, :L0
    const/4 p0, 0
  .line 676
    filled-new-array { p0, p0 }, [I
    move-result-object p0
    return-object p0
  :L0
  .line 677
    new-instance v0, Landroid/graphics/BitmapFactory$Options;
    invoke-direct { v0 }, Landroid/graphics/BitmapFactory$Options;-><init>()V
    const/4 v1, 1
  .line 678
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
  .line 679
    invoke-virtual { p0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v0 }, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
  .line 680
    iget p0, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I
    iget v0, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I
    filled-new-array { p0, v0 }, [I
    move-result-object p0
    return-object p0
.end method

.method public static getImageType(Ljava/io/File;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16
    }
    names = {
      "file"
    }
  .end annotation
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L45
  .catchall { :L1 .. :L2 } :L44
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L43
  .catchall { :L3 .. :L4 } :L42
  .catch Ljava/io/IOException; { :L4 .. :L5 } :L6
  .catch Ljava/io/IOException; { :L8 .. :L9 } :L43
  .catchall { :L8 .. :L9 } :L42
  .catch Ljava/io/IOException; { :L9 .. :L10 } :L11
  .catch Ljava/io/IOException; { :L13 .. :L14 } :L43
  .catchall { :L13 .. :L14 } :L42
  .catch Ljava/io/IOException; { :L14 .. :L15 } :L16
  .catch Ljava/io/IOException; { :L18 .. :L20 } :L43
  .catchall { :L18 .. :L20 } :L42
  .catch Ljava/io/IOException; { :L20 .. :L21 } :L22
  .catch Ljava/io/IOException; { :L24 .. :L25 } :L43
  .catchall { :L24 .. :L25 } :L42
  .catch Ljava/io/IOException; { :L25 .. :L26 } :L27
  .catch Ljava/io/IOException; { :L29 .. :L31 } :L43
  .catchall { :L29 .. :L31 } :L42
  .catch Ljava/io/IOException; { :L31 .. :L32 } :L33
  .catch Ljava/io/IOException; { :L35 .. :L36 } :L43
  .catchall { :L35 .. :L36 } :L42
  .catch Ljava/io/IOException; { :L36 .. :L37 } :L38
  .catch Ljava/io/IOException; { :L40 .. :L41 } :L50
  .catchall { :L46 .. :L47 } :L44
  .catch Ljava/io/IOException; { :L48 .. :L49 } :L50
  .catch Ljava/io/IOException; { :L53 .. :L54 } :L55
  .registers 5
  .line 684
    const-string v0, ""
    if-nez p0, :L0
    return-object v0
  :L0
    const/4 v1, 0
  :L1
  .line 687
    new-instance v2, Ljava/io/FileInputStream;
    invoke-direct { v2, p0 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
  :L2
    const/16 p0, 12
  :L3
  .line 688
    new-array p0, p0, [B
  .line 689
    invoke-virtual { v2, p0 }, Ljava/io/InputStream;->read([B)I
    move-result v1
    const/4 v3, -1
    if-eq v1, v3, :L40
    const/4 v1, 1
  .line 690
    invoke-static { p0, v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->bytes2HexString([BZ)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object p0
  .line 691
    const-string v1, "FFD8FF"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L8
  .line 692
    const-string p0, "jpg"
  :L4
  .line 712
    invoke-virtual { v2 }, Ljava/io/InputStream;->close()V
  :L5
    goto :L7
  :L6
    move-exception v0
  .line 715
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L7
    return-object p0
  :L8
  .line 693
    const-string v1, "89504E47"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L13
  .line 694
    const-string p0, "png"
  :L9
  .line 712
    invoke-virtual { v2 }, Ljava/io/InputStream;->close()V
  :L10
    goto :L12
  :L11
    move-exception v0
  .line 715
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L12
    return-object p0
  :L13
  .line 695
    const-string v1, "47494638"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L18
  .line 696
    const-string p0, "gif"
  :L14
  .line 712
    invoke-virtual { v2 }, Ljava/io/InputStream;->close()V
  :L15
    goto :L17
  :L16
    move-exception v0
  .line 715
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L17
    return-object p0
  :L18
  .line 697
    const-string v1, "49492A00"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L35
    const-string v1, "4D4D002A"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L19
    goto :L35
  :L19
  .line 699
    const-string v1, "424D"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L24
  .line 700
    const-string p0, "bmp"
  :L20
  .line 712
    invoke-virtual { v2 }, Ljava/io/InputStream;->close()V
  :L21
    goto :L23
  :L22
    move-exception v0
  .line 715
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L23
    return-object p0
  :L24
  .line 701
    const-string v1, "52494646"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L29
    const-string v1, "57454250"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L29
  .line 702
    const-string p0, "webp"
  :L25
  .line 712
    invoke-virtual { v2 }, Ljava/io/InputStream;->close()V
  :L26
    goto :L28
  :L27
    move-exception v0
  .line 715
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L28
    return-object p0
  :L29
  .line 703
    const-string v1, "00000100"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L30
    const-string v1, "00000200"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result p0
    if-eqz p0, :L40
  :L30
  .line 704
    const-string p0, "ico"
  :L31
  .line 712
    invoke-virtual { v2 }, Ljava/io/InputStream;->close()V
  :L32
    goto :L34
  :L33
    move-exception v0
  .line 715
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L34
    return-object p0
  :L35
  .line 698
    const-string p0, "tiff"
  :L36
  .line 712
    invoke-virtual { v2 }, Ljava/io/InputStream;->close()V
  :L37
    goto :L39
  :L38
    move-exception v0
  .line 715
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L39
    return-object p0
  :L40
  .line 712
    invoke-virtual { v2 }, Ljava/io/InputStream;->close()V
  :L41
    goto :L51
  :L42
    move-exception p0
    move-object v1, v2
    goto :L52
  :L43
    move-exception p0
    move-object v1, v2
    goto :L46
  :L44
    move-exception p0
    goto :L52
  :L45
    move-exception p0
  :L46
  .line 708
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L47
    if-eqz v1, :L51
  :L48
  .line 712
    invoke-virtual { v1 }, Ljava/io/InputStream;->close()V
  :L49
    goto :L51
  :L50
    move-exception p0
  .line 715
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L51
    return-object v0
  :L52
    if-eqz v1, :L56
  :L53
  .line 712
    invoke-virtual { v1 }, Ljava/io/InputStream;->close()V
  :L54
    goto :L56
  :L55
    move-exception v0
  .line 715
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L56
  .line 717
    throw p0
.end method

.method public static getNavBarHeight(Landroid/view/Window;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "window"
    }
  .end annotation
  .registers 5
  .line 136
    invoke-static { p0 }, Lcom/lxj/xpopup/util/XPopupUtils;->isNavBarVisible(Landroid/view/Window;)Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
    if-eqz p0, :L3
    const v0, 16908336
  .line 138
    invoke-virtual { p0, v0 }, Landroid/view/Window;->findViewById(I)Landroid/view/View;
    move-result-object p0
    if-nez p0, :L1
    return v1
  :L1
  .line 140
    invoke-virtual { p0 }, Landroid/view/View;->getVisibility()I
    move-result v0
    if-nez v0, :L2
    invoke-virtual { p0 }, Landroid/view/View;->getHeight()I
    move-result v1
  :L2
    return v1
  :L3
  .line 142
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object p0
  .line 143
    const-string v0, "dimen"
    const-string v2, "android"
    const-string v3, "navigation_bar_height"
    invoke-virtual { p0, v3, v0, v2 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    if-eqz v0, :L4
  .line 145
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p0
    return p0
  :L4
    return v1
.end method

.method public static getRotateDegree(Ljava/lang/String;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16
    }
    names = {
      "filePath"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L5
  .registers 3
  :L0
  .line 742
    new-instance v0, Landroid/media/ExifInterface;
    invoke-direct { v0, p0 }, Landroid/media/ExifInterface;-><init>(Ljava/lang/String;)V
  .line 743
    const-string p0, "Orientation"
    const/4 v1, 1
    invoke-virtual { v0, p0, v1 }, Landroid/media/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I
    move-result p0
  :L1
    const/4 v0, 3
    if-eq p0, v0, :L4
    const/4 v0, 6
    if-eq p0, v0, :L3
    const/16 v0, 8
    if-eq p0, v0, :L2
    const/4 p0, 0
    return p0
  :L2
    const/16 p0, 270
    return p0
  :L3
    const/16 p0, 90
    return p0
  :L4
    const/16 p0, 180
    return p0
  :L5
    move-exception p0
  .line 758
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
    const/4 p0, -1
    return p0
.end method

.method public static getScreenHeight(Landroid/content/Context;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 2
  .line 104
    const-string v0, "window"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/view/WindowManager;
    if-nez p0, :L0
    const/4 p0, -1
    return p0
  :L0
  .line 106
    new-instance v0, Landroid/graphics/Point;
    invoke-direct { v0 }, Landroid/graphics/Point;-><init>()V
  .line 107
    invoke-interface { p0 }, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V
  .line 108
    iget p0, v0, Landroid/graphics/Point;->y:I
    return p0
.end method

.method public static getScreenWidth(Landroid/content/Context;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 2
  .line 112
    const-string v0, "window"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/view/WindowManager;
    if-nez p0, :L0
    const/4 p0, -1
    return p0
  :L0
  .line 114
    new-instance v0, Landroid/graphics/Point;
    invoke-direct { v0 }, Landroid/graphics/Point;-><init>()V
  .line 115
    invoke-interface { p0 }, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V
  .line 116
    iget p0, v0, Landroid/graphics/Point;->x:I
    return p0
.end method

.method public static getStatusBarHeight(Landroid/view/Window;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "window"
    }
  .end annotation
  .registers 4
  .line 125
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object p0
  .line 126
    const-string v0, "dimen"
    const-string v1, "android"
    const-string v2, "status_bar_height"
    invoke-virtual { p0, v2, v0, v1 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
  .line 127
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p0
    return p0
.end method

.method public static getViewRect(Landroid/view/View;)Landroid/graphics/Rect;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "view"
    }
  .end annotation
  .registers 2
  .line 775
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
  .line 776
    invoke-virtual { p0, v0 }, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z
    return-object v0
.end method

.method public static hasSetKeyListener(Landroid/view/View;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "view"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L3 } :L4
  .registers 5
    const/4 v0, 0
  :L0
  .line 633
    const-string v1, "android.view.View"
    invoke-static { v1 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v1
  .line 634
    const-string v2, "getListenerInfo"
    new-array v3, v0, [Ljava/lang/Class;
    invoke-virtual { v1, v2, v3 }, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
  .line 635
    invoke-virtual { v1 }, Ljava/lang/reflect/Method;->isAccessible()Z
    move-result v2
    const/4 v3, 1
    if-nez v2, :L1
  .line 636
    invoke-virtual { v1, v3 }, Ljava/lang/reflect/Method;->setAccessible(Z)V
  :L1
  .line 638
    new-array v2, v0, [Ljava/lang/Object;
    invoke-virtual { v1, p0, v2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
  .line 639
    const-string v1, "android.view.View$ListenerInfo"
    invoke-static { v1 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v1
  .line 640
    const-string v2, "mOnKeyListener"
    invoke-virtual { v1, v2 }, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v1
  .line 641
    invoke-virtual { v1 }, Ljava/lang/reflect/Field;->isAccessible()Z
    move-result v2
    if-nez v2, :L2
  .line 642
    invoke-virtual { v1, v3 }, Ljava/lang/reflect/Field;->setAccessible(Z)V
  :L2
  .line 644
    invoke-virtual { v1, p0 }, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
  :L3
    if-eqz p0, :L4
    move v0, v3
  :L4
    return v0
.end method

.method public static isInRect(FFLandroid/graphics/Rect;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "x",
      "y",
      "rect"
    }
  .end annotation
  .registers 4
  .line 250
    iget v0, p2, Landroid/graphics/Rect;->left:I
    int-to-float v0, v0
    cmpl-float v0, p0, v0
    if-ltz v0, :L0
    iget v0, p2, Landroid/graphics/Rect;->right:I
    int-to-float v0, v0
    cmpg-float p0, p0, v0
    if-gtz p0, :L0
    iget p0, p2, Landroid/graphics/Rect;->top:I
    int-to-float p0, p0
    cmpl-float p0, p1, p0
    if-ltz p0, :L0
    iget p0, p2, Landroid/graphics/Rect;->bottom:I
    int-to-float p0, p0
    cmpg-float p0, p1, p0
    if-gtz p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public static isLandscape(Landroid/content/Context;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 2
  .line 781
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object p0
    iget p0, p0, Landroid/content/res/Configuration;->orientation:I
    const/4 v0, 2
    if-ne p0, v0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public static isLayoutRtl(Landroid/content/Context;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 3
  .line 588
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;
    move-result-object p0
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;
    move-result-object p0
  .line 592
    invoke-static { p0 }, Landroid/text/TextUtils;->getLayoutDirectionFromLocale(Ljava/util/Locale;)I
    move-result p0
    const/4 v1, 1
    if-ne p0, v1, :L0
    move v0, v1
  :L0
    return v0
.end method

.method public static isNavBarVisible(Landroid/view/Window;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "window"
    }
  .end annotation
  .catch Landroid/content/res/Resources$NotFoundException; { :L3 .. :L4 } :L6
  .catch Ljava/lang/Exception; { :L8 .. :L9 } :L11
  .registers 9
    const/4 v0, 0
    if-nez p0, :L0
    return v0
  :L0
  .line 363
    invoke-virtual { p0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/view/ViewGroup;
    if-nez v1, :L1
    return v0
  :L1
  .line 365
    invoke-virtual { v1 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v2
    move v3, v0
  :L2
    const/4 v4, 1
    if-ge v3, v2, :L6
  .line 366
    invoke-virtual { v1, v3 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v5
  .line 367
    invoke-virtual { v5 }, Landroid/view/View;->getId()I
    move-result v6
    const/4 v7, -1
    if-eq v6, v7, :L5
  :L3
  .line 370
    invoke-virtual { p0 }, Landroid/view/Window;->getContext()Landroid/content/Context;
    move-result-object v7
    invoke-virtual { v7 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v7
    invoke-virtual { v7, v6 }, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;
    move-result-object v6
  .line 371
    const-string v7, "navigationBarBackground"
    invoke-virtual { v7, v6 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :L5
  .line 372
    invoke-virtual { v5 }, Landroid/view/View;->getVisibility()I
    move-result v5
  :L4
    if-nez v5, :L5
    move v2, v4
    goto :L7
  :L5
    add-int/lit8 v3, v3, 1
    goto :L2
  :L6
    move v2, v0
  :L7
    if-eqz v2, :L13
  .line 385
    invoke-static { }, Lcom/lxj/xpopup/util/FuckRomUtils;->isSamsung()Z
    move-result v2
    if-eqz v2, :L11
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v3, 29
    if-ge v2, v3, :L11
  :L8
  .line 389
    invoke-virtual { p0 }, Landroid/view/Window;->getContext()Landroid/content/Context;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object p0
    const-string v2, "navigationbar_hide_bar_enabled"
    invoke-static { p0, v2 }, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I
    move-result p0
  :L9
    if-nez p0, :L10
    move v0, v4
  :L10
    return v0
  :L11
  .line 394
    invoke-virtual { v1 }, Landroid/view/ViewGroup;->getSystemUiVisibility()I
    move-result p0
    and-int/lit8 p0, p0, 2
    if-nez p0, :L12
    move v0, v4
  :L12
    move v2, v0
  :L13
    return v2
.end method

.method public static isTablet()Z
  .registers 2
  .line 786
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    iget v0, v0, Landroid/content/res/Configuration;->screenLayout:I
    and-int/lit8 v0, v0, 15
    const/4 v1, 3
    if-lt v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method static synthetic lambda$applyPopupSize$1(Landroid/view/ViewGroup;IIIILjava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4112,
      4112,
      4112,
      4112,
      4112,
      4112
    }
    names = {
      "content",
      "maxWidth",
      "popupWidth",
      "maxHeight",
      "popupHeight",
      "afterApplySize"
    }
  .end annotation
  .registers 12
  .line 174
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    if-nez p0, :L0
    return-void
  :L0
    const/4 v1, 0
  .line 176
    invoke-virtual { p0, v1 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    if-nez v1, :L1
    return-void
  :L1
  .line 178
    invoke-virtual { v1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
  .line 180
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getMeasuredWidth()I
    move-result v3
    if-lez p1, :L4
    if-le v3, p1, :L2
  .line 184
    invoke-static { v3, p1 }, Ljava/lang/Math;->min(II)I
    move-result v4
    iput v4, v0, Landroid/view/ViewGroup$LayoutParams;->width:I
  :L2
  .line 185
    iget v4, v2, Landroid/view/ViewGroup$LayoutParams;->width:I
    const/4 v5, -1
    if-ne v4, v5, :L3
  .line 186
    invoke-static { v3, p1 }, Ljava/lang/Math;->min(II)I
    move-result v3
    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 187
    instance-of v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v3, :L3
  .line 188
    move-object v3, v2
    check-cast v3, Landroid/view/ViewGroup$MarginLayoutParams;
  .line 189
    iget v4, v2, Landroid/view/ViewGroup$LayoutParams;->width:I
    iget v5, v3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    sub-int/2addr v4, v5
    iget v3, v3, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I
    sub-int/2addr v4, v3
    iput v4, v2, Landroid/view/ViewGroup$LayoutParams;->width:I
  :L3
    if-lez p2, :L5
  .line 193
    invoke-static { p2, p1 }, Ljava/lang/Math;->min(II)I
    move-result v3
    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 194
    invoke-static { p2, p1 }, Ljava/lang/Math;->min(II)I
    move-result p1
    iput p1, v2, Landroid/view/ViewGroup$LayoutParams;->width:I
    goto :L5
  :L4
    if-lez p2, :L5
  .line 197
    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 198
    iput p2, v2, Landroid/view/ViewGroup$LayoutParams;->width:I
  :L5
    if-lez p3, :L7
  .line 202
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getMeasuredHeight()I
    move-result p1
    if-le p1, p3, :L6
  .line 203
    invoke-static { p1, p3 }, Ljava/lang/Math;->min(II)I
    move-result p1
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
  :L6
    if-lez p4, :L8
  .line 205
    invoke-static { p4, p3 }, Ljava/lang/Math;->min(II)I
    move-result p1
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 206
    invoke-static { p4, p3 }, Ljava/lang/Math;->min(II)I
    move-result p1
    iput p1, v2, Landroid/view/ViewGroup$LayoutParams;->height:I
    goto :L8
  :L7
    if-lez p4, :L8
  .line 209
    iput p4, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 210
    iput p4, v2, Landroid/view/ViewGroup$LayoutParams;->height:I
  :L8
  .line 216
    invoke-virtual { v1, v2 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 217
    invoke-virtual { p0, v0 }, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 218
    new-instance p1, Lcom/lxj/xpopup/util/XPopupUtils$$ExternalSyntheticLambda0;
    invoke-direct { p1, p5 }, Lcom/lxj/xpopup/util/XPopupUtils$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual { p0, p1 }, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method static synthetic lambda$null$0(Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4112
    }
    names = {
      "afterApplySize"
    }
  .end annotation
  .registers 1
    if-eqz p0, :L0
  .line 220
    invoke-interface { p0 }, Ljava/lang/Runnable;->run()V
  :L0
    return-void
.end method

.method public static moveDown(Lcom/lxj/xpopup/core/BasePopupView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "pv"
    }
  .end annotation
  .registers 3
  .line 349
    instance-of v0, p0, Lcom/lxj/xpopup/core/PositionPopupView;
    if-nez v0, :L2
    instance-of v0, p0, Lcom/lxj/xpopup/core/AttachPopupView;
    if-nez v0, :L2
    instance-of v0, p0, Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    if-eqz v0, :L0
    goto :L2
  :L0
  .line 351
    instance-of v0, p0, Lcom/lxj/xpopup/impl/FullScreenPopupView;
    if-eqz v0, :L1
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->hasTransientState()Z
    move-result v0
    if-eqz v0, :L1
    return-void
  :L1
  .line 355
    invoke-virtual { p0 }, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object p0
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object p0
    new-instance v0, Landroid/view/animation/LinearInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/LinearInterpolator;-><init>()V
  .line 356
    invoke-virtual { p0, v0 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object p0
    const-wide/16 v0, 100
  .line 357
    invoke-virtual { p0, v0, v1 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/view/ViewPropertyAnimator;->start()V
  :L2
    return-void
.end method

.method public static moveUpToKeyboard(ILcom/lxj/xpopup/core/BasePopupView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16,
      16
    }
    names = {
      "keyboardHeight",
      "pv"
    }
  .end annotation
  .registers 2
  .line 274
    sput p0, Lcom/lxj/xpopup/util/XPopupUtils;->preKeyboardHeight:I
  .line 275
    new-instance p0, Lcom/lxj/xpopup/util/XPopupUtils$1;
    invoke-direct { p0, p1 }, Lcom/lxj/xpopup/util/XPopupUtils$1;-><init>(Lcom/lxj/xpopup/core/BasePopupView;)V
    invoke-virtual { p1, p0 }, Lcom/lxj/xpopup/core/BasePopupView;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method private static moveUpToKeyboardInternal(ILcom/lxj/xpopup/core/BasePopupView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "keyboardHeight",
      "pv"
    }
  .end annotation
  .registers 9
  .line 284
    iget-object v0, p1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-eqz v0, :L14
    iget-object v0, p1, Lcom/lxj/xpopup/core/BasePopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->isMoveUpToKeyboard:Ljava/lang/Boolean;
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    if-nez v0, :L0
    goto/16 :L14
  :L0
  .line 286
    instance-of v0, p1, Lcom/lxj/xpopup/core/PositionPopupView;
    if-nez v0, :L14
    instance-of v0, p1, Lcom/lxj/xpopup/core/AttachPopupView;
    if-nez v0, :L14
    instance-of v0, p1, Lcom/lxj/xpopup/core/BubbleAttachPopupView;
    if-eqz v0, :L1
    goto/16 :L14
  :L1
  .line 290
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 291
    invoke-static { v0, p1 }, Lcom/lxj/xpopup/util/XPopupUtils;->findAllEditText(Ljava/util/ArrayList;Landroid/view/ViewGroup;)V
  .line 293
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L3
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/widget/EditText;
  .line 294
    invoke-virtual { v1 }, Landroid/widget/EditText;->isFocused()Z
    move-result v2
    if-eqz v2, :L2
    goto :L4
  :L3
    const/4 v1, 0
  :L4
  .line 301
    invoke-virtual { p1 }, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v0
  .line 302
    invoke-virtual { p1 }, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getWidth()I
    move-result v2
  .line 303
    invoke-virtual { p1 }, Lcom/lxj/xpopup/core/BasePopupView;->getPopupImplView()Landroid/view/View;
    move-result-object v3
    if-eqz v3, :L5
  .line 304
    invoke-virtual { p1 }, Lcom/lxj/xpopup/core/BasePopupView;->getPopupImplView()Landroid/view/View;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v3
    invoke-static { v0, v3 }, Ljava/lang/Math;->min(II)I
    move-result v0
  .line 305
    invoke-virtual { p1 }, Lcom/lxj/xpopup/core/BasePopupView;->getPopupImplView()Landroid/view/View;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
  :L5
  .line 308
    invoke-virtual { p1 }, Lcom/lxj/xpopup/core/BasePopupView;->getMeasuredHeight()I
    move-result v2
    const/4 v3, 2
    const/4 v4, 0
    if-eqz v1, :L6
  .line 312
    new-array v5, v3, [I
  .line 313
    invoke-virtual { v1, v5 }, Landroid/widget/EditText;->getLocationInWindow([I)V
    const/4 v6, 1
  .line 314
    aget v5, v5, v6
  .line 315
    invoke-virtual { v1 }, Landroid/widget/EditText;->getMeasuredHeight()I
    move-result v6
    add-int/2addr v5, v6
    goto :L7
  :L6
    move v5, v4
  :L7
  .line 318
    instance-of v6, p1, Lcom/lxj/xpopup/impl/FullScreenPopupView;
    if-nez v6, :L12
    instance-of v6, p1, Lcom/lxj/xpopup/core/DrawerPopupView;
    if-eqz v6, :L8
    goto :L12
  :L8
  .line 324
    instance-of v6, p1, Lcom/lxj/xpopup/core/CenterPopupView;
    if-eqz v6, :L9
    add-int/2addr v0, v2
  .line 325
    div-int/2addr v0, v3
    add-int/2addr v0, p0
    sub-int/2addr v0, v2
  .line 330
    invoke-static { v4, v0 }, Ljava/lang/Math;->max(II)I
    move-result p0
    goto :L13
  :L9
  .line 331
    instance-of v0, p1, Lcom/lxj/xpopup/core/BottomPopupView;
    if-eqz v0, :L10
    goto :L13
  :L10
  .line 333
    instance-of v0, p1, Lcom/lxj/xpopup/impl/PartShadowPopupView;
    if-eqz v0, :L11
    add-int/2addr v5, p0
    sub-int/2addr v5, v2
    int-to-float p0, v5
  .line 335
    invoke-virtual { p1 }, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getTranslationY()F
    move-result v0
    sub-float/2addr p0, v0
    float-to-int p0, p0
    if-eqz v1, :L11
    if-lez p0, :L11
    goto :L13
  :L11
    move p0, v4
    goto :L13
  :L12
    add-int/2addr v5, p0
    sub-int/2addr v5, v2
    int-to-float p0, v5
  .line 320
    invoke-virtual { p1 }, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getTranslationY()F
    move-result v0
    sub-float/2addr p0, v0
    float-to-int p0, p0
    if-eqz v1, :L11
    if-lez p0, :L11
  :L13
  .line 341
    invoke-virtual { p1 }, Lcom/lxj/xpopup/core/BasePopupView;->getPopupContentView()Landroid/view/View;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    neg-int p0, p0
    int-to-float p0, p0
    invoke-virtual { p1, p0 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object p0
    const/16 p1, 180
    int-to-long v0, p1
  .line 342
    invoke-virtual { p0, v0, v1 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object p0
    new-instance p1, Landroidx/interpolator/view/animation/LinearOutSlowInInterpolator;
    invoke-direct { p1 }, Landroidx/interpolator/view/animation/LinearOutSlowInInterpolator;-><init>()V
  .line 343
    invoke-virtual { p0, p1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object p0
  .line 344
    invoke-virtual { p0 }, Landroid/view/ViewPropertyAnimator;->start()V
  :L14
    return-void
.end method

.method public static renderScriptBlur(Landroid/content/Context;Landroid/graphics/Bitmap;FZ)Landroid/graphics/Bitmap;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      16,
      16,
      16
    }
    names = {
      "context",
      "src",
      "radius",
      "recycle"
    }
  .end annotation
  .catchall { :L1 .. :L2 } :L6
  .catchall { :L2 .. :L3 } :L5
  .registers 6
    const/4 v0, 1
    if-eqz p3, :L0
    goto :L1
  :L0
  .line 521
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;
    move-result-object p3
    invoke-virtual { p1, p3, v0 }, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;
    move-result-object p1
  :L1
  .line 523
    invoke-static { p0 }, Landroid/renderscript/RenderScript;->create(Landroid/content/Context;)Landroid/renderscript/RenderScript;
    move-result-object p0
  :L2
  .line 524
    new-instance p3, Landroid/renderscript/RenderScript$RSMessageHandler;
    invoke-direct { p3 }, Landroid/renderscript/RenderScript$RSMessageHandler;-><init>()V
    invoke-virtual { p0, p3 }, Landroid/renderscript/RenderScript;->setMessageHandler(Landroid/renderscript/RenderScript$RSMessageHandler;)V
  .line 525
    sget-object p3, Landroid/renderscript/Allocation$MipmapControl;->MIPMAP_NONE:Landroid/renderscript/Allocation$MipmapControl;
    invoke-static { p0, p1, p3, v0 }, Landroid/renderscript/Allocation;->createFromBitmap(Landroid/renderscript/RenderScript;Landroid/graphics/Bitmap;Landroid/renderscript/Allocation$MipmapControl;I)Landroid/renderscript/Allocation;
    move-result-object p3
  .line 529
    invoke-virtual { p3 }, Landroid/renderscript/Allocation;->getType()Landroid/renderscript/Type;
    move-result-object v0
    invoke-static { p0, v0 }, Landroid/renderscript/Allocation;->createTyped(Landroid/renderscript/RenderScript;Landroid/renderscript/Type;)Landroid/renderscript/Allocation;
    move-result-object v0
  .line 530
    invoke-static { p0 }, Landroid/renderscript/Element;->U8_4(Landroid/renderscript/RenderScript;)Landroid/renderscript/Element;
    move-result-object v1
    invoke-static { p0, v1 }, Landroid/renderscript/ScriptIntrinsicBlur;->create(Landroid/renderscript/RenderScript;Landroid/renderscript/Element;)Landroid/renderscript/ScriptIntrinsicBlur;
    move-result-object v1
  .line 531
    invoke-virtual { v1, p3 }, Landroid/renderscript/ScriptIntrinsicBlur;->setInput(Landroid/renderscript/Allocation;)V
  .line 532
    invoke-virtual { v1, p2 }, Landroid/renderscript/ScriptIntrinsicBlur;->setRadius(F)V
  .line 533
    invoke-virtual { v1, v0 }, Landroid/renderscript/ScriptIntrinsicBlur;->forEach(Landroid/renderscript/Allocation;)V
  .line 534
    invoke-virtual { v0, p1 }, Landroid/renderscript/Allocation;->copyTo(Landroid/graphics/Bitmap;)V
  :L3
    if-eqz p0, :L4
  .line 537
    invoke-virtual { p0 }, Landroid/renderscript/RenderScript;->destroy()V
  :L4
    return-object p1
  :L5
    move-exception p1
    goto :L7
  :L6
    move-exception p1
    const/4 p0, 0
  :L7
    if-eqz p0, :L8
    invoke-virtual { p0 }, Landroid/renderscript/RenderScript;->destroy()V
  :L8
  .line 539
    throw p1
.end method

.method public static rotate(Landroid/graphics/Bitmap;IFF)Landroid/graphics/Bitmap;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16,
      16,
      16,
      16
    }
    names = {
      "src",
      "degrees",
      "px",
      "py"
    }
  .end annotation
  .registers 11
    if-nez p1, :L0
    return-object p0
  :L0
  .line 768
    new-instance v5, Landroid/graphics/Matrix;
    invoke-direct { v5 }, Landroid/graphics/Matrix;-><init>()V
    int-to-float p1, p1
  .line 769
    invoke-virtual { v5, p1, p2, p3 }, Landroid/graphics/Matrix;->setRotate(FFF)V
  .line 770
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v3
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v4
    const/4 v6, 1
    const/4 v1, 0
    const/4 v2, 0
    move-object v0, p0
    invoke-static/range { v0 .. v6 }, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static saveBmpToAlbum(Landroid/content/Context;Lcom/lxj/xpopup/interfaces/XPopupImageLoader;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16,
      16,
      16
    }
    names = {
      "context",
      "imageLoader",
      "uri"
    }
  .end annotation
  .registers 5
  .line 413
    invoke-static { }, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;
    move-result-object v0
  .line 414
    new-instance v1, Lcom/lxj/xpopup/util/XPopupUtils$2;
    invoke-direct { v1, p1, p0, p2 }, Lcom/lxj/xpopup/util/XPopupUtils$2;-><init>(Lcom/lxj/xpopup/interfaces/XPopupImageLoader;Landroid/content/Context;Ljava/lang/Object;)V
    invoke-interface { v0, v1 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    return-void
.end method

.method public static setCursorDrawableColor(Landroid/widget/EditText;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "et",
      "color"
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public static setVisible(Landroid/view/View;Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "view",
      "isVisible"
    }
  .end annotation
  .registers 2
    if-eqz p0, :L2
    if-eqz p1, :L0
    const/4 p1, 0
    goto :L1
  :L0
    const/16 p1, 8
  :L1
  .line 793
    invoke-virtual { p0, p1 }, Landroid/view/View;->setVisibility(I)V
  :L2
    return-void
.end method

.method public static setWidthHeight(Landroid/view/View;II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "target",
      "width",
      "height"
    }
  .end annotation
  .registers 4
    if-gtz p1, :L0
    if-gtz p2, :L0
    return-void
  :L0
  .line 165
    invoke-virtual { p0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    if-lez p1, :L1
  .line 166
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I
  :L1
    if-lez p2, :L2
  .line 167
    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
  :L2
  .line 168
    invoke-virtual { p0, v0 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method private static showToast(Landroid/content/Context;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16,
      16
    }
    names = {
      "context",
      "text"
    }
  .end annotation
  .registers 4
  .line 475
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
  .line 476
    new-instance v1, Lcom/lxj/xpopup/util/XPopupUtils$3;
    invoke-direct { v1, p0, p1 }, Lcom/lxj/xpopup/util/XPopupUtils$3;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public static view2Bitmap(Landroid/view/View;)Landroid/graphics/Bitmap;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16
    }
    names = {
      "view"
    }
  .end annotation
  .registers 3
    const/4 v0, -1
    const/4 v1, 1
  .line 544
    invoke-static { p0, v0, v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->view2Bitmap(Landroid/view/View;II)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static view2Bitmap(Landroid/view/View;II)Landroid/graphics/Bitmap;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16,
      0,
      0
    }
    names = {
      "view",
      "clipHeight",
      "scale"
    }
  .end annotation
  .registers 9
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 555
    invoke-virtual { p0 }, Landroid/view/View;->isDrawingCacheEnabled()Z
    move-result v0
  .line 556
    invoke-virtual { p0 }, Landroid/view/View;->willNotCacheDrawing()Z
    move-result v1
    const/4 v2, 1
  .line 557
    invoke-virtual { p0, v2 }, Landroid/view/View;->setDrawingCacheEnabled(Z)V
    const/4 v3, 0
  .line 558
    invoke-virtual { p0, v3 }, Landroid/view/View;->setWillNotCacheDrawing(Z)V
  .line 559
    invoke-virtual { p0 }, Landroid/view/View;->getDrawingCache()Landroid/graphics/Bitmap;
    move-result-object v4
    if-nez v4, :L6
  .line 562
    invoke-static { v3, v3 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v4
  .line 563
    invoke-static { v3, v3 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v5
  .line 562
    invoke-virtual { p0, v4, v5 }, Landroid/view/View;->measure(II)V
  .line 564
    invoke-virtual { p0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v4
    invoke-virtual { p0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v5
    invoke-virtual { p0, v3, v3, v4, v5 }, Landroid/view/View;->layout(IIII)V
  .line 565
    invoke-virtual { p0 }, Landroid/view/View;->buildDrawingCache()V
  .line 566
    invoke-virtual { p0 }, Landroid/view/View;->getDrawingCache()Landroid/graphics/Bitmap;
    move-result-object v4
    if-eqz v4, :L3
  .line 568
    invoke-virtual { v4 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v5
    if-lez p1, :L1
    goto :L2
  :L1
    invoke-virtual { v4 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result p1
  :L2
    invoke-static { v4, v3, v3, v5, p1 }, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;
    move-result-object p1
    goto :L9
  :L3
  .line 570
    invoke-virtual { p0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v3
    if-lez p1, :L4
    goto :L5
  :L4
    invoke-virtual { p0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result p1
  :L5
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { v3, p1, v4 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object p1
  .line 571
    new-instance v3, Landroid/graphics/Canvas;
    invoke-direct { v3, p1 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
  .line 572
    invoke-virtual { p0, v3 }, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V
    goto :L9
  :L6
  .line 575
    invoke-virtual { v4 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v5
    if-lez p1, :L7
    goto :L8
  :L7
    invoke-virtual { v4 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result p1
  :L8
    invoke-static { v4, v3, v3, v5, p1 }, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;
    move-result-object p1
  :L9
  .line 577
    invoke-virtual { p0 }, Landroid/view/View;->destroyDrawingCache()V
  .line 578
    invoke-virtual { p0, v1 }, Landroid/view/View;->setWillNotCacheDrawing(Z)V
  .line 579
    invoke-virtual { p0, v0 }, Landroid/view/View;->setDrawingCacheEnabled(Z)V
  .line 580
    invoke-virtual { p0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v0
    div-int/2addr v0, p2
    invoke-virtual { p0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result p0
    div-int/2addr p0, p2
    invoke-static { p1, v0, p0, v2 }, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;
    move-result-object p0
  .line 581
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result p2
    if-nez p2, :L10
    if-eq p1, p0, :L10
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->recycle()V
  :L10
    return-object p0
.end method

.method private static writeFileFromIS(Ljava/io/OutputStream;Ljava/io/InputStream;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16,
      16
    }
    names = {
      "fos",
      "is"
    }
  .end annotation
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L15
  .catchall { :L0 .. :L1 } :L14
  .catch Ljava/io/IOException; { :L2 .. :L4 } :L13
  .catchall { :L2 .. :L4 } :L12
  .catch Ljava/io/IOException; { :L5 .. :L6 } :L7
  .catch Ljava/io/IOException; { :L8 .. :L9 } :L10
  .catchall { :L16 .. :L17 } :L14
  .catch Ljava/io/IOException; { :L17 .. :L18 } :L19
  .catch Ljava/io/IOException; { :L21 .. :L22 } :L23
  .catch Ljava/io/IOException; { :L25 .. :L26 } :L27
  .catch Ljava/io/IOException; { :L29 .. :L30 } :L31
  .registers 7
    const/4 v0, 0
    const/4 v1, 0
  :L0
  .line 489
    new-instance v2, Ljava/io/BufferedOutputStream;
    invoke-direct { v2, p0 }, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
  :L1
    const/16 p0, 8192
  :L2
  .line 490
    new-array v1, p0, [B
  :L3
  .line 492
    invoke-virtual { p1, v1, v0, p0 }, Ljava/io/InputStream;->read([BII)I
    move-result v3
    const/4 v4, -1
    if-eq v3, v4, :L5
  .line 493
    invoke-virtual { v2, v1, v0, v3 }, Ljava/io/OutputStream;->write([BII)V
  :L4
    goto :L3
  :L5
  .line 501
    invoke-virtual { p1 }, Ljava/io/InputStream;->close()V
  :L6
    goto :L8
  :L7
    move-exception p0
  .line 503
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L8
  .line 507
    invoke-virtual { v2 }, Ljava/io/OutputStream;->close()V
  :L9
    goto :L11
  :L10
    move-exception p0
  .line 510
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L11
    const/4 p0, 1
    return p0
  :L12
    move-exception p0
    move-object v1, v2
    goto :L25
  :L13
    move-exception p0
    move-object v1, v2
    goto :L16
  :L14
    move-exception p0
    goto :L25
  :L15
    move-exception p0
  :L16
  .line 497
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L17
  .line 501
    invoke-virtual { p1 }, Ljava/io/InputStream;->close()V
  :L18
    goto :L20
  :L19
    move-exception p0
  .line 503
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L20
    if-eqz v1, :L24
  :L21
  .line 507
    invoke-virtual { v1 }, Ljava/io/OutputStream;->close()V
  :L22
    goto :L24
  :L23
    move-exception p0
  .line 510
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L24
    return v0
  :L25
  .line 501
    invoke-virtual { p1 }, Ljava/io/InputStream;->close()V
  :L26
    goto :L28
  :L27
    move-exception p1
  .line 503
    invoke-virtual { p1 }, Ljava/io/IOException;->printStackTrace()V
  :L28
    if-eqz v1, :L32
  :L29
  .line 507
    invoke-virtual { v1 }, Ljava/io/OutputStream;->close()V
  :L30
    goto :L32
  :L31
    move-exception p1
  .line 510
    invoke-virtual { p1 }, Ljava/io/IOException;->printStackTrace()V
  :L32
  .line 512
    throw p0
.end method
