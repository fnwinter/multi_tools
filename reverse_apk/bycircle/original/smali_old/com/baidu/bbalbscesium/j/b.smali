.class public Lcom/baidu/bbalbscesium/j/b;
.super Ljava/lang/Object;
.source ""

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/bbalbscesium/j/b$a;
  }
.end annotation

.field public final static c:Ljava/lang/String; = "upc"

.field public final static d:J = 9000000L

.field public final static e:Ljava/lang/String; = "isc"

.field public final static f:J = 8000000L

.field private a:Lcom/baidu/bbalbscesium/j/b$a;

.field private b:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Lcom/baidu/bbalbscesium/j/a;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(Lcom/baidu/bbalbscesium/j/b$a;)V
  .registers 5
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/baidu/bbalbscesium/j/b;->b:Ljava/util/Map;
    iput-object p1, p0, Lcom/baidu/bbalbscesium/j/b;->a:Lcom/baidu/bbalbscesium/j/b$a;
    invoke-interface { p1 }, Lcom/baidu/bbalbscesium/j/b$a;->a()Ljava/util/List;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/baidu/bbalbscesium/j/a;
    iget-object v1, p0, Lcom/baidu/bbalbscesium/j/b;->b:Ljava/util/Map;
    invoke-virtual { v0 }, Lcom/baidu/bbalbscesium/j/a;->a()Ljava/lang/String;
    move-result-object v2
    invoke-interface { v1, v2, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L0
  :L1
    return-void
.end method

.method public a(Ljava/lang/String;)Lcom/baidu/bbalbscesium/j/a;
  .registers 3
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/b;->b:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/baidu/bbalbscesium/j/a;
    return-object p1
.end method

.method public a()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/baidu/bbalbscesium/j/a;",
      ">;"
    }
  .end annotation
  .registers 3
    new-instance v0, Ljava/util/ArrayList;
    iget-object v1, p0, Lcom/baidu/bbalbscesium/j/b;->b:Ljava/util/Map;
    invoke-interface { v1 }, Ljava/util/Map;->values()Ljava/util/Collection;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    return-object v0
.end method
