.class public final Lcom/blankj/utilcode/util/SPUtils;
.super Ljava/lang/Object;
.source "SPUtils.java"

.field private final static SP_UTILS_MAP:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Lcom/blankj/utilcode/util/SPUtils;",
      ">;"
    }
  .end annotation
.end field

.field private sp:Landroid/content/SharedPreferences;

.method static constructor <clinit>()V
  .registers 1
  .line 24
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    sput-object v0, Lcom/blankj/utilcode/util/SPUtils;->SP_UTILS_MAP:Ljava/util/Map;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
  .registers 4
  .line 79
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 80
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, p1, v1 }, Landroid/app/Application;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object p1
    iput-object p1, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .registers 4
  .line 83
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 84
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0, p1, p2 }, Landroid/app/Application;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object p1
    iput-object p1, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    return-void
.end method

.method public static getInstance()Lcom/blankj/utilcode/util/SPUtils;
  .registers 2
  .line 34
    const-string v0, ""
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/SPUtils;->getInstance(Ljava/lang/String;I)Lcom/blankj/utilcode/util/SPUtils;
    move-result-object v0
    return-object v0
.end method

.method public static getInstance(I)Lcom/blankj/utilcode/util/SPUtils;
  .registers 2
  .line 44
    const-string v0, ""
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/SPUtils;->getInstance(Ljava/lang/String;I)Lcom/blankj/utilcode/util/SPUtils;
    move-result-object p0
    return-object p0
.end method

.method public static getInstance(Ljava/lang/String;)Lcom/blankj/utilcode/util/SPUtils;
  .registers 2
    const/4 v0, 0
  .line 54
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/SPUtils;->getInstance(Ljava/lang/String;I)Lcom/blankj/utilcode/util/SPUtils;
    move-result-object p0
    return-object p0
.end method

