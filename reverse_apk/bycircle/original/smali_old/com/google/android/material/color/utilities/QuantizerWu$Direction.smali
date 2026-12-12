.class final enum Lcom/google/android/material/color/utilities/QuantizerWu$Direction;
.super Ljava/lang/Enum;
.source "QuantizerWu.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/color/utilities/QuantizerWu;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16410
  name = "Direction"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/google/android/material/color/utilities/QuantizerWu$Direction;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/google/android/material/color/utilities/QuantizerWu$Direction;

.field public final static enum BLUE:Lcom/google/android/material/color/utilities/QuantizerWu$Direction;

.field public final static enum GREEN:Lcom/google/android/material/color/utilities/QuantizerWu$Direction;

.field public final static enum RED:Lcom/google/android/material/color/utilities/QuantizerWu$Direction;

.method private static synthetic $values()[Lcom/google/android/material/color/utilities/QuantizerWu$Direction;
  .registers 3
  .line 376
    sget-object v0, Lcom/google/android/material/color/utilities/QuantizerWu$Direction;->RED:Lcom/google/android/material/color/utilities/QuantizerWu$Direction;
    sget-object v1, Lcom/google/android/material/color/utilities/QuantizerWu$Direction;->GREEN:Lcom/google/android/material/color/utilities/QuantizerWu$Direction;
    sget-object v2, Lcom/google/android/material/color/utilities/QuantizerWu$Direction;->BLUE:Lcom/google/android/material/color/utilities/QuantizerWu$Direction;
    filled-new-array { v0, v1, v2 }, [Lcom/google/android/material/color/utilities/QuantizerWu$Direction;
    move-result-object v0
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 3
  .line 377
    new-instance v0, Lcom/google/android/material/color/utilities/QuantizerWu$Direction;
    const-string v1, "RED"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/color/utilities/QuantizerWu$Direction;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/android/material/color/utilities/QuantizerWu$Direction;->RED:Lcom/google/android/material/color/utilities/QuantizerWu$Direction;
  .line 378
    new-instance v0, Lcom/google/android/material/color/utilities/QuantizerWu$Direction;
    const-string v1, "GREEN"
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/color/utilities/QuantizerWu$Direction;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/android/material/color/utilities/QuantizerWu$Direction;->GREEN:Lcom/google/android/material/color/utilities/QuantizerWu$Direction;
  .line 379
    new-instance v0, Lcom/google/android/material/color/utilities/QuantizerWu$Direction;
    const-string v1, "BLUE"
    const/4 v2, 2
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/color/utilities/QuantizerWu$Direction;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/android/material/color/utilities/QuantizerWu$Direction;->BLUE:Lcom/google/android/material/color/utilities/QuantizerWu$Direction;
  .line 376
    invoke-static { }, Lcom/google/android/material/color/utilities/QuantizerWu$Direction;->$values()[Lcom/google/android/material/color/utilities/QuantizerWu$Direction;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/color/utilities/QuantizerWu$Direction;->$VALUES:[Lcom/google/android/material/color/utilities/QuantizerWu$Direction;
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
  .line 376
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/android/material/color/utilities/QuantizerWu$Direction;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32768
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 376
    const-class v0, Lcom/google/android/material/color/utilities/QuantizerWu$Direction;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/google/android/material/color/utilities/QuantizerWu$Direction;
    return-object p0
.end method

.method public static values()[Lcom/google/android/material/color/utilities/QuantizerWu$Direction;
  .registers 1
  .line 376
    sget-object v0, Lcom/google/android/material/color/utilities/QuantizerWu$Direction;->$VALUES:[Lcom/google/android/material/color/utilities/QuantizerWu$Direction;
    invoke-virtual { v0 }, [Lcom/google/android/material/color/utilities/QuantizerWu$Direction;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/google/android/material/color/utilities/QuantizerWu$Direction;
    return-object v0
.end method
