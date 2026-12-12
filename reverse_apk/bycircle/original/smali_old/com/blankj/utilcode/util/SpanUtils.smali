.class public final Lcom/blankj/utilcode/util/SpanUtils;
.super Ljava/lang/Object;
.source "SpanUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;,
    Lcom/blankj/utilcode/util/SpanUtils$ShadowSpan;,
    Lcom/blankj/utilcode/util/SpanUtils$ShaderSpan;,
    Lcom/blankj/utilcode/util/SpanUtils$CustomDynamicDrawableSpan;,
    Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;,
    Lcom/blankj/utilcode/util/SpanUtils$CustomTypefaceSpan;,
    Lcom/blankj/utilcode/util/SpanUtils$CustomBulletSpan;,
    Lcom/blankj/utilcode/util/SpanUtils$CustomQuoteSpan;,
    Lcom/blankj/utilcode/util/SpanUtils$SpaceSpan;,
    Lcom/blankj/utilcode/util/SpanUtils$CustomLineHeightSpan;,
    Lcom/blankj/utilcode/util/SpanUtils$VerticalAlignSpan;,
    Lcom/blankj/utilcode/util/SpanUtils$Align;
  }
.end annotation

.field public final static ALIGN_BASELINE:I = 1

.field public final static ALIGN_BOTTOM:I = 0

.field public final static ALIGN_CENTER:I = 2

.field public final static ALIGN_TOP:I = 3

.field private final static COLOR_DEFAULT:I = -16777217

.field private final static LINE_SEPARATOR:Ljava/lang/String;

.field private alignImage:I

.field private alignLine:I

.field private alignment:Landroid/text/Layout$Alignment;

.field private backgroundColor:I

.field private blurRadius:F

.field private bulletColor:I

.field private bulletGapWidth:I

.field private bulletRadius:I

.field private clickSpan:Landroid/text/style/ClickableSpan;

.field private first:I

.field private flag:I

.field private fontFamily:Ljava/lang/String;

.field private fontSize:I

.field private foregroundColor:I

.field private imageBitmap:Landroid/graphics/Bitmap;

.field private imageDrawable:Landroid/graphics/drawable/Drawable;

.field private imageResourceId:I

.field private imageUri:Landroid/net/Uri;

.field private isBold:Z

.field private isBoldItalic:Z

.field private isCreated:Z

.field private isItalic:Z

.field private isStrikethrough:Z

.field private isSubscript:Z

.field private isSuperscript:Z

.field private isUnderline:Z

.field private lineHeight:I

.field private mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;

.field private mText:Ljava/lang/CharSequence;

.field private mTextView:Landroid/widget/TextView;

.field private mType:I

.field private final mTypeCharSequence:I

.field private final mTypeImage:I

.field private final mTypeSpace:I

.field private proportion:F

.field private quoteColor:I

.field private quoteGapWidth:I

.field private rest:I

.field private shader:Landroid/graphics/Shader;

.field private shadowColor:I

.field private shadowDx:F

.field private shadowDy:F

.field private shadowRadius:F

.field private spaceColor:I

.field private spaceSize:I

