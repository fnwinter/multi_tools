.class public final Lcom/google/android/material/color/utilities/DynamicColor;
.super Ljava/lang/Object;
.source "DynamicColor.java"

.field public final background:Ljava/util/function/Function;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/function/Function<",
      "Lcom/google/android/material/color/utilities/DynamicScheme;",
      "Lcom/google/android/material/color/utilities/DynamicColor;",
      ">;"
    }
  .end annotation
.end field

.field public final contrastCurve:Lcom/google/android/material/color/utilities/ContrastCurve;

.field private final hctCache:Ljava/util/HashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashMap<",
      "Lcom/google/android/material/color/utilities/DynamicScheme;",
      "Lcom/google/android/material/color/utilities/Hct;",
      ">;"
    }
  .end annotation
.end field

.field public final isBackground:Z

.field public final name:Ljava/lang/String;

.field public final opacity:Ljava/util/function/Function;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/function/Function<",
      "Lcom/google/android/material/color/utilities/DynamicScheme;",
      "Ljava/lang/Double;",
      ">;"
    }
  .end annotation
.end field

.field public final palette:Ljava/util/function/Function;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/function/Function<",
      "Lcom/google/android/material/color/utilities/DynamicScheme;",
      "Lcom/google/android/material/color/utilities/TonalPalette;",
      ">;"
    }
  .end annotation
.end field

.field public final secondBackground:Ljava/util/function/Function;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/function/Function<",
      "Lcom/google/android/material/color/utilities/DynamicScheme;",
      "Lcom/google/android/material/color/utilities/DynamicColor;",
      ">;"
    }
  .end annotation
.end field

.field public final tone:Ljava/util/function/Function;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/function/Function<",
      "Lcom/google/android/material/color/utilities/DynamicScheme;",
      "Ljava/lang/Double;",
      ">;"
    }
  .end annotation
.end field

