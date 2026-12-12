.class public Lcom/google/android/material/color/utilities/Scheme;
.super Ljava/lang/Object;
.source "Scheme.java"

.annotation runtime Lcom/google/errorprone/annotations/CheckReturnValue;
.end annotation
.annotation runtime Ljava/lang/Deprecated;
.end annotation

.field private background:I

.field private error:I

.field private errorContainer:I

.field private inverseOnSurface:I

.field private inversePrimary:I

.field private inverseSurface:I

.field private onBackground:I

.field private onError:I

.field private onErrorContainer:I

.field private onPrimary:I

.field private onPrimaryContainer:I

.field private onSecondary:I

.field private onSecondaryContainer:I

.field private onSurface:I

.field private onSurfaceVariant:I

.field private onTertiary:I

.field private onTertiaryContainer:I

.field private outline:I

.field private outlineVariant:I

.field private primary:I

.field private primaryContainer:I

.field private scrim:I

.field private secondary:I

.field private secondaryContainer:I

.field private shadow:I

.field private surface:I

.field private surfaceVariant:I

.field private tertiary:I

.field private tertiaryContainer:I

.method public constructor <init>()V
  .registers 1
  .line 67
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(IIIIIIIIIIIIIIIIIIIIIIIIIIIII)V
  .registers 32
    move-object v0, p0
  .line 99
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    move v1, p1
  .line 100
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->primary:I
    move v1, p2
  .line 101
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->onPrimary:I
    move v1, p3
  .line 102
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->primaryContainer:I
    move v1, p4
  .line 103
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->onPrimaryContainer:I
    move v1, p5
  .line 104
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->secondary:I
    move v1, p6
  .line 105
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->onSecondary:I
    move v1, p7
  .line 106
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->secondaryContainer:I
    move v1, p8
  .line 107
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->onSecondaryContainer:I
    move v1, p9
  .line 108
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->tertiary:I
    move v1, p10
  .line 109
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->onTertiary:I
    move v1, p11
  .line 110
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->tertiaryContainer:I
    move v1, p12
  .line 111
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->onTertiaryContainer:I
    move v1, p13
  .line 112
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->error:I
    move/from16 v1, p14
  .line 113
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->onError:I
    move/from16 v1, p15
  .line 114
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->errorContainer:I
    move/from16 v1, p16
  .line 115
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->onErrorContainer:I
    move/from16 v1, p17
  .line 116
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->background:I
    move/from16 v1, p18
  .line 117
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->onBackground:I
    move/from16 v1, p19
  .line 118
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->surface:I
    move/from16 v1, p20
  .line 119
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->onSurface:I
    move/from16 v1, p21
  .line 120
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->surfaceVariant:I
    move/from16 v1, p22
  .line 121
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->onSurfaceVariant:I
    move/from16 v1, p23
  .line 122
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->outline:I
    move/from16 v1, p24
  .line 123
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->outlineVariant:I
    move/from16 v1, p25
  .line 124
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->shadow:I
    move/from16 v1, p26
  .line 125
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->scrim:I
    move/from16 v1, p27
  .line 126
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->inverseSurface:I
    move/from16 v1, p28
  .line 127
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->inverseOnSurface:I
    move/from16 v1, p29
  .line 128
    iput v1, v0, Lcom/google/android/material/color/utilities/Scheme;->inversePrimary:I
    return-void
.end method

