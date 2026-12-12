.class public Lcom/google/android/material/color/utilities/SchemeVibrant;
.super Lcom/google/android/material/color/utilities/DynamicScheme;
.source "SchemeVibrant.java"

.field private final static HUES:[D

.field private final static SECONDARY_ROTATIONS:[D

.field private final static TERTIARY_ROTATIONS:[D

.method static constructor <clinit>()V
  .registers 2
    const/16 v0, 9
  .line 30
    new-array v1, v0, [D
    fill-array-data v1, :L0
    sput-object v1, Lcom/google/android/material/color/utilities/SchemeVibrant;->HUES:[D
  .line 31
    new-array v1, v0, [D
    fill-array-data v1, :L1
    sput-object v1, Lcom/google/android/material/color/utilities/SchemeVibrant;->SECONDARY_ROTATIONS:[D
  .line 32
    new-array v0, v0, [D
    fill-array-data v0, :L2
    sput-object v0, Lcom/google/android/material/color/utilities/SchemeVibrant;->TERTIARY_ROTATIONS:[D
    return-void
  :L0
  .array-data 8
    0t 0t 0t 0t 0t 0t 0t 0t
    0t 0t 0t 0t 0t -128t 68t 64t
    0t 0t 0t 0t 0t -128t 78t 64t
    0t 0t 0t 0t 0t 64t 89t 64t
    0t 0t 0t 0t 0t 96t 96t 64t
    0t 0t 0t 0t 0t -96t 102t 64t
    0t 0t 0t 0t 0t 96t 111t 64t
    0t 0t 0t 0t 0t -48t 114t 64t
    0t 0t 0t 0t 0t -128t 118t 64t
  .end array-data
  :L1
  .array-data 8
    0t 0t 0t 0t 0t 0t 50t 64t
    0t 0t 0t 0t 0t 0t 46t 64t
    0t 0t 0t 0t 0t 0t 36t 64t
    0t 0t 0t 0t 0t 0t 40t 64t
    0t 0t 0t 0t 0t 0t 46t 64t
    0t 0t 0t 0t 0t 0t 50t 64t
    0t 0t 0t 0t 0t 0t 46t 64t
    0t 0t 0t 0t 0t 0t 40t 64t
    0t 0t 0t 0t 0t 0t 40t 64t
  .end array-data
  :L2
  .array-data 8
    0t 0t 0t 0t 0t -128t 65t 64t
    0t 0t 0t 0t 0t 0t 62t 64t
    0t 0t 0t 0t 0t 0t 52t 64t
    0t 0t 0t 0t 0t 0t 57t 64t
    0t 0t 0t 0t 0t 0t 62t 64t
    0t 0t 0t 0t 0t -128t 65t 64t
    0t 0t 0t 0t 0t 0t 62t 64t
    0t 0t 0t 0t 0t 0t 57t 64t
    0t 0t 0t 0t 0t 0t 57t 64t
  .end array-data
.end method

.method public constructor <init>(Lcom/google/android/material/color/utilities/Hct;ZD)V
  .registers 16
  .line 35
    sget-object v2, Lcom/google/android/material/color/utilities/Variant;->VIBRANT:Lcom/google/android/material/color/utilities/Variant;
  .line 40
    invoke-virtual { p1 }, Lcom/google/android/material/color/utilities/Hct;->getHue()D
    move-result-wide v0
    const-wide/high16 v3, 16489
    invoke-static { v0, v1, v3, v4 }, Lcom/google/android/material/color/utilities/TonalPalette;->fromHueAndChroma(DD)Lcom/google/android/material/color/utilities/TonalPalette;
    move-result-object v6
    sget-object v0, Lcom/google/android/material/color/utilities/SchemeVibrant;->HUES:[D
    sget-object v1, Lcom/google/android/material/color/utilities/SchemeVibrant;->SECONDARY_ROTATIONS:[D
  .line 42
    invoke-static { p1, v0, v1 }, Lcom/google/android/material/color/utilities/DynamicScheme;->getRotatedHue(Lcom/google/android/material/color/utilities/Hct;[D[D)D
    move-result-wide v3
    const-wide/high16 v7, 16440
  .line 41
    invoke-static { v3, v4, v7, v8 }, Lcom/google/android/material/color/utilities/TonalPalette;->fromHueAndChroma(DD)Lcom/google/android/material/color/utilities/TonalPalette;
    move-result-object v7
    sget-object v1, Lcom/google/android/material/color/utilities/SchemeVibrant;->TERTIARY_ROTATIONS:[D
  .line 44
    invoke-static { p1, v0, v1 }, Lcom/google/android/material/color/utilities/DynamicScheme;->getRotatedHue(Lcom/google/android/material/color/utilities/Hct;[D[D)D
    move-result-wide v0
    const-wide/high16 v3, 16448
  .line 43
    invoke-static { v0, v1, v3, v4 }, Lcom/google/android/material/color/utilities/TonalPalette;->fromHueAndChroma(DD)Lcom/google/android/material/color/utilities/TonalPalette;
    move-result-object v8
  .line 45
    invoke-virtual { p1 }, Lcom/google/android/material/color/utilities/Hct;->getHue()D
    move-result-wide v0
    const-wide/high16 v3, 16420
    invoke-static { v0, v1, v3, v4 }, Lcom/google/android/material/color/utilities/TonalPalette;->fromHueAndChroma(DD)Lcom/google/android/material/color/utilities/TonalPalette;
    move-result-object v9
  .line 46
    invoke-virtual { p1 }, Lcom/google/android/material/color/utilities/Hct;->getHue()D
    move-result-wide v0
    const-wide/high16 v3, 16424
    invoke-static { v0, v1, v3, v4 }, Lcom/google/android/material/color/utilities/TonalPalette;->fromHueAndChroma(DD)Lcom/google/android/material/color/utilities/TonalPalette;
    move-result-object v10
    move-object v0, p0
    move-object v1, p1
    move v3, p2
    move-wide v4, p3
  .line 35
    invoke-direct/range { v0 .. v10 }, Lcom/google/android/material/color/utilities/DynamicScheme;-><init>(Lcom/google/android/material/color/utilities/Hct;Lcom/google/android/material/color/utilities/Variant;ZDLcom/google/android/material/color/utilities/TonalPalette;Lcom/google/android/material/color/utilities/TonalPalette;Lcom/google/android/material/color/utilities/TonalPalette;Lcom/google/android/material/color/utilities/TonalPalette;Lcom/google/android/material/color/utilities/TonalPalette;)V
    return-void
.end method
