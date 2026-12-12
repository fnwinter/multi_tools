.class public Lcom/blankj/utilcode/util/ShadowUtils$Config;
.super Ljava/lang/Object;
.source "ShadowUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/blankj/utilcode/util/ShadowUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Config"
.end annotation

.field private final static SHADOW_COLOR_DEFAULT:I = 1140850688

.field private final static SHADOW_SIZE:I

.field private isCircle:Z

.field private mShadowColorNormal:I

.field private mShadowColorPressed:I

.field private mShadowMaxSizeNormal:F

.field private mShadowMaxSizePressed:F

.field private mShadowRadius:F

.field private mShadowSizeNormal:F

.field private mShadowSizePressed:F

.method static constructor <clinit>()V
  .registers 1
    const/high16 v0, 16640
  .line 61
    invoke-static { v0 }, Lcom/blankj/utilcode/util/UtilsBridge;->dp2px(F)I
    move-result v0
    sput v0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->SHADOW_SIZE:I
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 72
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/high16 v0, -16512
  .line 63
    iput v0, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowRadius:F
  .line 64
    iput v0, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowSizeNormal:F
  .line 65
    iput v0, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowSizePressed:F
  .line 66
    iput v0, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowMaxSizeNormal:F
  .line 67
    iput v0, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowMaxSizePressed:F
    const/high16 v0, 17408
  .line 68
    iput v0, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowColorNormal:I
  .line 69
    iput v0, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowColorPressed:I
    const/4 v0, 0
  .line 70
    iput-boolean v0, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->isCircle:Z
    return-void
.end method

.method private getShadowMaxSizeNormal()F
  .registers 3
  .line 161
    iget v0, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowMaxSizeNormal:F
    const/high16 v1, -16512
    cmpl-float v0, v0, v1
    if-nez v0, :L0
  .line 162
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ShadowUtils$Config;->getShadowSizeNormal()F
    move-result v0
    iput v0, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowMaxSizeNormal:F
  :L0
  .line 164
    iget v0, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowMaxSizeNormal:F
    return v0
.end method

.method private getShadowMaxSizePressed()F
  .registers 3
  .line 168
    iget v0, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowMaxSizePressed:F
    const/high16 v1, -16512
    cmpl-float v0, v0, v1
    if-nez v0, :L0
  .line 169
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ShadowUtils$Config;->getShadowSizePressed()F
    move-result v0
    iput v0, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowMaxSizePressed:F
  :L0
  .line 171
    iget v0, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowMaxSizePressed:F
    return v0
.end method

.method private getShadowRadius()F
  .registers 3
  .line 140
    iget v0, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowRadius:F
    const/4 v1, 0
    cmpg-float v0, v0, v1
    if-gez v0, :L0
  .line 141
    iput v1, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowRadius:F
  :L0
  .line 143
    iget v0, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowRadius:F
    return v0
.end method

.method private getShadowSizeNormal()F
  .registers 3
  .line 147
    iget v0, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowSizeNormal:F
    const/high16 v1, -16512
    cmpl-float v0, v0, v1
    if-nez v0, :L0
  .line 148
    sget v0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->SHADOW_SIZE:I
    int-to-float v0, v0
    iput v0, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowSizeNormal:F
  :L0
  .line 150
    iget v0, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowSizeNormal:F
    return v0
.end method

.method private getShadowSizePressed()F
  .registers 3
  .line 154
    iget v0, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowSizePressed:F
    const/high16 v1, -16512
    cmpl-float v0, v0, v1
    if-nez v0, :L0
  .line 155
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ShadowUtils$Config;->getShadowSizeNormal()F
    move-result v0
    iput v0, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowSizePressed:F
  :L0
  .line 157
    iget v0, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowSizePressed:F
    return v0
.end method

