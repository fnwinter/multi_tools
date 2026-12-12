.class public final enum Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
.super Ljava/lang/Enum;
.source "PhoneNumberUtil.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "MatchType"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;

.field public final static enum EXACT_MATCH:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;

.field public final static enum NOT_A_NUMBER:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;

.field public final static enum NO_MATCH:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;

.field public final static enum NSN_MATCH:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;

.field public final static enum SHORT_NSN_MATCH:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;

.method static constructor <clinit>()V
  .registers 7
  .line 437
    new-instance v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    const-string v1, "NOT_A_NUMBER"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;->NOT_A_NUMBER:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
  .line 438
    new-instance v1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    const-string v2, "NO_MATCH"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;->NO_MATCH:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
  .line 439
    new-instance v2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    const-string v3, "SHORT_NSN_MATCH"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;->SHORT_NSN_MATCH:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
  .line 440
    new-instance v3, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    const-string v4, "NSN_MATCH"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;->NSN_MATCH:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
  .line 441
    new-instance v4, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    const-string v5, "EXACT_MATCH"
    const/4 v6, 4
    invoke-direct { v4, v5, v6 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;-><init>(Ljava/lang/String;I)V
    sput-object v4, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;->EXACT_MATCH:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
  .line 436
    filled-new-array { v0, v1, v2, v3, v4 }, [Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    move-result-object v0
    sput-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;->$VALUES:[Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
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
  .line 436
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32768
    }
    names = {
      "name"
    }
  .end annotation
  .registers 2
  .line 436
    const-class v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    return-object p0
.end method

.method public static values()[Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
  .registers 1
  .line 436
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;->$VALUES:[Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    invoke-virtual { v0 }, [Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    return-object v0
.end method
