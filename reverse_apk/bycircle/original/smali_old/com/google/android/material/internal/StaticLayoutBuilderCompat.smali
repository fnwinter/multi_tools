.class public final Lcom/google/android/material/internal/StaticLayoutBuilderCompat;
.super Ljava/lang/Object;
.source "StaticLayoutBuilderCompat.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/internal/StaticLayoutBuilderCompat$StaticLayoutBuilderCompatException;
  }
.end annotation

.field final static DEFAULT_HYPHENATION_FREQUENCY:I = 0

.field final static DEFAULT_LINE_SPACING_ADD:F = 0.0F

.field final static DEFAULT_LINE_SPACING_MULTIPLIER:F = 1.0F

.field private static constructor:Ljava/lang/reflect/Constructor;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/reflect/Constructor<",
      "Landroid/text/StaticLayout;",
      ">;"
    }
  .end annotation
.end field

.field private static initialized:Z

.field private static textDirection:Ljava/lang/Object;

.field private alignment:Landroid/text/Layout$Alignment;

.field private ellipsize:Landroid/text/TextUtils$TruncateAt;

.field private end:I

.field private hyphenationFrequency:I

.field private includePad:Z

.field private isRtl:Z

.field private lineSpacingAdd:F

.field private lineSpacingMultiplier:F

.field private maxLines:I

.field private final paint:Landroid/text/TextPaint;

.field private source:Ljava/lang/CharSequence;

.field private start:I

.field private staticLayoutBuilderConfigurer:Lcom/google/android/material/internal/StaticLayoutBuilderConfigurer;

.field private final width:I

.method static constructor <clinit>()V
  .registers 1
    const/4 v0, 1
  .line 58
    sput v0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->DEFAULT_HYPHENATION_FREQUENCY:I
    return-void
.end method

.method private constructor <init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;I)V
  .registers 4
  .line 85
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 86
    iput-object p1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->source:Ljava/lang/CharSequence;
  .line 87
    iput-object p2, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->paint:Landroid/text/TextPaint;
  .line 88
    iput p3, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->width:I
    const/4 p2, 0
  .line 89
    iput p2, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->start:I
  .line 90
    invoke-interface { p1 }, Ljava/lang/CharSequence;->length()I
    move-result p1
    iput p1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->end:I
  .line 91
    sget-object p1, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;
    iput-object p1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->alignment:Landroid/text/Layout$Alignment;
    const p1, 2147483647
  .line 92
    iput p1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->maxLines:I
    const/4 p1, 0
  .line 93
    iput p1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->lineSpacingAdd:F
    const/high16 p1, 16256
  .line 94
    iput p1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->lineSpacingMultiplier:F
  .line 95
    sget p1, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->DEFAULT_HYPHENATION_FREQUENCY:I
    iput p1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->hyphenationFrequency:I
    const/4 p1, 1
  .line 96
    iput-boolean p1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->includePad:Z
    const/4 p1, 0
  .line 97
    iput-object p1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->ellipsize:Landroid/text/TextUtils$TruncateAt;
    return-void
.end method

