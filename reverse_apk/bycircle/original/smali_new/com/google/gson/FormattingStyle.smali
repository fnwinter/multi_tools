.class public Lcom/google/gson/FormattingStyle;
.super Ljava/lang/Object;
.source "FormattingStyle.java"

.field public final static COMPACT:Lcom/google/gson/FormattingStyle;

.field public final static PRETTY:Lcom/google/gson/FormattingStyle;

.field private final indent:Ljava/lang/String;

.field private final newline:Ljava/lang/String;

.field private final spaceAfterSeparators:Z

.method static constructor <clinit>()V
  .registers 4
  .line 53
    new-instance v0, Lcom/google/gson/FormattingStyle;
    const-string v1, ""
    const/4 v2, 0
    invoke-direct { v0, v1, v1, v2 }, Lcom/google/gson/FormattingStyle;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V
    sput-object v0, Lcom/google/gson/FormattingStyle;->COMPACT:Lcom/google/gson/FormattingStyle;
  .line 64
    new-instance v0, Lcom/google/gson/FormattingStyle;
    const-string v1, "  "
    const/4 v2, 1
    const-string v3, "\n"
    invoke-direct { v0, v3, v1, v2 }, Lcom/google/gson/FormattingStyle;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V
    sput-object v0, Lcom/google/gson/FormattingStyle;->PRETTY:Lcom/google/gson/FormattingStyle;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Z)V
  .registers 5
  .line 66
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 67
    const-string v0, "newline == null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 68
    const-string v0, "indent == null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 69
    const-string v0, "[\r\n]*"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->matches(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L1
  .line 73
    const-string v0, "[ \t]*"
    invoke-virtual { p2, v0 }, Ljava/lang/String;->matches(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
  .line 77
    iput-object p1, p0, Lcom/google/gson/FormattingStyle;->newline:Ljava/lang/String;
  .line 78
    iput-object p2, p0, Lcom/google/gson/FormattingStyle;->indent:Ljava/lang/String;
  .line 79
    iput-boolean p3, p0, Lcom/google/gson/FormattingStyle;->spaceAfterSeparators:Z
    return-void
  :L0
  .line 74
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "Only combinations of spaces and tabs are allowed in indent."
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
  .line 70
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "Only combinations of \\n and \\r are allowed in newline."
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public getIndent()Ljava/lang/String;
  .registers 2
  .line 140
    iget-object v0, p0, Lcom/google/gson/FormattingStyle;->indent:Ljava/lang/String;
    return-object v0
.end method

.method public getNewline()Ljava/lang/String;
  .registers 2
  .line 131
    iget-object v0, p0, Lcom/google/gson/FormattingStyle;->newline:Ljava/lang/String;
    return-object v0
.end method

.method public usesSpaceAfterSeparators()Z
  .registers 2
  .line 145
    iget-boolean v0, p0, Lcom/google/gson/FormattingStyle;->spaceAfterSeparators:Z
    return v0
.end method

.method public withIndent(Ljava/lang/String;)Lcom/google/gson/FormattingStyle;
  .registers 5
  .line 107
    new-instance v0, Lcom/google/gson/FormattingStyle;
    iget-object v1, p0, Lcom/google/gson/FormattingStyle;->newline:Ljava/lang/String;
    iget-boolean v2, p0, Lcom/google/gson/FormattingStyle;->spaceAfterSeparators:Z
    invoke-direct { v0, v1, p1, v2 }, Lcom/google/gson/FormattingStyle;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V
    return-object v0
.end method

.method public withNewline(Ljava/lang/String;)Lcom/google/gson/FormattingStyle;
  .registers 5
  .line 95
    new-instance v0, Lcom/google/gson/FormattingStyle;
    iget-object v1, p0, Lcom/google/gson/FormattingStyle;->indent:Ljava/lang/String;
    iget-boolean v2, p0, Lcom/google/gson/FormattingStyle;->spaceAfterSeparators:Z
    invoke-direct { v0, p1, v1, v2 }, Lcom/google/gson/FormattingStyle;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V
    return-object v0
.end method

.method public withSpaceAfterSeparators(Z)Lcom/google/gson/FormattingStyle;
  .registers 5
  .line 122
    new-instance v0, Lcom/google/gson/FormattingStyle;
    iget-object v1, p0, Lcom/google/gson/FormattingStyle;->newline:Ljava/lang/String;
    iget-object v2, p0, Lcom/google/gson/FormattingStyle;->indent:Ljava/lang/String;
    invoke-direct { v0, v1, v2, p1 }, Lcom/google/gson/FormattingStyle;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V
    return-object v0
.end method
