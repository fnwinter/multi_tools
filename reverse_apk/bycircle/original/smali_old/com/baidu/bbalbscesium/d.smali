.class public Lcom/baidu/bbalbscesium/d;
.super Ljava/lang/Object;
.source ""

.field private final static c:Ljava/lang/String; = "CuidBuddyInfoManager"

.field private final static d:Z = false

.field private final static e:Ljava/lang/String; = "com.baidu.intent.action.GALAXY"

.field private final static f:Ljava/lang/String; = "galaxy_data"

.field private final static g:Ljava/lang/String; = "galaxy_sf"

.field private a:Lcom/baidu/bbalbscesium/k/d/d;

.field private b:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/baidu/bbalbscesium/c;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/d;->a()V
    return-void
.end method

.method private static a([B)Ljava/lang/String;
  .registers 6
    if-eqz p0, :L4
    const-string v0, ""
    const/4 v1, 0
  :L0
    array-length v2, p0
    if-ge v1, v2, :L3
    aget-byte v2, p0, v1
    and-int/lit16 v2, v2, 255
    invoke-static { v2 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/String;->length()I
    move-result v3
    const/4 v4, 1
    if-ne v3, v4, :L1
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, "0"
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    goto :L2
  :L1
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  :L2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    add-int/lit8 v1, v1, 1
    goto :L0
  :L3
    invoke-virtual { v0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L4
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string v0, "Argument b ( byte array ) is null! "
    invoke-direct { p0, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method private a()V
  .registers 4
    new-instance v0, Lcom/baidu/bbalbscesium/k/d/e;
    invoke-static { }, Lcom/baidu/bbalbscesium/e;->a()[B
    move-result-object v1
    invoke-static { }, Lcom/baidu/bbalbscesium/e;->b()[B
    move-result-object v2
    invoke-direct { v0, v1, v2 }, Lcom/baidu/bbalbscesium/k/d/e;-><init>([B[B)V
    iput-object v0, p0, Lcom/baidu/bbalbscesium/d;->a:Lcom/baidu/bbalbscesium/k/d/d;
    return-void
.end method

.method private a([Ljava/lang/String;[Ljava/lang/String;)Z
  .registers 8
    const/4 v0, 0
    if-eqz p1, :L5
    if-eqz p2, :L5
    array-length v1, p1
    array-length v2, p2
    if-eq v1, v2, :L0
    goto :L5
  :L0
    new-instance v1, Ljava/util/HashSet;
    invoke-direct { v1 }, Ljava/util/HashSet;-><init>()V
    array-length v2, p1
    move v3, v0
  :L1
    if-ge v3, v2, :L2
    aget-object v4, p1, v3
    invoke-virtual { v1, v4 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    add-int/lit8 v3, v3, 1
    goto :L1
  :L2
    new-instance p1, Ljava/util/HashSet;
    invoke-direct { p1 }, Ljava/util/HashSet;-><init>()V
    array-length v2, p2
  :L3
    if-ge v0, v2, :L4
    aget-object v3, p2, v0
    invoke-virtual { p1, v3 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, 1
    goto :L3
  :L4
    invoke-virtual { v1, p1 }, Ljava/util/HashSet;->equals(Ljava/lang/Object;)Z
    move-result p1
    return p1
  :L5
    return v0
.end method

.method private static a([BLcom/baidu/bbalbscesium/k/d/d;)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 4
    invoke-static { }, Lcom/baidu/bbalbscesium/k/d/a;->a()Lcom/baidu/bbalbscesium/k/d/a;
    move-result-object v0
    const/4 v1, 2
    invoke-virtual { v0, v1, p1 }, Lcom/baidu/bbalbscesium/k/d/a;->a(ILcom/baidu/bbalbscesium/k/d/d;)V
    invoke-virtual { v0, p0 }, Lcom/baidu/bbalbscesium/k/d/a;->a([B)[B
    move-result-object p0
    return-object p0
.end method

.method private a([Landroid/content/pm/Signature;)[Ljava/lang/String;
  .registers 6
    array-length v0, p1
    new-array v1, v0, [Ljava/lang/String;
    const/4 v2, 0
  :L0
    if-ge v2, v0, :L1
    aget-object v3, p1, v2
    invoke-virtual { v3 }, Landroid/content/pm/Signature;->toByteArray()[B
    move-result-object v3
    invoke-static { v3 }, Lcom/baidu/bbalbscesium/m/d;->a([B)[B
    move-result-object v3
    invoke-static { v3 }, Lcom/baidu/bbalbscesium/d;->a([B)Ljava/lang/String;
    move-result-object v3
    aput-object v3, v1, v2
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
    return-object v1
.end method

.method a(Landroid/content/Context;Landroid/content/Intent;Z)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Landroid/content/Intent;",
      "Z)",
      "Ljava/util/List<",
      "Lcom/baidu/bbalbscesium/c;",
      ">;"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L1 .. :L8 } :L0
  .registers 19
    move-object v0, p0
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    invoke-virtual/range { p1 .. p1 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v2
    const/4 v3, 0
    move-object/from16 v4, p2
    invoke-virtual { v2, v4, v3 }, Landroid/content/pm/PackageManager;->queryBroadcastReceivers(Landroid/content/Intent;I)Ljava/util/List;
    move-result-object v4
    if-eqz v4, :L9
    invoke-interface { v4 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L0
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v5
    if-eqz v5, :L9
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Landroid/content/pm/ResolveInfo;
    iget-object v6, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    if-eqz v6, :L0
    iget-object v6, v6, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;
    if-eqz v6, :L0
  :L1
    new-instance v6, Landroid/content/ComponentName;
    iget-object v7, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v7, v7, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;
    iget-object v8, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v8, v8, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;
    invoke-direct { v6, v7, v8 }, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    const/16 v7, 128
    invoke-virtual { v2, v6, v7 }, Landroid/content/pm/PackageManager;->getReceiverInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;
    move-result-object v6
    iget-object v6, v6, Landroid/content/pm/ActivityInfo;->metaData:Landroid/os/Bundle;
    if-nez v6, :L2
    goto :L0
  :L2
    const-string v7, "galaxy_data"
    invoke-virtual { v6, v7 }, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-static { v7 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v8
    if-eqz v8, :L3
    goto :L0
  :L3
    const-string v8, "utf-8"
    invoke-virtual { v7, v8 }, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object v7
    invoke-static { v7 }, Lcom/baidu/bbalbscesium/m/b;->a([B)[B
    move-result-object v7
    new-instance v8, Ljava/lang/String;
    invoke-direct { v8, v7 }, Ljava/lang/String;-><init>([B)V
    new-instance v9, Lorg/json/JSONObject;
    invoke-direct { v9, v8 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    new-instance v8, Lcom/baidu/bbalbscesium/c;
    invoke-direct { v8 }, Lcom/baidu/bbalbscesium/c;-><init>()V
    const-string v10, "priority"
    invoke-virtual { v9, v10 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v10
    iput v10, v8, Lcom/baidu/bbalbscesium/c;->b:I
    iget-object v10, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v10, v10, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;
    iput-object v10, v8, Lcom/baidu/bbalbscesium/c;->a:Landroid/content/pm/ApplicationInfo;
    invoke-virtual/range { p1 .. p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v10
    iget-object v11, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v11, v11, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;
    iget-object v11, v11, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;
    invoke-virtual { v10, v11 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    const/4 v11, 1
    if-eqz v10, :L4
    iput-boolean v11, v8, Lcom/baidu/bbalbscesium/c;->d:Z
  :L4
    if-eqz p3, :L7
    const-string v10, "galaxy_sf"
    invoke-virtual { v6, v10 }, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    invoke-static { v6 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v10
    if-nez v10, :L7
    iget-object v5, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;
    iget-object v5, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;
    const/16 v10, 64
    invoke-virtual { v2, v5, v10 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object v5
    const-string v10, "sigs"
    invoke-virtual { v9, v10 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v9
    invoke-virtual { v9 }, Lorg/json/JSONArray;->length()I
    move-result v10
    new-array v12, v10, [Ljava/lang/String;
    move v13, v3
  :L5
    if-ge v13, v10, :L6
    invoke-virtual { v9, v13 }, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;
    move-result-object v14
    aput-object v14, v12, v13
    add-int/lit8 v13, v13, 1
    goto :L5
  :L6
    iget-object v5, v5, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;
    invoke-direct { p0, v5 }, Lcom/baidu/bbalbscesium/d;->a([Landroid/content/pm/Signature;)[Ljava/lang/String;
    move-result-object v5
    invoke-direct { p0, v12, v5 }, Lcom/baidu/bbalbscesium/d;->a([Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :L7
    invoke-virtual { v6 }, Ljava/lang/String;->getBytes()[B
    move-result-object v5
    invoke-static { v5 }, Lcom/baidu/bbalbscesium/m/b;->a([B)[B
    move-result-object v5
    iget-object v6, v0, Lcom/baidu/bbalbscesium/d;->a:Lcom/baidu/bbalbscesium/k/d/d;
    invoke-static { v5, v6 }, Lcom/baidu/bbalbscesium/d;->a([BLcom/baidu/bbalbscesium/k/d/d;)[B
    move-result-object v5
    invoke-static { v7 }, Lcom/baidu/bbalbscesium/m/d;->a([B)[B
    move-result-object v6
    if-eqz v5, :L7
    invoke-static { v5, v6 }, Ljava/util/Arrays;->equals([B[B)Z
    move-result v5
    if-eqz v5, :L7
    iput-boolean v11, v8, Lcom/baidu/bbalbscesium/c;->c:Z
  :L7
    invoke-interface { v1, v8 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L8
    goto/16 :L0
  :L9
    new-instance v2, Lcom/baidu/bbalbscesium/d$a;
    invoke-direct { v2, p0 }, Lcom/baidu/bbalbscesium/d$a;-><init>(Lcom/baidu/bbalbscesium/d;)V
    invoke-static { v1, v2 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    return-object v1
.end method

.method public a(Landroid/content/Context;)Z
  .registers 6
    new-instance v0, Landroid/content/Intent;
    const-string v1, "com.baidu.intent.action.GALAXY"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { p0, p1, v0, v1 }, Lcom/baidu/bbalbscesium/d;->a(Landroid/content/Context;Landroid/content/Intent;Z)Ljava/util/List;
    move-result-object p1
    const-string v0, "CuidBuddyInfoManager"
    const/4 v1, 3
    const/4 v2, 0
    if-eqz p1, :L3
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v3
    if-nez v3, :L0
    goto :L3
  :L0
    invoke-interface { p1, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/baidu/bbalbscesium/c;
    iget-boolean p1, p1, Lcom/baidu/bbalbscesium/c;->c:Z
    if-nez p1, :L2
  :L1
    if-ge v2, v1, :L2
    const-string v3, "galaxy config err, In the release version of the signature should be matched"
    invoke-static { v0, v3 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    add-int/lit8 v2, v2, 1
    goto :L1
  :L2
    move v2, p1
    goto :L5
  :L3
    move p1, v2
  :L4
    if-ge p1, v1, :L5
    const-string v3, "galaxy lib host missing meta-data,make sure you know the right way to integrate galaxy"
    invoke-static { v0, v3 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    add-int/lit8 p1, p1, 1
    goto :L4
  :L5
    return v2
.end method

.method b(Landroid/content/Context;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      ")",
      "Ljava/util/List<",
      "Lcom/baidu/bbalbscesium/c;",
      ">;"
    }
  .end annotation
  .registers 4
    iget-object v0, p0, Lcom/baidu/bbalbscesium/d;->b:Ljava/util/List;
    if-eqz v0, :L0
    return-object v0
  :L0
    invoke-virtual { p0, p1 }, Lcom/baidu/bbalbscesium/d;->a(Landroid/content/Context;)Z
    new-instance v0, Landroid/content/Intent;
    const-string v1, "com.baidu.intent.action.GALAXY"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const/4 v1, 1
    invoke-virtual { p0, p1, v0, v1 }, Lcom/baidu/bbalbscesium/d;->a(Landroid/content/Context;Landroid/content/Intent;Z)Ljava/util/List;
    move-result-object p1
    iput-object p1, p0, Lcom/baidu/bbalbscesium/d;->b:Ljava/util/List;
    return-object p1
.end method