.method apply(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
  .registers 12
    if-nez p1, :L0
  .line 123
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;
    const/4 v0, 0
    invoke-direct { p1, v0 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
  :L0
  .line 125
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;
    invoke-direct { v0 }, Landroid/graphics/drawable/StateListDrawable;-><init>()V
    const v1, 16842919
  .line 126
    filled-new-array { v1 }, [I
    move-result-object v8
    new-instance v9, Lcom/blankj/utilcode/util/ShadowUtils$ShadowDrawable;
  .line 128
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ShadowUtils$Config;->getShadowRadius()F
    move-result v3
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ShadowUtils$Config;->getShadowSizeNormal()F
    move-result v4
  .line 129
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ShadowUtils$Config;->getShadowMaxSizeNormal()F
    move-result v5
    iget v6, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowColorPressed:I
    iget-boolean v7, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->isCircle:Z
    move-object v1, v9
    move-object v2, p1
    invoke-direct/range { v1 .. v7 }, Lcom/blankj/utilcode/util/ShadowUtils$ShadowDrawable;-><init>(Landroid/graphics/drawable/Drawable;FFFIZ)V
  .line 126
    invoke-virtual { v0, v8, v9 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  .line 131
    sget-object v8, Landroid/util/StateSet;->WILD_CARD:[I
    new-instance v9, Lcom/blankj/utilcode/util/ShadowUtils$ShadowDrawable;
  .line 133
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ShadowUtils$Config;->getShadowRadius()F
    move-result v3
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ShadowUtils$Config;->getShadowSizePressed()F
    move-result v4
  .line 134
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ShadowUtils$Config;->getShadowMaxSizePressed()F
    move-result v5
    iget v6, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowColorNormal:I
    iget-boolean v7, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->isCircle:Z
    move-object v1, v9
    invoke-direct/range { v1 .. v7 }, Lcom/blankj/utilcode/util/ShadowUtils$ShadowDrawable;-><init>(Landroid/graphics/drawable/Drawable;FFFIZ)V
  .line 131
    invoke-virtual { v0, v8, v9 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
    return-object v0
.end method

.method public setCircle()Lcom/blankj/utilcode/util/ShadowUtils$Config;
  .registers 3
    const/4 v0, 1
  .line 84
    iput-boolean v0, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->isCircle:Z
  .line 85
    iget v0, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowRadius:F
    const/high16 v1, -16512
    cmpl-float v0, v0, v1
    if-nez v0, :L0
    return-object p0
  :L0
  .line 86
    new-instance v0, Ljava/lang/IllegalArgumentException;
    const-string v1, "Set circle needn't set radius."
    invoke-direct { v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public setShadowColor(I)Lcom/blankj/utilcode/util/ShadowUtils$Config;
  .registers 2
  .line 112
    invoke-virtual { p0, p1, p1 }, Lcom/blankj/utilcode/util/ShadowUtils$Config;->setShadowColor(II)Lcom/blankj/utilcode/util/ShadowUtils$Config;
    move-result-object p1
    return-object p1
.end method

.method public setShadowColor(II)Lcom/blankj/utilcode/util/ShadowUtils$Config;
  .registers 3
  .line 116
    iput p1, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowColorNormal:I
  .line 117
    iput p2, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowColorPressed:I
    return-object p0
.end method

.method public setShadowMaxSize(I)Lcom/blankj/utilcode/util/ShadowUtils$Config;
  .registers 2
  .line 102
    invoke-virtual { p0, p1, p1 }, Lcom/blankj/utilcode/util/ShadowUtils$Config;->setShadowMaxSize(II)Lcom/blankj/utilcode/util/ShadowUtils$Config;
    move-result-object p1
    return-object p1
.end method

.method public setShadowMaxSize(II)Lcom/blankj/utilcode/util/ShadowUtils$Config;
  .registers 3
    int-to-float p1, p1
  .line 106
    iput p1, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowMaxSizeNormal:F
    int-to-float p1, p2
  .line 107
    iput p1, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowMaxSizePressed:F
    return-object p0
.end method

.method public setShadowRadius(F)Lcom/blankj/utilcode/util/ShadowUtils$Config;
  .registers 3
  .line 76
    iput p1, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowRadius:F
  .line 77
    iget-boolean p1, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->isCircle:Z
    if-nez p1, :L0
    return-object p0
  :L0
  .line 78
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Set circle needn't set radius."
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setShadowSize(I)Lcom/blankj/utilcode/util/ShadowUtils$Config;
  .registers 2
  .line 92
    invoke-virtual { p0, p1, p1 }, Lcom/blankj/utilcode/util/ShadowUtils$Config;->setShadowSize(II)Lcom/blankj/utilcode/util/ShadowUtils$Config;
    move-result-object p1
    return-object p1
.end method

.method public setShadowSize(II)Lcom/blankj/utilcode/util/ShadowUtils$Config;
  .registers 3
    int-to-float p1, p1
  .line 96
    iput p1, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowSizeNormal:F
    int-to-float p1, p2
  .line 97
    iput p1, p0, Lcom/blankj/utilcode/util/ShadowUtils$Config;->mShadowSizePressed:F
    return-object p0
.end method
