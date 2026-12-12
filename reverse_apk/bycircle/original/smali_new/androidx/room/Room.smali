.class public Landroidx/room/Room;
.super Ljava/lang/Object;
.source "Room.java"

.field private final static CURSOR_CONV_SUFFIX:Ljava/lang/String; = "_CursorConverter"

.field final static LOG_TAG:Ljava/lang/String; = "ROOM"

.field public final static MASTER_TABLE_NAME:Ljava/lang/String; = "room_master_table"

.method public constructor <init>()V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 1
  .line 113
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static databaseBuilder(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Landroidx/room/RoomDatabase$Builder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Landroidx/room/RoomDatabase;",
      ">(",
      "Landroid/content/Context;",
      "Ljava/lang/Class<",
      "TT;>;",
      "Ljava/lang/String;",
      ")",
      "Landroidx/room/RoomDatabase$Builder<",
      "TT;>;"
    }
  .end annotation
  .registers 4
    if-eqz p2, :L0
  .line 52
    invoke-virtual { p2 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    if-eqz v0, :L0
  .line 57
    new-instance v0, Landroidx/room/RoomDatabase$Builder;
    invoke-direct { v0, p0, p1, p2 }, Landroidx/room/RoomDatabase$Builder;-><init>(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)V
    return-object v0
  :L0
  .line 53
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "Cannot build a database with null or empty name. If you are trying to create an in memory database, use Room.inMemoryDatabaseBuilder"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static getGeneratedImplementation(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      "C:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TC;>;",
      "Ljava/lang/String;",
      ")TT;"
    }
  .end annotation
  .catch Ljava/lang/ClassNotFoundException; { :L2 .. :L5 } :L8
  .catch Ljava/lang/IllegalAccessException; { :L2 .. :L5 } :L7
  .catch Ljava/lang/InstantiationException; { :L2 .. :L5 } :L6
  .registers 8
  .line 82
    invoke-virtual { p0 }, Ljava/lang/Class;->getPackage()Ljava/lang/Package;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Package;->getName()Ljava/lang/String;
    move-result-object v0
  .line 83
    invoke-virtual { p0 }, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;
    move-result-object v1
  .line 84
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v2
    const/4 v3, 1
    if-eqz v2, :L0
    goto :L1
  :L0
  .line 86
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v2
    add-int/2addr v2, v3
    invoke-virtual { v1, v2 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v1
  :L1
  .line 87
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const/16 v4, 46
    const/16 v5, 95
    invoke-virtual { v1, v4, v5 }, Ljava/lang/String;->replace(CC)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
  :L2
  .line 91
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-eqz v1, :L3
    move-object v0, p1
    goto :L4
  :L3
  .line 93
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "."
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L4
  .line 96
    invoke-virtual { p0 }, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;
    move-result-object v1
  .line 95
    invoke-static { v0, v3, v1 }, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object v0
  .line 97
    invoke-virtual { v0 }, Ljava/lang/Class;->newInstance()Ljava/lang/Object;
    move-result-object p0
  :L5
    return-object p0
  :L6
  .line 105
    new-instance p1, Ljava/lang/RuntimeException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Failed to create an instance of "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 106
    invoke-virtual { p0 }, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { p1, p0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
  :L7
  .line 102
    new-instance p1, Ljava/lang/RuntimeException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Cannot access the constructor"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 103
    invoke-virtual { p0 }, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { p1, p0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
  :L8
  .line 99
    new-instance v0, Ljava/lang/RuntimeException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "cannot find implementation for "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 100
    invoke-virtual { p0 }, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v1, ". "
    invoke-virtual { p0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, " does not exist"
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inMemoryDatabaseBuilder(Landroid/content/Context;Ljava/lang/Class;)Landroidx/room/RoomDatabase$Builder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Landroidx/room/RoomDatabase;",
      ">(",
      "Landroid/content/Context;",
      "Ljava/lang/Class<",
      "TT;>;)",
      "Landroidx/room/RoomDatabase$Builder<",
      "TT;>;"
    }
  .end annotation
  .registers 4
  .line 74
    new-instance v0, Landroidx/room/RoomDatabase$Builder;
    const/4 v1, 0
    invoke-direct { v0, p0, p1, v1 }, Landroidx/room/RoomDatabase$Builder;-><init>(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)V
    return-object v0
.end method
