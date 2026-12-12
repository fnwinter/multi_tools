.class Lcom/blankj/utilcode/util/ReflectUtils$1;
.super Ljava/lang/Object;
.implements Ljava/util/Comparator;
.source "ReflectUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/blankj/utilcode/util/ReflectUtils;->sortConstructors(Ljava/util/List;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Ljava/util/Comparator<",
    "Ljava/lang/reflect/Constructor<",
    "*>;>;"
  }
.end annotation

.field final synthetic this$0:Lcom/blankj/utilcode/util/ReflectUtils;

.method constructor <init>(Lcom/blankj/utilcode/util/ReflectUtils;)V
  .registers 2
  .line 161
    iput-object p1, p0, Lcom/blankj/utilcode/util/ReflectUtils$1;->this$0:Lcom/blankj/utilcode/util/ReflectUtils;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
  .registers 3
  .line 161
    check-cast p1, Ljava/lang/reflect/Constructor;
    check-cast p2, Ljava/lang/reflect/Constructor;
    invoke-virtual { p0, p1, p2 }, Lcom/blankj/utilcode/util/ReflectUtils$1;->compare(Ljava/lang/reflect/Constructor;Ljava/lang/reflect/Constructor;)I
    move-result p1
    return p1
.end method

.method public compare(Ljava/lang/reflect/Constructor;Ljava/lang/reflect/Constructor;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/reflect/Constructor<",
      "*>;",
      "Ljava/lang/reflect/Constructor<",
      "*>;)I"
    }
  .end annotation
  .registers 8
  .line 164
    invoke-virtual { p1 }, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;
    move-result-object p1
  .line 165
    invoke-virtual { p2 }, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;
    move-result-object p2
  .line 166
    array-length v0, p1
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L3
  .line 168
    aget-object v3, p1, v2
    aget-object v4, p2, v2
    invoke-virtual { v3, v4 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L2
  .line 169
    iget-object v0, p0, Lcom/blankj/utilcode/util/ReflectUtils$1;->this$0:Lcom/blankj/utilcode/util/ReflectUtils;
    aget-object p1, p1, v2
    invoke-static { v0, p1 }, Lcom/blankj/utilcode/util/ReflectUtils;->access$000(Lcom/blankj/utilcode/util/ReflectUtils;Ljava/lang/Class;)Ljava/lang/Class;
    move-result-object p1
    iget-object v0, p0, Lcom/blankj/utilcode/util/ReflectUtils$1;->this$0:Lcom/blankj/utilcode/util/ReflectUtils;
    aget-object p2, p2, v2
    invoke-static { v0, p2 }, Lcom/blankj/utilcode/util/ReflectUtils;->access$000(Lcom/blankj/utilcode/util/ReflectUtils;Ljava/lang/Class;)Ljava/lang/Class;
    move-result-object p2
    invoke-virtual { p1, p2 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result p1
    if-eqz p1, :L1
    const/4 p1, 1
    return p1
  :L1
    const/4 p1, -1
    return p1
  :L2
    add-int/lit8 v2, v2, 1
    goto :L0
  :L3
    return v1
.end method
