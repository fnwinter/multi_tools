.class final Lcom/orhanobut/logger/Utils;
.super Ljava/lang/Object;
.source "Utils.java"

.method private constructor <init>()V
  .registers 1
  .line 20
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
  .registers 8
    const/4 v0, 1
    if-ne p0, p1, :L0
    return v0
  :L0
    const/4 v1, 0
    if-eqz p0, :L5
    if-eqz p1, :L5
  .line 49
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v2
  .line 50
    invoke-interface { p1 }, Ljava/lang/CharSequence;->length()I
    move-result v3
    if-ne v2, v3, :L5
  .line 51
    instance-of v3, p0, Ljava/lang/String;
    if-eqz v3, :L1
    instance-of v3, p1, Ljava/lang/String;
    if-eqz v3, :L1
  .line 52
    invoke-virtual { p0, p1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result p0
    return p0
  :L1
    move v3, v1
  :L2
    if-ge v3, v2, :L4
  .line 55
    invoke-interface { p0, v3 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v4
    invoke-interface { p1, v3 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v5
    if-eq v4, v5, :L3
    return v1
  :L3
    add-int/lit8 v3, v3, 1
    goto :L2
  :L4
    return v0
  :L5
    return v1
.end method

.method static getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
  .registers 4
  .line 71
    const-string v0, ""
    if-nez p0, :L0
    return-object v0
  :L0
    move-object v1, p0
  :L1
    if-eqz v1, :L3
  .line 79
    instance-of v2, v1, Ljava/net/UnknownHostException;
    if-eqz v2, :L2
    return-object v0
  :L2
  .line 82
    invoke-virtual { v1 }, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;
    move-result-object v1
    goto :L1
  :L3
  .line 85
    new-instance v0, Ljava/io/StringWriter;
    invoke-direct { v0 }, Ljava/io/StringWriter;-><init>()V
  .line 86
    new-instance v1, Ljava/io/PrintWriter;
    invoke-direct { v1, v0 }, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V
  .line 87
    invoke-virtual { p0, v1 }, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V
  .line 88
    invoke-virtual { v1 }, Ljava/io/PrintWriter;->flush()V
  .line 89
    invoke-virtual { v0 }, Ljava/io/StringWriter;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static isEmpty(Ljava/lang/CharSequence;)Z
  .registers 1
    if-eqz p0, :L1
  .line 31
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result p0
    if-nez p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method static logLevel(I)Ljava/lang/String;
  .registers 1
    packed-switch p0, :L6
  .line 107
    const-string p0, "UNKNOWN"
    return-object p0
  :L0
  .line 105
    const-string p0, "ASSERT"
    return-object p0
  :L1
  .line 103
    const-string p0, "ERROR"
    return-object p0
  :L2
  .line 101
    const-string p0, "WARN"
    return-object p0
  :L3
  .line 99
    const-string p0, "INFO"
    return-object p0
  :L4
  .line 97
    const-string p0, "DEBUG"
    return-object p0
  :L5
  .line 95
    const-string p0, "VERBOSE"
    return-object p0
  :L6
  .packed-switch 2
    :L5
    :L4
    :L3
    :L2
    :L1
    :L0
  .end packed-switch
.end method

.method public static toString(Ljava/lang/Object;)Ljava/lang/String;
  .registers 2
    if-nez p0, :L0
  .line 113
    const-string p0, "null"
    return-object p0
  :L0
  .line 115
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->isArray()Z
    move-result v0
    if-nez v0, :L1
  .line 116
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L1
  .line 118
    instance-of v0, p0, [Z
    if-eqz v0, :L2
  .line 119
    check-cast p0, [Z
    check-cast p0, [Z
    invoke-static { p0 }, Ljava/util/Arrays;->toString([Z)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L2
  .line 121
    instance-of v0, p0, [B
    if-eqz v0, :L3
  .line 122
    check-cast p0, [B
    check-cast p0, [B
    invoke-static { p0 }, Ljava/util/Arrays;->toString([B)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L3
  .line 124
    instance-of v0, p0, [C
    if-eqz v0, :L4
  .line 125
    check-cast p0, [C
    check-cast p0, [C
    invoke-static { p0 }, Ljava/util/Arrays;->toString([C)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L4
  .line 127
    instance-of v0, p0, [S
    if-eqz v0, :L5
  .line 128
    check-cast p0, [S
    check-cast p0, [S
    invoke-static { p0 }, Ljava/util/Arrays;->toString([S)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L5
  .line 130
    instance-of v0, p0, [I
    if-eqz v0, :L6
  .line 131
    check-cast p0, [I
    check-cast p0, [I
    invoke-static { p0 }, Ljava/util/Arrays;->toString([I)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L6
  .line 133
    instance-of v0, p0, [J
    if-eqz v0, :L7
  .line 134
    check-cast p0, [J
    check-cast p0, [J
    invoke-static { p0 }, Ljava/util/Arrays;->toString([J)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L7
  .line 136
    instance-of v0, p0, [F
    if-eqz v0, :L8
  .line 137
    check-cast p0, [F
    check-cast p0, [F
    invoke-static { p0 }, Ljava/util/Arrays;->toString([F)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L8
  .line 139
    instance-of v0, p0, [D
    if-eqz v0, :L9
  .line 140
    check-cast p0, [D
    check-cast p0, [D
    invoke-static { p0 }, Ljava/util/Arrays;->toString([D)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L9
  .line 142
    instance-of v0, p0, [Ljava/lang/Object;
    if-eqz v0, :L10
  .line 143
    check-cast p0, [Ljava/lang/Object;
    check-cast p0, [Ljava/lang/Object;
    invoke-static { p0 }, Ljava/util/Arrays;->deepToString([Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L10
  .line 145
    const-string p0, "Couldn't find a correct type for the object"
    return-object p0
.end method
