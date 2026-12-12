.class public final enum Lcom/ltwoo/estep/AppConfig$AppStateEnum;
.super Ljava/lang/Enum;
.source "AppConfig.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/AppConfig;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "AppStateEnum"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/ltwoo/estep/AppConfig$AppStateEnum;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0007\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006j\u0002\u0008\u0007\u00a8\u0006\u0008"
  }
  d2 = {
    "Lcom/ltwoo/estep/AppConfig$AppStateEnum;",
    "",
    "<init>",
    "(Ljava/lang/String;I)V",
    "ONLINE_LOGIN",
    "ONLINE_NOT_LOGIN",
    "OFFLINE_LOGIN",
    "OFFLINE_NOT_LOGIN",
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

.field private final static synthetic $VALUES:[Lcom/ltwoo/estep/AppConfig$AppStateEnum;

.field public final static enum OFFLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;

.field public final static enum OFFLINE_NOT_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;

.field public final static enum ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;

.field public final static enum ONLINE_NOT_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;

.method private final static synthetic $values()[Lcom/ltwoo/estep/AppConfig$AppStateEnum;
  .registers 4
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    sget-object v1, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_NOT_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    sget-object v2, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->OFFLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    sget-object v3, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->OFFLINE_NOT_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    filled-new-array { v0, v1, v2, v3 }, [Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object v0
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 3
  .line 248
    new-instance v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    const-string v1, "ONLINE_LOGIN"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/ltwoo/estep/AppConfig$AppStateEnum;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
  .line 249
    new-instance v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    const-string v1, "ONLINE_NOT_LOGIN"
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Lcom/ltwoo/estep/AppConfig$AppStateEnum;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_NOT_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
  .line 250
    new-instance v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    const-string v1, "OFFLINE_LOGIN"
    const/4 v2, 2
    invoke-direct { v0, v1, v2 }, Lcom/ltwoo/estep/AppConfig$AppStateEnum;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->OFFLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
  .line 251
    new-instance v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    const-string v1, "OFFLINE_NOT_LOGIN"
    const/4 v2, 3
    invoke-direct { v0, v1, v2 }, Lcom/ltwoo/estep/AppConfig$AppStateEnum;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->OFFLINE_NOT_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    invoke-static { }, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->$values()[Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->$VALUES:[Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    check-cast v0, [Ljava/lang/Enum;
    invoke-static { v0 }, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->$ENTRIES:Lkotlin/enums/EnumEntries;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 247
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lkotlin/enums/EnumEntries<",
      "Lcom/ltwoo/estep/AppConfig$AppStateEnum;",
      ">;"
    }
  .end annotation
  .registers 1
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->$ENTRIES:Lkotlin/enums/EnumEntries;
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ltwoo/estep/AppConfig$AppStateEnum;
  .registers 2
    const-class v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
  .line 252
    check-cast p0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    return-object p0
.end method

.method public static values()[Lcom/ltwoo/estep/AppConfig$AppStateEnum;
  .registers 1
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->$VALUES:[Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    invoke-virtual { v0 }, Ljava/lang/Object;->clone()Ljava/lang/Object;
    move-result-object v0
  .line 252
    check-cast v0, [Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    return-object v0
.end method