.method public static dark(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 1
  .line 138
    invoke-static { p0 }, Lcom/google/android/material/color/utilities/CorePalette;->of(I)Lcom/google/android/material/color/utilities/CorePalette;
    move-result-object p0
    invoke-static { p0 }, Lcom/google/android/material/color/utilities/Scheme;->darkFromCorePalette(Lcom/google/android/material/color/utilities/CorePalette;)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object p0
    return-object p0
.end method

.method public static darkContent(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 1
  .line 148
    invoke-static { p0 }, Lcom/google/android/material/color/utilities/CorePalette;->contentOf(I)Lcom/google/android/material/color/utilities/CorePalette;
    move-result-object p0
    invoke-static { p0 }, Lcom/google/android/material/color/utilities/Scheme;->darkFromCorePalette(Lcom/google/android/material/color/utilities/CorePalette;)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object p0
    return-object p0
.end method

.method private static darkFromCorePalette(Lcom/google/android/material/color/utilities/CorePalette;)Lcom/google/android/material/color/utilities/Scheme;
  .registers 8
  .line 185
    new-instance v0, Lcom/google/android/material/color/utilities/Scheme;
    invoke-direct { v0 }, Lcom/google/android/material/color/utilities/Scheme;-><init>()V
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->a1:Lcom/google/android/material/color/utilities/TonalPalette;
    const/16 v2, 80
  .line 186
    invoke-virtual { v1, v2 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withPrimary(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->a1:Lcom/google/android/material/color/utilities/TonalPalette;
    const/16 v3, 20
  .line 187
    invoke-virtual { v1, v3 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOnPrimary(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->a1:Lcom/google/android/material/color/utilities/TonalPalette;
    const/16 v4, 30
  .line 188
    invoke-virtual { v1, v4 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withPrimaryContainer(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->a1:Lcom/google/android/material/color/utilities/TonalPalette;
    const/16 v5, 90
  .line 189
    invoke-virtual { v1, v5 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOnPrimaryContainer(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->a2:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 190
    invoke-virtual { v1, v2 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withSecondary(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->a2:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 191
    invoke-virtual { v1, v3 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOnSecondary(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->a2:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 192
    invoke-virtual { v1, v4 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withSecondaryContainer(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->a2:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 193
    invoke-virtual { v1, v5 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOnSecondaryContainer(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->a3:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 194
    invoke-virtual { v1, v2 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withTertiary(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->a3:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 195
    invoke-virtual { v1, v3 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOnTertiary(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->a3:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 196
    invoke-virtual { v1, v4 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withTertiaryContainer(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->a3:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 197
    invoke-virtual { v1, v5 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOnTertiaryContainer(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->error:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 198
    invoke-virtual { v1, v2 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withError(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->error:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 199
    invoke-virtual { v1, v3 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOnError(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->error:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 200
    invoke-virtual { v1, v4 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withErrorContainer(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->error:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 201
    invoke-virtual { v1, v2 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOnErrorContainer(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->n1:Lcom/google/android/material/color/utilities/TonalPalette;
    const/16 v6, 10
  .line 202
    invoke-virtual { v1, v6 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withBackground(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->n1:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 203
    invoke-virtual { v1, v5 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOnBackground(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->n1:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 204
    invoke-virtual { v1, v6 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withSurface(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->n1:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 205
    invoke-virtual { v1, v5 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOnSurface(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->n2:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 206
    invoke-virtual { v1, v4 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withSurfaceVariant(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->n2:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 207
    invoke-virtual { v1, v2 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOnSurfaceVariant(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->n2:Lcom/google/android/material/color/utilities/TonalPalette;
    const/16 v2, 60
  .line 208
    invoke-virtual { v1, v2 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOutline(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->n2:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 209
    invoke-virtual { v1, v4 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOutlineVariant(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->n1:Lcom/google/android/material/color/utilities/TonalPalette;
    const/4 v2, 0
  .line 210
    invoke-virtual { v1, v2 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withShadow(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->n1:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 211
    invoke-virtual { v1, v2 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withScrim(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->n1:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 212
    invoke-virtual { v1, v5 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withInverseSurface(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->n1:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 213
    invoke-virtual { v1, v3 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withInverseOnSurface(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object p0, p0, Lcom/google/android/material/color/utilities/CorePalette;->a1:Lcom/google/android/material/color/utilities/TonalPalette;
    const/16 v1, 40
  .line 214
    invoke-virtual { p0, v1 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result p0
    invoke-virtual { v0, p0 }, Lcom/google/android/material/color/utilities/Scheme;->withInversePrimary(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object p0
    return-object p0
.end method

.method public static light(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 1
  .line 133
    invoke-static { p0 }, Lcom/google/android/material/color/utilities/CorePalette;->of(I)Lcom/google/android/material/color/utilities/CorePalette;
    move-result-object p0
    invoke-static { p0 }, Lcom/google/android/material/color/utilities/Scheme;->lightFromCorePalette(Lcom/google/android/material/color/utilities/CorePalette;)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object p0
    return-object p0
.end method

.method public static lightContent(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 1
  .line 143
    invoke-static { p0 }, Lcom/google/android/material/color/utilities/CorePalette;->contentOf(I)Lcom/google/android/material/color/utilities/CorePalette;
    move-result-object p0
    invoke-static { p0 }, Lcom/google/android/material/color/utilities/Scheme;->lightFromCorePalette(Lcom/google/android/material/color/utilities/CorePalette;)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object p0
    return-object p0
.end method

.method private static lightFromCorePalette(Lcom/google/android/material/color/utilities/CorePalette;)Lcom/google/android/material/color/utilities/Scheme;
  .registers 7
  .line 152
    new-instance v0, Lcom/google/android/material/color/utilities/Scheme;
    invoke-direct { v0 }, Lcom/google/android/material/color/utilities/Scheme;-><init>()V
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->a1:Lcom/google/android/material/color/utilities/TonalPalette;
    const/16 v2, 40
  .line 153
    invoke-virtual { v1, v2 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withPrimary(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->a1:Lcom/google/android/material/color/utilities/TonalPalette;
    const/16 v3, 100
  .line 154
    invoke-virtual { v1, v3 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOnPrimary(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->a1:Lcom/google/android/material/color/utilities/TonalPalette;
    const/16 v4, 90
  .line 155
    invoke-virtual { v1, v4 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withPrimaryContainer(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->a1:Lcom/google/android/material/color/utilities/TonalPalette;
    const/16 v5, 10
  .line 156
    invoke-virtual { v1, v5 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOnPrimaryContainer(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->a2:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 157
    invoke-virtual { v1, v2 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withSecondary(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->a2:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 158
    invoke-virtual { v1, v3 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOnSecondary(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->a2:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 159
    invoke-virtual { v1, v4 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withSecondaryContainer(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->a2:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 160
    invoke-virtual { v1, v5 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOnSecondaryContainer(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->a3:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 161
    invoke-virtual { v1, v2 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withTertiary(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->a3:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 162
    invoke-virtual { v1, v3 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOnTertiary(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->a3:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 163
    invoke-virtual { v1, v4 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withTertiaryContainer(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->a3:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 164
    invoke-virtual { v1, v5 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOnTertiaryContainer(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->error:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 165
    invoke-virtual { v1, v2 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withError(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->error:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 166
    invoke-virtual { v1, v3 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOnError(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->error:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 167
    invoke-virtual { v1, v4 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withErrorContainer(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->error:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 168
    invoke-virtual { v1, v5 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOnErrorContainer(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->n1:Lcom/google/android/material/color/utilities/TonalPalette;
    const/16 v2, 99
  .line 169
    invoke-virtual { v1, v2 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withBackground(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->n1:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 170
    invoke-virtual { v1, v5 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOnBackground(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->n1:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 171
    invoke-virtual { v1, v2 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withSurface(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->n1:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 172
    invoke-virtual { v1, v5 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOnSurface(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->n2:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 173
    invoke-virtual { v1, v4 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withSurfaceVariant(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->n2:Lcom/google/android/material/color/utilities/TonalPalette;
    const/16 v2, 30
  .line 174
    invoke-virtual { v1, v2 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOnSurfaceVariant(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->n2:Lcom/google/android/material/color/utilities/TonalPalette;
    const/16 v2, 50
  .line 175
    invoke-virtual { v1, v2 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOutline(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->n2:Lcom/google/android/material/color/utilities/TonalPalette;
    const/16 v2, 80
  .line 176
    invoke-virtual { v1, v2 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withOutlineVariant(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->n1:Lcom/google/android/material/color/utilities/TonalPalette;
    const/4 v3, 0
  .line 177
    invoke-virtual { v1, v3 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withShadow(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->n1:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 178
    invoke-virtual { v1, v3 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withScrim(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->n1:Lcom/google/android/material/color/utilities/TonalPalette;
    const/16 v3, 20
  .line 179
    invoke-virtual { v1, v3 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withInverseSurface(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/color/utilities/CorePalette;->n1:Lcom/google/android/material/color/utilities/TonalPalette;
    const/16 v3, 95
  .line 180
    invoke-virtual { v1, v3 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/color/utilities/Scheme;->withInverseOnSurface(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object v0
    iget-object p0, p0, Lcom/google/android/material/color/utilities/CorePalette;->a1:Lcom/google/android/material/color/utilities/TonalPalette;
  .line 181
    invoke-virtual { p0, v2 }, Lcom/google/android/material/color/utilities/TonalPalette;->tone(I)I
    move-result p0
    invoke-virtual { v0, p0 }, Lcom/google/android/material/color/utilities/Scheme;->withInversePrimary(I)Lcom/google/android/material/color/utilities/Scheme;
    move-result-object p0
    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 6
    const/4 v0, 1
    if-ne p0, p1, :L0
    return v0
  :L0
  .line 692
    instance-of v1, p1, Lcom/google/android/material/color/utilities/Scheme;
    const/4 v2, 0
    if-nez v1, :L1
    return v2
  :L1
  .line 696
    check-cast p1, Lcom/google/android/material/color/utilities/Scheme;
  .line 698
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->primary:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->primary:I
    if-eq v1, v3, :L2
    return v2
  :L2
  .line 701
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onPrimary:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->onPrimary:I
    if-eq v1, v3, :L3
    return v2
  :L3
  .line 704
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->primaryContainer:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->primaryContainer:I
    if-eq v1, v3, :L4
    return v2
  :L4
  .line 707
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onPrimaryContainer:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->onPrimaryContainer:I
    if-eq v1, v3, :L5
    return v2
  :L5
  .line 710
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->secondary:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->secondary:I
    if-eq v1, v3, :L6
    return v2
  :L6
  .line 713
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onSecondary:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->onSecondary:I
    if-eq v1, v3, :L7
    return v2
  :L7
  .line 716
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->secondaryContainer:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->secondaryContainer:I
    if-eq v1, v3, :L8
    return v2
  :L8
  .line 719
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onSecondaryContainer:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->onSecondaryContainer:I
    if-eq v1, v3, :L9
    return v2
  :L9
  .line 722
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->tertiary:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->tertiary:I
    if-eq v1, v3, :L10
    return v2
  :L10
  .line 725
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onTertiary:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->onTertiary:I
    if-eq v1, v3, :L11
    return v2
  :L11
  .line 728
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->tertiaryContainer:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->tertiaryContainer:I
    if-eq v1, v3, :L12
    return v2
  :L12
  .line 731
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onTertiaryContainer:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->onTertiaryContainer:I
    if-eq v1, v3, :L13
    return v2
  :L13
  .line 734
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->error:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->error:I
    if-eq v1, v3, :L14
    return v2
  :L14
  .line 737
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onError:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->onError:I
    if-eq v1, v3, :L15
    return v2
  :L15
  .line 740
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->errorContainer:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->errorContainer:I
    if-eq v1, v3, :L16
    return v2
  :L16
  .line 743
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onErrorContainer:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->onErrorContainer:I
    if-eq v1, v3, :L17
    return v2
  :L17
  .line 746
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->background:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->background:I
    if-eq v1, v3, :L18
    return v2
  :L18
  .line 749
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onBackground:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->onBackground:I
    if-eq v1, v3, :L19
    return v2
  :L19
  .line 752
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->surface:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->surface:I
    if-eq v1, v3, :L20
    return v2
  :L20
  .line 755
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onSurface:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->onSurface:I
    if-eq v1, v3, :L21
    return v2
  :L21
  .line 758
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->surfaceVariant:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->surfaceVariant:I
    if-eq v1, v3, :L22
    return v2
  :L22
  .line 761
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onSurfaceVariant:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->onSurfaceVariant:I
    if-eq v1, v3, :L23
    return v2
  :L23
  .line 764
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->outline:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->outline:I
    if-eq v1, v3, :L24
    return v2
  :L24
  .line 767
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->outlineVariant:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->outlineVariant:I
    if-eq v1, v3, :L25
    return v2
  :L25
  .line 770
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->shadow:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->shadow:I
    if-eq v1, v3, :L26
    return v2
  :L26
  .line 773
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->scrim:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->scrim:I
    if-eq v1, v3, :L27
    return v2
  :L27
  .line 776
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->inverseSurface:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->inverseSurface:I
    if-eq v1, v3, :L28
    return v2
  :L28
  .line 779
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->inverseOnSurface:I
    iget v3, p1, Lcom/google/android/material/color/utilities/Scheme;->inverseOnSurface:I
    if-eq v1, v3, :L29
    return v2
  :L29
  .line 782
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->inversePrimary:I
    iget p1, p1, Lcom/google/android/material/color/utilities/Scheme;->inversePrimary:I
    if-eq v1, p1, :L30
    return v2
  :L30
    return v0
.end method

.method public getBackground()I
  .registers 2
  .line 442
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->background:I
    return v0
.end method

.method public getError()I
  .registers 2
  .line 386
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->error:I
    return v0
.end method

.method public getErrorContainer()I
  .registers 2
  .line 414
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->errorContainer:I
    return v0
.end method

.method public getInverseOnSurface()I
  .registers 2
  .line 596
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->inverseOnSurface:I
    return v0
.end method

.method public getInversePrimary()I
  .registers 2
  .line 610
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->inversePrimary:I
    return v0
.end method

.method public getInverseSurface()I
  .registers 2
  .line 582
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->inverseSurface:I
    return v0
.end method

.method public getOnBackground()I
  .registers 2
  .line 456
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->onBackground:I
    return v0
.end method

.method public getOnError()I
  .registers 2
  .line 400
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->onError:I
    return v0
.end method

.method public getOnErrorContainer()I
  .registers 2
  .line 428
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->onErrorContainer:I
    return v0
.end method

.method public getOnPrimary()I
  .registers 2
  .line 232
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->onPrimary:I
    return v0
.end method

.method public getOnPrimaryContainer()I
  .registers 2
  .line 260
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->onPrimaryContainer:I
    return v0
.end method

.method public getOnSecondary()I
  .registers 2
  .line 288
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->onSecondary:I
    return v0
.end method

.method public getOnSecondaryContainer()I
  .registers 2
  .line 316
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->onSecondaryContainer:I
    return v0
.end method

.method public getOnSurface()I
  .registers 2
  .line 484
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->onSurface:I
    return v0
.end method

.method public getOnSurfaceVariant()I
  .registers 2
  .line 512
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->onSurfaceVariant:I
    return v0
.end method

.method public getOnTertiary()I
  .registers 2
  .line 344
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->onTertiary:I
    return v0
.end method

.method public getOnTertiaryContainer()I
  .registers 2
  .line 372
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->onTertiaryContainer:I
    return v0
.end method

.method public getOutline()I
  .registers 2
  .line 526
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->outline:I
    return v0
.end method

.method public getOutlineVariant()I
  .registers 2
  .line 540
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->outlineVariant:I
    return v0
.end method

.method public getPrimary()I
  .registers 2
  .line 218
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->primary:I
    return v0
.end method

.method public getPrimaryContainer()I
  .registers 2
  .line 246
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->primaryContainer:I
    return v0
.end method

.method public getScrim()I
  .registers 2
  .line 568
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->scrim:I
    return v0
.end method

.method public getSecondary()I
  .registers 2
  .line 274
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->secondary:I
    return v0
.end method

.method public getSecondaryContainer()I
  .registers 2
  .line 302
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->secondaryContainer:I
    return v0
.end method

.method public getShadow()I
  .registers 2
  .line 554
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->shadow:I
    return v0
.end method

.method public getSurface()I
  .registers 2
  .line 470
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->surface:I
    return v0
.end method

.method public getSurfaceVariant()I
  .registers 2
  .line 498
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->surfaceVariant:I
    return v0
.end method

.method public getTertiary()I
  .registers 2
  .line 330
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->tertiary:I
    return v0
.end method

.method public getTertiaryContainer()I
  .registers 2
  .line 358
    iget v0, p0, Lcom/google/android/material/color/utilities/Scheme;->tertiaryContainer:I
    return v0
.end method

.method public hashCode()I
  .registers 3
  .line 791
    invoke-static { p0 }, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I
    move-result v0
    mul-int/lit8 v0, v0, 31
  .line 792
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->primary:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 793
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onPrimary:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 794
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->primaryContainer:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 795
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onPrimaryContainer:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 796
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->secondary:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 797
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onSecondary:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 798
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->secondaryContainer:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 799
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onSecondaryContainer:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 800
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->tertiary:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 801
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onTertiary:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 802
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->tertiaryContainer:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 803
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onTertiaryContainer:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 804
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->error:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 805
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onError:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 806
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->errorContainer:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 807
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onErrorContainer:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 808
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->background:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 809
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onBackground:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 810
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->surface:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 811
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onSurface:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 812
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->surfaceVariant:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 813
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onSurfaceVariant:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 814
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->outline:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 815
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->outlineVariant:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 816
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->shadow:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 817
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->scrim:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 818
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->inverseSurface:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 819
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->inverseOnSurface:I
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 820
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->inversePrimary:I
    add-int/2addr v0, v1
    return v0
.end method

.method public setBackground(I)V
  .registers 2
  .line 446
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->background:I
    return-void
.end method

.method public setError(I)V
  .registers 2
  .line 390
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->error:I
    return-void
.end method

.method public setErrorContainer(I)V
  .registers 2
  .line 418
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->errorContainer:I
    return-void
.end method

.method public setInverseOnSurface(I)V
  .registers 2
  .line 600
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->inverseOnSurface:I
    return-void
.end method

.method public setInversePrimary(I)V
  .registers 2
  .line 614
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->inversePrimary:I
    return-void
.end method

.method public setInverseSurface(I)V
  .registers 2
  .line 586
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->inverseSurface:I
    return-void
.end method

.method public setOnBackground(I)V
  .registers 2
  .line 460
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->onBackground:I
    return-void
.end method

.method public setOnError(I)V
  .registers 2
  .line 404
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->onError:I
    return-void
.end method

.method public setOnErrorContainer(I)V
  .registers 2
  .line 432
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->onErrorContainer:I
    return-void
.end method

.method public setOnPrimary(I)V
  .registers 2
  .line 236
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->onPrimary:I
    return-void
.end method

.method public setOnPrimaryContainer(I)V
  .registers 2
  .line 264
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->onPrimaryContainer:I
    return-void
.end method

.method public setOnSecondary(I)V
  .registers 2
  .line 292
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->onSecondary:I
    return-void
.end method

.method public setOnSecondaryContainer(I)V
  .registers 2
  .line 320
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->onSecondaryContainer:I
    return-void
.end method

.method public setOnSurface(I)V
  .registers 2
  .line 488
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->onSurface:I
    return-void
.end method

.method public setOnSurfaceVariant(I)V
  .registers 2
  .line 516
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->onSurfaceVariant:I
    return-void
.end method

.method public setOnTertiary(I)V
  .registers 2
  .line 348
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->onTertiary:I
    return-void
.end method

.method public setOnTertiaryContainer(I)V
  .registers 2
  .line 376
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->onTertiaryContainer:I
    return-void
.end method

.method public setOutline(I)V
  .registers 2
  .line 530
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->outline:I
    return-void
.end method

.method public setOutlineVariant(I)V
  .registers 2
  .line 544
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->outlineVariant:I
    return-void
.end method

.method public setPrimary(I)V
  .registers 2
  .line 222
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->primary:I
    return-void
.end method

.method public setPrimaryContainer(I)V
  .registers 2
  .line 250
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->primaryContainer:I
    return-void
.end method

.method public setScrim(I)V
  .registers 2
  .line 572
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->scrim:I
    return-void
.end method

.method public setSecondary(I)V
  .registers 2
  .line 278
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->secondary:I
    return-void
.end method

.method public setSecondaryContainer(I)V
  .registers 2
  .line 306
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->secondaryContainer:I
    return-void
.end method

.method public setShadow(I)V
  .registers 2
  .line 558
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->shadow:I
    return-void
.end method

.method public setSurface(I)V
  .registers 2
  .line 474
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->surface:I
    return-void
.end method

.method public setSurfaceVariant(I)V
  .registers 2
  .line 502
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->surfaceVariant:I
    return-void
.end method

.method public setTertiary(I)V
  .registers 2
  .line 334
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->tertiary:I
    return-void
.end method

.method public setTertiaryContainer(I)V
  .registers 2
  .line 362
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->tertiaryContainer:I
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 625
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Scheme{primary="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->primary:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", onPrimary="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onPrimary:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", primaryContainer="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->primaryContainer:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", onPrimaryContainer="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onPrimaryContainer:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", secondary="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->secondary:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", onSecondary="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onSecondary:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", secondaryContainer="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->secondaryContainer:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", onSecondaryContainer="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onSecondaryContainer:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", tertiary="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->tertiary:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", onTertiary="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onTertiary:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", tertiaryContainer="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->tertiaryContainer:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", onTertiaryContainer="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onTertiaryContainer:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", error="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->error:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", onError="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onError:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", errorContainer="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->errorContainer:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", onErrorContainer="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onErrorContainer:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", background="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->background:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", onBackground="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onBackground:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", surface="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->surface:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", onSurface="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onSurface:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", surfaceVariant="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->surfaceVariant:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", onSurfaceVariant="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->onSurfaceVariant:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", outline="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->outline:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", outlineVariant="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->outlineVariant:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", shadow="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->shadow:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", scrim="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->scrim:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", inverseSurface="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->inverseSurface:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", inverseOnSurface="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->inverseOnSurface:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", inversePrimary="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/color/utilities/Scheme;->inversePrimary:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 125
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public withBackground(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 451
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->background:I
    return-object p0
.end method

.method public withError(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 395
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->error:I
    return-object p0
.end method

.method public withErrorContainer(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 423
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->errorContainer:I
    return-object p0
.end method

.method public withInverseOnSurface(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 605
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->inverseOnSurface:I
    return-object p0
.end method

.method public withInversePrimary(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 619
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->inversePrimary:I
    return-object p0
.end method

.method public withInverseSurface(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 591
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->inverseSurface:I
    return-object p0
.end method

.method public withOnBackground(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 465
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->onBackground:I
    return-object p0
.end method

.method public withOnError(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 409
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->onError:I
    return-object p0
.end method

.method public withOnErrorContainer(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 437
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->onErrorContainer:I
    return-object p0
.end method

.method public withOnPrimary(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 241
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->onPrimary:I
    return-object p0
.end method

.method public withOnPrimaryContainer(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 269
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->onPrimaryContainer:I
    return-object p0
.end method

.method public withOnSecondary(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 297
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->onSecondary:I
    return-object p0
.end method

.method public withOnSecondaryContainer(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 325
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->onSecondaryContainer:I
    return-object p0
.end method

.method public withOnSurface(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 493
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->onSurface:I
    return-object p0
.end method

.method public withOnSurfaceVariant(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 521
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->onSurfaceVariant:I
    return-object p0
.end method

.method public withOnTertiary(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 353
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->onTertiary:I
    return-object p0
.end method

.method public withOnTertiaryContainer(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 381
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->onTertiaryContainer:I
    return-object p0
.end method

.method public withOutline(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 535
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->outline:I
    return-object p0
.end method

.method public withOutlineVariant(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 549
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->outlineVariant:I
    return-object p0
.end method

.method public withPrimary(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 227
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->primary:I
    return-object p0
.end method

.method public withPrimaryContainer(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 255
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->primaryContainer:I
    return-object p0
.end method

.method public withScrim(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 577
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->scrim:I
    return-object p0
.end method

.method public withSecondary(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 283
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->secondary:I
    return-object p0
.end method

.method public withSecondaryContainer(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 311
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->secondaryContainer:I
    return-object p0
.end method

.method public withShadow(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 563
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->shadow:I
    return-object p0
.end method

.method public withSurface(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 479
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->surface:I
    return-object p0
.end method

.method public withSurfaceVariant(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 507
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->surfaceVariant:I
    return-object p0
.end method

.method public withTertiary(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 339
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->tertiary:I
    return-object p0
.end method

.method public withTertiaryContainer(I)Lcom/google/android/material/color/utilities/Scheme;
  .registers 2
  .line 367
    iput p1, p0, Lcom/google/android/material/color/utilities/Scheme;->tertiaryContainer:I
    return-object p0
.end method
