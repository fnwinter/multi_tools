.class Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;
.super Landroid/text/SpannableStringBuilder;
.implements Ljava/io/Serializable;
.source "SpanUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/blankj/utilcode/util/SpanUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "SerializableSpannableStringBuilder"
.end annotation

.field private final static serialVersionUID:J = 4909567650765875771L

.method private constructor <init>()V
  .registers 1
  .line 1460
    invoke-direct { p0 }, Landroid/text/SpannableStringBuilder;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/blankj/utilcode/util/SpanUtils$1;)V
  .registers 2
  .line 1460
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/SpanUtils$SerializableSpannableStringBuilder;-><init>()V
    return-void
.end method