.method private createConstructorWithReflection()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/android/material/internal/StaticLayoutBuilderCompat$StaticLayoutBuilderCompatException;
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L3 } :L4
  .registers 6
  .line 330
    sget-boolean v0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->initialized:Z
    if-eqz v0, :L0
    return-void
  :L0
  .line 336
    iget-boolean v0, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->isRtl:Z
    const/4 v1, 0
    const/4 v2, 1
  .line 337
    const-class v3, Landroid/text/TextDirectionHeuristic;
    if-eqz v0, :L1
  .line 338
    sget-object v0, Landroid/text/TextDirectionHeuristics;->RTL:Landroid/text/TextDirectionHeuristic;
    goto :L2
  :L1
    sget-object v0, Landroid/text/TextDirectionHeuristics;->LTR:Landroid/text/TextDirectionHeuristic;
  :L2
    sput-object v0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->textDirection:Ljava/lang/Object;
    const/16 v0, 13
  .line 340
    new-array v0, v0, [Ljava/lang/Class;
    const-class v4, Ljava/lang/CharSequence;
    aput-object v4, v0, v1
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    aput-object v1, v0, v2
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    const/4 v4, 2
    aput-object v1, v0, v4
    const-class v1, Landroid/text/TextPaint;
    const/4 v4, 3
    aput-object v1, v0, v4
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    const/4 v4, 4
    aput-object v1, v0, v4
    const-class v1, Landroid/text/Layout$Alignment;
    const/4 v4, 5
    aput-object v1, v0, v4
    const/4 v1, 6
    aput-object v3, v0, v1
    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;
    const/4 v3, 7
    aput-object v1, v0, v3
    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;
    const/16 v3, 8
    aput-object v1, v0, v3
    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    const/16 v3, 9
    aput-object v1, v0, v3
    const-class v1, Landroid/text/TextUtils$TruncateAt;
    const/16 v3, 10
    aput-object v1, v0, v3
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    const/16 v3, 11
    aput-object v1, v0, v3
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    const/16 v3, 12
    aput-object v1, v0, v3
  .line 357
    const-class v1, Landroid/text/StaticLayout;
    invoke-virtual { v1, v0 }, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->constructor:Ljava/lang/reflect/Constructor;
  .line 358
    invoke-virtual { v0, v2 }, Ljava/lang/reflect/Constructor;->setAccessible(Z)V
  .line 359
    sput-boolean v2, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->initialized:Z
  :L3
    return-void
  :L4
    move-exception v0
  .line 361
    new-instance v1, Lcom/google/android/material/internal/StaticLayoutBuilderCompat$StaticLayoutBuilderCompatException;
    invoke-direct { v1, v0 }, Lcom/google/android/material/internal/StaticLayoutBuilderCompat$StaticLayoutBuilderCompatException;-><init>(Ljava/lang/Throwable;)V
    throw v1
.end method

.method public static obtain(Ljava/lang/CharSequence;Landroid/text/TextPaint;I)Lcom/google/android/material/internal/StaticLayoutBuilderCompat;
  .registers 4
  .line 111
    new-instance v0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;
    invoke-direct { v0, p0, p1, p2 }, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;I)V
    return-object v0
.end method

