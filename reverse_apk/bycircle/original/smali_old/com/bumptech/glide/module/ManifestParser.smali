.class public final Lcom/bumptech/glide/module/ManifestParser;
.super Ljava/lang/Object;
.source "ManifestParser.java"

.annotation runtime Ljava/lang/Deprecated;
.end annotation

.field private final static GLIDE_MODULE_VALUE:Ljava/lang/String; = "GlideModule"

.field private final static TAG:Ljava/lang/String; = "ManifestParser"

.field private final context:Landroid/content/Context;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 2
  .line 23
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 24
    iput-object p1, p0, Lcom/bumptech/glide/module/ManifestParser;->context:Landroid/content/Context;
    return-void
.end method

.method private static parseModule(Ljava/lang/String;)Lcom/bumptech/glide/module/GlideModule;
  .catch Ljava/lang/ClassNotFoundException; { :L0 .. :L1 } :L11
  .catch Ljava/lang/InstantiationException; { :L2 .. :L3 } :L7
  .catch Ljava/lang/IllegalAccessException; { :L2 .. :L3 } :L6
  .catch Ljava/lang/NoSuchMethodException; { :L2 .. :L3 } :L5
  .catch Ljava/lang/reflect/InvocationTargetException; { :L2 .. :L3 } :L4
  .registers 4
  :L0
  .line 69
    invoke-static { p0 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object p0
  :L1
    const/4 v0, 0
  :L2
  .line 76
    new-array v1, v0, [Ljava/lang/Class;
    invoke-virtual { p0, v1 }, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;
    move-result-object v1
    new-array v0, v0, [Ljava/lang/Object;
    invoke-virtual { v1, v0 }, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
  :L3
    goto :L9
  :L4
    move-exception v0
  .line 85
    invoke-static { p0, v0 }, Lcom/bumptech/glide/module/ManifestParser;->throwInstantiateGlideModuleException(Ljava/lang/Class;Ljava/lang/Exception;)V
    goto :L8
  :L5
    move-exception v0
  .line 83
    invoke-static { p0, v0 }, Lcom/bumptech/glide/module/ManifestParser;->throwInstantiateGlideModuleException(Ljava/lang/Class;Ljava/lang/Exception;)V
    goto :L8
  :L6
    move-exception v0
  .line 81
    invoke-static { p0, v0 }, Lcom/bumptech/glide/module/ManifestParser;->throwInstantiateGlideModuleException(Ljava/lang/Class;Ljava/lang/Exception;)V
    goto :L8
  :L7
    move-exception v0
  .line 79
    invoke-static { p0, v0 }, Lcom/bumptech/glide/module/ManifestParser;->throwInstantiateGlideModuleException(Ljava/lang/Class;Ljava/lang/Exception;)V
  :L8
    const/4 p0, 0
  :L9
  .line 88
    instance-of v0, p0, Lcom/bumptech/glide/module/GlideModule;
    if-eqz v0, :L10
  .line 91
    check-cast p0, Lcom/bumptech/glide/module/GlideModule;
    return-object p0
  :L10
  .line 89
    new-instance v0, Ljava/lang/RuntimeException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Expected instanceof GlideModule, but found: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw v0
  :L11
    move-exception p0
  .line 71
    new-instance v0, Ljava/lang/IllegalArgumentException;
    const-string v1, "Unable to find GlideModule implementation"
    invoke-direct { v0, v1, p0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v0
.end method

.method private static throwInstantiateGlideModuleException(Ljava/lang/Class;Ljava/lang/Exception;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;",
      "Ljava/lang/Exception;",
      ")V"
    }
  .end annotation
  .registers 5
  .line 95
    new-instance v0, Ljava/lang/RuntimeException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Unable to instantiate GlideModule implementation for "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v0
.end method

.method public parse()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/bumptech/glide/module/GlideModule;",
      ">;"
    }
  .end annotation
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L1 .. :L6 } :L9
  .registers 9
    const-string v0, "Got app info metadata: "
  .line 29
    const-string v1, "ManifestParser"
    const/4 v2, 3
    invoke-static { v1, v2 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v3
    if-eqz v3, :L0
  .line 30
    const-string v3, "Loading Glide modules"
    invoke-static { v1, v3 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 32
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
  :L1
  .line 34
    iget-object v4, p0, Lcom/bumptech/glide/module/ManifestParser;->context:Landroid/content/Context;
  .line 36
    invoke-virtual { v4 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v4
    iget-object v5, p0, Lcom/bumptech/glide/module/ManifestParser;->context:Landroid/content/Context;
  .line 37
    invoke-virtual { v5 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v5
    const/16 v6, 128
    invoke-virtual { v4, v5, v6 }, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    move-result-object v4
  .line 38
    iget-object v5, v4, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;
    if-nez v5, :L3
  .line 39
    invoke-static { v1, v2 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v0
    if-eqz v0, :L2
  .line 40
    const-string v0, "Got null app info metadata"
    invoke-static { v1, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L2
    return-object v3
  :L3
    const/4 v5, 2
  .line 44
    invoke-static { v1, v5 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v5
    if-eqz v5, :L4
  .line 45
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v0, v4, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v1, v0 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
  :L4
  .line 47
    iget-object v0, v4, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;
    invoke-virtual { v0 }, Landroid/os/Bundle;->keySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L5
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v5
    if-eqz v5, :L7
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/String;
  .line 48
    const-string v6, "GlideModule"
    iget-object v7, v4, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;
    invoke-virtual { v7, v5 }, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v7
    invoke-virtual { v6, v7 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :L5
  .line 49
    invoke-static { v5 }, Lcom/bumptech/glide/module/ManifestParser;->parseModule(Ljava/lang/String;)Lcom/bumptech/glide/module/GlideModule;
    move-result-object v6
    invoke-interface { v3, v6 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 50
    invoke-static { v1, v2 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v6
    if-eqz v6, :L5
  .line 51
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v7, "Loaded Glide module: "
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-static { v1, v5 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L6
    goto :L5
  :L7
  .line 58
    invoke-static { v1, v2 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v0
    if-eqz v0, :L8
  .line 59
    const-string v0, "Finished loading Glide modules"
    invoke-static { v1, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L8
    return-object v3
  :L9
    move-exception v0
  .line 56
    new-instance v1, Ljava/lang/RuntimeException;
    const-string v2, "Unable to find metadata to parse GlideModules"
    invoke-direct { v1, v2, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v1
.end method
