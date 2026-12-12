.class public final Lcom/google/android/material/shape/MaterialShapes;
.super Ljava/lang/Object;
.source "MaterialShapes.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
  }
.end annotation

.field public final static ARCH:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static ARROW:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static BOOM:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static BUN:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static BURST:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static CIRCLE:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static CLAM_SHELL:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static CLOVER_4:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static CLOVER_8:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static COOKIE_12:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static COOKIE_4:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static COOKIE_6:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static COOKIE_7:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static COOKIE_9:Landroidx/graphics/shapes/RoundedPolygon;

.field private final static CORNER_ROUND_100:Landroidx/graphics/shapes/CornerRounding;

.field private final static CORNER_ROUND_15:Landroidx/graphics/shapes/CornerRounding;

.field private final static CORNER_ROUND_20:Landroidx/graphics/shapes/CornerRounding;

.field private final static CORNER_ROUND_30:Landroidx/graphics/shapes/CornerRounding;

.field private final static CORNER_ROUND_50:Landroidx/graphics/shapes/CornerRounding;

.field public final static DIAMOND:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static FAN:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static FLOWER:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static GEM:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static GHOSTISH:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static HEART:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static OVAL:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static PENTAGON:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static PILL:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static PIXEL_CIRCLE:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static PIXEL_TRIANGLE:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static PUFFY:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static PUFFY_DIAMOND:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static SEMI_CIRCLE:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static SLANTED_SQUARE:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static SOFT_BOOM:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static SOFT_BURST:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static SQUARE:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static SUNNY:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static TRIANGLE:Landroidx/graphics/shapes/RoundedPolygon;

.field public final static VERY_SUNNY:Landroidx/graphics/shapes/RoundedPolygon;