.method public build()Landroid/text/StaticLayout;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/android/material/internal/StaticLayoutBuilderCompat$StaticLayoutBuilderCompatException;
    }
  .end annotation
  .registers 7
  .line 242
    iget-object v0, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->source:Ljava/lang/CharSequence;
    if-nez v0, :L0
  .line 243
    const-string v0, ""
    iput-object v0, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->source:Ljava/lang/CharSequence;
  :L0
    const/4 v0, 0
  .line 247
    iget v1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->width:I
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 248
    iget-object v1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->source:Ljava/lang/CharSequence;
  .line 249
    iget v2, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->maxLines:I
    const/4 v3, 1
    if-ne v2, v3, :L1
  .line 250
    iget-object v2, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->paint:Landroid/text/TextPaint;
    int-to-float v4, v0
    iget-object v5, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->ellipsize:Landroid/text/TextUtils$TruncateAt;
    invoke-static { v1, v2, v4, v5 }, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;
    move-result-object v1
  :L1
  .line 253
    invoke-interface { v1 }, Ljava/lang/CharSequence;->length()I
    move-result v2
    iget v4, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->end:I
    invoke-static { v2, v4 }, Ljava/lang/Math;->min(II)I
    move-result v2
    iput v2, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->end:I
  .line 255
    iget-boolean v2, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->isRtl:Z
    if-eqz v2, :L2
    iget v2, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->maxLines:I
    if-ne v2, v3, :L2
  .line 256
    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;
    iput-object v2, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->alignment:Landroid/text/Layout$Alignment;
  :L2
  .line 260
    iget v2, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->start:I
    iget v4, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->end:I
    iget-object v5, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->paint:Landroid/text/TextPaint;
  .line 261
    invoke-static { v1, v2, v4, v5, v0 }, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;
    move-result-object v0
  .line 263
    iget-object v1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->alignment:Landroid/text/Layout$Alignment;
    invoke-virtual { v0, v1 }, Landroid/text/StaticLayout$Builder;->setAlignment(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;
  .line 264
    iget-boolean v1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->includePad:Z
    invoke-virtual { v0, v1 }, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;
  .line 265
    iget-boolean v1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->isRtl:Z
    if-eqz v1, :L3
  .line 266
    sget-object v1, Landroid/text/TextDirectionHeuristics;->RTL:Landroid/text/TextDirectionHeuristic;
    goto :L4
  :L3
  .line 267
    sget-object v1, Landroid/text/TextDirectionHeuristics;->LTR:Landroid/text/TextDirectionHeuristic;
  :L4
  .line 268
    invoke-virtual { v0, v1 }, Landroid/text/StaticLayout$Builder;->setTextDirection(Landroid/text/TextDirectionHeuristic;)Landroid/text/StaticLayout$Builder;
  .line 269
    iget-object v1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->ellipsize:Landroid/text/TextUtils$TruncateAt;
    if-eqz v1, :L5
  .line 270
    invoke-virtual { v0, v1 }, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;
  :L5
  .line 272
    iget v1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->maxLines:I
    invoke-virtual { v0, v1 }, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;
  .line 273
    iget v1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->lineSpacingAdd:F
    const/4 v2, 0
    cmpl-float v2, v1, v2
    if-nez v2, :L6
    iget v2, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->lineSpacingMultiplier:F
    const/high16 v4, 16256
    cmpl-float v2, v2, v4
    if-eqz v2, :L7
  :L6
  .line 275
    iget v2, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->lineSpacingMultiplier:F
    invoke-virtual { v0, v1, v2 }, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;
  :L7
  .line 277
    iget v1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->maxLines:I
    if-le v1, v3, :L8
  .line 278
    iget v1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->hyphenationFrequency:I
    invoke-virtual { v0, v1 }, Landroid/text/StaticLayout$Builder;->setHyphenationFrequency(I)Landroid/text/StaticLayout$Builder;
  :L8
  .line 280
    iget-object v1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->staticLayoutBuilderConfigurer:Lcom/google/android/material/internal/StaticLayoutBuilderConfigurer;
    if-eqz v1, :L9
  .line 281
    invoke-interface { v1, v0 }, Lcom/google/android/material/internal/StaticLayoutBuilderConfigurer;->configure(Landroid/text/StaticLayout$Builder;)V
  :L9
  .line 283
    invoke-virtual { v0 }, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;
    move-result-object v0
    return-object v0
.end method

.method public setAlignment(Landroid/text/Layout$Alignment;)Lcom/google/android/material/internal/StaticLayoutBuilderCompat;
  .registers 2
  .line 123
    iput-object p1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->alignment:Landroid/text/Layout$Alignment;
    return-object p0
.end method

.method public setEllipsize(Landroid/text/TextUtils$TruncateAt;)Lcom/google/android/material/internal/StaticLayoutBuilderCompat;
  .registers 2
  .line 223
    iput-object p1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->ellipsize:Landroid/text/TextUtils$TruncateAt;
    return-object p0
.end method

.method public setEnd(I)Lcom/google/android/material/internal/StaticLayoutBuilderCompat;
  .registers 2
  .line 163
    iput p1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->end:I
    return-object p0
.end method

.method public setHyphenationFrequency(I)Lcom/google/android/material/internal/StaticLayoutBuilderCompat;
  .registers 2
  .line 208
    iput p1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->hyphenationFrequency:I
    return-object p0
.end method

.method public setIncludePad(Z)Lcom/google/android/material/internal/StaticLayoutBuilderCompat;
  .registers 2
  .line 138
    iput-boolean p1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->includePad:Z
    return-object p0
.end method

.method public setIsRtl(Z)Lcom/google/android/material/internal/StaticLayoutBuilderCompat;
  .registers 2
  .line 367
    iput-boolean p1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->isRtl:Z
    return-object p0
.end method

.method public setLineSpacing(FF)Lcom/google/android/material/internal/StaticLayoutBuilderCompat;
  .registers 3
  .line 193
    iput p1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->lineSpacingAdd:F
  .line 194
    iput p2, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->lineSpacingMultiplier:F
    return-object p0
.end method

.method public setMaxLines(I)Lcom/google/android/material/internal/StaticLayoutBuilderCompat;
  .registers 2
  .line 178
    iput p1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->maxLines:I
    return-object p0
.end method

.method public setStart(I)Lcom/google/android/material/internal/StaticLayoutBuilderCompat;
  .registers 2
  .line 150
    iput p1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->start:I
    return-object p0
.end method

.method public setStaticLayoutBuilderConfigurer(Lcom/google/android/material/internal/StaticLayoutBuilderConfigurer;)Lcom/google/android/material/internal/StaticLayoutBuilderCompat;
  .registers 2
  .line 235
    iput-object p1, p0, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->staticLayoutBuilderConfigurer:Lcom/google/android/material/internal/StaticLayoutBuilderConfigurer;
    return-object p0
.end method
