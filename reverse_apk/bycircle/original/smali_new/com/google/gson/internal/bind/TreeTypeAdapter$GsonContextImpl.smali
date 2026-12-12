.class final Lcom/google/gson/internal/bind/TreeTypeAdapter$GsonContextImpl;
.super Ljava/lang/Object;
.implements Lcom/google/gson/JsonSerializationContext;
.implements Lcom/google/gson/JsonDeserializationContext;
.source "TreeTypeAdapter.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/internal/bind/TreeTypeAdapter;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 18
  name = "GsonContextImpl"
.end annotation

.field final synthetic this$0:Lcom/google/gson/internal/bind/TreeTypeAdapter;

.method private constructor <init>(Lcom/google/gson/internal/bind/TreeTypeAdapter;)V
  .registers 2
  .line 184
    iput-object p1, p0, Lcom/google/gson/internal/bind/TreeTypeAdapter$GsonContextImpl;->this$0:Lcom/google/gson/internal/bind/TreeTypeAdapter;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/google/gson/internal/bind/TreeTypeAdapter;Lcom/google/gson/internal/bind/TreeTypeAdapter$1;)V
  .registers 3
  .line 184
    invoke-direct { p0, p1 }, Lcom/google/gson/internal/bind/TreeTypeAdapter$GsonContextImpl;-><init>(Lcom/google/gson/internal/bind/TreeTypeAdapter;)V
    return-void
.end method

.method public deserialize(Lcom/google/gson/JsonElement;Ljava/lang/reflect/Type;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/google/gson/JsonElement;",
      "Ljava/lang/reflect/Type;",
      ")TR;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/gson/JsonParseException;
    }
  .end annotation
  .registers 4
  .line 199
    iget-object v0, p0, Lcom/google/gson/internal/bind/TreeTypeAdapter$GsonContextImpl;->this$0:Lcom/google/gson/internal/bind/TreeTypeAdapter;
    iget-object v0, v0, Lcom/google/gson/internal/bind/TreeTypeAdapter;->gson:Lcom/google/gson/Gson;
    invoke-virtual { v0, p1, p2 }, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/JsonElement;Ljava/lang/reflect/Type;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public serialize(Ljava/lang/Object;)Lcom/google/gson/JsonElement;
  .registers 3
  .line 188
    iget-object v0, p0, Lcom/google/gson/internal/bind/TreeTypeAdapter$GsonContextImpl;->this$0:Lcom/google/gson/internal/bind/TreeTypeAdapter;
    iget-object v0, v0, Lcom/google/gson/internal/bind/TreeTypeAdapter;->gson:Lcom/google/gson/Gson;
    invoke-virtual { v0, p1 }, Lcom/google/gson/Gson;->toJsonTree(Ljava/lang/Object;)Lcom/google/gson/JsonElement;
    move-result-object p1
    return-object p1
.end method

.method public serialize(Ljava/lang/Object;Ljava/lang/reflect/Type;)Lcom/google/gson/JsonElement;
  .registers 4
  .line 193
    iget-object v0, p0, Lcom/google/gson/internal/bind/TreeTypeAdapter$GsonContextImpl;->this$0:Lcom/google/gson/internal/bind/TreeTypeAdapter;
    iget-object v0, v0, Lcom/google/gson/internal/bind/TreeTypeAdapter;->gson:Lcom/google/gson/Gson;
    invoke-virtual { v0, p1, p2 }, Lcom/google/gson/Gson;->toJsonTree(Ljava/lang/Object;Ljava/lang/reflect/Type;)Lcom/google/gson/JsonElement;
    move-result-object p1
    return-object p1
.end method
