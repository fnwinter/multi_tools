.class public final Lcom/google/gson/internal/bind/DefaultDateTypeAdapter;
.super Lcom/google/gson/TypeAdapter;
.source "DefaultDateTypeAdapter.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/util/Date;",
    ">",
    "Lcom/google/gson/TypeAdapter<",
    "TT;>;"
  }
.end annotation

.field public final static DEFAULT_STYLE_FACTORY:Lcom/google/gson/TypeAdapterFactory;

.field private final static SIMPLE_NAME:Ljava/lang/String; = "DefaultDateTypeAdapter"

.field private final dateFormats:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/text/DateFormat;",
      ">;"
    }
  .end annotation
.end field

.field private final dateType:Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType<",
      "TT;>;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 1
  .line 59
    new-instance v0, Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$1;
    invoke-direct { v0 }, Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$1;-><init>()V
    sput-object v0, Lcom/google/gson/internal/bind/DefaultDateTypeAdapter;->DEFAULT_STYLE_FACTORY:Lcom/google/gson/TypeAdapterFactory;
    return-void
.end method

.method private constructor <init>(Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType<",
      "TT;>;II)V"
    }
  .end annotation
  .registers 6
  .line 128
    invoke-direct { p0 }, Lcom/google/gson/TypeAdapter;-><init>()V
  .line 118
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/gson/internal/bind/DefaultDateTypeAdapter;->dateFormats:Ljava/util/List;
  .line 129
    invoke-static { p1 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;
    iput-object p1, p0, Lcom/google/gson/internal/bind/DefaultDateTypeAdapter;->dateType:Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;
  .line 130
    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-static { p2, p3, p1 }, Ljava/text/DateFormat;->getDateTimeInstance(IILjava/util/Locale;)Ljava/text/DateFormat;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 131
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object p1
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-virtual { p1, v1 }, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L0
  .line 132
    invoke-static { p2, p3 }, Ljava/text/DateFormat;->getDateTimeInstance(II)Ljava/text/DateFormat;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L0
  .line 134
    invoke-static { }, Lcom/google/gson/internal/JavaVersion;->isJava9OrLater()Z
    move-result p1
    if-eqz p1, :L1
  .line 135
    invoke-static { p2, p3 }, Lcom/google/gson/internal/PreJava9DateFormatProvider;->getUsDateTimeFormat(II)Ljava/text/DateFormat;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L1
    return-void
.end method

.method synthetic constructor <init>(Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;IILcom/google/gson/internal/bind/DefaultDateTypeAdapter$1;)V
  .registers 5
  .line 55
    invoke-direct { p0, p1, p2, p3 }, Lcom/google/gson/internal/bind/DefaultDateTypeAdapter;-><init>(Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;II)V
    return-void
.end method

.method private constructor <init>(Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType<",
      "TT;>;",
      "Ljava/lang/String;",
      ")V"
    }
  .end annotation
  .registers 5
  .line 120
    invoke-direct { p0 }, Lcom/google/gson/TypeAdapter;-><init>()V
  .line 118
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/gson/internal/bind/DefaultDateTypeAdapter;->dateFormats:Ljava/util/List;
  .line 121
    invoke-static { p1 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;
    iput-object p1, p0, Lcom/google/gson/internal/bind/DefaultDateTypeAdapter;->dateType:Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;
  .line 122
    new-instance p1, Ljava/text/SimpleDateFormat;
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-direct { p1, p2, v1 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 123
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object p1
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-virtual { p1, v1 }, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L0
  .line 124
    new-instance p1, Ljava/text/SimpleDateFormat;
    invoke-direct { p1, p2 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L0
    return-void
.end method

.method synthetic constructor <init>(Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;Ljava/lang/String;Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$1;)V
  .registers 4
  .line 55
    invoke-direct { p0, p1, p2 }, Lcom/google/gson/internal/bind/DefaultDateTypeAdapter;-><init>(Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;Ljava/lang/String;)V
    return-void
.end method

.method private deserializeToDate(Lcom/google/gson/stream/JsonReader;)Ljava/util/Date;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L10
  .catch Ljava/text/ParseException; { :L2 .. :L3 } :L5
  .catchall { :L2 .. :L3 } :L4
  .catchall { :L3 .. :L7 } :L10
  .catch Ljava/text/ParseException; { :L7 .. :L8 } :L9
  .catchall { :L11 .. :L12 } :L10
  .registers 7
  .line 166
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextString()Ljava/lang/String;
    move-result-object v0
  .line 168
    iget-object v1, p0, Lcom/google/gson/internal/bind/DefaultDateTypeAdapter;->dateFormats:Ljava/util/List;
    monitor-enter v1
  :L0
  .line 169
    iget-object v2, p0, Lcom/google/gson/internal/bind/DefaultDateTypeAdapter;->dateFormats:Ljava/util/List;
    invoke-interface { v2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L1
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L6
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/text/DateFormat;
  .line 170
    invoke-virtual { v3 }, Ljava/text/DateFormat;->getTimeZone()Ljava/util/TimeZone;
    move-result-object v4
  :L2
  .line 172
    invoke-virtual { v3, v0 }, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;
    move-result-object p1
  :L3
  .line 176
    invoke-virtual { v3, v4 }, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V
    monitor-exit v1
    return-object p1
  :L4
    move-exception p1
    invoke-virtual { v3, v4 }, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V
  .line 177
    throw p1
  :L5
  .line 176
    invoke-virtual { v3, v4 }, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V
    goto :L1
  :L6
  .line 179
    monitor-exit v1
  :L7
  .line 182
    new-instance v1, Ljava/text/ParsePosition;
    const/4 v2, 0
    invoke-direct { v1, v2 }, Ljava/text/ParsePosition;-><init>(I)V
    invoke-static { v0, v1 }, Lcom/google/gson/internal/bind/util/ISO8601Utils;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/util/Date;
    move-result-object p1
  :L8
    return-object p1
  :L9
    move-exception v1
  .line 184
    new-instance v2, Lcom/google/gson/JsonSyntaxException;
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "Failed parsing '"
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, "' as Date; at path "
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 185
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->getPreviousPath()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v2, p1, v1 }, Lcom/google/gson/JsonSyntaxException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v2
  :L10
    move-exception p1
  :L11
  .line 179
    monitor-exit v1
  :L12
    throw p1
.end method

.method public bridge synthetic read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 55
    invoke-virtual { p0, p1 }, Lcom/google/gson/internal/bind/DefaultDateTypeAdapter;->read(Lcom/google/gson/stream/JsonReader;)Ljava/util/Date;
    move-result-object p1
    return-object p1
.end method

.method public read(Lcom/google/gson/stream/JsonReader;)Ljava/util/Date;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/gson/stream/JsonReader;",
      ")TT;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 157
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v0
    sget-object v1, Lcom/google/gson/stream/JsonToken;->NULL:Lcom/google/gson/stream/JsonToken;
    if-ne v0, v1, :L0
  .line 158
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextNull()V
    const/4 p1, 0
    return-object p1
  :L0
  .line 161
    invoke-direct { p0, p1 }, Lcom/google/gson/internal/bind/DefaultDateTypeAdapter;->deserializeToDate(Lcom/google/gson/stream/JsonReader;)Ljava/util/Date;
    move-result-object p1
  .line 162
    iget-object v0, p0, Lcom/google/gson/internal/bind/DefaultDateTypeAdapter;->dateType:Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;
    invoke-virtual { v0, p1 }, Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;->deserialize(Ljava/util/Date;)Ljava/util/Date;
    move-result-object p1
    return-object p1
.end method

.method public toString()Ljava/lang/String;
  .registers 5
  .line 191
    iget-object v0, p0, Lcom/google/gson/internal/bind/DefaultDateTypeAdapter;->dateFormats:Ljava/util/List;
    const/4 v1, 0
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/text/DateFormat;
  .line 192
    instance-of v1, v0, Ljava/text/SimpleDateFormat;
    const/16 v2, 41
    const-string v3, "DefaultDateTypeAdapter("
    if-eqz v1, :L0
  .line 193
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    check-cast v0, Ljava/text/SimpleDateFormat;
    invoke-virtual { v0 }, Ljava/text/SimpleDateFormat;->toPattern()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L0
  .line 195
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 55
    check-cast p2, Ljava/util/Date;
    invoke-virtual { p0, p1, p2 }, Lcom/google/gson/internal/bind/DefaultDateTypeAdapter;->write(Lcom/google/gson/stream/JsonWriter;Ljava/util/Date;)V
    return-void
.end method

.method public write(Lcom/google/gson/stream/JsonWriter;Ljava/util/Date;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L1 .. :L2 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 5
    if-nez p2, :L0
  .line 142
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->nullValue()Lcom/google/gson/stream/JsonWriter;
    return-void
  :L0
  .line 146
    iget-object v0, p0, Lcom/google/gson/internal/bind/DefaultDateTypeAdapter;->dateFormats:Ljava/util/List;
    const/4 v1, 0
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/text/DateFormat;
  .line 149
    iget-object v1, p0, Lcom/google/gson/internal/bind/DefaultDateTypeAdapter;->dateFormats:Ljava/util/List;
    monitor-enter v1
  :L1
  .line 150
    invoke-virtual { v0, p2 }, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object p2
  .line 151
    monitor-exit v1
  :L2
  .line 152
    invoke-virtual { p1, p2 }, Lcom/google/gson/stream/JsonWriter;->value(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;
    return-void
  :L3
    move-exception p1
  :L4
  .line 151
    monitor-exit v1
  :L5
    throw p1
.end method
