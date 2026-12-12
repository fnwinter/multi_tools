.class public final Landroidx/startup/AppInitializer;
.super Ljava/lang/Object;
.source "AppInitializer.java"

.field private final static SECTION_NAME:Ljava/lang/String; = "Startup"

.field private static volatile sInstance:Landroidx/startup/AppInitializer;

.field private final static sLock:Ljava/lang/Object;

.field final mContext:Landroid/content/Context;

.field final mDiscovered:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Ljava/lang/Class<",
      "+",
      "Landroidx/startup/Initializer<",
      "*>;>;>;"
    }
  .end annotation
.end field

.field final mInitialized:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Class<",
      "*>;",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 1
  .line 57
    new-instance v0, Ljava/lang/Object;
    invoke-direct { v0 }, Ljava/lang/Object;-><init>()V
    sput-object v0, Landroidx/startup/AppInitializer;->sLock:Ljava/lang/Object;
    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
  .registers 2
  .line 73
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 74
    invoke-virtual { p1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p1
    iput-object p1, p0, Landroidx/startup/AppInitializer;->mContext:Landroid/content/Context;
  .line 75
    new-instance p1, Ljava/util/HashSet;
    invoke-direct { p1 }, Ljava/util/HashSet;-><init>()V
    iput-object p1, p0, Landroidx/startup/AppInitializer;->mDiscovered:Ljava/util/Set;
  .line 76
    new-instance p1, Ljava/util/HashMap;
    invoke-direct { p1 }, Ljava/util/HashMap;-><init>()V
    iput-object p1, p0, Landroidx/startup/AppInitializer;->mInitialized:Ljava/util/Map;
    return-void
.end method

.method private doInitialize(Ljava/lang/Class;Ljava/util/Set;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "+",
      "Landroidx/startup/Initializer<",
      "*>;>;",
      "Ljava/util/Set<",
      "Ljava/lang/Class<",
      "*>;>;)TT;"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L12
  .catchall { :L3 .. :L6 } :L7
  .catchall { :L8 .. :L10 } :L12
  .catchall { :L11 .. :L12 } :L12
  .registers 7
  .line 149
    invoke-static { }, Landroidx/tracing/Trace;->isEnabled()Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 153
    invoke-virtual { p1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Landroidx/tracing/Trace;->beginSection(Ljava/lang/String;)V
  :L1
  .line 155
    invoke-interface { p2, p1 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L11
  .line 162
    iget-object v0, p0, Landroidx/startup/AppInitializer;->mInitialized:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L9
  .line 163
    invoke-interface { p2, p1 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
  :L2
    const/4 v0, 0
  :L3
  .line 165
    new-array v1, v0, [Ljava/lang/Class;
    invoke-virtual { p1, v1 }, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;
    move-result-object v1
    new-array v0, v0, [Ljava/lang/Object;
    invoke-virtual { v1, v0 }, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
  .line 166
    check-cast v0, Landroidx/startup/Initializer;
  .line 168
    invoke-interface { v0 }, Landroidx/startup/Initializer;->dependencies()Ljava/util/List;
    move-result-object v1
  .line 170
    invoke-interface { v1 }, Ljava/util/List;->isEmpty()Z
    move-result v2
    if-nez v2, :L5
  .line 171
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L4
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L5
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Class;
  .line 172
    iget-object v3, p0, Landroidx/startup/AppInitializer;->mInitialized:Ljava/util/Map;
    invoke-interface { v3, v2 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L4
  .line 173
    invoke-direct { p0, v2, p2 }, Landroidx/startup/AppInitializer;->doInitialize(Ljava/lang/Class;Ljava/util/Set;)Ljava/lang/Object;
    goto :L4
  :L5
  .line 180
    iget-object v1, p0, Landroidx/startup/AppInitializer;->mContext:Landroid/content/Context;
    invoke-interface { v0, v1 }, Landroidx/startup/Initializer;->create(Landroid/content/Context;)Ljava/lang/Object;
    move-result-object v0
  .line 184
    invoke-interface { p2, p1 }, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
  .line 185
    iget-object p2, p0, Landroidx/startup/AppInitializer;->mInitialized:Ljava/util/Map;
    invoke-interface { p2, p1, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L6
    goto :L10
  :L7
    move-exception p1
  :L8
  .line 187
    new-instance p2, Landroidx/startup/StartupException;
    invoke-direct { p2, p1 }, Landroidx/startup/StartupException;-><init>(Ljava/lang/Throwable;)V
    throw p2
  :L9
  .line 190
    iget-object p2, p0, Landroidx/startup/AppInitializer;->mInitialized:Ljava/util/Map;
    invoke-interface { p2, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
  :L10
  .line 194
    invoke-static { }, Landroidx/tracing/Trace;->endSection()V
    return-object v0
  :L11
  .line 156
    const-string p2, "Cannot initialize %s. Cycle detected."
  .line 157
    invoke-virtual { p1 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object p1
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
  .line 156
    invoke-static { p2, p1 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
  .line 159
    new-instance p2, Ljava/lang/IllegalStateException;
    invoke-direct { p2, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p2
  :L12
    move-exception p1
  .line 194
    invoke-static { }, Landroidx/tracing/Trace;->endSection()V
  .line 195
    throw p1
.end method

.method public static getInstance(Landroid/content/Context;)Landroidx/startup/AppInitializer;
  .catchall { :L0 .. :L3 } :L2
  .registers 3
  .line 86
    sget-object v0, Landroidx/startup/AppInitializer;->sInstance:Landroidx/startup/AppInitializer;
    if-nez v0, :L4
  .line 87
    sget-object v0, Landroidx/startup/AppInitializer;->sLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 88
    sget-object v1, Landroidx/startup/AppInitializer;->sInstance:Landroidx/startup/AppInitializer;
    if-nez v1, :L1
  .line 89
    new-instance v1, Landroidx/startup/AppInitializer;
    invoke-direct { v1, p0 }, Landroidx/startup/AppInitializer;-><init>(Landroid/content/Context;)V
    sput-object v1, Landroidx/startup/AppInitializer;->sInstance:Landroidx/startup/AppInitializer;
  :L1
  .line 91
    monitor-exit v0
    goto :L4
  :L2
    move-exception p0
    monitor-exit v0
  :L3
    throw p0
  :L4
  .line 93
    sget-object p0, Landroidx/startup/AppInitializer;->sInstance:Landroidx/startup/AppInitializer;
    return-object p0
.end method

.method static setDelegate(Landroidx/startup/AppInitializer;)V
  .catchall { :L0 .. :L2 } :L1
  .registers 2
  .line 102
    sget-object v0, Landroidx/startup/AppInitializer;->sLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 103
    sput-object p0, Landroidx/startup/AppInitializer;->sInstance:Landroidx/startup/AppInitializer;
  .line 104
    monitor-exit v0
    return-void
  :L1
    move-exception p0
    monitor-exit v0
  :L2
    throw p0
.end method

.method discoverAndInitialize()V
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L0 .. :L1 } :L3
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L4 .. :L5 } :L2
  .registers 4
  :L0
  .line 200
    const-string v0, "Startup"
    invoke-static { v0 }, Landroidx/tracing/Trace;->beginSection(Ljava/lang/String;)V
  .line 201
    new-instance v0, Landroid/content/ComponentName;
    iget-object v1, p0, Landroidx/startup/AppInitializer;->mContext:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-class v2, Landroidx/startup/InitializationProvider;
  .line 202
    invoke-virtual { v2 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v0, v1, v2 }, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V
  .line 203
    iget-object v1, p0, Landroidx/startup/AppInitializer;->mContext:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
    const/16 v2, 128
  .line 204
    invoke-virtual { v1, v0, v2 }, Landroid/content/pm/PackageManager;->getProviderInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ProviderInfo;
    move-result-object v0
  .line 205
    iget-object v0, v0, Landroid/content/pm/ProviderInfo;->metaData:Landroid/os/Bundle;
  .line 206
    invoke-virtual { p0, v0 }, Landroidx/startup/AppInitializer;->discoverAndInitialize(Landroid/os/Bundle;)V
  :L1
  .line 210
    invoke-static { }, Landroidx/tracing/Trace;->endSection()V
    return-void
  :L2
    move-exception v0
    goto :L5
  :L3
    move-exception v0
  :L4
  .line 208
    new-instance v1, Landroidx/startup/StartupException;
    invoke-direct { v1, v0 }, Landroidx/startup/StartupException;-><init>(Ljava/lang/Throwable;)V
    throw v1
  :L5
  .line 210
    invoke-static { }, Landroidx/tracing/Trace;->endSection()V
  .line 211
    throw v0
.end method

.method discoverAndInitialize(Landroid/os/Bundle;)V
  .catch Ljava/lang/ClassNotFoundException; { :L0 .. :L4 } :L5
  .registers 7
  .line 216
    iget-object v0, p0, Landroidx/startup/AppInitializer;->mContext:Landroid/content/Context;
    sget v1, Landroidx/startup/R$string;->androidx_startup:I
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    if-eqz p1, :L6
  :L0
  .line 219
    new-instance v1, Ljava/util/HashSet;
    invoke-direct { v1 }, Ljava/util/HashSet;-><init>()V
  .line 220
    invoke-virtual { p1 }, Landroid/os/Bundle;->keySet()Ljava/util/Set;
    move-result-object v2
  .line 221
    invoke-interface { v2 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L1
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L2
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    const/4 v4, 0
  .line 222
    invoke-virtual { p1, v3, v4 }, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
  .line 223
    invoke-virtual { v0, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L1
  .line 224
    invoke-static { v3 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v3
  .line 225
    const-class v4, Landroidx/startup/Initializer;
    invoke-virtual { v4, v3 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result v4
    if-eqz v4, :L1
  .line 228
    iget-object v4, p0, Landroidx/startup/AppInitializer;->mDiscovered:Ljava/util/Set;
    invoke-interface { v4, v3 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    goto :L1
  :L2
  .line 237
    iget-object p1, p0, Landroidx/startup/AppInitializer;->mDiscovered:Ljava/util/Set;
    invoke-interface { p1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L3
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L6
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Class;
  .line 238
    invoke-direct { p0, v0, v1 }, Landroidx/startup/AppInitializer;->doInitialize(Ljava/lang/Class;Ljava/util/Set;)Ljava/lang/Object;
  :L4
    goto :L3
  :L5
    move-exception p1
  .line 242
    new-instance v0, Landroidx/startup/StartupException;
    invoke-direct { v0, p1 }, Landroidx/startup/StartupException;-><init>(Ljava/lang/Throwable;)V
    throw v0
  :L6
    return-void
.end method

.method doInitialize(Ljava/lang/Class;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "+",
      "Landroidx/startup/Initializer<",
      "*>;>;)TT;"
    }
  .end annotation
  .catchall { :L0 .. :L3 } :L2
  .registers 4
  .line 135
    sget-object v0, Landroidx/startup/AppInitializer;->sLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 136
    iget-object v1, p0, Landroidx/startup/AppInitializer;->mInitialized:Ljava/util/Map;
    invoke-interface { v1, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    if-nez v1, :L1
  .line 138
    new-instance v1, Ljava/util/HashSet;
    invoke-direct { v1 }, Ljava/util/HashSet;-><init>()V
    invoke-direct { p0, p1, v1 }, Landroidx/startup/AppInitializer;->doInitialize(Ljava/lang/Class;Ljava/util/Set;)Ljava/lang/Object;
    move-result-object v1
  :L1
  .line 140
    monitor-exit v0
    return-object v1
  :L2
    move-exception p1
    monitor-exit v0
  :L3
    throw p1
.end method

.method public initializeComponent(Ljava/lang/Class;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "+",
      "Landroidx/startup/Initializer<",
      "TT;>;>;)TT;"
    }
  .end annotation
  .registers 2
  .line 117
    invoke-virtual { p0, p1 }, Landroidx/startup/AppInitializer;->doInitialize(Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public isEagerlyInitialized(Ljava/lang/Class;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "+",
      "Landroidx/startup/Initializer<",
      "*>;>;)Z"
    }
  .end annotation
  .registers 3
  .line 128
    iget-object v0, p0, Landroidx/startup/AppInitializer;->mDiscovered:Ljava/util/Set;
    invoke-interface { v0, p1 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result p1
    return p1
.end method
