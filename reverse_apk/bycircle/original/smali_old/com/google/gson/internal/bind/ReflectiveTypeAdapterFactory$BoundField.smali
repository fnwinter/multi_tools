.class abstract Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$BoundField;
.super Ljava/lang/Object;
.source "ReflectiveTypeAdapterFactory.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1032
  name = "BoundField"
.end annotation

.field final field:Ljava/lang/reflect/Field;

.field final fieldName:Ljava/lang/String;

.field final serializedName:Ljava/lang/String;

.method protected constructor <init>(Ljava/lang/String;Ljava/lang/reflect/Field;)V
  .registers 3
  .line 436
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 437
    iput-object p1, p0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$BoundField;->serializedName:Ljava/lang/String;
  .line 438
    iput-object p2, p0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$BoundField;->field:Ljava/lang/reflect/Field;
  .line 439
    invoke-virtual { p2 }, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$BoundField;->fieldName:Ljava/lang/String;
    return-void
.end method

.method abstract readIntoArray(Lcom/google/gson/stream/JsonReader;I[Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;,
      Lcom/google/gson/JsonParseException;
    }
  .end annotation
.end method

.method abstract readIntoField(Lcom/google/gson/stream/JsonReader;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;,
      Ljava/lang/IllegalAccessException;
    }
  .end annotation
.end method

.method abstract write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;,
      Ljava/lang/IllegalAccessException;
    }
  .end annotation
.end method
