.class Lcom/google/gson/internal/bind/TypeAdapters$29;
.super Ljava/lang/Object;
.implements Lcom/google/gson/TypeAdapterFactory;
.source "TypeAdapters.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/internal/bind/TypeAdapters;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 1026
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public create(Lcom/google/gson/Gson;Lcom/google/gson/reflect/TypeToken;)Lcom/google/gson/TypeAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/google/gson/Gson;",
      "Lcom/google/gson/reflect/TypeToken<",
      "TT;>;)",
      "Lcom/google/gson/TypeAdapter<",
      "TT;>;"
    }
  .end annotation
  .registers 3
  .line 1029
    invoke-virtual { p2 }, Lcom/google/gson/reflect/TypeToken;->getRawType()Ljava/lang/Class;
    move-result-object p1
  .line 1030
    const-class p2, Ljava/lang/Enum;
    invoke-virtual { p2, p1 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result p2
    if-eqz p2, :L2
    const-class p2, Ljava/lang/Enum;
    if-ne p1, p2, :L0
    goto :L2
  :L0
  .line 1033
    invoke-virtual { p1 }, Ljava/lang/Class;->isEnum()Z
    move-result p2
    if-nez p2, :L1
  .line 1034
    invoke-virtual { p1 }, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;
    move-result-object p1
  :L1
  .line 1037
    new-instance p2, Lcom/google/gson/internal/bind/TypeAdapters$EnumTypeAdapter;
    invoke-direct { p2, p1 }, Lcom/google/gson/internal/bind/TypeAdapters$EnumTypeAdapter;-><init>(Ljava/lang/Class;)V
    return-object p2
  :L2
    const/4 p1, 0
    return-object p1
.end method
