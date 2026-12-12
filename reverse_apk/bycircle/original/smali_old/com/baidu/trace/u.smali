.class public final Lcom/baidu/trace/u;
.super Ljava/lang/Object;

.field private a:Landroid/content/SharedPreferences;

.field private b:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private c:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(Landroid/content/Context;)V
  .registers 2
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    invoke-static { p1 }, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object p1
    iput-object p1, p0, Lcom/baidu/trace/u;->a:Landroid/content/SharedPreferences;
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;
    invoke-direct { p1 }, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/u;->b:Ljava/util/Map;
    new-instance p1, Ljava/util/HashSet;
    invoke-direct { p1 }, Ljava/util/HashSet;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/u;->c:Ljava/util/Set;
    return-void
.end method

.method public final a(Ljava/lang/String;)Ljava/lang/String;
  .registers 5
    iget-object v0, p0, Lcom/baidu/trace/u;->b:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
    iget-object v0, p0, Lcom/baidu/trace/u;->a:Landroid/content/SharedPreferences;
    const/4 v1, 0
    invoke-interface { v0, p1, v1 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :L0
    return-object v1
  :L0
    iget-object v1, p0, Lcom/baidu/trace/u;->b:Ljava/util/Map;
    invoke-interface { v1, p1, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    iget-object v0, p0, Lcom/baidu/trace/u;->b:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/String;
    return-object p1
.end method

.method public final a()V
  .registers 5
    iget-object v0, p0, Lcom/baidu/trace/u;->a:Landroid/content/SharedPreferences;
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    iget-object v1, p0, Lcom/baidu/trace/u;->c:Ljava/util/Set;
    invoke-interface { v1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    if-eqz v2, :L0
    iget-object v3, p0, Lcom/baidu/trace/u;->b:Ljava/util/Map;
    invoke-interface { v3, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    if-nez v3, :L1
    invoke-interface { v0, v2 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    goto :L0
  :L1
    invoke-interface { v0, v2, v3 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    goto :L0
  :L2
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
    iget-object v0, p0, Lcom/baidu/trace/u;->c:Ljava/util/Set;
    invoke-interface { v0 }, Ljava/util/Set;->clear()V
    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
    if-nez p2, :L0
    return-void
  :L0
    iget-object v0, p0, Lcom/baidu/trace/u;->b:Ljava/util/Map;
    invoke-interface { v0, p1, p2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    iget-object p2, p0, Lcom/baidu/trace/u;->c:Ljava/util/Set;
    invoke-interface { p2, p1 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result p2
    if-nez p2, :L1
    iget-object p2, p0, Lcom/baidu/trace/u;->c:Ljava/util/Set;
    invoke-interface { p2, p1 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
  :L1
    return-void
.end method

.method protected final b()V
  .registers 3
    iget-object v0, p0, Lcom/baidu/trace/u;->b:Ljava/util/Map;
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-interface { v0 }, Ljava/util/Map;->clear()V
    iput-object v1, p0, Lcom/baidu/trace/u;->b:Ljava/util/Map;
  :L0
    iget-object v0, p0, Lcom/baidu/trace/u;->c:Ljava/util/Set;
    if-eqz v0, :L1
    invoke-interface { v0 }, Ljava/util/Set;->clear()V
    iput-object v1, p0, Lcom/baidu/trace/u;->c:Ljava/util/Set;
  :L1
    return-void
.end method