.method static constructor <clinit>()V
  .registers 3
  .line 47
    new-instance v0, Landroidx/graphics/shapes/CornerRounding;
    const v1, 1041865114
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->CORNER_ROUND_15:Landroidx/graphics/shapes/CornerRounding;
  .line 49
    new-instance v0, Landroidx/graphics/shapes/CornerRounding;
    const v1, 1045220557
    invoke-direct { v0, v1, v2 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->CORNER_ROUND_20:Landroidx/graphics/shapes/CornerRounding;
  .line 51
    new-instance v0, Landroidx/graphics/shapes/CornerRounding;
    const v1, 1050253722
    invoke-direct { v0, v1, v2 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->CORNER_ROUND_30:Landroidx/graphics/shapes/CornerRounding;
  .line 53
    new-instance v0, Landroidx/graphics/shapes/CornerRounding;
    const/high16 v1, 16128
    invoke-direct { v0, v1, v2 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->CORNER_ROUND_50:Landroidx/graphics/shapes/CornerRounding;
  .line 55
    new-instance v0, Landroidx/graphics/shapes/CornerRounding;
    const/high16 v1, 16256
    invoke-direct { v0, v1, v2 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->CORNER_ROUND_100:Landroidx/graphics/shapes/CornerRounding;
  .line 59
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getCircle()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    const/4 v1, 1
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->CIRCLE:Landroidx/graphics/shapes/RoundedPolygon;
  .line 62
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getSquare()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->SQUARE:Landroidx/graphics/shapes/RoundedPolygon;
  .line 66
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getSlantedSquare()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->SLANTED_SQUARE:Landroidx/graphics/shapes/RoundedPolygon;
  .line 69
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getArch()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->ARCH:Landroidx/graphics/shapes/RoundedPolygon;
  .line 72
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getFan()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->FAN:Landroidx/graphics/shapes/RoundedPolygon;
  .line 75
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getArrow()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->ARROW:Landroidx/graphics/shapes/RoundedPolygon;
  .line 78
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getSemiCircle()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->SEMI_CIRCLE:Landroidx/graphics/shapes/RoundedPolygon;
    const/high16 v0, -15820
  .line 82
    invoke-static { v0 }, Lcom/google/android/material/shape/MaterialShapes;->getOval(F)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->OVAL:Landroidx/graphics/shapes/RoundedPolygon;
  .line 85
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getPill()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->PILL:Landroidx/graphics/shapes/RoundedPolygon;
    const/high16 v0, -15692
  .line 89
    invoke-static { v0 }, Lcom/google/android/material/shape/MaterialShapes;->getTriangle(F)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v2
    invoke-static { v2, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v2
    sput-object v2, Lcom/google/android/material/shape/MaterialShapes;->TRIANGLE:Landroidx/graphics/shapes/RoundedPolygon;
  .line 92
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getDiamond()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v2
    invoke-static { v2, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v2
    sput-object v2, Lcom/google/android/material/shape/MaterialShapes;->DIAMOND:Landroidx/graphics/shapes/RoundedPolygon;
  .line 95
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getClamShell()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v2
    invoke-static { v2, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v2
    sput-object v2, Lcom/google/android/material/shape/MaterialShapes;->CLAM_SHELL:Landroidx/graphics/shapes/RoundedPolygon;
  .line 98
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getPentagon()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v2
    invoke-static { v2, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v2
    sput-object v2, Lcom/google/android/material/shape/MaterialShapes;->PENTAGON:Landroidx/graphics/shapes/RoundedPolygon;
  .line 102
    invoke-static { v0 }, Lcom/google/android/material/shape/MaterialShapes;->getGem(F)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->GEM:Landroidx/graphics/shapes/RoundedPolygon;
  .line 104
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getSunny()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->SUNNY:Landroidx/graphics/shapes/RoundedPolygon;
  .line 105
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getVerySunny()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->VERY_SUNNY:Landroidx/graphics/shapes/RoundedPolygon;
  .line 106
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getCookie4()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->COOKIE_4:Landroidx/graphics/shapes/RoundedPolygon;
  .line 107
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getCookie6()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->COOKIE_6:Landroidx/graphics/shapes/RoundedPolygon;
  .line 108
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getCookie7()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->COOKIE_7:Landroidx/graphics/shapes/RoundedPolygon;
  .line 109
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getCookie9()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->COOKIE_9:Landroidx/graphics/shapes/RoundedPolygon;
  .line 110
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getCookie12()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->COOKIE_12:Landroidx/graphics/shapes/RoundedPolygon;
  .line 111
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getGhostish()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->GHOSTISH:Landroidx/graphics/shapes/RoundedPolygon;
  .line 112
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getClover4()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->CLOVER_4:Landroidx/graphics/shapes/RoundedPolygon;
  .line 113
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getClover8()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->CLOVER_8:Landroidx/graphics/shapes/RoundedPolygon;
  .line 114
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getBurst()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->BURST:Landroidx/graphics/shapes/RoundedPolygon;
  .line 115
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getSoftBurst()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->SOFT_BURST:Landroidx/graphics/shapes/RoundedPolygon;
  .line 116
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getBoom()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->BOOM:Landroidx/graphics/shapes/RoundedPolygon;
  .line 117
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getSoftBoom()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->SOFT_BOOM:Landroidx/graphics/shapes/RoundedPolygon;
  .line 118
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getFlower()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->FLOWER:Landroidx/graphics/shapes/RoundedPolygon;
  .line 119
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getPuffy()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->PUFFY:Landroidx/graphics/shapes/RoundedPolygon;
  .line 121
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getPuffyDiamond()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->PUFFY_DIAMOND:Landroidx/graphics/shapes/RoundedPolygon;
  .line 122
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getPixelCircle()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->PIXEL_CIRCLE:Landroidx/graphics/shapes/RoundedPolygon;
  .line 124
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getPixelTriangle()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->PIXEL_TRIANGLE:Landroidx/graphics/shapes/RoundedPolygon;
  .line 125
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getBun()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->BUN:Landroidx/graphics/shapes/RoundedPolygon;
  .line 126
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getHeart()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { v0, v1 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/shape/MaterialShapes;->HEART:Landroidx/graphics/shapes/RoundedPolygon;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 557
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static createRotationMatrix(F)Landroid/graphics/Matrix;
  .registers 2
  .line 664
    new-instance v0, Landroid/graphics/Matrix;
    invoke-direct { v0 }, Landroid/graphics/Matrix;-><init>()V
  .line 665
    invoke-virtual { v0, p0 }, Landroid/graphics/Matrix;->setRotate(F)V
    return-object v0
.end method

.method static createScaleMatrix(FF)Landroid/graphics/Matrix;
  .registers 3
  .line 650
    new-instance v0, Landroid/graphics/Matrix;
    invoke-direct { v0 }, Landroid/graphics/Matrix;-><init>()V
  .line 651
    invoke-virtual { v0, p0, p1 }, Landroid/graphics/Matrix;->setScale(FF)V
    return-object v0
.end method

.method public static createShapeDrawable(Landroidx/graphics/shapes/RoundedPolygon;)Landroid/graphics/drawable/ShapeDrawable;
  .registers 3
  .line 572
    new-instance v0, Landroid/graphics/drawable/shapes/PathShape;
    invoke-static { p0 }, Landroidx/graphics/shapes/Shapes_androidKt;->toPath(Landroidx/graphics/shapes/RoundedPolygon;)Landroid/graphics/Path;
    move-result-object p0
    const/high16 v1, 16256
    invoke-direct { v0, p0, v1, v1 }, Landroid/graphics/drawable/shapes/PathShape;-><init>(Landroid/graphics/Path;FF)V
  .line 573
    new-instance p0, Landroid/graphics/drawable/ShapeDrawable;
    invoke-direct { p0, v0 }, Landroid/graphics/drawable/ShapeDrawable;-><init>(Landroid/graphics/drawable/shapes/Shape;)V
    return-object p0
.end method

.method static createSkewMatrix(FF)Landroid/graphics/Matrix;
  .registers 3
  .line 679
    new-instance v0, Landroid/graphics/Matrix;
    invoke-direct { v0 }, Landroid/graphics/Matrix;-><init>()V
  .line 680
    invoke-virtual { v0, p0, p1 }, Landroid/graphics/Matrix;->setSkew(FF)V
    return-object v0
.end method

.method private static customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;",
      ">;IFFZ)",
      "Landroidx/graphics/shapes/RoundedPolygon;"
    }
  .end annotation
  .registers 12
  .line 548
    new-instance v6, Ljava/util/ArrayList;
    invoke-direct { v6 }, Ljava/util/ArrayList;-><init>()V
    move-object v0, p0
    move-object v1, v6
    move v2, p1
    move v3, p2
    move v4, p3
    move v5, p4
  .line 549
    invoke-static/range { v0 .. v5 }, Lcom/google/android/material/shape/MaterialShapes;->repeatAroundCenter(Ljava/util/List;Ljava/util/List;IFFZ)V
  .line 551
    invoke-static { v6 }, Lcom/google/android/material/shape/MaterialShapes;->toVerticesXyArray(Ljava/util/List;)[F
    move-result-object p0
  .line 552
    invoke-static { v6 }, Lcom/google/android/material/shape/MaterialShapes;->toRoundingsList(Ljava/util/List;)Ljava/util/List;
    move-result-object p1
  .line 553
    sget-object p4, Landroidx/graphics/shapes/CornerRounding;->Unrounded:Landroidx/graphics/shapes/CornerRounding;
    invoke-static { p0, p4, p1, p2, p3 }, Landroidx/graphics/shapes/RoundedPolygonKt;->RoundedPolygon([FLandroidx/graphics/shapes/CornerRounding;Ljava/util/List;FF)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object p0
    return-object p0
.end method

.method private static getArch()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 6
  .line 157
    sget-object v4, Landroidx/graphics/shapes/CornerRounding;->Unrounded:Landroidx/graphics/shapes/CornerRounding;
    const/4 v0, 4
    new-array v0, v0, [Landroidx/graphics/shapes/CornerRounding;
    sget-object v1, Lcom/google/android/material/shape/MaterialShapes;->CORNER_ROUND_100:Landroidx/graphics/shapes/CornerRounding;
    const/4 v2, 0
    aput-object v1, v0, v2
    const/4 v2, 1
    aput-object v1, v0, v2
    sget-object v1, Lcom/google/android/material/shape/MaterialShapes;->CORNER_ROUND_20:Landroidx/graphics/shapes/CornerRounding;
    const/4 v2, 2
    aput-object v1, v0, v2
    const/4 v2, 3
    aput-object v1, v0, v2
  .line 164
    invoke-static { v0 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v5
    const/4 v0, 4
    const/high16 v1, 16256
    const/4 v2, 0
    const/4 v3, 0
  .line 158
    invoke-static/range { v0 .. v5 }, Landroidx/graphics/shapes/RoundedPolygonKt;->RoundedPolygon(IFFFLandroidx/graphics/shapes/CornerRounding;Ljava/util/List;)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    const/high16 v1, -15609
  .line 166
    invoke-static { v1 }, Lcom/google/android/material/shape/MaterialShapes;->createRotationMatrix(F)Landroid/graphics/Matrix;
    move-result-object v1
  .line 157
    invoke-static { v0, v1 }, Landroidx/graphics/shapes/Shapes_androidKt;->transformed(Landroidx/graphics/shapes/RoundedPolygon;Landroid/graphics/Matrix;)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getArrow()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 9
  .line 181
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 182
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1063541277
    const/high16 v4, 16128
    invoke-direct { v2, v4, v3 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v5, 1050689929
    const/4 v6, 0
    invoke-direct { v3, v5, v6 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    const/4 v5, 0
    invoke-direct { v1, v2, v3, v5 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 183
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, -1101189349
    const v7, 1065772646
    invoke-direct { v2, v3, v7 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v7, 1045690319
    invoke-direct { v3, v7, v6 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v3, v5 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 184
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1056931054
    const v7, -1104947446
    invoke-direct { v2, v3, v7 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v7, 1046227190
    const/high16 v8, 16256
    invoke-direct { v3, v7, v8 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v3, v5 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 186
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1067240653
    const v7, 1065856532
    invoke-direct { v2, v3, v7 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v7, 1045958754
    invoke-direct { v3, v7, v6 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v3, v5 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/4 v1, 1
    const/4 v2, 0
  .line 187
    invoke-static { v0, v1, v4, v4, v2 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getBoom()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 8
  .line 394
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 395
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1055521767
    const v4, 1050119504
    invoke-direct { v2, v3, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v4, 1004888130
    const/4 v5, 0
    invoke-direct { v3, v4, v5 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    const/4 v6, 0
    invoke-direct { v1, v2, v3, v6 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 396
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, -1118771872
    const/high16 v7, 16128
    invoke-direct { v2, v7, v3 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    invoke-direct { v3, v4, v5 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v3, v6 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/16 v1, 15
    const/4 v2, 0
  .line 397
    invoke-static { v0, v1, v7, v7, v2 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getBun()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 8
  .line 481
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 482
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1061930664
    const/high16 v4, 16128
    invoke-direct { v2, v3, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    const/4 v3, 0
    invoke-direct { v1, v2, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 483
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v5, 1062886965
    const v6, 1057266598
    invoke-direct { v2, v5, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    sget-object v5, Lcom/google/android/material/shape/MaterialShapes;->CORNER_ROUND_100:Landroidx/graphics/shapes/CornerRounding;
    invoke-direct { v1, v2, v5, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 484
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v6, 1065218998
    const v7, 1059162423
    invoke-direct { v2, v6, v7 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v5, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 485
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v6, 1064816345
    const/high16 v7, 16256
    invoke-direct { v2, v6, v7 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v5, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/4 v1, 2
    const/4 v2, 1
  .line 486
    invoke-static { v0, v1, v4, v4, v2 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getBurst()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 9
  .line 378
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 379
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, -1144743002
    const/high16 v4, 16128
    invoke-direct { v2, v4, v3 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v5, 1002740646
    const/4 v6, 0
    invoke-direct { v3, v5, v6 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    const/4 v7, 0
    invoke-direct { v1, v2, v3, v7 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 380
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1058508112
    const v8, 1042401985
    invoke-direct { v2, v3, v8 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    invoke-direct { v3, v5, v6 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v3, v7 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/16 v1, 12
    const/4 v2, 0
  .line 381
    invoke-static { v0, v1, v4, v4, v2 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getCircle()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 2
  .line 130
    sget-object v0, Landroidx/graphics/shapes/RoundedPolygon;->Companion:Landroidx/graphics/shapes/RoundedPolygon$Companion;
    const/16 v1, 10
    invoke-static { v0, v1 }, Landroidx/graphics/shapes/ShapesKt;->circle(Landroidx/graphics/shapes/RoundedPolygon$Companion;I)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getClamShell()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 9
  .line 250
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 251
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1043274400
    const v4, 1062685639
    invoke-direct { v2, v3, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v4, 1042469093
    const/4 v5, 0
    invoke-direct { v3, v4, v5 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    const/4 v6, 0
    invoke-direct { v1, v2, v3, v6 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 252
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, -1130113270
    const/high16 v7, 16128
    invoke-direct { v2, v3, v7 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v8, 1041194025
    invoke-direct { v3, v8, v5 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v3, v6 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 253
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1043207291
    invoke-direct { v2, v3, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    invoke-direct { v3, v4, v5 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v3, v6 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/4 v1, 2
    const/4 v2, 0
  .line 254
    invoke-static { v0, v1, v7, v7, v2 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getClover4()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 8
  .line 362
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 363
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1033342288
    const/high16 v4, 16128
    invoke-direct { v2, v4, v3 }, Landroid/graphics/PointF;-><init>(FF)V
    const/4 v3, 0
    invoke-direct { v1, v2, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 364
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v5, 1060739482
    const v6, -1110785917
    invoke-direct { v2, v5, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v5, Landroidx/graphics/shapes/CornerRounding;
    const v6, 1056159302
    const/4 v7, 0
    invoke-direct { v5, v6, v7 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v5, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/4 v1, 4
    const/4 v2, 1
  .line 365
    invoke-static { v0, v1, v4, v4, v2 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getClover8()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 8
  .line 370
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 371
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1024685244
    const/high16 v4, 16128
    invoke-direct { v2, v4, v3 }, Landroid/graphics/PointF;-><init>(FF)V
    const/4 v3, 0
    invoke-direct { v1, v2, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 372
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v5, 1061293130
    const v6, -1110517481
    invoke-direct { v2, v5, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v5, Landroidx/graphics/shapes/CornerRounding;
    const v6, 1045824537
    const/4 v7, 0
    invoke-direct { v5, v6, v7 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v5, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/16 v1, 8
    const/4 v2, 0
  .line 373
    invoke-static { v0, v1, v4, v4, v2 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getCookie12()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 5
  .line 340
    sget-object v0, Landroidx/graphics/shapes/RoundedPolygon;->Companion:Landroidx/graphics/shapes/RoundedPolygon$Companion;
    const v1, 1061997773
    sget-object v2, Lcom/google/android/material/shape/MaterialShapes;->CORNER_ROUND_50:Landroidx/graphics/shapes/CornerRounding;
    const/16 v3, 12
    const/high16 v4, 16256
  .line 341
    invoke-static { v0, v3, v4, v1, v2 }, Landroidx/graphics/shapes/ShapesKt;->star(Landroidx/graphics/shapes/RoundedPolygon$Companion;IFFLandroidx/graphics/shapes/CornerRounding;)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    const/high16 v1, -15692
  .line 347
    invoke-static { v1 }, Lcom/google/android/material/shape/MaterialShapes;->createRotationMatrix(F)Landroid/graphics/Matrix;
    move-result-object v1
  .line 340
    invoke-static { v0, v1 }, Landroidx/graphics/shapes/Shapes_androidKt;->transformed(Landroidx/graphics/shapes/RoundedPolygon;Landroid/graphics/Matrix;)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getCookie4()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 8
  .line 300
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 301
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1067341316
    const v4, 1067332927
    invoke-direct { v2, v3, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v4, 1048844435
    const/4 v5, 0
    invoke-direct { v3, v4, v5 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    const/4 v4, 0
    invoke-direct { v1, v2, v3, v4 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 302
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1063977484
    const/high16 v6, 16128
    invoke-direct { v2, v6, v3 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v7, 1047435149
    invoke-direct { v3, v7, v5 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v3, v4 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/4 v1, 4
    const/4 v2, 0
  .line 303
    invoke-static { v0, v1, v6, v6, v2 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getCookie6()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 8
  .line 308
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 309
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1060705927
    const v4, 1063407059
    invoke-direct { v2, v3, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v4, 1053407838
    const/4 v5, 0
    invoke-direct { v3, v4, v5 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    const/4 v4, 0
    invoke-direct { v1, v2, v3, v4 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 310
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1066183688
    const/high16 v6, 16128
    invoke-direct { v2, v6, v3 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v7, 1053542056
    invoke-direct { v3, v7, v5 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v3, v4 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/4 v1, 6
    const/4 v2, 0
  .line 311
    invoke-static { v0, v1, v6, v6, v2 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getCookie7()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 5
  .line 316
    sget-object v0, Landroidx/graphics/shapes/RoundedPolygon;->Companion:Landroidx/graphics/shapes/RoundedPolygon$Companion;
    const/high16 v1, 16192
    sget-object v2, Lcom/google/android/material/shape/MaterialShapes;->CORNER_ROUND_50:Landroidx/graphics/shapes/CornerRounding;
    const/4 v3, 7
    const/high16 v4, 16256
  .line 317
    invoke-static { v0, v3, v4, v1, v2 }, Landroidx/graphics/shapes/ShapesKt;->star(Landroidx/graphics/shapes/RoundedPolygon$Companion;IFFLandroidx/graphics/shapes/CornerRounding;)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    const/high16 v1, -15692
  .line 323
    invoke-static { v1 }, Lcom/google/android/material/shape/MaterialShapes;->createRotationMatrix(F)Landroid/graphics/Matrix;
    move-result-object v1
  .line 316
    invoke-static { v0, v1 }, Landroidx/graphics/shapes/Shapes_androidKt;->transformed(Landroidx/graphics/shapes/RoundedPolygon;Landroid/graphics/Matrix;)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getCookie9()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 5
  .line 328
    sget-object v0, Landroidx/graphics/shapes/RoundedPolygon;->Companion:Landroidx/graphics/shapes/RoundedPolygon$Companion;
    const v1, 1061997773
    sget-object v2, Lcom/google/android/material/shape/MaterialShapes;->CORNER_ROUND_50:Landroidx/graphics/shapes/CornerRounding;
    const/16 v3, 9
    const/high16 v4, 16256
  .line 329
    invoke-static { v0, v3, v4, v1, v2 }, Landroidx/graphics/shapes/ShapesKt;->star(Landroidx/graphics/shapes/RoundedPolygon$Companion;IFFLandroidx/graphics/shapes/CornerRounding;)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    const/high16 v1, -15692
  .line 335
    invoke-static { v1 }, Lcom/google/android/material/shape/MaterialShapes;->createRotationMatrix(F)Landroid/graphics/Matrix;
    move-result-object v1
  .line 328
    invoke-static { v0, v1 }, Landroidx/graphics/shapes/Shapes_androidKt;->transformed(Landroidx/graphics/shapes/RoundedPolygon;Landroid/graphics/Matrix;)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getDiamond()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 8
  .line 241
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 242
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1066158522
    const/high16 v4, 16128
    invoke-direct { v2, v4, v3 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v5, 1041932222
    const v6, 1057367261
    invoke-direct { v3, v5, v6 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    const/4 v5, 0
    invoke-direct { v1, v2, v3, v5 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 244
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1025758986
    invoke-direct { v2, v3, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v6, 1042469093
    const/4 v7, 0
    invoke-direct { v3, v6, v7 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v3, v5 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/4 v1, 2
    const/4 v2, 0
  .line 245
    invoke-static { v0, v1, v4, v4, v2 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getFan()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 8
  .line 171
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 172
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const/high16 v3, 16256
    invoke-direct { v2, v3, v3 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v4, Landroidx/graphics/shapes/CornerRounding;
    const v5, 1054179590
    const v6, 1041730896
    invoke-direct { v4, v6, v5 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    const/4 v5, 0
    invoke-direct { v1, v2, v4, v5 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 173
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const/4 v4, 0
    invoke-direct { v2, v4, v3 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v7, 1041932222
    invoke-direct { v3, v7, v4 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v3, v5 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 174
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    invoke-direct { v2, v4, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    invoke-direct { v3, v6, v4 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v3, v5 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 175
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1064984117
    const v6, 1017370378
    invoke-direct { v2, v3, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v6, 1062048104
    invoke-direct { v3, v6, v4 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v3, v5 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/high16 v1, 16128
    const/4 v2, 0
    const/4 v3, 1
  .line 176
    invoke-static { v0, v3, v1, v1, v2 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getFlower()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 7
  .line 412
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 413
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1052602532
    const v4, 1044348142
    invoke-direct { v2, v3, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    const/4 v3, 0
    invoke-direct { v1, v2, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 414
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v4, 1054146036
    const v5, 1028174905
    invoke-direct { v2, v4, v5 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v4, Landroidx/graphics/shapes/CornerRounding;
    const v5, 1052971631
    const/4 v6, 0
    invoke-direct { v4, v5, v6 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v4, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 415
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v4, 1056259965
    invoke-direct { v2, v4, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v4, Landroidx/graphics/shapes/CornerRounding;
    const v5, 1036160860
    invoke-direct { v4, v5, v6 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v4, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/high16 v1, 16128
    const/4 v2, 1
    const/16 v3, 8
  .line 416
    invoke-static { v0, v3, v1, v1, v2 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getGem()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 7
  .line 266
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 267
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1056931054
    const v4, 1065546154
    invoke-direct { v2, v3, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v4, 1047972020
    const v5, 1061628674
    invoke-direct { v3, v4, v5 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    const/4 v4, 0
    invoke-direct { v1, v2, v3, v4 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 269
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, -1146890486
    const v5, 1061863555
    invoke-direct { v2, v3, v5 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v5, 1045757428
    const/4 v6, 0
    invoke-direct { v3, v5, v6 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v3, v4 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 270
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1033208070
    const v5, 1048844435
    invoke-direct { v2, v3, v5 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v5, 1047099605
    invoke-direct { v3, v5, v6 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v3, v4 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 271
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1054716461
    const/high16 v5, -32768
    invoke-direct { v2, v3, v5 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v5, 1056662618
    invoke-direct { v3, v5, v6 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v3, v4 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/4 v1, 1
    const/high16 v2, 16128
  .line 272
    invoke-static { v0, v1, v2, v2, v1 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getGem(F)Landroidx/graphics/shapes/RoundedPolygon;
  .registers 2
  .line 277
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getGem()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { p0 }, Lcom/google/android/material/shape/MaterialShapes;->createRotationMatrix(F)Landroid/graphics/Matrix;
    move-result-object p0
    invoke-static { v0, p0 }, Landroidx/graphics/shapes/Shapes_androidKt;->transformed(Landroidx/graphics/shapes/RoundedPolygon;Landroid/graphics/Matrix;)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object p0
    return-object p0
.end method

.method private static getGhostish()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 9
  .line 352
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 353
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const/high16 v3, 16128
    const/4 v4, 0
    invoke-direct { v2, v3, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    sget-object v5, Lcom/google/android/material/shape/MaterialShapes;->CORNER_ROUND_100:Landroidx/graphics/shapes/CornerRounding;
    const/4 v6, 0
    invoke-direct { v1, v2, v5, v6 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 354
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const/high16 v7, 16256
    invoke-direct { v2, v7, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v5, v6 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 355
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v5, 1066527621
    invoke-direct { v2, v7, v5 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v5, Landroidx/graphics/shapes/CornerRounding;
    const v7, 1048710218
    const v8, 1037637255
    invoke-direct { v5, v7, v8 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v5, v6 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 356
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v5, 1058222899
    const v7, 1063776158
    invoke-direct { v2, v5, v7 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v5, Landroidx/graphics/shapes/CornerRounding;
    const v7, 1048676663
    invoke-direct { v5, v7, v4 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v5, v6 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/4 v1, 1
  .line 357
    invoke-static { v0, v1, v3, v3, v1 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getHeart()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 8
  .line 491
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 492
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1049179980
    const/high16 v4, 16128
    invoke-direct { v2, v4, v3 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v5, 1015222895
    const/4 v6, 0
    invoke-direct { v3, v5, v6 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    const/4 v5, 0
    invoke-direct { v1, v2, v3, v5 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 493
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1061863555
    const v7, -1115215102
    invoke-direct { v2, v3, v7 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v7, 1064648573
    invoke-direct { v3, v7, v6 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v3, v5 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 494
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1065890087
    const v7, 1049448415
    invoke-direct { v2, v3, v7 }, Landroid/graphics/PointF;-><init>(FF)V
    sget-object v3, Lcom/google/android/material/shape/MaterialShapes;->CORNER_ROUND_100:Landroidx/graphics/shapes/CornerRounding;
    invoke-direct { v1, v2, v3, v5 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 495
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1056981385
    const v7, 1064447246
    invoke-direct { v2, v3, v7 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v7, 1040455827
    invoke-direct { v3, v7, v6 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v3, v5 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/4 v1, 1
  .line 496
    invoke-static { v0, v1, v4, v4, v1 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getOval()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 3
  .line 205
    sget-object v0, Landroidx/graphics/shapes/RoundedPolygon;->Companion:Landroidx/graphics/shapes/RoundedPolygon$Companion;
  .line 206
    invoke-static { v0 }, Landroidx/graphics/shapes/ShapesKt;->circle(Landroidx/graphics/shapes/RoundedPolygon$Companion;)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    const/high16 v1, 16256
    const v2, 1059313418
  .line 207
    invoke-static { v1, v2 }, Lcom/google/android/material/shape/MaterialShapes;->createScaleMatrix(FF)Landroid/graphics/Matrix;
    move-result-object v1
  .line 205
    invoke-static { v0, v1 }, Landroidx/graphics/shapes/Shapes_androidKt;->transformed(Landroidx/graphics/shapes/RoundedPolygon;Landroid/graphics/Matrix;)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getOval(F)Landroidx/graphics/shapes/RoundedPolygon;
  .registers 2
  .line 212
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getOval()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { p0 }, Lcom/google/android/material/shape/MaterialShapes;->createRotationMatrix(F)Landroid/graphics/Matrix;
    move-result-object p0
    invoke-static { v0, p0 }, Landroidx/graphics/shapes/Shapes_androidKt;->transformed(Landroidx/graphics/shapes/RoundedPolygon;Landroid/graphics/Matrix;)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object p0
    return-object p0
.end method

.method private static getPentagon()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 7
  .line 259
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 260
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, -1139575620
    const/high16 v4, 16128
    invoke-direct { v2, v4, v3 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v5, 1043341509
    const/4 v6, 0
    invoke-direct { v3, v5, v6 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    const/4 v5, 0
    invoke-direct { v1, v2, v3, v5 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/4 v1, 5
    const/4 v2, 0
  .line 261
    invoke-static { v0, v1, v4, v4, v2 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getPill()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 6
  .line 217
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 218
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1064698905
    const v4, 1025490551
    invoke-direct { v2, v3, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v4, 1054481580
    const/4 v5, 0
    invoke-direct { v3, v4, v5 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    const/4 v4, 0
    invoke-direct { v1, v2, v3, v4 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 219
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1065361605
    const v5, 1054548689
    invoke-direct { v2, v3, v5 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v4 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 220
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const/high16 v3, 16256
    const v5, 1058793325
    invoke-direct { v2, v3, v5 }, Landroid/graphics/PointF;-><init>(FF)V
    sget-object v3, Lcom/google/android/material/shape/MaterialShapes;->CORNER_ROUND_100:Landroidx/graphics/shapes/CornerRounding;
    invoke-direct { v1, v2, v3, v4 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/high16 v1, 16128
    const/4 v2, 1
    const/4 v3, 2
  .line 221
    invoke-static { v0, v3, v1, v1, v2 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getPixelCircle()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 7
  .line 448
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 449
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const/high16 v3, 16128
    const/4 v4, 0
    invoke-direct { v2, v3, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    const/4 v5, 0
    invoke-direct { v1, v2, v5 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 450
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v6, 1060387160
    invoke-direct { v2, v6, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v5 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 451
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v4, 1032134328
    invoke-direct { v2, v6, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v5 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 452
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v6, 1062719193
    invoke-direct { v2, v6, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v5 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 453
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v4, 1041730896
    invoke-direct { v2, v6, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v5 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 454
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v6, 1064111702
    invoke-direct { v2, v6, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v5 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 455
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v4, 1050119504
    invoke-direct { v2, v6, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v5 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 456
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const/high16 v6, 16256
    invoke-direct { v2, v6, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v5 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/4 v1, 2
    const/4 v2, 1
  .line 457
    invoke-static { v0, v1, v3, v3, v2 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getPixelTriangle()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 7
  .line 462
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 463
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1038174126
    const/high16 v4, 16128
    invoke-direct { v2, v3, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    const/4 v3, 0
    invoke-direct { v1, v2, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 464
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v5, 1038576779
    const/4 v6, 0
    invoke-direct { v2, v5, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 465
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v5, 1049817514
    invoke-direct { v2, v5, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 466
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v6, 1035087118
    invoke-direct { v2, v5, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 467
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v5, 1054313808
    invoke-direct { v2, v5, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 468
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v6, 1043207291
    invoke-direct { v2, v5, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 469
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v5, 1057971241
    invoke-direct { v2, v5, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 470
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v6, 1049079316
    invoke-direct { v2, v5, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 471
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v5, 1059883844
    invoke-direct { v2, v5, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 472
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v5, 1059900621
    const v6, 1051730117
    invoke-direct { v2, v5, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 473
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v5, 1061813223
    invoke-direct { v2, v5, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 474
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v6, 1054917788
    invoke-direct { v2, v5, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 475
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v5, 1063474168
    invoke-direct { v2, v5, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/4 v1, 1
  .line 476
    invoke-static { v0, v1, v4, v4, v1 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getPuffy()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 9
  .line 421
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 422
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1029248647
    const/high16 v4, 16128
    invoke-direct { v2, v4, v3 }, Landroid/graphics/PointF;-><init>(FF)V
    const/4 v3, 0
    invoke-direct { v1, v2, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 423
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v5, 1057719583
    const v6, -1121724662
    invoke-direct { v2, v5, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v5, Landroidx/graphics/shapes/CornerRounding;
    const v6, 1053776937
    const/4 v7, 0
    invoke-direct { v5, v6, v7 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v5, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 424
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v5, 1059816735
    const v6, -1123066839
    invoke-direct { v2, v5, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v5, Landroidx/graphics/shapes/CornerRounding;
    const v6, 1054481580
    invoke-direct { v5, v6, v7 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v5, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 425
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v5, 1060605264
    const v6, 1032268546
    invoke-direct { v2, v5, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v5, Landroidx/graphics/shapes/CornerRounding;
    const v6, 1058206122
    invoke-direct { v5, v6, v7 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v5, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 426
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v5, 1060689150
    const v6, 1040388719
    invoke-direct { v2, v5, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 427
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v5, 1061611897
    const v6, 990057071
    invoke-direct { v2, v5, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v5, Landroidx/graphics/shapes/CornerRounding;
    const v6, 1052266988
    invoke-direct { v5, v6, v7 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v5, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 428
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v5, 1063910375
    const v6, 1041798005
    invoke-direct { v2, v5, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v5, Landroidx/graphics/shapes/CornerRounding;
    const v6, 1059648963
    invoke-direct { v5, v6, v7 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v5, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 429
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v5, 1064111702
    const v8, 1049884623
    invoke-direct { v2, v5, v8 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v5, Landroidx/graphics/shapes/CornerRounding;
    invoke-direct { v5, v6, v7 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v5, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 430
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v5, 1063356727
    const v6, 1051797225
    invoke-direct { v2, v5, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 431
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v5, 1064346583
    const v6, 1051730117
    invoke-direct { v2, v5, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v5, Landroidx/graphics/shapes/CornerRounding;
    const v6, 1040254501
    invoke-direct { v5, v6, v7 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v5, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 432
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v5, 1065378382
    const v6, 1054850679
    invoke-direct { v2, v5, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v5, Landroidx/graphics/shapes/CornerRounding;
    const v6, 1048743772
    invoke-direct { v5, v6, v7 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v5, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/4 v1, 2
    const/4 v2, 1
  .line 434
    invoke-static { v0, v1, v4, v4, v2 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    const/high16 v1, 16256
    const v2, 1061024694
    invoke-static { v1, v2 }, Lcom/google/android/material/shape/MaterialShapes;->createScaleMatrix(FF)Landroid/graphics/Matrix;
    move-result-object v1
  .line 433
    invoke-static { v0, v1 }, Landroidx/graphics/shapes/Shapes_androidKt;->transformed(Landroidx/graphics/shapes/RoundedPolygon;Landroid/graphics/Matrix;)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getPuffyDiamond()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 7
  .line 439
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 440
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1063172178
    const v4, 1040522936
    invoke-direct { v2, v3, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v4, 1041596678
    const/4 v5, 0
    invoke-direct { v3, v4, v5 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    const/4 v4, 0
    invoke-direct { v1, v2, v3, v4 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 441
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1062299763
    const v6, 1052166324
    invoke-direct { v2, v3, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    invoke-direct { v1, v2, v4 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 442
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const/high16 v3, 16256
    const v6, 1051327463
    invoke-direct { v2, v3, v6 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v6, 1062886965
    invoke-direct { v3, v6, v5 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v3, v4 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/high16 v1, 16128
    const/4 v2, 1
    const/4 v3, 4
  .line 443
    invoke-static { v0, v3, v1, v1, v2 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getSemiCircle()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 7
  .line 192
    sget-object v0, Landroidx/graphics/shapes/RoundedPolygon;->Companion:Landroidx/graphics/shapes/RoundedPolygon$Companion;
    sget-object v3, Landroidx/graphics/shapes/CornerRounding;->Unrounded:Landroidx/graphics/shapes/CornerRounding;
    const/4 v1, 4
    new-array v1, v1, [Landroidx/graphics/shapes/CornerRounding;
    sget-object v2, Lcom/google/android/material/shape/MaterialShapes;->CORNER_ROUND_20:Landroidx/graphics/shapes/CornerRounding;
    const/4 v4, 0
    aput-object v2, v1, v4
    const/4 v4, 1
    aput-object v2, v1, v4
    sget-object v2, Lcom/google/android/material/shape/MaterialShapes;->CORNER_ROUND_100:Landroidx/graphics/shapes/CornerRounding;
    const/4 v4, 2
    aput-object v2, v1, v4
    const/4 v4, 3
    aput-object v2, v1, v4
  .line 197
    invoke-static { v1 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v4
    const/4 v5, 0
    const/4 v6, 0
    const v1, 1070386381
    const/high16 v2, 16256
  .line 192
    invoke-static/range { v0 .. v6 }, Landroidx/graphics/shapes/ShapesKt;->rectangle(Landroidx/graphics/shapes/RoundedPolygon$Companion;FFLandroidx/graphics/shapes/CornerRounding;Ljava/util/List;FF)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getSlantedSquare()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 7
  .line 147
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 148
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1064111702
    const v4, 1064849900
    invoke-direct { v2, v3, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v4, 1044482359
    const v5, 1062182322
    invoke-direct { v3, v4, v5 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    const/4 v4, 0
    invoke-direct { v1, v2, v3, v4 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 150
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, -1129576399
    const v5, 1064799568
    invoke-direct { v2, v3, v5 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v5, 1044348142
    const v6, 1030322389
    invoke-direct { v3, v5, v6 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v3, v4 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/high16 v1, 16128
    const/4 v2, 0
    const/4 v3, 2
  .line 152
    invoke-static { v0, v3, v1, v1, v2 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getSoftBoom()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 8
  .line 402
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 403
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1060873699
    const v4, 1055421104
    invoke-direct { v2, v3, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    const/4 v3, 0
    invoke-direct { v1, v2, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 404
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v4, 1062652084
    const v5, 1054850679
    invoke-direct { v2, v4, v5 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v4, Landroidx/graphics/shapes/CornerRounding;
    const v5, 1057501479
    const/4 v6, 0
    invoke-direct { v4, v5, v6 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v4, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 405
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v4, 1064497578
    const v5, 1055253332
    invoke-direct { v2, v4, v5 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v4, Landroidx/graphics/shapes/CornerRounding;
    const v5, 1054917788
    const/high16 v7, 16256
    invoke-direct { v4, v5, v7 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v4, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 406
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v4, 1065319662
    const v5, 1056226410
    invoke-direct { v2, v4, v5 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v4, Landroidx/graphics/shapes/CornerRounding;
    const v5, 1043475726
    invoke-direct { v4, v5, v6 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v4, v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/high16 v1, 16128
    const/4 v2, 1
    const/16 v3, 16
  .line 407
    invoke-static { v0, v3, v1, v1, v2 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getSoftBurst()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 8
  .line 386
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 387
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1044750795
    const v4, 1049481970
    invoke-direct { v2, v3, v4 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v4, 1029248647
    const/4 v5, 0
    invoke-direct { v3, v4, v5 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    const/4 v6, 0
    invoke-direct { v1, v2, v3, v6 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 388
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1043609944
    const v7, 1029785518
    invoke-direct { v2, v3, v7 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    invoke-direct { v3, v4, v5 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v3, v6 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/high16 v1, 16128
    const/4 v2, 0
    const/16 v3, 10
  .line 389
    invoke-static { v0, v3, v1, v1, v2 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getSquare()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 7
  .line 135
    sget-object v0, Landroidx/graphics/shapes/RoundedPolygon;->Companion:Landroidx/graphics/shapes/RoundedPolygon$Companion;
    sget-object v3, Lcom/google/android/material/shape/MaterialShapes;->CORNER_ROUND_30:Landroidx/graphics/shapes/CornerRounding;
    const/4 v5, 0
    const/4 v6, 0
    const/high16 v1, 16256
    const/high16 v2, 16256
    const/4 v4, 0
    invoke-static/range { v0 .. v6 }, Landroidx/graphics/shapes/ShapesKt;->rectangle(Landroidx/graphics/shapes/RoundedPolygon$Companion;FFLandroidx/graphics/shapes/CornerRounding;Ljava/util/List;FF)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getSunny()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 5
  .line 282
    sget-object v0, Landroidx/graphics/shapes/RoundedPolygon;->Companion:Landroidx/graphics/shapes/RoundedPolygon$Companion;
    const v1, 1061997773
    sget-object v2, Lcom/google/android/material/shape/MaterialShapes;->CORNER_ROUND_15:Landroidx/graphics/shapes/CornerRounding;
    const/16 v3, 8
    const/high16 v4, 16256
    invoke-static { v0, v3, v4, v1, v2 }, Landroidx/graphics/shapes/ShapesKt;->star(Landroidx/graphics/shapes/RoundedPolygon$Companion;IFFLandroidx/graphics/shapes/CornerRounding;)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getTriangle()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 4
    const/4 v0, 0
  .line 226
    sget-object v1, Lcom/google/android/material/shape/MaterialShapes;->CORNER_ROUND_20:Landroidx/graphics/shapes/CornerRounding;
    const/4 v2, 3
    const/high16 v3, 16256
    invoke-static { v2, v3, v0, v0, v1 }, Landroidx/graphics/shapes/RoundedPolygonKt;->RoundedPolygon(IFFFLandroidx/graphics/shapes/CornerRounding;)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method private static getTriangle(F)Landroidx/graphics/shapes/RoundedPolygon;
  .registers 2
  .line 236
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapes;->getTriangle()Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    invoke-static { p0 }, Lcom/google/android/material/shape/MaterialShapes;->createRotationMatrix(F)Landroid/graphics/Matrix;
    move-result-object p0
    invoke-static { v0, p0 }, Landroidx/graphics/shapes/Shapes_androidKt;->transformed(Landroidx/graphics/shapes/RoundedPolygon;Landroid/graphics/Matrix;)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object p0
    return-object p0
.end method

.method private static getVerySunny()Landroidx/graphics/shapes/RoundedPolygon;
  .registers 9
  .line 292
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 293
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1066024305
    const/high16 v4, 16128
    invoke-direct { v2, v4, v3 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    const v5, 1034818683
    const/4 v6, 0
    invoke-direct { v3, v5, v6 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    const/4 v7, 0
    invoke-direct { v1, v2, v3, v7 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 294
    new-instance v1, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    new-instance v2, Landroid/graphics/PointF;
    const v3, 1052199879
    const v8, 1062719193
    invoke-direct { v2, v3, v8 }, Landroid/graphics/PointF;-><init>(FF)V
    new-instance v3, Landroidx/graphics/shapes/CornerRounding;
    invoke-direct { v3, v5, v6 }, Landroidx/graphics/shapes/CornerRounding;-><init>(FF)V
    invoke-direct { v1, v2, v3, v7 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/16 v1, 8
    const/4 v2, 0
  .line 295
    invoke-static { v0, v1, v4, v4, v2 }, Lcom/google/android/material/shape/MaterialShapes;->customPolygon(Ljava/util/List;IFFZ)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object v0
    return-object v0
.end method

.method public static normalize(Landroidx/graphics/shapes/RoundedPolygon;Z)Landroidx/graphics/shapes/RoundedPolygon;
  .registers 5
  .line 637
    new-instance v0, Landroid/graphics/RectF;
    const/4 v1, 0
    const/high16 v2, 16256
    invoke-direct { v0, v1, v1, v2, v2 }, Landroid/graphics/RectF;-><init>(FFFF)V
    invoke-static { p0, p1, v0 }, Lcom/google/android/material/shape/MaterialShapes;->normalize(Landroidx/graphics/shapes/RoundedPolygon;ZLandroid/graphics/RectF;)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object p0
    return-object p0
.end method

.method public static normalize(Landroidx/graphics/shapes/RoundedPolygon;ZLandroid/graphics/RectF;)Landroidx/graphics/shapes/RoundedPolygon;
  .registers 8
    const/4 v0, 4
  .line 596
    new-array v0, v0, [F
    if-eqz p1, :L0
  .line 602
    invoke-virtual { p0, v0 }, Landroidx/graphics/shapes/RoundedPolygon;->calculateMaxBounds([F)[F
    goto :L1
  :L0
  .line 605
    invoke-virtual { p0, v0 }, Landroidx/graphics/shapes/RoundedPolygon;->calculateBounds([F)[F
  :L1
  .line 607
    new-instance p1, Landroid/graphics/RectF;
    const/4 v1, 0
    aget v1, v0, v1
    const/4 v2, 1
    aget v2, v0, v2
    const/4 v3, 2
    aget v3, v0, v3
    const/4 v4, 3
    aget v0, v0, v4
    invoke-direct { p1, v1, v2, v3, v0 }, Landroid/graphics/RectF;-><init>(FFFF)V
  .line 610
    invoke-virtual { p2 }, Landroid/graphics/RectF;->width()F
    move-result v0
    invoke-virtual { p1 }, Landroid/graphics/RectF;->width()F
    move-result v1
    div-float/2addr v0, v1
    invoke-virtual { p2 }, Landroid/graphics/RectF;->height()F
    move-result v1
    invoke-virtual { p1 }, Landroid/graphics/RectF;->height()F
    move-result v2
    div-float/2addr v1, v2
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 613
    invoke-static { v0, v0 }, Lcom/google/android/material/shape/MaterialShapes;->createScaleMatrix(FF)Landroid/graphics/Matrix;
    move-result-object v0
  .line 614
    invoke-virtual { p1 }, Landroid/graphics/RectF;->centerX()F
    move-result v1
    neg-float v1, v1
    invoke-virtual { p1 }, Landroid/graphics/RectF;->centerY()F
    move-result p1
    neg-float p1, p1
    invoke-virtual { v0, v1, p1 }, Landroid/graphics/Matrix;->preTranslate(FF)Z
  .line 615
    invoke-virtual { p2 }, Landroid/graphics/RectF;->centerX()F
    move-result p1
    invoke-virtual { p2 }, Landroid/graphics/RectF;->centerY()F
    move-result p2
    invoke-virtual { v0, p1, p2 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
  .line 616
    invoke-static { p0, v0 }, Landroidx/graphics/shapes/Shapes_androidKt;->transformed(Landroidx/graphics/shapes/RoundedPolygon;Landroid/graphics/Matrix;)Landroidx/graphics/shapes/RoundedPolygon;
    move-result-object p0
    return-object p0
.end method

.method private static repeatAroundCenter(Ljava/util/List;Ljava/util/List;IFFZ)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;",
      ">;",
      "Ljava/util/List<",
      "Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;",
      ">;IFFZ)V"
    }
  .end annotation
  .registers 15
  .line 506
    invoke-interface { p1 }, Ljava/util/List;->clear()V
  .line 507
    invoke-static { p0, p3, p4 }, Lcom/google/android/material/shape/MaterialShapes;->toRadial(Ljava/util/List;FF)V
    const-wide v0, 4618760256179416344L
    int-to-double v2, p2
    div-double/2addr v0, v2
    double-to-float v0, v0
    const/4 v1, 0
    const/4 v2, 0
    if-eqz p5, :L11
    mul-int/lit8 p2, p2, 2
    const/high16 p5, 16384
    div-float/2addr v0, p5
    move v3, v2
  :L0
    if-ge v3, p2, :L14
    move v4, v2
  :L1
  .line 514
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v5
    if-ge v4, v5, :L10
  .line 515
    rem-int/lit8 v5, v3, 2
    const/4 v6, 1
    if-eqz v5, :L2
    move v5, v6
    goto :L3
  :L2
    move v5, v2
  :L3
    if-eqz v5, :L4
  .line 516
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v7
    sub-int/2addr v7, v6
    sub-int/2addr v7, v4
    goto :L5
  :L4
    move v7, v4
  :L5
  .line 517
    invoke-interface { p0, v7 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    if-gtz v7, :L6
    if-nez v5, :L9
  :L6
    int-to-float v7, v3
    mul-float/2addr v7, v0
    if-eqz v5, :L7
  .line 522
    invoke-static { v6 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;->access$200(Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;)Landroid/graphics/PointF;
    move-result-object v5
    iget v5, v5, Landroid/graphics/PointF;->x:F
    sub-float v5, v0, v5
    invoke-interface { p0, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    invoke-static { v8 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;->access$200(Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;)Landroid/graphics/PointF;
    move-result-object v8
    iget v8, v8, Landroid/graphics/PointF;->x:F
    mul-float/2addr v8, p5
    add-float/2addr v5, v8
    goto :L8
  :L7
  .line 523
    invoke-static { v6 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;->access$200(Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;)Landroid/graphics/PointF;
    move-result-object v5
    iget v5, v5, Landroid/graphics/PointF;->x:F
  :L8
    add-float/2addr v7, v5
  .line 524
    new-instance v5, Landroid/graphics/PointF;
    invoke-static { v6 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;->access$200(Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;)Landroid/graphics/PointF;
    move-result-object v8
    iget v8, v8, Landroid/graphics/PointF;->y:F
    invoke-direct { v5, v7, v8 }, Landroid/graphics/PointF;-><init>(FF)V
  .line 525
    new-instance v7, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    invoke-static { v6 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;->access$300(Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;)Landroidx/graphics/shapes/CornerRounding;
    move-result-object v6
    invoke-direct { v7, v5, v6, v1 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { p1, v7 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L9
    add-int/lit8 v4, v4, 1
    goto :L1
  :L10
    add-int/lit8 v3, v3, 1
    goto :L0
  :L11
    if-ge v2, p2, :L14
  .line 531
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p5
  :L12
    invoke-interface { p5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L13
    invoke-interface { p5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    int-to-float v4, v2
    mul-float/2addr v4, v0
  .line 532
    invoke-static { v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;->access$200(Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;)Landroid/graphics/PointF;
    move-result-object v5
    iget v5, v5, Landroid/graphics/PointF;->x:F
    add-float/2addr v4, v5
  .line 533
    new-instance v5, Landroid/graphics/PointF;
    invoke-static { v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;->access$200(Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;)Landroid/graphics/PointF;
    move-result-object v6
    iget v6, v6, Landroid/graphics/PointF;->y:F
    invoke-direct { v5, v4, v6 }, Landroid/graphics/PointF;-><init>(FF)V
  .line 534
    new-instance v4, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    invoke-static { v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;->access$300(Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;)Landroidx/graphics/shapes/CornerRounding;
    move-result-object v3
    invoke-direct { v4, v5, v3, v1 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;-><init>(Landroid/graphics/PointF;Landroidx/graphics/shapes/CornerRounding;Lcom/google/android/material/shape/MaterialShapes$1;)V
    invoke-interface { p1, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L12
  :L13
    add-int/lit8 v2, v2, 1
    goto :L11
  :L14
  .line 538
    invoke-static { p1, p3, p4 }, Lcom/google/android/material/shape/MaterialShapes;->toCartesian(Ljava/util/List;FF)V
    return-void
.end method

.method private static toCartesian(Ljava/util/List;FF)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;",
      ">;FF)V"
    }
  .end annotation
  .registers 4
  .line 693
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L0
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
  .line 694
    invoke-static { v0, p1, p2 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;->access$500(Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;FF)V
    goto :L0
  :L1
    return-void
.end method

.method private static toRadial(Ljava/util/List;FF)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;",
      ">;FF)V"
    }
  .end annotation
  .registers 4
  .line 686
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L0
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
  .line 687
    invoke-static { v0, p1, p2 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;->access$400(Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;FF)V
    goto :L0
  :L1
    return-void
.end method

.method private static toRoundingsList(Ljava/util/List;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;",
      ">;)",
      "Ljava/util/List<",
      "Landroidx/graphics/shapes/CornerRounding;",
      ">;"
    }
  .end annotation
  .registers 4
  .line 711
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    const/4 v1, 0
  :L0
  .line 712
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v2
    if-ge v1, v2, :L1
  .line 713
    invoke-interface { p0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    invoke-static { v2 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;->access$300(Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;)Landroidx/graphics/shapes/CornerRounding;
    move-result-object v2
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-object v0
.end method

.method private static toVerticesXyArray(Ljava/util/List;)[F
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;",
      ">;)[F"
    }
  .end annotation
  .registers 5
  .line 700
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v0
    mul-int/lit8 v0, v0, 2
    new-array v0, v0, [F
    const/4 v1, 0
  :L0
  .line 701
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v2
    if-ge v1, v2, :L1
    mul-int/lit8 v2, v1, 2
  .line 702
    invoke-interface { p0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    invoke-static { v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;->access$200(Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;)Landroid/graphics/PointF;
    move-result-object v3
    iget v3, v3, Landroid/graphics/PointF;->x:F
    aput v3, v0, v2
    add-int/lit8 v2, v2, 1
  .line 703
    invoke-interface { p0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;
    invoke-static { v3 }, Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;->access$200(Lcom/google/android/material/shape/MaterialShapes$VertexAndRounding;)Landroid/graphics/PointF;
    move-result-object v3
    iget v3, v3, Landroid/graphics/PointF;->y:F
    aput v3, v0, v2
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-object v0
.end method