.field public final toneDeltaPair:Ljava/util/function/Function;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/function/Function<",
      "Lcom/google/android/material/color/utilities/DynamicScheme;",
      "Lcom/google/android/material/color/utilities/ToneDeltaPair;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(Ljava/lang/String;Ljava/util/function/Function;Ljava/util/function/Function;ZLjava/util/function/Function;Ljava/util/function/Function;Lcom/google/android/material/color/utilities/ContrastCurve;Ljava/util/function/Function;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/function/Function<",
      "Lcom/google/android/material/color/utilities/DynamicScheme;",
      "Lcom/google/android/material/color/utilities/TonalPalette;",
      ">;",
      "Ljava/util/function/Function<",
      "Lcom/google/android/material/color/utilities/DynamicScheme;",
      "Ljava/lang/Double;",
      ">;Z",
      "Ljava/util/function/Function<",
      "Lcom/google/android/material/color/utilities/DynamicScheme;",
      "Lcom/google/android/material/color/utilities/DynamicColor;",
      ">;",
      "Ljava/util/function/Function<",
      "Lcom/google/android/material/color/utilities/DynamicScheme;",
      "Lcom/google/android/material/color/utilities/DynamicColor;",
      ">;",
      "Lcom/google/android/material/color/utilities/ContrastCurve;",
      "Ljava/util/function/Function<",
      "Lcom/google/android/material/color/utilities/DynamicScheme;",
      "Lcom/google/android/material/color/utilities/ToneDeltaPair;",
      ">;)V"
    }
  .end annotation
  .registers 10
  .line 110
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 71
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/color/utilities/DynamicColor;->hctCache:Ljava/util/HashMap;
  .line 112
    iput-object p1, p0, Lcom/google/android/material/color/utilities/DynamicColor;->name:Ljava/lang/String;
  .line 113
    iput-object p2, p0, Lcom/google/android/material/color/utilities/DynamicColor;->palette:Ljava/util/function/Function;
  .line 114
    iput-object p3, p0, Lcom/google/android/material/color/utilities/DynamicColor;->tone:Ljava/util/function/Function;
  .line 115
    iput-boolean p4, p0, Lcom/google/android/material/color/utilities/DynamicColor;->isBackground:Z
  .line 116
    iput-object p5, p0, Lcom/google/android/material/color/utilities/DynamicColor;->background:Ljava/util/function/Function;
  .line 117
    iput-object p6, p0, Lcom/google/android/material/color/utilities/DynamicColor;->secondBackground:Ljava/util/function/Function;
  .line 118
    iput-object p7, p0, Lcom/google/android/material/color/utilities/DynamicColor;->contrastCurve:Lcom/google/android/material/color/utilities/ContrastCurve;
  .line 119
    iput-object p8, p0, Lcom/google/android/material/color/utilities/DynamicColor;->toneDeltaPair:Ljava/util/function/Function;
    const/4 p1, 0
  .line 120
    iput-object p1, p0, Lcom/google/android/material/color/utilities/DynamicColor;->opacity:Ljava/util/function/Function;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/function/Function;Ljava/util/function/Function;ZLjava/util/function/Function;Ljava/util/function/Function;Lcom/google/android/material/color/utilities/ContrastCurve;Ljava/util/function/Function;Ljava/util/function/Function;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/function/Function<",
      "Lcom/google/android/material/color/utilities/DynamicScheme;",
      "Lcom/google/android/material/color/utilities/TonalPalette;",
      ">;",
      "Ljava/util/function/Function<",
      "Lcom/google/android/material/color/utilities/DynamicScheme;",
      "Ljava/lang/Double;",
      ">;Z",
      "Ljava/util/function/Function<",
      "Lcom/google/android/material/color/utilities/DynamicScheme;",
      "Lcom/google/android/material/color/utilities/DynamicColor;",
      ">;",
      "Ljava/util/function/Function<",
      "Lcom/google/android/material/color/utilities/DynamicScheme;",
      "Lcom/google/android/material/color/utilities/DynamicColor;",
      ">;",
      "Lcom/google/android/material/color/utilities/ContrastCurve;",
      "Ljava/util/function/Function<",
      "Lcom/google/android/material/color/utilities/DynamicScheme;",
      "Lcom/google/android/material/color/utilities/ToneDeltaPair;",
      ">;",
      "Ljava/util/function/Function<",
      "Lcom/google/android/material/color/utilities/DynamicScheme;",
      "Ljava/lang/Double;",
      ">;)V"
    }
  .end annotation
  .registers 11
  .line 132
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 71
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/color/utilities/DynamicColor;->hctCache:Ljava/util/HashMap;
  .line 133
    iput-object p1, p0, Lcom/google/android/material/color/utilities/DynamicColor;->name:Ljava/lang/String;
  .line 134
    iput-object p2, p0, Lcom/google/android/material/color/utilities/DynamicColor;->palette:Ljava/util/function/Function;
  .line 135
    iput-object p3, p0, Lcom/google/android/material/color/utilities/DynamicColor;->tone:Ljava/util/function/Function;
  .line 136
    iput-boolean p4, p0, Lcom/google/android/material/color/utilities/DynamicColor;->isBackground:Z
  .line 137
    iput-object p5, p0, Lcom/google/android/material/color/utilities/DynamicColor;->background:Ljava/util/function/Function;
  .line 138
    iput-object p6, p0, Lcom/google/android/material/color/utilities/DynamicColor;->secondBackground:Ljava/util/function/Function;
  .line 139
    iput-object p7, p0, Lcom/google/android/material/color/utilities/DynamicColor;->contrastCurve:Lcom/google/android/material/color/utilities/ContrastCurve;
  .line 140
    iput-object p8, p0, Lcom/google/android/material/color/utilities/DynamicColor;->toneDeltaPair:Ljava/util/function/Function;
  .line 141
    iput-object p9, p0, Lcom/google/android/material/color/utilities/DynamicColor;->opacity:Ljava/util/function/Function;
    return-void
.end method

.method public static enableLightForeground(D)D
  .registers 3
  .line 493
    invoke-static { p0, p1 }, Lcom/google/android/material/color/utilities/DynamicColor;->tonePrefersLightForeground(D)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p0, p1 }, Lcom/google/android/material/color/utilities/DynamicColor;->toneAllowsLightForeground(D)Z
    move-result v0
    if-nez v0, :L0
    const-wide p0, 4632092954238910464L
  :L0
    return-wide p0
.end method

