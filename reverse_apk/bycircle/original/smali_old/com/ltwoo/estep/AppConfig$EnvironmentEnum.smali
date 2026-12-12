.class public final enum Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
.super Ljava/lang/Enum;
.source "AppConfig.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/AppConfig;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "EnvironmentEnum"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0006\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006\u00a8\u0006\u0007"
  }
  d2 = {
    "Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;",
    "",
    "<init>",
    "(Ljava/lang/String;I)V",
    "RELEASE",
    "GOOGLE",
    "DEBUG",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    1,
    0
  }
  xi = 48
.end annotation

.field private final static synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private final static synthetic $VALUES:[Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;

.field public final static enum DEBUG:Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;

.field public final static enum GOOGLE:Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;

.field public final static enum RELEASE:Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;

.method private final static synthetic $values()[Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
  .registers 3
    sget-object v0, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->RELEASE:Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    sget-object v1, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->GOOGLE:Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    sget-object v2, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->DEBUG:Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    filled-new-array { v0, v1, v2 }, [Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    move-result-object v0
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 3
  .line 22
    new-instance v0, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    const-string v1, "RELEASE"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->RELEASE:Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
  .line 23
    new-instance v0, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    const-string v1, "GOOGLE"
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->GOOGLE:Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
  .line 24
    new-instance v0, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    const-string v1, "DEBUG"
    const/4 v2, 2
    invoke-direct { v0, v1, v2 }, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->DEBUG:Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    invoke-static { }, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->$values()[Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->$VALUES:[Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    check-cast v0, [Ljava/lang/Enum;
    invoke-static { v0 }, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->$ENTRIES:Lkotlin/enums/EnumEntries;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 21
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lkotlin/enums/EnumEntries<",
      "Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;",
      ">;"
    }
  .end annotation
  .registers 1
    sget-object v0, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->$ENTRIES:Lkotlin/enums/EnumEntries;
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
  .registers 2
    const-class v0, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
  .line 25
    check-cast p0, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    return-object p0
.end method

.method public static values()[Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
  .registers 1
    sget-object v0, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->$VALUES:[Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    invoke-virtual { v0 }, Ljava/lang/Object;->clone()Ljava/lang/Object;
    move-result-object v0
  .line 25
    check-cast v0, [Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    return-object v0
.end method
