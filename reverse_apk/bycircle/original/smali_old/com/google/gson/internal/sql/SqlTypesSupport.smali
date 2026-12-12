.class public final Lcom/google/gson/internal/sql/SqlTypesSupport;
.super Ljava/lang/Object;
.source "SqlTypesSupport.java"

.field public final static DATE_DATE_TYPE:Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType<",
      "+",
      "Ljava/util/Date;",
      ">;"
    }
  .end annotation
.end field

.field public final static DATE_FACTORY:Lcom/google/gson/TypeAdapterFactory;

.field public final static SUPPORTS_SQL_TYPES:Z

.field public final static TIMESTAMP_DATE_TYPE:Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType<",
      "+",
      "Ljava/util/Date;",
      ">;"
    }
  .end annotation
.end field

.field public final static TIMESTAMP_FACTORY:Lcom/google/gson/TypeAdapterFactory;

.field public final static TIME_FACTORY:Lcom/google/gson/TypeAdapterFactory;

.method static constructor <clinit>()V
  .catch Ljava/lang/ClassNotFoundException; { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 48
    const-string v0, "java.sql.Date"
    invoke-static { v0 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
  :L1
    const/4 v0, 1
    goto :L3
  :L2
    const/4 v0, 0
  :L3
  .line 53
    sput-boolean v0, Lcom/google/gson/internal/sql/SqlTypesSupport;->SUPPORTS_SQL_TYPES:Z
    if-eqz v0, :L4
  .line 56
    new-instance v0, Lcom/google/gson/internal/sql/SqlTypesSupport$1;
    const-class v1, Ljava/sql/Date;
    invoke-direct { v0, v1 }, Lcom/google/gson/internal/sql/SqlTypesSupport$1;-><init>(Ljava/lang/Class;)V
    sput-object v0, Lcom/google/gson/internal/sql/SqlTypesSupport;->DATE_DATE_TYPE:Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;
  .line 63
    new-instance v0, Lcom/google/gson/internal/sql/SqlTypesSupport$2;
    const-class v1, Ljava/sql/Timestamp;
    invoke-direct { v0, v1 }, Lcom/google/gson/internal/sql/SqlTypesSupport$2;-><init>(Ljava/lang/Class;)V
    sput-object v0, Lcom/google/gson/internal/sql/SqlTypesSupport;->TIMESTAMP_DATE_TYPE:Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;
  .line 71
    sget-object v0, Lcom/google/gson/internal/sql/SqlDateTypeAdapter;->FACTORY:Lcom/google/gson/TypeAdapterFactory;
    sput-object v0, Lcom/google/gson/internal/sql/SqlTypesSupport;->DATE_FACTORY:Lcom/google/gson/TypeAdapterFactory;
  .line 72
    sget-object v0, Lcom/google/gson/internal/sql/SqlTimeTypeAdapter;->FACTORY:Lcom/google/gson/TypeAdapterFactory;
    sput-object v0, Lcom/google/gson/internal/sql/SqlTypesSupport;->TIME_FACTORY:Lcom/google/gson/TypeAdapterFactory;
  .line 73
    sget-object v0, Lcom/google/gson/internal/sql/SqlTimestampTypeAdapter;->FACTORY:Lcom/google/gson/TypeAdapterFactory;
    sput-object v0, Lcom/google/gson/internal/sql/SqlTypesSupport;->TIMESTAMP_FACTORY:Lcom/google/gson/TypeAdapterFactory;
    goto :L5
  :L4
    const/4 v0, 0
  .line 75
    sput-object v0, Lcom/google/gson/internal/sql/SqlTypesSupport;->DATE_DATE_TYPE:Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;
  .line 76
    sput-object v0, Lcom/google/gson/internal/sql/SqlTypesSupport;->TIMESTAMP_DATE_TYPE:Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;
  .line 78
    sput-object v0, Lcom/google/gson/internal/sql/SqlTypesSupport;->DATE_FACTORY:Lcom/google/gson/TypeAdapterFactory;
  .line 79
    sput-object v0, Lcom/google/gson/internal/sql/SqlTypesSupport;->TIME_FACTORY:Lcom/google/gson/TypeAdapterFactory;
  .line 80
    sput-object v0, Lcom/google/gson/internal/sql/SqlTypesSupport;->TIMESTAMP_FACTORY:Lcom/google/gson/TypeAdapterFactory;
  :L5
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 84
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