.field private spans:[Ljava/lang/Object;

.field private stripeWidth:I

.field private style:Landroid/graphics/BlurMaskFilter$Blur;

.field private typeface:Landroid/graphics/Typeface;

.field private url:Ljava/lang/String;

.field private verticalAlign:I

.field private xProportion:F

.method static constructor <clinit>()V
  .registers 1
  .line 87
    const-string v0, "line.separator"
    invoke-static { v0 }, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/blankj/utilcode/util/SpanUtils;->LINE_SEPARATOR:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>()V
  .registers 3
  .line 155
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 146
    iput v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->mTypeCharSequence:I
    const/4 v0, 1
  .line 147
    iput v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->mTypeImage:I
    const/4 v0, 2
  .line 148
    iput v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->mTypeSpace:I
  .line 156
    new-instance v0, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;-><init>(Lcom/blankj/utilcode/util/SpanUtils$1;)V
    iput-object v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
  .line 157
    const-string v0, ""
    iput-object v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->mText:Ljava/lang/CharSequence;
    const/4 v0, -1
  .line 158
    iput v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->mType:I
  .line 159
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/SpanUtils;->setDefault()V
    return-void
.end method

.method private constructor <init>(Landroid/widget/TextView;)V
  .registers 2
  .line 151
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/SpanUtils;-><init>()V
  .line 152
    iput-object p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->mTextView:Landroid/widget/TextView;
    return-void
.end method

.method private apply(I)V
  .registers 2
  .line 821
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/SpanUtils;->applyLast()V
  .line 822
    iput p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->mType:I
    return-void
.end method

.method private applyLast()V
  .registers 3
  .line 844
    iget-boolean v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->isCreated:Z
    if-eqz v0, :L0
    return-void
  :L0
  .line 847
    iget v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->mType:I
    if-nez v0, :L1
  .line 848
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/SpanUtils;->updateCharCharSequence()V
    goto :L3
  :L1
    const/4 v1, 1
    if-ne v0, v1, :L2
  .line 850
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/SpanUtils;->updateImage()V
    goto :L3
  :L2
    const/4 v1, 2
    if-ne v0, v1, :L3
  .line 852
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/SpanUtils;->updateSpace()V
  :L3
  .line 854
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/SpanUtils;->setDefault()V
    return-void
.end method

.method private setDefault()V
  .registers 4
    const/16 v0, 33
  .line 163
    iput v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    const v0, -16777217
  .line 164
    iput v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->foregroundColor:I
  .line 165
    iput v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->backgroundColor:I
    const/4 v1, -1
  .line 166
    iput v1, p0, Lcom/blankj/utilcode/util/SpanUtils;->lineHeight:I
  .line 167
    iput v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->quoteColor:I
  .line 168
    iput v1, p0, Lcom/blankj/utilcode/util/SpanUtils;->first:I
  .line 169
    iput v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->bulletColor:I
  .line 170
    iput v1, p0, Lcom/blankj/utilcode/util/SpanUtils;->fontSize:I
    const/high16 v0, -16512
  .line 171
    iput v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->proportion:F
  .line 172
    iput v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->xProportion:F
    const/4 v2, 0
  .line 173
    iput-boolean v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->isStrikethrough:Z
  .line 174
    iput-boolean v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->isUnderline:Z
  .line 175
    iput-boolean v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->isSuperscript:Z
  .line 176
    iput-boolean v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->isSubscript:Z
  .line 177
    iput-boolean v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->isBold:Z
  .line 178
    iput-boolean v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->isItalic:Z
  .line 179
    iput-boolean v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->isBoldItalic:Z
    const/4 v2, 0
  .line 180
    iput-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->fontFamily:Ljava/lang/String;
  .line 181
    iput-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->typeface:Landroid/graphics/Typeface;
  .line 182
    iput-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->alignment:Landroid/text/Layout$Alignment;
  .line 183
    iput v1, p0, Lcom/blankj/utilcode/util/SpanUtils;->verticalAlign:I
  .line 184
    iput-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->clickSpan:Landroid/text/style/ClickableSpan;
  .line 185
    iput-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->url:Ljava/lang/String;
  .line 186
    iput v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->blurRadius:F
  .line 187
    iput-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->shader:Landroid/graphics/Shader;
  .line 188
    iput v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->shadowRadius:F
  .line 189
    iput-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->spans:[Ljava/lang/Object;
  .line 191
    iput-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->imageBitmap:Landroid/graphics/Bitmap;
  .line 192
    iput-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->imageDrawable:Landroid/graphics/drawable/Drawable;
  .line 193
    iput-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->imageUri:Landroid/net/Uri;
  .line 194
    iput v1, p0, Lcom/blankj/utilcode/util/SpanUtils;->imageResourceId:I
  .line 196
    iput v1, p0, Lcom/blankj/utilcode/util/SpanUtils;->spaceSize:I
    return-void
.end method

.method private setMovementMethodIfNeed()V
  .registers 3
  .line 572
    iget-object v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->mTextView:Landroid/widget/TextView;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/widget/TextView;->getMovementMethod()Landroid/text/method/MovementMethod;
    move-result-object v0
    if-nez v0, :L0
  .line 573
    iget-object v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->mTextView:Landroid/widget/TextView;
    invoke-static { }, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V
  :L0
    return-void
.end method

.method private updateCharCharSequence()V
  .registers 13
  .line 858
    iget-object v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->mText:Ljava/lang/CharSequence;
    invoke-interface { v0 }, Ljava/lang/CharSequence;->length()I
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 859
    iget-object v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->length()I
    move-result v0
    const/4 v1, 0
    const/4 v2, 2
    const/4 v3, -1
    if-nez v0, :L1
  .line 860
    iget v4, p0, Lcom/blankj/utilcode/util/SpanUtils;->lineHeight:I
    if-eq v4, v3, :L1
  .line 861
    iget-object v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    invoke-static { v2 }, Ljava/lang/Character;->toString(C)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v0, v4 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
    move-result-object v0
    const-string v4, "\n"
  .line 862
    invoke-virtual { v0, v4 }, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
    move-result-object v0
    new-instance v4, Landroid/text/style/AbsoluteSizeSpan;
    invoke-direct { v4, v1 }, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V
    const/16 v5, 33
  .line 863
    invoke-virtual { v0, v4, v1, v2, v5 }, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
    move v0, v2
  :L1
  .line 866
    iget-object v4, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    iget-object v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->mText:Ljava/lang/CharSequence;
    invoke-virtual { v4, v5 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;
  .line 867
    iget-object v4, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    invoke-virtual { v4 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->length()I
    move-result v4
  .line 868
    iget v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->verticalAlign:I
    if-eq v5, v3, :L2
  .line 869
    iget-object v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v6, Lcom/blankj/utilcode/util/SpanUtils$VerticalAlignSpan;
    iget v7, p0, Lcom/blankj/utilcode/util/SpanUtils;->verticalAlign:I
    invoke-direct { v6, v7 }, Lcom/blankj/utilcode/util/SpanUtils$VerticalAlignSpan;-><init>(I)V
    iget v7, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v5, v6, v0, v4, v7 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L2
  .line 871
    iget v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->foregroundColor:I
    const v6, -16777217
    if-eq v5, v6, :L3
  .line 872
    iget-object v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v7, Landroid/text/style/ForegroundColorSpan;
    iget v8, p0, Lcom/blankj/utilcode/util/SpanUtils;->foregroundColor:I
    invoke-direct { v7, v8 }, Landroid/text/style/ForegroundColorSpan;-><init>(I)V
    iget v8, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v5, v7, v0, v4, v8 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L3
  .line 874
    iget v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->backgroundColor:I
    if-eq v5, v6, :L4
  .line 875
    iget-object v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v7, Landroid/text/style/BackgroundColorSpan;
    iget v8, p0, Lcom/blankj/utilcode/util/SpanUtils;->backgroundColor:I
    invoke-direct { v7, v8 }, Landroid/text/style/BackgroundColorSpan;-><init>(I)V
    iget v8, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v5, v7, v0, v4, v8 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L4
  .line 877
    iget v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->first:I
    if-eq v5, v3, :L5
  .line 878
    iget-object v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v7, Landroid/text/style/LeadingMarginSpan$Standard;
    iget v8, p0, Lcom/blankj/utilcode/util/SpanUtils;->first:I
    iget v9, p0, Lcom/blankj/utilcode/util/SpanUtils;->rest:I
    invoke-direct { v7, v8, v9 }, Landroid/text/style/LeadingMarginSpan$Standard;-><init>(II)V
    iget v8, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v5, v7, v0, v4, v8 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L5
  .line 880
    iget v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->quoteColor:I
    const/4 v7, 0
    if-eq v5, v6, :L6
  .line 881
    iget-object v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v8, Lcom/blankj/utilcode/util/SpanUtils$CustomQuoteSpan;
    iget v9, p0, Lcom/blankj/utilcode/util/SpanUtils;->quoteColor:I
    iget v10, p0, Lcom/blankj/utilcode/util/SpanUtils;->stripeWidth:I
    iget v11, p0, Lcom/blankj/utilcode/util/SpanUtils;->quoteGapWidth:I
    invoke-direct { v8, v9, v10, v11, v7 }, Lcom/blankj/utilcode/util/SpanUtils$CustomQuoteSpan;-><init>(IIILcom/blankj/utilcode/util/SpanUtils$1;)V
    iget v9, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v5, v8, v0, v4, v9 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L6
  .line 888
    iget v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->bulletColor:I
    if-eq v5, v6, :L7
  .line 889
    iget-object v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v6, Lcom/blankj/utilcode/util/SpanUtils$CustomBulletSpan;
    iget v8, p0, Lcom/blankj/utilcode/util/SpanUtils;->bulletColor:I
    iget v9, p0, Lcom/blankj/utilcode/util/SpanUtils;->bulletRadius:I
    iget v10, p0, Lcom/blankj/utilcode/util/SpanUtils;->bulletGapWidth:I
    invoke-direct { v6, v8, v9, v10, v7 }, Lcom/blankj/utilcode/util/SpanUtils$CustomBulletSpan;-><init>(IIILcom/blankj/utilcode/util/SpanUtils$1;)V
    iget v8, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v5, v6, v0, v4, v8 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L7
  .line 896
    iget v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->fontSize:I
    if-eq v5, v3, :L8
  .line 897
    iget-object v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v6, Landroid/text/style/AbsoluteSizeSpan;
    iget v8, p0, Lcom/blankj/utilcode/util/SpanUtils;->fontSize:I
    invoke-direct { v6, v8, v1 }, Landroid/text/style/AbsoluteSizeSpan;-><init>(IZ)V
    iget v8, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v5, v6, v0, v4, v8 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L8
  .line 899
    iget v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->proportion:F
    const/high16 v6, -16512
    cmpl-float v5, v5, v6
    if-eqz v5, :L9
  .line 900
    iget-object v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v8, Landroid/text/style/RelativeSizeSpan;
    iget v9, p0, Lcom/blankj/utilcode/util/SpanUtils;->proportion:F
    invoke-direct { v8, v9 }, Landroid/text/style/RelativeSizeSpan;-><init>(F)V
    iget v9, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v5, v8, v0, v4, v9 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L9
  .line 902
    iget v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->xProportion:F
    cmpl-float v5, v5, v6
    if-eqz v5, :L10
  .line 903
    iget-object v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v8, Landroid/text/style/ScaleXSpan;
    iget v9, p0, Lcom/blankj/utilcode/util/SpanUtils;->xProportion:F
    invoke-direct { v8, v9 }, Landroid/text/style/ScaleXSpan;-><init>(F)V
    iget v9, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v5, v8, v0, v4, v9 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L10
  .line 905
    iget v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->lineHeight:I
    if-eq v5, v3, :L11
  .line 906
    iget-object v3, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v5, Lcom/blankj/utilcode/util/SpanUtils$CustomLineHeightSpan;
    iget v8, p0, Lcom/blankj/utilcode/util/SpanUtils;->lineHeight:I
    iget v9, p0, Lcom/blankj/utilcode/util/SpanUtils;->alignLine:I
    invoke-direct { v5, v8, v9 }, Lcom/blankj/utilcode/util/SpanUtils$CustomLineHeightSpan;-><init>(II)V
    iget v8, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v3, v5, v0, v4, v8 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L11
  .line 908
    iget-boolean v3, p0, Lcom/blankj/utilcode/util/SpanUtils;->isStrikethrough:Z
    if-eqz v3, :L12
  .line 909
    iget-object v3, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v5, Landroid/text/style/StrikethroughSpan;
    invoke-direct { v5 }, Landroid/text/style/StrikethroughSpan;-><init>()V
    iget v8, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v3, v5, v0, v4, v8 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L12
  .line 911
    iget-boolean v3, p0, Lcom/blankj/utilcode/util/SpanUtils;->isUnderline:Z
    if-eqz v3, :L13
  .line 912
    iget-object v3, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v5, Landroid/text/style/UnderlineSpan;
    invoke-direct { v5 }, Landroid/text/style/UnderlineSpan;-><init>()V
    iget v8, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v3, v5, v0, v4, v8 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L13
  .line 914
    iget-boolean v3, p0, Lcom/blankj/utilcode/util/SpanUtils;->isSuperscript:Z
    if-eqz v3, :L14
  .line 915
    iget-object v3, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v5, Landroid/text/style/SuperscriptSpan;
    invoke-direct { v5 }, Landroid/text/style/SuperscriptSpan;-><init>()V
    iget v8, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v3, v5, v0, v4, v8 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L14
  .line 917
    iget-boolean v3, p0, Lcom/blankj/utilcode/util/SpanUtils;->isSubscript:Z
    if-eqz v3, :L15
  .line 918
    iget-object v3, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v5, Landroid/text/style/SubscriptSpan;
    invoke-direct { v5 }, Landroid/text/style/SubscriptSpan;-><init>()V
    iget v8, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v3, v5, v0, v4, v8 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L15
  .line 920
    iget-boolean v3, p0, Lcom/blankj/utilcode/util/SpanUtils;->isBold:Z
    if-eqz v3, :L16
  .line 921
    iget-object v3, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v5, Landroid/text/style/StyleSpan;
    const/4 v8, 1
    invoke-direct { v5, v8 }, Landroid/text/style/StyleSpan;-><init>(I)V
    iget v8, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v3, v5, v0, v4, v8 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L16
  .line 923
    iget-boolean v3, p0, Lcom/blankj/utilcode/util/SpanUtils;->isItalic:Z
    if-eqz v3, :L17
  .line 924
    iget-object v3, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v5, Landroid/text/style/StyleSpan;
    invoke-direct { v5, v2 }, Landroid/text/style/StyleSpan;-><init>(I)V
    iget v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v3, v5, v0, v4, v2 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L17
  .line 926
    iget-boolean v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->isBoldItalic:Z
    if-eqz v2, :L18
  .line 927
    iget-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v3, Landroid/text/style/StyleSpan;
    const/4 v5, 3
    invoke-direct { v3, v5 }, Landroid/text/style/StyleSpan;-><init>(I)V
    iget v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v2, v3, v0, v4, v5 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L18
  .line 929
    iget-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->fontFamily:Ljava/lang/String;
    if-eqz v2, :L19
  .line 930
    iget-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v3, Landroid/text/style/TypefaceSpan;
    iget-object v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->fontFamily:Ljava/lang/String;
    invoke-direct { v3, v5 }, Landroid/text/style/TypefaceSpan;-><init>(Ljava/lang/String;)V
    iget v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v2, v3, v0, v4, v5 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L19
  .line 932
    iget-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->typeface:Landroid/graphics/Typeface;
    if-eqz v2, :L20
  .line 933
    iget-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v3, Lcom/blankj/utilcode/util/SpanUtils$CustomTypefaceSpan;
    iget-object v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->typeface:Landroid/graphics/Typeface;
    invoke-direct { v3, v5, v7 }, Lcom/blankj/utilcode/util/SpanUtils$CustomTypefaceSpan;-><init>(Landroid/graphics/Typeface;Lcom/blankj/utilcode/util/SpanUtils$1;)V
    iget v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v2, v3, v0, v4, v5 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L20
  .line 935
    iget-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->alignment:Landroid/text/Layout$Alignment;
    if-eqz v2, :L21
  .line 936
    iget-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v3, Landroid/text/style/AlignmentSpan$Standard;
    iget-object v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->alignment:Landroid/text/Layout$Alignment;
    invoke-direct { v3, v5 }, Landroid/text/style/AlignmentSpan$Standard;-><init>(Landroid/text/Layout$Alignment;)V
    iget v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v2, v3, v0, v4, v5 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L21
  .line 938
    iget-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->clickSpan:Landroid/text/style/ClickableSpan;
    if-eqz v2, :L22
  .line 939
    iget-object v3, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    iget v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v3, v2, v0, v4, v5 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L22
  .line 941
    iget-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->url:Ljava/lang/String;
    if-eqz v2, :L23
  .line 942
    iget-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v3, Landroid/text/style/URLSpan;
    iget-object v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->url:Ljava/lang/String;
    invoke-direct { v3, v5 }, Landroid/text/style/URLSpan;-><init>(Ljava/lang/String;)V
    iget v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v2, v3, v0, v4, v5 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L23
  .line 944
    iget v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->blurRadius:F
    cmpl-float v2, v2, v6
    if-eqz v2, :L24
  .line 945
    iget-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v3, Landroid/text/style/MaskFilterSpan;
    new-instance v5, Landroid/graphics/BlurMaskFilter;
    iget v8, p0, Lcom/blankj/utilcode/util/SpanUtils;->blurRadius:F
    iget-object v9, p0, Lcom/blankj/utilcode/util/SpanUtils;->style:Landroid/graphics/BlurMaskFilter$Blur;
    invoke-direct { v5, v8, v9 }, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V
    invoke-direct { v3, v5 }, Landroid/text/style/MaskFilterSpan;-><init>(Landroid/graphics/MaskFilter;)V
    iget v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v2, v3, v0, v4, v5 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L24
  .line 952
    iget-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->shader:Landroid/graphics/Shader;
    if-eqz v2, :L25
  .line 953
    iget-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v3, Lcom/blankj/utilcode/util/SpanUtils$ShaderSpan;
    iget-object v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->shader:Landroid/graphics/Shader;
    invoke-direct { v3, v5, v7 }, Lcom/blankj/utilcode/util/SpanUtils$ShaderSpan;-><init>(Landroid/graphics/Shader;Lcom/blankj/utilcode/util/SpanUtils$1;)V
    iget v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v2, v3, v0, v4, v5 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L25
  .line 955
    iget v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->shadowRadius:F
    cmpl-float v2, v2, v6
    if-eqz v2, :L26
  .line 956
    iget-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v3, Lcom/blankj/utilcode/util/SpanUtils$ShadowSpan;
    iget v6, p0, Lcom/blankj/utilcode/util/SpanUtils;->shadowRadius:F
    iget v7, p0, Lcom/blankj/utilcode/util/SpanUtils;->shadowDx:F
    iget v8, p0, Lcom/blankj/utilcode/util/SpanUtils;->shadowDy:F
    iget v9, p0, Lcom/blankj/utilcode/util/SpanUtils;->shadowColor:I
    const/4 v10, 0
    move-object v5, v3
    invoke-direct/range { v5 .. v10 }, Lcom/blankj/utilcode/util/SpanUtils$ShadowSpan;-><init>(FFFILcom/blankj/utilcode/util/SpanUtils$1;)V
    iget v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v2, v3, v0, v4, v5 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L26
  .line 963
    iget-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->spans:[Ljava/lang/Object;
    if-eqz v2, :L28
  .line 964
    array-length v3, v2
  :L27
    if-ge v1, v3, :L28
    aget-object v5, v2, v1
  .line 965
    iget-object v6, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    iget v7, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v6, v5, v0, v4, v7 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
    add-int/lit8 v1, v1, 1
    goto :L27
  :L28
    return-void
.end method

.method private updateImage()V
  .registers 8
  .line 971
    iget-object v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->length()I
    move-result v0
  .line 972
    const-string v1, "<img>"
    iput-object v1, p0, Lcom/blankj/utilcode/util/SpanUtils;->mText:Ljava/lang/CharSequence;
  .line 973
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/SpanUtils;->updateCharCharSequence()V
  .line 974
    iget-object v1, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    invoke-virtual { v1 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->length()I
    move-result v1
  .line 975
    iget-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->imageBitmap:Landroid/graphics/Bitmap;
    const/4 v3, 0
    if-eqz v2, :L0
  .line 976
    iget-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v4, Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;
    iget-object v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->imageBitmap:Landroid/graphics/Bitmap;
    iget v6, p0, Lcom/blankj/utilcode/util/SpanUtils;->alignImage:I
    invoke-direct { v4, v5, v6, v3 }, Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;-><init>(Landroid/graphics/Bitmap;ILcom/blankj/utilcode/util/SpanUtils$1;)V
    iget v3, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v2, v4, v0, v1, v3 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
    goto :L3
  :L0
  .line 977
    iget-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->imageDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v2, :L1
  .line 978
    iget-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v4, Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;
    iget-object v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->imageDrawable:Landroid/graphics/drawable/Drawable;
    iget v6, p0, Lcom/blankj/utilcode/util/SpanUtils;->alignImage:I
    invoke-direct { v4, v5, v6, v3 }, Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;-><init>(Landroid/graphics/drawable/Drawable;ILcom/blankj/utilcode/util/SpanUtils$1;)V
    iget v3, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v2, v4, v0, v1, v3 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
    goto :L3
  :L1
  .line 979
    iget-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->imageUri:Landroid/net/Uri;
    if-eqz v2, :L2
  .line 980
    iget-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v4, Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;
    iget-object v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->imageUri:Landroid/net/Uri;
    iget v6, p0, Lcom/blankj/utilcode/util/SpanUtils;->alignImage:I
    invoke-direct { v4, v5, v6, v3 }, Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;-><init>(Landroid/net/Uri;ILcom/blankj/utilcode/util/SpanUtils$1;)V
    iget v3, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v2, v4, v0, v1, v3 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
    goto :L3
  :L2
  .line 981
    iget v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->imageResourceId:I
    const/4 v4, -1
    if-eq v2, v4, :L3
  .line 982
    iget-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v4, Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;
    iget v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->imageResourceId:I
    iget v6, p0, Lcom/blankj/utilcode/util/SpanUtils;->alignImage:I
    invoke-direct { v4, v5, v6, v3 }, Lcom/blankj/utilcode/util/SpanUtils$CustomImageSpan;-><init>(IILcom/blankj/utilcode/util/SpanUtils$1;)V
    iget v3, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v2, v4, v0, v1, v3 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
  :L3
    return-void
.end method

.method private updateSpace()V
  .registers 8
  .line 987
    iget-object v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->length()I
    move-result v0
  .line 988
    const-string v1, "< >"
    iput-object v1, p0, Lcom/blankj/utilcode/util/SpanUtils;->mText:Ljava/lang/CharSequence;
  .line 989
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/SpanUtils;->updateCharCharSequence()V
  .line 990
    iget-object v1, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    invoke-virtual { v1 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->length()I
    move-result v1
  .line 991
    iget-object v2, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    new-instance v3, Lcom/blankj/utilcode/util/SpanUtils$SpaceSpan;
    iget v4, p0, Lcom/blankj/utilcode/util/SpanUtils;->spaceSize:I
    iget v5, p0, Lcom/blankj/utilcode/util/SpanUtils;->spaceColor:I
    const/4 v6, 0
    invoke-direct { v3, v4, v5, v6 }, Lcom/blankj/utilcode/util/SpanUtils$SpaceSpan;-><init>(IILcom/blankj/utilcode/util/SpanUtils$1;)V
    iget v4, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    invoke-virtual { v2, v3, v0, v1, v4 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V
    return-void
.end method

.method public static with(Landroid/widget/TextView;)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 2
  .line 90
    new-instance v0, Lcom/blankj/utilcode/util/SpanUtils;
    invoke-direct { v0, p0 }, Lcom/blankj/utilcode/util/SpanUtils;-><init>(Landroid/widget/TextView;)V
    return-object v0
.end method

.method public append(Ljava/lang/CharSequence;)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 3
    const/4 v0, 0
  .line 649
    invoke-direct { p0, v0 }, Lcom/blankj/utilcode/util/SpanUtils;->apply(I)V
  .line 650
    iput-object p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->mText:Ljava/lang/CharSequence;
    return-object p0
.end method

.method public appendImage(I)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 3
    const/4 v0, 0
  .line 773
    invoke-virtual { p0, p1, v0 }, Lcom/blankj/utilcode/util/SpanUtils;->appendImage(II)Lcom/blankj/utilcode/util/SpanUtils;
    move-result-object p1
    return-object p1
.end method

.method public appendImage(II)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 4
    const/4 v0, 1
  .line 790
    invoke-direct { p0, v0 }, Lcom/blankj/utilcode/util/SpanUtils;->apply(I)V
  .line 791
    iput p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->imageResourceId:I
  .line 792
    iput p2, p0, Lcom/blankj/utilcode/util/SpanUtils;->alignImage:I
    return-object p0
.end method

.method public appendImage(Landroid/graphics/Bitmap;)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 3
    const/4 v0, 0
  .line 683
    invoke-virtual { p0, p1, v0 }, Lcom/blankj/utilcode/util/SpanUtils;->appendImage(Landroid/graphics/Bitmap;I)Lcom/blankj/utilcode/util/SpanUtils;
    move-result-object p1
    return-object p1
.end method

.method public appendImage(Landroid/graphics/Bitmap;I)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 4
    const/4 v0, 1
  .line 700
    invoke-direct { p0, v0 }, Lcom/blankj/utilcode/util/SpanUtils;->apply(I)V
  .line 701
    iput-object p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->imageBitmap:Landroid/graphics/Bitmap;
  .line 702
    iput p2, p0, Lcom/blankj/utilcode/util/SpanUtils;->alignImage:I
    return-object p0
.end method

.method public appendImage(Landroid/graphics/drawable/Drawable;)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 3
    const/4 v0, 0
  .line 713
    invoke-virtual { p0, p1, v0 }, Lcom/blankj/utilcode/util/SpanUtils;->appendImage(Landroid/graphics/drawable/Drawable;I)Lcom/blankj/utilcode/util/SpanUtils;
    move-result-object p1
    return-object p1
.end method

.method public appendImage(Landroid/graphics/drawable/Drawable;I)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 4
    const/4 v0, 1
  .line 730
    invoke-direct { p0, v0 }, Lcom/blankj/utilcode/util/SpanUtils;->apply(I)V
  .line 731
    iput-object p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->imageDrawable:Landroid/graphics/drawable/Drawable;
  .line 732
    iput p2, p0, Lcom/blankj/utilcode/util/SpanUtils;->alignImage:I
    return-object p0
.end method

.method public appendImage(Landroid/net/Uri;)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 3
    const/4 v0, 0
  .line 743
    invoke-virtual { p0, p1, v0 }, Lcom/blankj/utilcode/util/SpanUtils;->appendImage(Landroid/net/Uri;I)Lcom/blankj/utilcode/util/SpanUtils;
    move-result-object p1
    return-object p1
.end method

.method public appendImage(Landroid/net/Uri;I)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 4
    const/4 v0, 1
  .line 760
    invoke-direct { p0, v0 }, Lcom/blankj/utilcode/util/SpanUtils;->apply(I)V
  .line 761
    iput-object p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->imageUri:Landroid/net/Uri;
  .line 762
    iput p2, p0, Lcom/blankj/utilcode/util/SpanUtils;->alignImage:I
    return-object p0
.end method

.method public appendLine()Lcom/blankj/utilcode/util/SpanUtils;
  .registers 2
    const/4 v0, 0
  .line 660
    invoke-direct { p0, v0 }, Lcom/blankj/utilcode/util/SpanUtils;->apply(I)V
  .line 661
    sget-object v0, Lcom/blankj/utilcode/util/SpanUtils;->LINE_SEPARATOR:Ljava/lang/String;
    iput-object v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->mText:Ljava/lang/CharSequence;
    return-object p0
.end method

.method public appendLine(Ljava/lang/CharSequence;)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 3
    const/4 v0, 0
  .line 671
    invoke-direct { p0, v0 }, Lcom/blankj/utilcode/util/SpanUtils;->apply(I)V
  .line 672
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    sget-object v0, Lcom/blankj/utilcode/util/SpanUtils;->LINE_SEPARATOR:Ljava/lang/String;
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->mText:Ljava/lang/CharSequence;
    return-object p0
.end method

.method public appendSpace(I)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 3
    const/4 v0, 0
  .line 803
    invoke-virtual { p0, p1, v0 }, Lcom/blankj/utilcode/util/SpanUtils;->appendSpace(II)Lcom/blankj/utilcode/util/SpanUtils;
    move-result-object p1
    return-object p1
.end method

.method public appendSpace(II)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 4
    const/4 v0, 2
  .line 814
    invoke-direct { p0, v0 }, Lcom/blankj/utilcode/util/SpanUtils;->apply(I)V
  .line 815
    iput p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->spaceSize:I
  .line 816
    iput p2, p0, Lcom/blankj/utilcode/util/SpanUtils;->spaceColor:I
    return-object p0
.end method

.method public create()Landroid/text/SpannableStringBuilder;
  .registers 3
  .line 835
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/SpanUtils;->applyLast()V
  .line 836
    iget-object v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->mTextView:Landroid/widget/TextView;
    if-eqz v0, :L0
  .line 837
    iget-object v1, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L0
    const/4 v0, 1
  .line 839
    iput-boolean v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->isCreated:Z
  .line 840
    iget-object v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    return-object v0
.end method

.method public get()Landroid/text/SpannableStringBuilder;
  .registers 2
  .line 826
    iget-object v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->mBuilder:Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
    return-object v0
.end method

.method public setBackgroundColor(I)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 2
  .line 234
    iput p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->backgroundColor:I
    return-object p0
.end method

.method public setBlur(FLandroid/graphics/BlurMaskFilter$Blur;)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 3
  .line 592
    iput p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->blurRadius:F
  .line 593
    iput-object p2, p0, Lcom/blankj/utilcode/util/SpanUtils;->style:Landroid/graphics/BlurMaskFilter$Blur;
    return-object p0
.end method

.method public setBold()Lcom/blankj/utilcode/util/SpanUtils;
  .registers 2
    const/4 v0, 1
  .line 430
    iput-boolean v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->isBold:Z
    return-object p0
.end method

.method public setBoldItalic()Lcom/blankj/utilcode/util/SpanUtils;
  .registers 2
    const/4 v0, 1
  .line 450
    iput-boolean v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->isBoldItalic:Z
    return-object p0
.end method

.method public setBullet(I)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 4
    const/4 v0, 0
    const/4 v1, 3
  .line 315
    invoke-virtual { p0, v0, v1, p1 }, Lcom/blankj/utilcode/util/SpanUtils;->setBullet(III)Lcom/blankj/utilcode/util/SpanUtils;
    move-result-object p1
    return-object p1
.end method

.method public setBullet(III)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 4
  .line 329
    iput p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->bulletColor:I
  .line 330
    iput p2, p0, Lcom/blankj/utilcode/util/SpanUtils;->bulletRadius:I
  .line 331
    iput p3, p0, Lcom/blankj/utilcode/util/SpanUtils;->bulletGapWidth:I
    return-object p0
.end method

.method public setClickSpan(IZLandroid/view/View$OnClickListener;)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 5
  .line 539
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/SpanUtils;->setMovementMethodIfNeed()V
  .line 540
    new-instance v0, Lcom/blankj/utilcode/util/SpanUtils$1;
    invoke-direct { v0, p0, p1, p2, p3 }, Lcom/blankj/utilcode/util/SpanUtils$1;-><init>(Lcom/blankj/utilcode/util/SpanUtils;IZLandroid/view/View$OnClickListener;)V
    iput-object v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->clickSpan:Landroid/text/style/ClickableSpan;
    return-object p0
.end method

.method public setClickSpan(Landroid/text/style/ClickableSpan;)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 2
  .line 522
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/SpanUtils;->setMovementMethodIfNeed()V
  .line 523
    iput-object p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->clickSpan:Landroid/text/style/ClickableSpan;
    return-object p0
.end method

.method public setFlag(I)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 2
  .line 212
    iput p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->flag:I
    return-object p0
.end method

.method public setFontFamily(Ljava/lang/String;)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 2
  .line 466
    iput-object p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->fontFamily:Ljava/lang/String;
    return-object p0
.end method

.method public setFontProportion(F)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 2
  .line 369
    iput p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->proportion:F
    return-object p0
.end method

.method public setFontSize(I)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 3
    const/4 v0, 0
  .line 342
    invoke-virtual { p0, p1, v0 }, Lcom/blankj/utilcode/util/SpanUtils;->setFontSize(IZ)Lcom/blankj/utilcode/util/SpanUtils;
    move-result-object p1
    return-object p1
.end method

.method public setFontSize(IZ)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 3
    if-eqz p2, :L0
  .line 354
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object p2
    invoke-virtual { p2 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p2
    iget p2, p2, Landroid/util/DisplayMetrics;->scaledDensity:F
    int-to-float p1, p1
    mul-float/2addr p1, p2
    const/high16 p2, 16128
    add-float/2addr p1, p2
    float-to-int p1, p1
  .line 355
    iput p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->fontSize:I
    goto :L1
  :L0
  .line 357
    iput p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->fontSize:I
  :L1
    return-object p0
.end method

.method public setFontXProportion(F)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 2
  .line 380
    iput p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->xProportion:F
    return-object p0
.end method

.method public setForegroundColor(I)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 2
  .line 223
    iput p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->foregroundColor:I
    return-object p0
.end method

.method public setHorizontalAlign(Landroid/text/Layout$Alignment;)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 2
  .line 493
    iput-object p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->alignment:Landroid/text/Layout$Alignment;
    return-object p0
.end method

.method public setItalic()Lcom/blankj/utilcode/util/SpanUtils;
  .registers 2
    const/4 v0, 1
  .line 440
    iput-boolean v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->isItalic:Z
    return-object p0
.end method

.method public setLeadingMargin(II)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 3
  .line 303
    iput p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->first:I
  .line 304
    iput p2, p0, Lcom/blankj/utilcode/util/SpanUtils;->rest:I
    return-object p0
.end method

.method public setLineHeight(I)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 3
    const/4 v0, 2
  .line 245
    invoke-virtual { p0, p1, v0 }, Lcom/blankj/utilcode/util/SpanUtils;->setLineHeight(II)Lcom/blankj/utilcode/util/SpanUtils;
    move-result-object p1
    return-object p1
.end method

.method public setLineHeight(II)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 3
  .line 262
    iput p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->lineHeight:I
  .line 263
    iput p2, p0, Lcom/blankj/utilcode/util/SpanUtils;->alignLine:I
    return-object p0
.end method

.method public setQuoteColor(I)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 3
    const/4 v0, 2
  .line 274
    invoke-virtual { p0, p1, v0, v0 }, Lcom/blankj/utilcode/util/SpanUtils;->setQuoteColor(III)Lcom/blankj/utilcode/util/SpanUtils;
    move-result-object p1
    return-object p1
.end method

.method public setQuoteColor(III)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 4
  .line 288
    iput p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->quoteColor:I
  .line 289
    iput p2, p0, Lcom/blankj/utilcode/util/SpanUtils;->stripeWidth:I
  .line 290
    iput p3, p0, Lcom/blankj/utilcode/util/SpanUtils;->quoteGapWidth:I
    return-object p0
.end method

.method public setShader(Landroid/graphics/Shader;)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 2
  .line 604
    iput-object p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->shader:Landroid/graphics/Shader;
    return-object p0
.end method

.method public setShadow(FFFI)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 5
  .line 621
    iput p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->shadowRadius:F
  .line 622
    iput p2, p0, Lcom/blankj/utilcode/util/SpanUtils;->shadowDx:F
  .line 623
    iput p3, p0, Lcom/blankj/utilcode/util/SpanUtils;->shadowDy:F
  .line 624
    iput p4, p0, Lcom/blankj/utilcode/util/SpanUtils;->shadowColor:I
    return-object p0
.end method

.method public varargs setSpans([Ljava/lang/Object;)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 3
  .line 636
    array-length v0, p1
    if-lez v0, :L0
  .line 637
    iput-object p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->spans:[Ljava/lang/Object;
  :L0
    return-object p0
.end method

.method public setStrikethrough()Lcom/blankj/utilcode/util/SpanUtils;
  .registers 2
    const/4 v0, 1
  .line 390
    iput-boolean v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->isStrikethrough:Z
    return-object p0
.end method

.method public setSubscript()Lcom/blankj/utilcode/util/SpanUtils;
  .registers 2
    const/4 v0, 1
  .line 420
    iput-boolean v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->isSubscript:Z
    return-object p0
.end method

.method public setSuperscript()Lcom/blankj/utilcode/util/SpanUtils;
  .registers 2
    const/4 v0, 1
  .line 410
    iput-boolean v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->isSuperscript:Z
    return-object p0
.end method

.method public setTypeface(Landroid/graphics/Typeface;)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 2
  .line 477
    iput-object p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->typeface:Landroid/graphics/Typeface;
    return-object p0
.end method

.method public setUnderline()Lcom/blankj/utilcode/util/SpanUtils;
  .registers 2
    const/4 v0, 1
  .line 400
    iput-boolean v0, p0, Lcom/blankj/utilcode/util/SpanUtils;->isUnderline:Z
    return-object p0
.end method

.method public setUrl(Ljava/lang/String;)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 2
  .line 566
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/SpanUtils;->setMovementMethodIfNeed()V
  .line 567
    iput-object p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->url:Ljava/lang/String;
    return-object p0
.end method

.method public setVerticalAlign(I)Lcom/blankj/utilcode/util/SpanUtils;
  .registers 2
  .line 510
    iput p1, p0, Lcom/blankj/utilcode/util/SpanUtils;->verticalAlign:I
    return-object p0
.end method
