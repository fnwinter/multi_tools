.class public final enum Landroidx/room/RoomDatabase$JournalMode;
.super Ljava/lang/Enum;
.source "RoomDatabase.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/room/RoomDatabase;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "JournalMode"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Landroidx/room/RoomDatabase$JournalMode;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Landroidx/room/RoomDatabase$JournalMode;

.field public final static enum AUTOMATIC:Landroidx/room/RoomDatabase$JournalMode;

.field public final static enum TRUNCATE:Landroidx/room/RoomDatabase$JournalMode;

.field public final static enum WRITE_AHEAD_LOGGING:Landroidx/room/RoomDatabase$JournalMode;

.method static constructor <clinit>()V
  .registers 5
  .line 723
    new-instance v0, Landroidx/room/RoomDatabase$JournalMode;
    const-string v1, "AUTOMATIC"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Landroidx/room/RoomDatabase$JournalMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Landroidx/room/RoomDatabase$JournalMode;->AUTOMATIC:Landroidx/room/RoomDatabase$JournalMode;
  .line 728
    new-instance v1, Landroidx/room/RoomDatabase$JournalMode;
    const-string v2, "TRUNCATE"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Landroidx/room/RoomDatabase$JournalMode;-><init>(Ljava/lang/String;I)V
    sput-object v1, Landroidx/room/RoomDatabase$JournalMode;->TRUNCATE:Landroidx/room/RoomDatabase$JournalMode;
  .line 733
    new-instance v2, Landroidx/room/RoomDatabase$JournalMode;
    const-string v3, "WRITE_AHEAD_LOGGING"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Landroidx/room/RoomDatabase$JournalMode;-><init>(Ljava/lang/String;I)V
    sput-object v2, Landroidx/room/RoomDatabase$JournalMode;->WRITE_AHEAD_LOGGING:Landroidx/room/RoomDatabase$JournalMode;
  .line 714
    filled-new-array { v0, v1, v2 }, [Landroidx/room/RoomDatabase$JournalMode;
    move-result-object v0
    sput-object v0, Landroidx/room/RoomDatabase$JournalMode;->$VALUES:[Landroidx/room/RoomDatabase$JournalMode;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 714
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method private static isLowRamDevice(Landroid/app/ActivityManager;)Z
  .registers 1
  .line 756
    invoke-static { p0 }, Landroidx/sqlite/db/SupportSQLiteCompat$Api19Impl;->isLowRamDevice(Landroid/app/ActivityManager;)Z
    move-result p0
    return p0
.end method

.method public static valueOf(Ljava/lang/String;)Landroidx/room/RoomDatabase$JournalMode;
  .registers 2
  .line 714
    const-class v0, Landroidx/room/RoomDatabase$JournalMode;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Landroidx/room/RoomDatabase$JournalMode;
    return-object p0
.end method

.method public static values()[Landroidx/room/RoomDatabase$JournalMode;
  .registers 1
  .line 714
    sget-object v0, Landroidx/room/RoomDatabase$JournalMode;->$VALUES:[Landroidx/room/RoomDatabase$JournalMode;
    invoke-virtual { v0 }, [Landroidx/room/RoomDatabase$JournalMode;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Landroidx/room/RoomDatabase$JournalMode;
    return-object v0
.end method

.method resolve(Landroid/content/Context;)Landroidx/room/RoomDatabase$JournalMode;
  .registers 3
  .line 741
    sget-object v0, Landroidx/room/RoomDatabase$JournalMode;->AUTOMATIC:Landroidx/room/RoomDatabase$JournalMode;
    if-eq p0, v0, :L0
    return-object p0
  :L0
  .line 745
    const-string v0, "activity"
  .line 746
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/app/ActivityManager;
    if-eqz p1, :L1
  .line 747
    invoke-static { p1 }, Landroidx/room/RoomDatabase$JournalMode;->isLowRamDevice(Landroid/app/ActivityManager;)Z
    move-result p1
    if-nez p1, :L1
  .line 748
    sget-object p1, Landroidx/room/RoomDatabase$JournalMode;->WRITE_AHEAD_LOGGING:Landroidx/room/RoomDatabase$JournalMode;
    return-object p1
  :L1
  .line 751
    sget-object p1, Landroidx/room/RoomDatabase$JournalMode;->TRUNCATE:Landroidx/room/RoomDatabase$JournalMode;
    return-object p1
.end method
