.class Lcom/google/gson/internal/bind/TypeAdapters$26;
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
    "Ljava/util/Calendar;",
    ">;"
  }
.end annotation

.field private final static DAY_OF_MONTH:Ljava/lang/String; = "dayOfMonth"

.field private final static HOUR_OF_DAY:Ljava/lang/String; = "hourOfDay"

.field private final static MINUTE:Ljava/lang/String; = "minute"

.field private final static MONTH:Ljava/lang/String; = "month"

.field private final static SECOND:Ljava/lang/String; = "second"

.field private final static YEAR:Ljava/lang/String; = "year"

.method constructor <init>()V
  .registers 1
  .line 703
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
  .line 703
    invoke-virtual { p0, p1 }, Lcom/google/gson/internal/bind/TypeAdapters$26;->read(Lcom/google/gson/stream/JsonReader;)Ljava/util/Calendar;
    move-result-object p1
    return-object p1
.end method

.method public read(Lcom/google/gson/stream/JsonReader;)Ljava/util/Calendar;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 13
  .line 713
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v0
    sget-object v1, Lcom/google/gson/stream/JsonToken;->NULL:Lcom/google/gson/stream/JsonToken;
    if-ne v0, v1, :L0
  .line 714
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextNull()V
    const/4 p1, 0
    return-object p1
  :L0
  .line 717
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->beginObject()V
    const/4 v0, 0
    move v2, v0
    move v3, v2
    move v4, v3
    move v5, v4
    move v6, v5
    move v7, v6
  :L1
  .line 724
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v1
    sget-object v8, Lcom/google/gson/stream/JsonToken;->END_OBJECT:Lcom/google/gson/stream/JsonToken;
    if-eq v1, v8, :L21
  .line 725
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextName()Ljava/lang/String;
    move-result-object v1
  .line 726
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextInt()I
    move-result v8
  .line 727
    invoke-virtual { v1 }, Ljava/lang/String;->hashCode()I
    invoke-virtual { v1 }, Ljava/lang/String;->hashCode()I
    move-result v9
    const/4 v10, -1
    sparse-switch v9, :L22
    goto :L14
  :L2
    const-string v9, "hourOfDay"
    invoke-virtual { v1, v9 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L3
    goto :L14
  :L3
    const/4 v10, 5
    goto :L14
  :L4
    const-string v9, "month"
    invoke-virtual { v1, v9 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L5
    goto :L14
  :L5
    const/4 v10, 4
    goto :L14
  :L6
    const-string/jumbo v9, "year"
    invoke-virtual { v1, v9 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L7
    goto :L14
  :L7
    const/4 v10, 3
    goto :L14
  :L8
    const-string v9, "second"
    invoke-virtual { v1, v9 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L9
    goto :L14
  :L9
    const/4 v10, 2
    goto :L14
  :L10
    const-string v9, "minute"
    invoke-virtual { v1, v9 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L11
    goto :L14
  :L11
    const/4 v10, 1
    goto :L14
  :L12
    const-string v9, "dayOfMonth"
    invoke-virtual { v1, v9 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L13
    goto :L14
  :L13
    move v10, v0
  :L14
    packed-switch v10, :L23
    goto :L1
  :L15
    move v5, v8
    goto :L1
  :L16
    move v3, v8
    goto :L1
  :L17
    move v2, v8
    goto :L1
  :L18
    move v7, v8
    goto :L1
  :L19
    move v6, v8
    goto :L1
  :L20
    move v4, v8
    goto :L1
  :L21
  .line 750
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->endObject()V
  .line 751
    new-instance p1, Ljava/util/GregorianCalendar;
    move-object v1, p1
    invoke-direct/range { v1 .. v7 }, Ljava/util/GregorianCalendar;-><init>(IIIIII)V
    return-object p1
  :L22
  .sparse-switch
    -1181204563 -> :L12
    -1074026988 -> :L10
    -906279820 -> :L8
    3704893 -> :L6
    104080000 -> :L4
    985252545 -> :L2
  .end sparse-switch
  :L23
  .packed-switch 0
    :L20
    :L19
    :L18
    :L17
    :L16
    :L15
  .end packed-switch
.end method

.method public bridge synthetic write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 703
    check-cast p2, Ljava/util/Calendar;
    invoke-virtual { p0, p1, p2 }, Lcom/google/gson/internal/bind/TypeAdapters$26;->write(Lcom/google/gson/stream/JsonWriter;Ljava/util/Calendar;)V
    return-void
.end method

.method public write(Lcom/google/gson/stream/JsonWriter;Ljava/util/Calendar;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
    if-nez p2, :L0
  .line 757
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->nullValue()Lcom/google/gson/stream/JsonWriter;
    return-void
  :L0
  .line 760
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->beginObject()Lcom/google/gson/stream/JsonWriter;
  .line 761
    const-string/jumbo v0, "year"
    invoke-virtual { p1, v0 }, Lcom/google/gson/stream/JsonWriter;->name(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;
    const/4 v0, 1
  .line 762
    invoke-virtual { p2, v0 }, Ljava/util/Calendar;->get(I)I
    move-result v0
    int-to-long v0, v0
    invoke-virtual { p1, v0, v1 }, Lcom/google/gson/stream/JsonWriter;->value(J)Lcom/google/gson/stream/JsonWriter;
  .line 763
    const-string v0, "month"
    invoke-virtual { p1, v0 }, Lcom/google/gson/stream/JsonWriter;->name(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;
    const/4 v0, 2
  .line 764
    invoke-virtual { p2, v0 }, Ljava/util/Calendar;->get(I)I
    move-result v0
    int-to-long v0, v0
    invoke-virtual { p1, v0, v1 }, Lcom/google/gson/stream/JsonWriter;->value(J)Lcom/google/gson/stream/JsonWriter;
  .line 765
    const-string v0, "dayOfMonth"
    invoke-virtual { p1, v0 }, Lcom/google/gson/stream/JsonWriter;->name(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;
    const/4 v0, 5
  .line 766
    invoke-virtual { p2, v0 }, Ljava/util/Calendar;->get(I)I
    move-result v0
    int-to-long v0, v0
    invoke-virtual { p1, v0, v1 }, Lcom/google/gson/stream/JsonWriter;->value(J)Lcom/google/gson/stream/JsonWriter;
  .line 767
    const-string v0, "hourOfDay"
    invoke-virtual { p1, v0 }, Lcom/google/gson/stream/JsonWriter;->name(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;
    const/16 v0, 11
  .line 768
    invoke-virtual { p2, v0 }, Ljava/util/Calendar;->get(I)I
    move-result v0
    int-to-long v0, v0
    invoke-virtual { p1, v0, v1 }, Lcom/google/gson/stream/JsonWriter;->value(J)Lcom/google/gson/stream/JsonWriter;
  .line 769
    const-string v0, "minute"
    invoke-virtual { p1, v0 }, Lcom/google/gson/stream/JsonWriter;->name(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;
    const/16 v0, 12
  .line 770
    invoke-virtual { p2, v0 }, Ljava/util/Calendar;->get(I)I
    move-result v0
    int-to-long v0, v0
    invoke-virtual { p1, v0, v1 }, Lcom/google/gson/stream/JsonWriter;->value(J)Lcom/google/gson/stream/JsonWriter;
  .line 771
    const-string v0, "second"
    invoke-virtual { p1, v0 }, Lcom/google/gson/stream/JsonWriter;->name(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;
    const/16 v0, 13
  .line 772
    invoke-virtual { p2, v0 }, Ljava/util/Calendar;->get(I)I
    move-result p2
    int-to-long v0, p2
    invoke-virtual { p1, v0, v1 }, Lcom/google/gson/stream/JsonWriter;->value(J)Lcom/google/gson/stream/JsonWriter;
  .line 773
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->endObject()Lcom/google/gson/stream/JsonWriter;
    return-void
.end method
