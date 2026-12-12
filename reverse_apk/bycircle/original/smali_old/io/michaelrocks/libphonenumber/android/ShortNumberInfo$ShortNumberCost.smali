.class public final enum Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
.super Ljava/lang/Enum;
.source "ShortNumberInfo.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "ShortNumberCost"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;

.field public final static enum PREMIUM_RATE:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;

.field public final static enum STANDARD_RATE:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;

.field public final static enum TOLL_FREE:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;

.field public final static enum UNKNOWN_COST:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;

.method static constructor <clinit>()V
  .registers 6
  .line 58
    new-instance v0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    const-string v1, "TOLL_FREE"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;->TOLL_FREE:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
  .line 59
    new-instance v1, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    const-string v2, "STANDARD_RATE"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;->STANDARD_RATE:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
  .line 60
    new-instance v2, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    const-string v3, "PREMIUM_RATE"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;->PREMIUM_RATE:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
  .line 61
    new-instance v3, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    const-string v4, "UNKNOWN_COST"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;->UNKNOWN_COST:Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
  .line 57
    filled-new-array { v0, v1, v2, v3 }, [Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    move-result-object v0
    sput-object v0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;->$VALUES:[Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      "$enum$name",
      "$enum$ordinal"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 57
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32768
    }
    names = {
      "name"
    }
  .end annotation
  .registers 2
  .line 57
    const-class v0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    return-object p0
.end method

.method public static values()[Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
  .registers 1
  .line 57
    sget-object v0, Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;->$VALUES:[Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    invoke-virtual { v0 }, [Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lio/michaelrocks/libphonenumber/android/ShortNumberInfo$ShortNumberCost;
    return-object v0
.end method