.method public static foregroundTone(DD)D
  .registers 14
  .line 462
    invoke-static { p0, p1, p2, p3 }, Lcom/google/android/material/color/utilities/Contrast;->lighterUnsafe(DD)D
    move-result-wide v0
  .line 463
    invoke-static { p0, p1, p2, p3 }, Lcom/google/android/material/color/utilities/Contrast;->darkerUnsafe(DD)D
    move-result-wide v2
  .line 464
    invoke-static { v0, v1, p0, p1 }, Lcom/google/android/material/color/utilities/Contrast;->ratioOfTones(DD)D
    move-result-wide v4
  .line 465
    invoke-static { v2, v3, p0, p1 }, Lcom/google/android/material/color/utilities/Contrast;->ratioOfTones(DD)D
    move-result-wide v6
  .line 466
    invoke-static { p0, p1 }, Lcom/google/android/material/color/utilities/DynamicColor;->tonePrefersLightForeground(D)Z
    move-result p0
    if-eqz p0, :L4
    sub-double p0, v4, v6
  .line 477
    invoke-static { p0, p1 }, Ljava/lang/Math;->abs(D)D
    move-result-wide p0
    const-wide v8, 4591870180066957722L
    cmpg-double p0, p0, v8
    if-gez p0, :L0
    cmpg-double p0, v4, p2
    if-gez p0, :L0
    cmpg-double p0, v6, p2
    if-gez p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    cmpl-double p1, v4, p2
    if-gez p1, :L3
    cmpl-double p1, v4, v6
    if-gez p1, :L3
    if-eqz p0, :L2
    goto :L3
  :L2
    return-wide v2
  :L3
    return-wide v0
  :L4
    cmpl-double p0, v6, p2
    if-gez p0, :L5
    cmpl-double p0, v6, v4
    if-ltz p0, :L6
  :L5
    move-wide v0, v2
  :L6
    return-wide v0
.end method

.method public static fromArgb(Ljava/lang/String;I)Lcom/google/android/material/color/utilities/DynamicColor;
  .registers 4
  .line 231
    invoke-static { p1 }, Lcom/google/android/material/color/utilities/Hct;->fromInt(I)Lcom/google/android/material/color/utilities/Hct;
    move-result-object v0
  .line 232
    invoke-static { p1 }, Lcom/google/android/material/color/utilities/TonalPalette;->fromInt(I)Lcom/google/android/material/color/utilities/TonalPalette;
    move-result-object p1
  .line 233
    new-instance v1, Lcom/google/android/material/color/utilities/DynamicColor$$ExternalSyntheticLambda0;
    invoke-direct { v1, p1 }, Lcom/google/android/material/color/utilities/DynamicColor$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/material/color/utilities/TonalPalette;)V
    new-instance p1, Lcom/google/android/material/color/utilities/DynamicColor$$ExternalSyntheticLambda1;
    invoke-direct { p1, v0 }, Lcom/google/android/material/color/utilities/DynamicColor$$ExternalSyntheticLambda1;-><init>(Lcom/google/android/material/color/utilities/Hct;)V
    invoke-static { p0, v1, p1 }, Lcom/google/android/material/color/utilities/DynamicColor;->fromPalette(Ljava/lang/String;Ljava/util/function/Function;Ljava/util/function/Function;)Lcom/google/android/material/color/utilities/DynamicColor;
    move-result-object p0
    return-object p0
.end method

.method public static fromPalette(Ljava/lang/String;Ljava/util/function/Function;Ljava/util/function/Function;)Lcom/google/android/material/color/utilities/DynamicColor;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/function/Function<",
      "Lcom/google/android/material/color/utilities/DynamicScheme;",
      "Lcom/google/android/material/color/utilities/TonalPalette;",
      ">;",
      "Ljava/util/function/Function<",
      "Lcom/google/android/material/color/utilities/DynamicScheme;",
      "Ljava/lang/Double;",
      ">;)",
      "Lcom/google/android/material/color/utilities/DynamicColor;"
    }
  .end annotation
  .registers 13
  .line 170
    new-instance v9, Lcom/google/android/material/color/utilities/DynamicColor;
    const/4 v7, 0
    const/4 v8, 0
    const/4 v4, 0
    const/4 v5, 0
    const/4 v6, 0
    move-object v0, v9
    move-object v1, p0
    move-object v2, p1
    move-object v3, p2
    invoke-direct/range { v0 .. v8 }, Lcom/google/android/material/color/utilities/DynamicColor;-><init>(Ljava/lang/String;Ljava/util/function/Function;Ljava/util/function/Function;ZLjava/util/function/Function;Ljava/util/function/Function;Lcom/google/android/material/color/utilities/ContrastCurve;Ljava/util/function/Function;)V
    return-object v9
.end method

