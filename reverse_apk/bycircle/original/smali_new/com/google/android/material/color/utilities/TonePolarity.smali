.class public final enum Lcom/google/android/material/color/utilities/TonePolarity;
.super Ljava/lang/Enum;
.source "TonePolarity.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/google/android/material/color/utilities/TonePolarity;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/google/android/material/color/utilities/TonePolarity;

.field public final static enum DARKER:Lcom/google/android/material/color/utilities/TonePolarity;

.field public final static enum FARTHER:Lcom/google/android/material/color/utilities/TonePolarity;

.field public final static enum LIGHTER:Lcom/google/android/material/color/utilities/TonePolarity;

.field public final static enum NEARER:Lcom/google/android/material/color/utilities/TonePolarity;

.method private static synthetic $values()[Lcom/google/android/material/color/utilities/TonePolarity;
  .registers 4
  .line 34
    sget-object v0, Lcom/google/android/material/color/utilities/TonePolarity;->DARKER:Lcom/google/android/material/color/utilities/TonePolarity;
    sget-object v1, Lcom/google/android/material/color/utilities/TonePolarity;->LIGHTER:Lcom/google/android/material/color/utilities/TonePolarity;
    sget-object v2, Lcom/google/android/material/color/utilities/TonePolarity;->NEARER:Lcom/google/android/material/color/utilities/TonePolarity;
    sget-object v3, Lcom/google/android/material/color/utilities/TonePolarity;->FARTHER:Lcom/google/android/material/color/utilities/TonePolarity;
    filled-new-array { v0, v1, v2, v3 }, [Lcom/google/android/material/color/utilities/TonePolarity;
    move-result-object v0
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 3
  .line 36
    new-instance v0, Lcom/google/android/material/color/utilities/TonePolarity;
    const-string v1, "DARKER"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/color/utilities/TonePolarity;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/android/material/color/utilities/TonePolarity;->DARKER:Lcom/google/android/material/color/utilities/TonePolarity;
  .line 37
    new-instance v0, Lcom/google/android/material/color/utilities/TonePolarity;
    const-string v1, "LIGHTER"
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/color/utilities/TonePolarity;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/android/material/color/utilities/TonePolarity;->LIGHTER:Lcom/google/android/material/color/utilities/TonePolarity;
  .line 38
    new-instance v0, Lcom/google/android/material/color/utilities/TonePolarity;
    const-string v1, "NEARER"
    const/4 v2, 2
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/color/utilities/TonePolarity;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/android/material/color/utilities/TonePolarity;->NEARER:Lcom/google/android/material/color/utilities/TonePolarity;
  .line 39
    new-instance v0, Lcom/google/android/material/color/utilities/TonePolarity;
    const-string v1, "FARTHER"
    const/4 v2, 3
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/color/utilities/TonePolarity;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/android/material/color/utilities/TonePolarity;->FARTHER:Lcom/google/android/material/color/utilities/TonePolarity;
  .line 34
    invoke-static { }, Lcom/google/android/material/color/utilities/TonePolarity;->$values()[Lcom/google/android/material/color/utilities/TonePolarity;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/color/utilities/TonePolarity;->$VALUES:[Lcom/google/android/material/color/utilities/TonePolarity;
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
  .line 35
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/android/material/color/utilities/TonePolarity;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32768
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 34
    const-class v0, Lcom/google/android/material/color/utilities/TonePolarity;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/google/android/material/color/utilities/TonePolarity;
    return-object p0
.end method

.method public static values()[Lcom/google/android/material/color/utilities/TonePolarity;
  .registers 1
  .line 34
    sget-object v0, Lcom/google/android/material/color/utilities/TonePolarity;->$VALUES:[Lcom/google/android/material/color/utilities/TonePolarity;
    invoke-virtual { v0 }, [Lcom/google/android/material/color/utilities/TonePolarity;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/google/android/material/color/utilities/TonePolarity;
    return-object v0
.end method
