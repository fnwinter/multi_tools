.class Lcom/google/gson/internal/bind/TypeAdapters$27;
.super Lcom/google/gson/TypeAdapter;
.source "TypeAdapters.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/internal/bind/TypeAdapters;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/google/gson/TypeAdapter<",
    "Ljava/util/Locale;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 781
    invoke-direct { p0 }, Lcom/google/gson/TypeAdapter;-><init>()V
    return-void
.end method

.method public bridge synthetic read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 781
    invoke-virtual { p0, p1 }, Lcom/google/gson/internal/bind/TypeAdapters$27;->read(Lcom/google/gson/stream/JsonReader;)Ljava/util/Locale;
    move-result-object p1
    return-object p1
.end method

.method public read(Lcom/google/gson/stream/JsonReader;)Ljava/util/Locale;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 784
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v0
    sget-object v1, Lcom/google/gson/stream/JsonToken;->NULL:Lcom/google/gson/stream/JsonToken;
    const/4 v2, 0
    if-ne v0, v1, :L0
  .line 785
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextNull()V
    return-object v2
  :L0
  .line 788
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextString()Ljava/lang/String;
    move-result-object p1
  .line 789
    new-instance v0, Ljava/util/StringTokenizer;
    const-string v1, "_"
    invoke-direct { v0, p1, v1 }, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V
  .line 793
    invoke-virtual { v0 }, Ljava/util/StringTokenizer;->hasMoreElements()Z
    move-result p1
    if-eqz p1, :L1
  .line 794
    invoke-virtual { v0 }, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;
    move-result-object p1
    goto :L2
  :L1
    move-object p1, v2
  :L2
  .line 796
    invoke-virtual { v0 }, Ljava/util/StringTokenizer;->hasMoreElements()Z
    move-result v1
    if-eqz v1, :L3
  .line 797
    invoke-virtual { v0 }, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;
    move-result-object v1
    goto :L4
  :L3
    move-object v1, v2
  :L4
  .line 799
    invoke-virtual { v0 }, Ljava/util/StringTokenizer;->hasMoreElements()Z
    move-result v3
    if-eqz v3, :L5
  .line 800
    invoke-virtual { v0 }, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;
    move-result-object v2
  :L5
    if-nez v1, :L6
    if-nez v2, :L6
  .line 803
    new-instance v0, Ljava/util/Locale;
    invoke-direct { v0, p1 }, Ljava/util/Locale;-><init>(Ljava/lang/String;)V
    return-object v0
  :L6
    if-nez v2, :L7
  .line 805
    new-instance v0, Ljava/util/Locale;
    invoke-direct { v0, p1, v1 }, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    return-object v0
  :L7
  .line 807
    new-instance v0, Ljava/util/Locale;
    invoke-direct { v0, p1, v1, v2 }, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    return-object v0
.end method

.method public bridge synthetic write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 781
    check-cast p2, Ljava/util/Locale;
    invoke-virtual { p0, p1, p2 }, Lcom/google/gson/internal/bind/TypeAdapters$27;->write(Lcom/google/gson/stream/JsonWriter;Ljava/util/Locale;)V
    return-void
.end method

.method public write(Lcom/google/gson/stream/JsonWriter;Ljava/util/Locale;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
    if-nez p2, :L0
    const/4 p2, 0
    goto :L1
  :L0
  .line 813
    invoke-virtual { p2 }, Ljava/util/Locale;->toString()Ljava/lang/String;
    move-result-object p2
  :L1
    invoke-virtual { p1, p2 }, Lcom/google/gson/stream/JsonWriter;->value(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;
    return-void
.end method