.method public static fromPalette(Ljava/lang/String;Ljava/util/function/Function;Ljava/util/function/Function;Z)Lcom/google/android/material/color/utilities/DynamicColor;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/function/Function<",
      "Lcom/google/android/material/color/utilities/DynamicScheme;",
      "Lcom/google/android/material/color/utilities/TonalPalette;",
      ">;",
      "Ljava/util/function/Function<",
      "Lcom/google/android/material/color/utilities/DynamicScheme;",
      "Ljava/lang/Double;",
      ">;Z)",
      "Lcom/google/android/material/color/utilities/DynamicColor;"
    }
  .end annotation
  .registers 14
  .line 210
    new-instance v9, Lcom/google/android/material/color/utilities/DynamicColor;
    const/4 v7, 0
    const/4 v8, 0
    const/4 v5, 0
    const/4 v6, 0
    move-object v0, v9
    move-object v1, p0
    move-object v2, p1
    move-object v3, p2
    move v4, p3
    invoke-direct/range { v0 .. v8 }, Lcom/google/android/material/color/utilities/DynamicColor;-><init>(Ljava/lang/String;Ljava/util/function/Function;Ljava/util/function/Function;ZLjava/util/function/Function;Ljava/util/function/Function;Lcom/google/android/material/color/utilities/ContrastCurve;Ljava/util/function/Function;)V
    return-object v9
.end method

.method static synthetic lambda$fromArgb$0(Lcom/google/android/material/color/utilities/TonalPalette;Lcom/google/android/material/color/utilities/DynamicScheme;)Lcom/google/android/material/color/utilities/TonalPalette;
  .registers 2
    return-object p0
.end method

