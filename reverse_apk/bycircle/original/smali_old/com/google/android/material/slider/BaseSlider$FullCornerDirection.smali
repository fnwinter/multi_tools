.class final enum Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
.super Ljava/lang/Enum;
.source "BaseSlider.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/slider/BaseSlider;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16410
  name = "FullCornerDirection"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;

.field public final static enum BOTH:Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;

.field public final static enum LEFT:Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;

.field public final static enum NONE:Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;

.field public final static enum RIGHT:Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;

.method private static synthetic $values()[Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
  .registers 4
  .line 2853
    sget-object v0, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;->BOTH:Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
    sget-object v1, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;->LEFT:Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
    sget-object v2, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;->RIGHT:Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
    sget-object v3, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;->NONE:Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
    filled-new-array { v0, v1, v2, v3 }, [Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
    move-result-object v0
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 3
  .line 2854
    new-instance v0, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
    const-string v1, "BOTH"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;->BOTH:Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
  .line 2855
    new-instance v0, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
    const-string v1, "LEFT"
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;->LEFT:Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
  .line 2856
    new-instance v0, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
    const-string v1, "RIGHT"
    const/4 v2, 2
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;->RIGHT:Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
  .line 2857
    new-instance v0, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
    const-string v1, "NONE"
    const/4 v2, 3
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;->NONE:Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
  .line 2853
    invoke-static { }, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;->$values()[Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;->$VALUES:[Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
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
  .line 2853
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32768
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 2853
    const-class v0, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
    return-object p0
.end method

.method public static values()[Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
  .registers 1
  .line 2853
    sget-object v0, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;->$VALUES:[Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
    invoke-virtual { v0 }, [Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
    return-object v0
.end method
