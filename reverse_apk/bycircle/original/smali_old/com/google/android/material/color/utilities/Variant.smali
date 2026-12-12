.class public final enum Lcom/google/android/material/color/utilities/Variant;
.super Ljava/lang/Enum;
.source "Variant.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/google/android/material/color/utilities/Variant;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/google/android/material/color/utilities/Variant;

.field public final static enum CONTENT:Lcom/google/android/material/color/utilities/Variant;

.field public final static enum EXPRESSIVE:Lcom/google/android/material/color/utilities/Variant;

.field public final static enum FIDELITY:Lcom/google/android/material/color/utilities/Variant;

.field public final static enum FRUIT_SALAD:Lcom/google/android/material/color/utilities/Variant;

.field public final static enum MONOCHROME:Lcom/google/android/material/color/utilities/Variant;

.field public final static enum NEUTRAL:Lcom/google/android/material/color/utilities/Variant;

.field public final static enum RAINBOW:Lcom/google/android/material/color/utilities/Variant;

.field public final static enum TONAL_SPOT:Lcom/google/android/material/color/utilities/Variant;

.field public final static enum VIBRANT:Lcom/google/android/material/color/utilities/Variant;

.method private static synthetic $values()[Lcom/google/android/material/color/utilities/Variant;
  .registers 9
  .line 28
    sget-object v0, Lcom/google/android/material/color/utilities/Variant;->MONOCHROME:Lcom/google/android/material/color/utilities/Variant;
    sget-object v1, Lcom/google/android/material/color/utilities/Variant;->NEUTRAL:Lcom/google/android/material/color/utilities/Variant;
    sget-object v2, Lcom/google/android/material/color/utilities/Variant;->TONAL_SPOT:Lcom/google/android/material/color/utilities/Variant;
    sget-object v3, Lcom/google/android/material/color/utilities/Variant;->VIBRANT:Lcom/google/android/material/color/utilities/Variant;
    sget-object v4, Lcom/google/android/material/color/utilities/Variant;->EXPRESSIVE:Lcom/google/android/material/color/utilities/Variant;
    sget-object v5, Lcom/google/android/material/color/utilities/Variant;->FIDELITY:Lcom/google/android/material/color/utilities/Variant;
    sget-object v6, Lcom/google/android/material/color/utilities/Variant;->CONTENT:Lcom/google/android/material/color/utilities/Variant;
    sget-object v7, Lcom/google/android/material/color/utilities/Variant;->RAINBOW:Lcom/google/android/material/color/utilities/Variant;
    sget-object v8, Lcom/google/android/material/color/utilities/Variant;->FRUIT_SALAD:Lcom/google/android/material/color/utilities/Variant;
    filled-new-array/range { v0 .. v8 }, [Lcom/google/android/material/color/utilities/Variant;
    move-result-object v0
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 3
  .line 30
    new-instance v0, Lcom/google/android/material/color/utilities/Variant;
    const-string v1, "MONOCHROME"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/color/utilities/Variant;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/android/material/color/utilities/Variant;->MONOCHROME:Lcom/google/android/material/color/utilities/Variant;
  .line 31
    new-instance v0, Lcom/google/android/material/color/utilities/Variant;
    const-string v1, "NEUTRAL"
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/color/utilities/Variant;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/android/material/color/utilities/Variant;->NEUTRAL:Lcom/google/android/material/color/utilities/Variant;
  .line 32
    new-instance v0, Lcom/google/android/material/color/utilities/Variant;
    const-string v1, "TONAL_SPOT"
    const/4 v2, 2
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/color/utilities/Variant;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/android/material/color/utilities/Variant;->TONAL_SPOT:Lcom/google/android/material/color/utilities/Variant;
  .line 33
    new-instance v0, Lcom/google/android/material/color/utilities/Variant;
    const-string v1, "VIBRANT"
    const/4 v2, 3
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/color/utilities/Variant;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/android/material/color/utilities/Variant;->VIBRANT:Lcom/google/android/material/color/utilities/Variant;
  .line 34
    new-instance v0, Lcom/google/android/material/color/utilities/Variant;
    const-string v1, "EXPRESSIVE"
    const/4 v2, 4
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/color/utilities/Variant;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/android/material/color/utilities/Variant;->EXPRESSIVE:Lcom/google/android/material/color/utilities/Variant;
  .line 35
    new-instance v0, Lcom/google/android/material/color/utilities/Variant;
    const-string v1, "FIDELITY"
    const/4 v2, 5
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/color/utilities/Variant;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/android/material/color/utilities/Variant;->FIDELITY:Lcom/google/android/material/color/utilities/Variant;
  .line 36
    new-instance v0, Lcom/google/android/material/color/utilities/Variant;
    const-string v1, "CONTENT"
    const/4 v2, 6
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/color/utilities/Variant;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/android/material/color/utilities/Variant;->CONTENT:Lcom/google/android/material/color/utilities/Variant;
  .line 37
    new-instance v0, Lcom/google/android/material/color/utilities/Variant;
    const-string v1, "RAINBOW"
    const/4 v2, 7
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/color/utilities/Variant;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/android/material/color/utilities/Variant;->RAINBOW:Lcom/google/android/material/color/utilities/Variant;
  .line 38
    new-instance v0, Lcom/google/android/material/color/utilities/Variant;
    const-string v1, "FRUIT_SALAD"
    const/16 v2, 8
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/color/utilities/Variant;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/android/material/color/utilities/Variant;->FRUIT_SALAD:Lcom/google/android/material/color/utilities/Variant;
  .line 28
    invoke-static { }, Lcom/google/android/material/color/utilities/Variant;->$values()[Lcom/google/android/material/color/utilities/Variant;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/color/utilities/Variant;->$VALUES:[Lcom/google/android/material/color/utilities/Variant;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      null,
      null
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 29
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/android/material/color/utilities/Variant;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32768
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 28
    const-class v0, Lcom/google/android/material/color/utilities/Variant;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/google/android/material/color/utilities/Variant;
    return-object p0
.end method

.method public static values()[Lcom/google/android/material/color/utilities/Variant;
  .registers 1
  .line 28
    sget-object v0, Lcom/google/android/material/color/utilities/Variant;->$VALUES:[Lcom/google/android/material/color/utilities/Variant;
    invoke-virtual { v0 }, [Lcom/google/android/material/color/utilities/Variant;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/google/android/material/color/utilities/Variant;
    return-object v0
.end method
