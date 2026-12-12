.class final Lcom/google/gson/internal/sql/SqlTimeTypeAdapter;
.super Lcom/google/gson/TypeAdapter;
.source "SqlTimeTypeAdapter.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/google/gson/TypeAdapter<",
    "Ljava/sql/Time;",
    ">;"
  }
.end annotation

.field final static FACTORY:Lcom/google/gson/TypeAdapterFactory;

.field private final format:Ljava/text/DateFormat;

.method static constructor <clinit>()V
  .registers 1
  .line 42
    new-instance v0, Lcom/google/gson/internal/sql/SqlTimeTypeAdapter$1;
    invoke-direct { v0 }, Lcom/google/gson/internal/sql/SqlTimeTypeAdapter$1;-><init>()V
    sput-object v0, Lcom/google/gson/internal/sql/SqlTimeTypeAdapter;->FACTORY:Lcom/google/gson/TypeAdapterFactory;
    return-void
.end method

.method private constructor <init>()V
  .registers 3
  .line 55
    invoke-direct { p0 }, Lcom/google/gson/TypeAdapter;-><init>()V
  .line 53
    new-instance v0, Ljava/text/SimpleDateFormat;
    const-string v1, "hh:mm:ss a"
    invoke-direct { v0, v1 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V
    iput-object v0, p0, Lcom/google/gson/internal/sql/SqlTimeTypeAdapter;->format:Ljava/text/DateFormat;
    return-void
.end method

.method synthetic constructor <init>(Lcom/google/gson/internal/sql/SqlTimeTypeAdapter$1;)V
  .registers 2
  .line 41
    invoke-direct { p0 }, Lcom/google/gson/internal/sql/SqlTimeTypeAdapter;-><init>()V
    return-void
.end method

.method public bridge synthetic read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/google/gson/internal/sql/SqlTimeTypeAdapter;->read(Lcom/google/gson/stream/JsonReader;)Ljava/sql/Time;
    move-result-object p1
    return-object p1
.end method

.method public read(Lcom/google/gson/stream/JsonReader;)Ljava/sql/Time;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L1 .. :L2 } :L9
  .catch Ljava/text/ParseException; { :L2 .. :L3 } :L6
  .catchall { :L2 .. :L3 } :L5
  .catchall { :L3 .. :L4 } :L9
  .catchall { :L7 .. :L8 } :L5
  .catchall { :L8 .. :L10 } :L9
  .registers 9
    const-string v0, "Failed parsing '"
  .line 59
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v1
    sget-object v2, Lcom/google/gson/stream/JsonToken;->NULL:Lcom/google/gson/stream/JsonToken;
    if-ne v1, v2, :L0
  .line 60
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextNull()V
    const/4 p1, 0
    return-object p1
  :L0
  .line 63
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextString()Ljava/lang/String;
    move-result-object v1
  .line 64
    monitor-enter p0
  :L1
  .line 65
    iget-object v2, p0, Lcom/google/gson/internal/sql/SqlTimeTypeAdapter;->format:Ljava/text/DateFormat;
    invoke-virtual { v2 }, Ljava/text/DateFormat;->getTimeZone()Ljava/util/TimeZone;
    move-result-object v2
  :L2
  .line 67
    iget-object v3, p0, Lcom/google/gson/internal/sql/SqlTimeTypeAdapter;->format:Ljava/text/DateFormat;
    invoke-virtual { v3, v1 }, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;
    move-result-object v3
  .line 68
    new-instance v4, Ljava/sql/Time;
    invoke-virtual { v3 }, Ljava/util/Date;->getTime()J
    move-result-wide v5
    invoke-direct { v4, v5, v6 }, Ljava/sql/Time;-><init>(J)V
  :L3
  .line 73
    iget-object p1, p0, Lcom/google/gson/internal/sql/SqlTimeTypeAdapter;->format:Ljava/text/DateFormat;
    invoke-virtual { p1, v2 }, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V
    monitor-exit p0
  :L4
    return-object v4
  :L5
    move-exception p1
    goto :L8
  :L6
    move-exception v3
  :L7
  .line 70
    new-instance v4, Lcom/google/gson/JsonSyntaxException;
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "' as SQL Time; at path "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 71
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->getPreviousPath()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v4, p1, v3 }, Lcom/google/gson/JsonSyntaxException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v4
  :L8
  .line 73
    iget-object v0, p0, Lcom/google/gson/internal/sql/SqlTimeTypeAdapter;->format:Ljava/text/DateFormat;
    invoke-virtual { v0, v2 }, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V
  .line 74
    throw p1
  :L9
    move-exception p1
  .line 75
    monitor-exit p0
  :L10
    throw p1
.end method

.method public bridge synthetic write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 40
    check-cast p2, Ljava/sql/Time;
    invoke-virtual { p0, p1, p2 }, Lcom/google/gson/internal/sql/SqlTimeTypeAdapter;->write(Lcom/google/gson/stream/JsonWriter;Ljava/sql/Time;)V
    return-void
.end method

.method public write(Lcom/google/gson/stream/JsonWriter;Ljava/sql/Time;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L1 .. :L2 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 4
    if-nez p2, :L0
  .line 81
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->nullValue()Lcom/google/gson/stream/JsonWriter;
    return-void
  :L0
  .line 85
    monitor-enter p0
  :L1
  .line 86
    iget-object v0, p0, Lcom/google/gson/internal/sql/SqlTimeTypeAdapter;->format:Ljava/text/DateFormat;
    invoke-virtual { v0, p2 }, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object p2
  .line 87
    monitor-exit p0
  :L2
  .line 88
    invoke-virtual { p1, p2 }, Lcom/google/gson/stream/JsonWriter;->value(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;
    return-void
  :L3
    move-exception p1
  :L4
  .line 87
    monitor-exit p0
  :L5
    throw p1
.end method