.method public static getInstance(Ljava/lang/String;I)Lcom/blankj/utilcode/util/SPUtils;
  .catchall { :L1 .. :L4 } :L3
  .registers 5
  .line 65
    invoke-static { p0 }, Lcom/blankj/utilcode/util/SPUtils;->isSpace(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    const-string p0, "spUtils"
  :L0
  .line 66
    sget-object v0, Lcom/blankj/utilcode/util/SPUtils;->SP_UTILS_MAP:Ljava/util/Map;
    invoke-interface { v0, p0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/blankj/utilcode/util/SPUtils;
    if-nez v1, :L5
  .line 68
    const-class v2, Lcom/blankj/utilcode/util/SPUtils;
    monitor-enter v2
  :L1
  .line 69
    invoke-interface { v0, p0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/blankj/utilcode/util/SPUtils;
    if-nez v1, :L2
  .line 71
    new-instance v1, Lcom/blankj/utilcode/util/SPUtils;
    invoke-direct { v1, p0, p1 }, Lcom/blankj/utilcode/util/SPUtils;-><init>(Ljava/lang/String;I)V
  .line 72
    invoke-interface { v0, p0, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L2
  .line 74
    monitor-exit v2
    goto :L5
  :L3
    move-exception p0
    monitor-exit v2
  :L4
    throw p0
  :L5
    return-object v1
.end method

.method private static isSpace(Ljava/lang/String;)Z
  .registers 6
    const/4 v0, 1
    if-nez p0, :L0
    return v0
  :L0
  .line 439
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v1
    const/4 v2, 0
    move v3, v2
  :L1
    if-ge v3, v1, :L3
  .line 440
    invoke-virtual { p0, v3 }, Ljava/lang/String;->charAt(I)C
    move-result v4
    invoke-static { v4 }, Ljava/lang/Character;->isWhitespace(C)Z
    move-result v4
    if-nez v4, :L2
    return v2
  :L2
    add-int/lit8 v3, v3, 1
    goto :L1
  :L3
    return v0
.end method

.method public clear()V
  .registers 2
    const/4 v0, 0
  .line 420
    invoke-virtual { p0, v0 }, Lcom/blankj/utilcode/util/SPUtils;->clear(Z)V
    return-void
.end method

.method public clear(Z)V
  .registers 2
    if-eqz p1, :L0
  .line 431
    iget-object p1, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    invoke-interface { p1 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p1
    invoke-interface { p1 }, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;
    move-result-object p1
    invoke-interface { p1 }, Landroid/content/SharedPreferences$Editor;->commit()Z
    goto :L1
  :L0
  .line 433
    iget-object p1, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    invoke-interface { p1 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p1
    invoke-interface { p1 }, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;
    move-result-object p1
    invoke-interface { p1 }, Landroid/content/SharedPreferences$Editor;->apply()V
  :L1
    return-void
.end method

.method public contains(Ljava/lang/String;)Z
  .registers 3
  .line 389
    iget-object v0, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    invoke-interface { v0, p1 }, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result p1
    return p1
.end method

.method public getAll()Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "*>;"
    }
  .end annotation
  .registers 2
  .line 379
    iget-object v0, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;
    move-result-object v0
    return-object v0
.end method

.method public getBoolean(Ljava/lang/String;)Z
  .registers 3
    const/4 v0, 0
  .line 308
    invoke-virtual { p0, p1, v0 }, Lcom/blankj/utilcode/util/SPUtils;->getBoolean(Ljava/lang/String;Z)Z
    move-result p1
    return p1
.end method

.method public getBoolean(Ljava/lang/String;Z)Z
  .registers 4
  .line 319
    iget-object v0, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    invoke-interface { v0, p1, p2 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result p1
    return p1
.end method

.method public getFloat(Ljava/lang/String;)F
  .registers 3
    const/high16 v0, -16512
  .line 261
    invoke-virtual { p0, p1, v0 }, Lcom/blankj/utilcode/util/SPUtils;->getFloat(Ljava/lang/String;F)F
    move-result p1
    return p1
.end method

.method public getFloat(Ljava/lang/String;F)F
  .registers 4
  .line 272
    iget-object v0, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    invoke-interface { v0, p1, p2 }, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F
    move-result p1
    return p1
.end method

.method public getInt(Ljava/lang/String;)I
  .registers 3
    const/4 v0, -1
  .line 167
    invoke-virtual { p0, p1, v0 }, Lcom/blankj/utilcode/util/SPUtils;->getInt(Ljava/lang/String;I)I
    move-result p1
    return p1
.end method

.method public getInt(Ljava/lang/String;I)I
  .registers 4
  .line 178
    iget-object v0, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    invoke-interface { v0, p1, p2 }, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result p1
    return p1
.end method

.method public getLong(Ljava/lang/String;)J
  .registers 4
    const-wide/16 v0, -1
  .line 214
    invoke-virtual { p0, p1, v0, v1 }, Lcom/blankj/utilcode/util/SPUtils;->getLong(Ljava/lang/String;J)J
    move-result-wide v0
    return-wide v0
.end method

.method public getLong(Ljava/lang/String;J)J
  .registers 5
  .line 225
    iget-object v0, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    invoke-interface { v0, p1, p2, p3 }, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J
    move-result-wide p1
    return-wide p1
.end method

.method public getString(Ljava/lang/String;)Ljava/lang/String;
  .registers 3
  .line 120
    const-string v0, ""
    invoke-virtual { p0, p1, v0 }, Lcom/blankj/utilcode/util/SPUtils;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 4
  .line 131
    iget-object v0, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    invoke-interface { v0, p1, p2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public getStringSet(Ljava/lang/String;)Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 358
    invoke-static { }, Ljava/util/Collections;->emptySet()Ljava/util/Set;
    move-result-object v0
    invoke-virtual { p0, p1, v0 }, Lcom/blankj/utilcode/util/SPUtils;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;
    move-result-object p1
    return-object p1
.end method

.method public getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;)",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 4
  .line 370
    iget-object v0, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    invoke-interface { v0, p1, p2 }, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;
    move-result-object p1
    return-object p1
.end method

.method public put(Ljava/lang/String;F)V
  .registers 4
    const/4 v0, 0
  .line 235
    invoke-virtual { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/SPUtils;->put(Ljava/lang/String;FZ)V
    return-void
.end method

.method public put(Ljava/lang/String;FZ)V
  .registers 4
    if-eqz p3, :L0
  .line 248
    iget-object p3, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    invoke-interface { p3 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p3
    invoke-interface { p3, p1, p2 }, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;
    move-result-object p1
    invoke-interface { p1 }, Landroid/content/SharedPreferences$Editor;->commit()Z
    goto :L1
  :L0
  .line 250
    iget-object p3, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    invoke-interface { p3 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p3
    invoke-interface { p3, p1, p2 }, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;
    move-result-object p1
    invoke-interface { p1 }, Landroid/content/SharedPreferences$Editor;->apply()V
  :L1
    return-void
.end method

.method public put(Ljava/lang/String;I)V
  .registers 4
    const/4 v0, 0
  .line 141
    invoke-virtual { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/SPUtils;->put(Ljava/lang/String;IZ)V
    return-void
.end method

.method public put(Ljava/lang/String;IZ)V
  .registers 4
    if-eqz p3, :L0
  .line 154
    iget-object p3, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    invoke-interface { p3 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p3
    invoke-interface { p3, p1, p2 }, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object p1
    invoke-interface { p1 }, Landroid/content/SharedPreferences$Editor;->commit()Z
    goto :L1
  :L0
  .line 156
    iget-object p3, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    invoke-interface { p3 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p3
    invoke-interface { p3, p1, p2 }, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object p1
    invoke-interface { p1 }, Landroid/content/SharedPreferences$Editor;->apply()V
  :L1
    return-void
.end method

.method public put(Ljava/lang/String;J)V
  .registers 5
    const/4 v0, 0
  .line 188
    invoke-virtual { p0, p1, p2, p3, v0 }, Lcom/blankj/utilcode/util/SPUtils;->put(Ljava/lang/String;JZ)V
    return-void
.end method

.method public put(Ljava/lang/String;JZ)V
  .registers 5
    if-eqz p4, :L0
  .line 201
    iget-object p4, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    invoke-interface { p4 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p4
    invoke-interface { p4, p1, p2, p3 }, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;
    move-result-object p1
    invoke-interface { p1 }, Landroid/content/SharedPreferences$Editor;->commit()Z
    goto :L1
  :L0
  .line 203
    iget-object p4, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    invoke-interface { p4 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p4
    invoke-interface { p4, p1, p2, p3 }, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;
    move-result-object p1
    invoke-interface { p1 }, Landroid/content/SharedPreferences$Editor;->apply()V
  :L1
    return-void
.end method

.method public put(Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
    const/4 v0, 0
  .line 94
    invoke-virtual { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/SPUtils;->put(Ljava/lang/String;Ljava/lang/String;Z)V
    return-void
.end method

.method public put(Ljava/lang/String;Ljava/lang/String;Z)V
  .registers 4
    if-eqz p3, :L0
  .line 107
    iget-object p3, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    invoke-interface { p3 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p3
    invoke-interface { p3, p1, p2 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object p1
    invoke-interface { p1 }, Landroid/content/SharedPreferences$Editor;->commit()Z
    goto :L1
  :L0
  .line 109
    iget-object p3, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    invoke-interface { p3 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p3
    invoke-interface { p3, p1, p2 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object p1
    invoke-interface { p1 }, Landroid/content/SharedPreferences$Editor;->apply()V
  :L1
    return-void
.end method

.method public put(Ljava/lang/String;Ljava/util/Set;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 329
    invoke-virtual { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/SPUtils;->put(Ljava/lang/String;Ljava/util/Set;Z)V
    return-void
.end method

.method public put(Ljava/lang/String;Ljava/util/Set;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;Z)V"
    }
  .end annotation
  .registers 4
    if-eqz p3, :L0
  .line 344
    iget-object p3, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    invoke-interface { p3 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p3
    invoke-interface { p3, p1, p2 }, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;
    move-result-object p1
    invoke-interface { p1 }, Landroid/content/SharedPreferences$Editor;->commit()Z
    goto :L1
  :L0
  .line 346
    iget-object p3, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    invoke-interface { p3 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p3
    invoke-interface { p3, p1, p2 }, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;
    move-result-object p1
    invoke-interface { p1 }, Landroid/content/SharedPreferences$Editor;->apply()V
  :L1
    return-void
.end method

.method public put(Ljava/lang/String;Z)V
  .registers 4
    const/4 v0, 0
  .line 282
    invoke-virtual { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/SPUtils;->put(Ljava/lang/String;ZZ)V
    return-void
.end method

.method public put(Ljava/lang/String;ZZ)V
  .registers 4
    if-eqz p3, :L0
  .line 295
    iget-object p3, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    invoke-interface { p3 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p3
    invoke-interface { p3, p1, p2 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object p1
    invoke-interface { p1 }, Landroid/content/SharedPreferences$Editor;->commit()Z
    goto :L1
  :L0
  .line 297
    iget-object p3, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    invoke-interface { p3 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p3
    invoke-interface { p3, p1, p2 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object p1
    invoke-interface { p1 }, Landroid/content/SharedPreferences$Editor;->apply()V
  :L1
    return-void
.end method

.method public remove(Ljava/lang/String;)V
  .registers 3
    const/4 v0, 0
  .line 398
    invoke-virtual { p0, p1, v0 }, Lcom/blankj/utilcode/util/SPUtils;->remove(Ljava/lang/String;Z)V
    return-void
.end method

.method public remove(Ljava/lang/String;Z)V
  .registers 3
    if-eqz p2, :L0
  .line 410
    iget-object p2, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    invoke-interface { p2 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p2
    invoke-interface { p2, p1 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object p1
    invoke-interface { p1 }, Landroid/content/SharedPreferences$Editor;->commit()Z
    goto :L1
  :L0
  .line 412
    iget-object p2, p0, Lcom/blankj/utilcode/util/SPUtils;->sp:Landroid/content/SharedPreferences;
    invoke-interface { p2 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p2
    invoke-interface { p2, p1 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object p1
    invoke-interface { p1 }, Landroid/content/SharedPreferences$Editor;->apply()V
  :L1
    return-void
.end method