.method static synthetic lambda$fromArgb$1(Lcom/google/android/material/color/utilities/Hct;Lcom/google/android/material/color/utilities/DynamicScheme;)Ljava/lang/Double;
  .registers 2
  .line 233
    invoke-virtual { p0 }, Lcom/google/android/material/color/utilities/Hct;->getTone()D
    move-result-wide p0
    invoke-static { p0, p1 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object p0
    return-object p0
.end method

.method public static toneAllowsLightForeground(D)Z
  .registers 4
  .line 515
    invoke-static { p0, p1 }, Ljava/lang/Math;->round(D)J
    move-result-wide p0
    const-wide/16 v0, 49
    cmp-long p0, p0, v0
    if-gtz p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public static tonePrefersLightForeground(D)Z
  .registers 4
  .line 510
    invoke-static { p0, p1 }, Ljava/lang/Math;->round(D)J
    move-result-wide p0
    const-wide/16 v0, 60
    cmp-long p0, p0, v0
    if-gez p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public getArgb(Lcom/google/android/material/color/utilities/DynamicScheme;)I
  .registers 7
  .line 243
    invoke-virtual { p0, p1 }, Lcom/google/android/material/color/utilities/DynamicColor;->getHct(Lcom/google/android/material/color/utilities/DynamicScheme;)Lcom/google/android/material/color/utilities/Hct;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/android/material/color/utilities/Hct;->toInt()I
    move-result v0
  .line 244
    iget-object v1, p0, Lcom/google/android/material/color/utilities/DynamicColor;->opacity:Ljava/util/function/Function;
    if-nez v1, :L0
    return v0
  :L0
  .line 247
    invoke-interface { v1, p1 }, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Double;
    invoke-virtual { p1 }, Ljava/lang/Double;->doubleValue()D
    move-result-wide v1
    const-wide v3, 4643176031446892544L
    mul-double/2addr v1, v3
  .line 248
    invoke-static { v1, v2 }, Ljava/lang/Math;->round(D)J
    move-result-wide v1
    long-to-int p1, v1
    const/4 v1, 0
    const/16 v2, 255
    invoke-static { v1, v2, p1 }, Lcom/google/android/material/color/utilities/MathUtils;->clampInt(III)I
    move-result p1
    const v1, 16777215
    and-int/2addr v0, v1
    shl-int/lit8 p1, p1, 24
    or-int/2addr p1, v0
    return p1
.end method

.method public getHct(Lcom/google/android/material/color/utilities/DynamicScheme;)Lcom/google/android/material/color/utilities/Hct;
  .registers 5
  .line 260
    iget-object v0, p0, Lcom/google/android/material/color/utilities/DynamicColor;->hctCache:Ljava/util/HashMap;
    invoke-virtual { v0, p1 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/color/utilities/Hct;
    if-eqz v0, :L0
    return-object v0
  :L0
  .line 270
    invoke-virtual { p0, p1 }, Lcom/google/android/material/color/utilities/DynamicColor;->getTone(Lcom/google/android/material/color/utilities/DynamicScheme;)D
    move-result-wide v0
  .line 271
    iget-object v2, p0, Lcom/google/android/material/color/utilities/DynamicColor;->palette:Ljava/util/function/Function;
    invoke-interface { v2, p1 }, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/android/material/color/utilities/TonalPalette;
    invoke-virtual { v2, v0, v1 }, Lcom/google/android/material/color/utilities/TonalPalette;->getHct(D)Lcom/google/android/material/color/utilities/Hct;
    move-result-object v0
  .line 273
    iget-object v1, p0, Lcom/google/android/material/color/utilities/DynamicColor;->hctCache:Ljava/util/HashMap;
    invoke-virtual { v1 }, Ljava/util/HashMap;->size()I
    move-result v1
    const/4 v2, 4
    if-le v1, v2, :L1
  .line 274
    iget-object v1, p0, Lcom/google/android/material/color/utilities/DynamicColor;->hctCache:Ljava/util/HashMap;
    invoke-virtual { v1 }, Ljava/util/HashMap;->clear()V
  :L1
  .line 277
    iget-object v1, p0, Lcom/google/android/material/color/utilities/DynamicColor;->hctCache:Ljava/util/HashMap;
    invoke-virtual { v1, p1, v0 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-object v0
.end method

.method public getTone(Lcom/google/android/material/color/utilities/DynamicScheme;)D
  .registers 32
    move-object/from16 v0, p0
    move-object/from16 v1, p1
  .line 283
    iget-wide v2, v1, Lcom/google/android/material/color/utilities/DynamicScheme;->contrastLevel:D
    const-wide/16 v4, 0
    cmpg-double v2, v2, v4
    if-gez v2, :L0
    const/4 v2, 1
    goto :L1
  :L0
    const/4 v2, 0
  :L1
  .line 286
    iget-object v7, v0, Lcom/google/android/material/color/utilities/DynamicColor;->toneDeltaPair:Ljava/util/function/Function;
    if-eqz v7, :L27
  .line 287
    invoke-interface { v7, v1 }, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Lcom/google/android/material/color/utilities/ToneDeltaPair;
  .line 288
    invoke-virtual { v7 }, Lcom/google/android/material/color/utilities/ToneDeltaPair;->getRoleA()Lcom/google/android/material/color/utilities/DynamicColor;
    move-result-object v16
  .line 289
    invoke-virtual { v7 }, Lcom/google/android/material/color/utilities/ToneDeltaPair;->getRoleB()Lcom/google/android/material/color/utilities/DynamicColor;
    move-result-object v17
  .line 290
    invoke-virtual { v7 }, Lcom/google/android/material/color/utilities/ToneDeltaPair;->getDelta()D
    move-result-wide v18
  .line 291
    invoke-virtual { v7 }, Lcom/google/android/material/color/utilities/ToneDeltaPair;->getPolarity()Lcom/google/android/material/color/utilities/TonePolarity;
    move-result-object v6
  .line 292
    invoke-virtual { v7 }, Lcom/google/android/material/color/utilities/ToneDeltaPair;->getStayTogether()Z
    move-result v7
  .line 294
    iget-object v3, v0, Lcom/google/android/material/color/utilities/DynamicColor;->background:Ljava/util/function/Function;
    invoke-interface { v3, v1 }, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/google/android/material/color/utilities/DynamicColor;
  .line 295
    invoke-virtual { v3, v1 }, Lcom/google/android/material/color/utilities/DynamicColor;->getTone(Lcom/google/android/material/color/utilities/DynamicScheme;)D
    move-result-wide v8
  .line 297
    sget-object v3, Lcom/google/android/material/color/utilities/TonePolarity;->NEARER:Lcom/google/android/material/color/utilities/TonePolarity;
    if-eq v6, v3, :L4
    sget-object v3, Lcom/google/android/material/color/utilities/TonePolarity;->LIGHTER:Lcom/google/android/material/color/utilities/TonePolarity;
    if-ne v6, v3, :L2
    iget-boolean v3, v1, Lcom/google/android/material/color/utilities/DynamicScheme;->isDark:Z
    if-eqz v3, :L4
  :L2
    sget-object v3, Lcom/google/android/material/color/utilities/TonePolarity;->DARKER:Lcom/google/android/material/color/utilities/TonePolarity;
    if-ne v6, v3, :L3
    iget-boolean v3, v1, Lcom/google/android/material/color/utilities/DynamicScheme;->isDark:Z
    if-eqz v3, :L3
    goto :L4
  :L3
    const/4 v3, 0
    goto :L5
  :L4
    const/4 v3, 1
  :L5
    if-eqz v3, :L6
    move-object/from16 v6, v16
    goto :L7
  :L6
    move-object/from16 v6, v17
  :L7
    if-eqz v3, :L8
    move-object/from16 v3, v17
    goto :L9
  :L8
    move-object/from16 v3, v16
  :L9
  .line 303
    iget-object v12, v0, Lcom/google/android/material/color/utilities/DynamicColor;->name:Ljava/lang/String;
    iget-object v13, v6, Lcom/google/android/material/color/utilities/DynamicColor;->name:Ljava/lang/String;
    invoke-virtual { v12, v13 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v12
  .line 304
    iget-boolean v13, v1, Lcom/google/android/material/color/utilities/DynamicScheme;->isDark:Z
    if-eqz v13, :L10
    const-wide/high16 v20, 16368
    goto :L11
  :L10
    const-wide/high16 v20, -16400
  :L11
  .line 307
    iget-object v13, v6, Lcom/google/android/material/color/utilities/DynamicColor;->contrastCurve:Lcom/google/android/material/color/utilities/ContrastCurve;
    iget-wide v4, v1, Lcom/google/android/material/color/utilities/DynamicScheme;->contrastLevel:D
    invoke-virtual { v13, v4, v5 }, Lcom/google/android/material/color/utilities/ContrastCurve;->get(D)D
    move-result-wide v4
  .line 308
    iget-object v13, v3, Lcom/google/android/material/color/utilities/DynamicColor;->contrastCurve:Lcom/google/android/material/color/utilities/ContrastCurve;
    iget-wide v14, v1, Lcom/google/android/material/color/utilities/DynamicScheme;->contrastLevel:D
    invoke-virtual { v13, v14, v15 }, Lcom/google/android/material/color/utilities/ContrastCurve;->get(D)D
    move-result-wide v13
  .line 312
    iget-object v6, v6, Lcom/google/android/material/color/utilities/DynamicColor;->tone:Ljava/util/function/Function;
    invoke-interface { v6, v1 }, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/Double;
    invoke-virtual { v6 }, Ljava/lang/Double;->doubleValue()D
    move-result-wide v10
  .line 315
    invoke-static { v8, v9, v10, v11 }, Lcom/google/android/material/color/utilities/Contrast;->ratioOfTones(DD)D
    move-result-wide v22
    cmpl-double v6, v22, v4
    if-ltz v6, :L12
    goto :L13
  :L12
  .line 317
    invoke-static { v8, v9, v4, v5 }, Lcom/google/android/material/color/utilities/DynamicColor;->foregroundTone(DD)D
    move-result-wide v10
  :L13
  .line 319
    iget-object v3, v3, Lcom/google/android/material/color/utilities/DynamicColor;->tone:Ljava/util/function/Function;
    invoke-interface { v3, v1 }, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Double;
    move-wide/from16 v22, v10
    invoke-virtual { v1 }, Ljava/lang/Double;->doubleValue()D
    move-result-wide v10
  .line 322
    invoke-static { v8, v9, v10, v11 }, Lcom/google/android/material/color/utilities/Contrast;->ratioOfTones(DD)D
    move-result-wide v24
    cmpl-double v1, v24, v13
    if-ltz v1, :L14
    goto :L15
  :L14
  .line 324
    invoke-static { v8, v9, v13, v14 }, Lcom/google/android/material/color/utilities/DynamicColor;->foregroundTone(DD)D
    move-result-wide v10
  :L15
    if-eqz v2, :L16
  .line 329
    invoke-static { v8, v9, v4, v5 }, Lcom/google/android/material/color/utilities/DynamicColor;->foregroundTone(DD)D
    move-result-wide v10
  .line 330
    invoke-static { v8, v9, v13, v14 }, Lcom/google/android/material/color/utilities/DynamicColor;->foregroundTone(DD)D
    move-result-wide v1
    move-wide/from16 v22, v10
    move-wide v10, v1
  :L16
    sub-double v1, v10, v22
    mul-double v1, v1, v20
    cmpg-double v1, v1, v18
    if-gez v1, :L17
    mul-double v1, v18, v20
    add-double v28, v22, v1
    const-wide/16 v24, 0
    const-wide/high16 v26, 16473
  .line 336
    invoke-static/range { v24 .. v29 }, Lcom/google/android/material/color/utilities/MathUtils;->clampDouble(DDD)D
    move-result-wide v10
    sub-double v3, v10, v22
    mul-double v3, v3, v20
    cmpg-double v3, v3, v18
    if-gez v3, :L17
    const-wide/high16 v26, 16473
    sub-double v28, v10, v1
    const-wide/16 v24, 0
  .line 340
    invoke-static/range { v24 .. v29 }, Lcom/google/android/material/color/utilities/MathUtils;->clampDouble(DDD)D
    move-result-wide v22
  :L17
    const-wide/high16 v1, 16457
    cmpg-double v3, v1, v22
    const-wide/high16 v1, 16462
    if-gtz v3, :L20
    cmpg-double v3, v22, v1
    if-gez v3, :L20
    const-wide/16 v3, 0
    cmpl-double v3, v20, v3
    if-lez v3, :L18
    mul-double v18, v18, v20
    add-double v3, v18, v1
  .line 350
    invoke-static { v10, v11, v3, v4 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v3
    move-wide/from16 v22, v1
    move-wide v1, v3
    goto :L25
  :L18
    mul-double v18, v18, v20
    const-wide v1, 4632092954238910464L
    add-double v3, v18, v1
  .line 353
    invoke-static { v10, v11, v3, v4 }, Ljava/lang/Math;->min(DD)D
    move-result-wide v1
  :L19
    const-wide v22, 4632092954238910464L
    goto :L25
  :L20
    const-wide/high16 v3, 16457
    cmpg-double v3, v3, v10
    if-gtz v3, :L24
    cmpg-double v3, v10, v1
    if-gez v3, :L24
    if-eqz v7, :L22
    const-wide/16 v3, 0
    cmpl-double v3, v20, v3
    if-lez v3, :L21
    mul-double v18, v18, v20
    add-double v3, v18, v1
  .line 361
    invoke-static { v10, v11, v3, v4 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v1
    const-wide/high16 v22, 16462
    goto :L25
  :L21
    mul-double v18, v18, v20
    const-wide v1, 4632092954238910464L
    add-double v3, v18, v1
  .line 364
    invoke-static { v10, v11, v3, v4 }, Ljava/lang/Math;->min(DD)D
    move-result-wide v1
    goto :L19
  :L22
    const-wide/16 v3, 0
    cmpl-double v1, v20, v3
    if-lez v1, :L23
    const-wide/high16 v1, 16462
    goto :L25
  :L23
    const-wide v1, 4632092954238910464L
    goto :L25
  :L24
    move-wide v1, v10
  :L25
    if-eqz v12, :L26
    move-wide/from16 v1, v22
  :L26
    return-wide v1
  :L27
    move-wide v3, v4
  .line 380
    iget-object v5, v0, Lcom/google/android/material/color/utilities/DynamicColor;->tone:Ljava/util/function/Function;
    invoke-interface { v5, v1 }, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/Double;
    invoke-virtual { v5 }, Ljava/lang/Double;->doubleValue()D
    move-result-wide v5
  .line 382
    iget-object v7, v0, Lcom/google/android/material/color/utilities/DynamicColor;->background:Ljava/util/function/Function;
    if-nez v7, :L28
    return-wide v5
  :L28
  .line 386
    invoke-interface { v7, v1 }, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Lcom/google/android/material/color/utilities/DynamicColor;
    invoke-virtual { v7, v1 }, Lcom/google/android/material/color/utilities/DynamicColor;->getTone(Lcom/google/android/material/color/utilities/DynamicScheme;)D
    move-result-wide v7
  .line 388
    iget-object v9, v0, Lcom/google/android/material/color/utilities/DynamicColor;->contrastCurve:Lcom/google/android/material/color/utilities/ContrastCurve;
    iget-wide v10, v1, Lcom/google/android/material/color/utilities/DynamicScheme;->contrastLevel:D
    invoke-virtual { v9, v10, v11 }, Lcom/google/android/material/color/utilities/ContrastCurve;->get(D)D
    move-result-wide v9
  .line 390
    invoke-static { v7, v8, v5, v6 }, Lcom/google/android/material/color/utilities/Contrast;->ratioOfTones(DD)D
    move-result-wide v11
    cmpl-double v11, v11, v9
    if-ltz v11, :L29
    goto :L30
  :L29
  .line 394
    invoke-static { v7, v8, v9, v10 }, Lcom/google/android/material/color/utilities/DynamicColor;->foregroundTone(DD)D
    move-result-wide v5
  :L30
    if-eqz v2, :L31
  .line 398
    invoke-static { v7, v8, v9, v10 }, Lcom/google/android/material/color/utilities/DynamicColor;->foregroundTone(DD)D
    move-result-wide v5
  :L31
  .line 401
    iget-boolean v2, v0, Lcom/google/android/material/color/utilities/DynamicColor;->isBackground:Z
    if-eqz v2, :L33
    const-wide/high16 v11, 16457
    cmpg-double v2, v11, v5
    if-gtz v2, :L33
    const-wide/high16 v11, 16462
    cmpg-double v2, v5, v11
    if-gez v2, :L33
    const-wide v13, 4632092954238910464L
  .line 403
    invoke-static { v13, v14, v7, v8 }, Lcom/google/android/material/color/utilities/Contrast;->ratioOfTones(DD)D
    move-result-wide v5
    cmpl-double v2, v5, v9
    if-ltz v2, :L32
    move-wide v12, v13
    goto :L34
  :L32
    move-wide v12, v11
    goto :L34
  :L33
    move-wide v12, v5
  :L34
  .line 410
    iget-object v2, v0, Lcom/google/android/material/color/utilities/DynamicColor;->secondBackground:Ljava/util/function/Function;
    if-eqz v2, :L44
  .line 413
    iget-object v2, v0, Lcom/google/android/material/color/utilities/DynamicColor;->background:Ljava/util/function/Function;
    invoke-interface { v2, v1 }, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/android/material/color/utilities/DynamicColor;
    invoke-virtual { v2, v1 }, Lcom/google/android/material/color/utilities/DynamicColor;->getTone(Lcom/google/android/material/color/utilities/DynamicScheme;)D
    move-result-wide v5
  .line 414
    iget-object v2, v0, Lcom/google/android/material/color/utilities/DynamicColor;->secondBackground:Ljava/util/function/Function;
    invoke-interface { v2, v1 }, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/android/material/color/utilities/DynamicColor;
    invoke-virtual { v2, v1 }, Lcom/google/android/material/color/utilities/DynamicColor;->getTone(Lcom/google/android/material/color/utilities/DynamicScheme;)D
    move-result-wide v1
  .line 416
    invoke-static { v5, v6, v1, v2 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v7
  .line 417
    invoke-static { v5, v6, v1, v2 }, Ljava/lang/Math;->min(DD)D
    move-result-wide v14
  .line 419
    invoke-static { v7, v8, v12, v13 }, Lcom/google/android/material/color/utilities/Contrast;->ratioOfTones(DD)D
    move-result-wide v16
    cmpl-double v11, v16, v9
    if-ltz v11, :L35
  .line 420
    invoke-static { v14, v15, v12, v13 }, Lcom/google/android/material/color/utilities/Contrast;->ratioOfTones(DD)D
    move-result-wide v16
    cmpl-double v11, v16, v9
    if-ltz v11, :L35
    return-wide v12
  :L35
  .line 426
    invoke-static { v7, v8, v9, v10 }, Lcom/google/android/material/color/utilities/Contrast;->lighter(DD)D
    move-result-wide v7
  .line 430
    invoke-static { v14, v15, v9, v10 }, Lcom/google/android/material/color/utilities/Contrast;->darker(DD)D
    move-result-wide v9
  .line 433
    new-instance v11, Ljava/util/ArrayList;
    invoke-direct { v11 }, Ljava/util/ArrayList;-><init>()V
    const-wide/high16 v12, -16400
    cmpl-double v14, v7, v12
    if-eqz v14, :L36
  .line 435
    invoke-static { v7, v8 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object v15
    invoke-virtual { v11, v15 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L36
    cmpl-double v12, v9, v12
    if-eqz v12, :L37
  .line 438
    invoke-static { v9, v10 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object v13
    invoke-virtual { v11, v13 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L37
  .line 442
    invoke-static { v5, v6 }, Lcom/google/android/material/color/utilities/DynamicColor;->tonePrefersLightForeground(D)Z
    move-result v5
    if-nez v5, :L42
  .line 443
    invoke-static { v1, v2 }, Lcom/google/android/material/color/utilities/DynamicColor;->tonePrefersLightForeground(D)Z
    move-result v1
    if-eqz v1, :L38
    goto :L42
  :L38
  .line 447
    invoke-virtual { v11 }, Ljava/util/ArrayList;->size()I
    move-result v1
    const/4 v2, 1
    if-ne v1, v2, :L39
    const/4 v1, 0
  .line 448
    invoke-virtual { v11, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Double;
    invoke-virtual { v1 }, Ljava/lang/Double;->doubleValue()D
    move-result-wide v1
    return-wide v1
  :L39
    if-nez v12, :L40
    move-wide v4, v3
    goto :L41
  :L40
    move-wide v4, v9
  :L41
    return-wide v4
  :L42
    if-nez v14, :L43
    const-wide/high16 v7, 16473
  :L43
    return-wide v7
  :L44
    return-wide v12
.end method
