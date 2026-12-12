.class public final Lio/reactivex/rxjava3/exceptions/CompositeException;
.super Ljava/lang/RuntimeException;
.source "CompositeException.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lio/reactivex/rxjava3/exceptions/CompositeException$ExceptionOverview;,
    Lio/reactivex/rxjava3/exceptions/CompositeException$WrappedPrintWriter;,
    Lio/reactivex/rxjava3/exceptions/CompositeException$WrappedPrintStream;,
    Lio/reactivex/rxjava3/exceptions/CompositeException$PrintStreamOrWriter;
  }
.end annotation

.field private final static serialVersionUID:J = 3026362227162912146L

.field private cause:Ljava/lang/Throwable;

.field private final exceptions:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Throwable;",
      ">;"
    }
  .end annotation
.end field

.field private final message:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/Iterable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "errors"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Iterable<",
      "+",
      "Ljava/lang/Throwable;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .line 64
    invoke-direct { p0 }, Ljava/lang/RuntimeException;-><init>()V
  .line 65
    new-instance v0, Ljava/util/LinkedHashSet;
    invoke-direct { v0 }, Ljava/util/LinkedHashSet;-><init>()V
    if-eqz p1, :L3
  .line 67
    invoke-interface { p1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L4
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Throwable;
  .line 68
    instance-of v2, v1, Lio/reactivex/rxjava3/exceptions/CompositeException;
    if-eqz v2, :L1
  .line 69
    check-cast v1, Lio/reactivex/rxjava3/exceptions/CompositeException;
    invoke-virtual { v1 }, Lio/reactivex/rxjava3/exceptions/CompositeException;->getExceptions()Ljava/util/List;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z
    goto :L0
  :L1
    if-eqz v1, :L2
  .line 72
    invoke-interface { v0, v1 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    goto :L0
  :L2
  .line 74
    new-instance v1, Ljava/lang/NullPointerException;
    const-string v2, "Throwable was null!"
    invoke-direct { v1, v2 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    invoke-interface { v0, v1 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    goto :L0
  :L3
  .line 78
    new-instance p1, Ljava/lang/NullPointerException;
    const-string v1, "errors was null"
    invoke-direct { p1, v1 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    invoke-interface { v0, p1 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
  :L4
  .line 80
    invoke-interface { v0 }, Ljava/util/Set;->isEmpty()Z
    move-result p1
    if-nez p1, :L5
  .line 83
    new-instance p1, Ljava/util/ArrayList;
    invoke-direct { p1, v0 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
  .line 84
    invoke-static { p1 }, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;
    move-result-object p1
    iput-object p1, p0, Lio/reactivex/rxjava3/exceptions/CompositeException;->exceptions:Ljava/util/List;
  .line 85
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result p1
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, " exceptions occurred. "
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lio/reactivex/rxjava3/exceptions/CompositeException;->message:Ljava/lang/String;
    return-void
  :L5
  .line 81
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "errors is empty"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public varargs constructor <init>([Ljava/lang/Throwable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "exceptions"
    }
  .end annotation
  .registers 3
    if-nez p1, :L0
  .line 53
    new-instance p1, Ljava/lang/NullPointerException;
    const-string v0, "exceptions was null"
    invoke-direct { p1, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
  .line 54
    invoke-static { p1 }, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;
    move-result-object p1
    goto :L1
  :L0
    invoke-static { p1 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object p1
  :L1
  .line 53
    invoke-direct { p0, p1 }, Lio/reactivex/rxjava3/exceptions/CompositeException;-><init>(Ljava/lang/Iterable;)V
    return-void
.end method

.method private appendStackTrace(Ljava/lang/StringBuilder;Ljava/lang/Throwable;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "b",
      "ex",
      "prefix"
    }
  .end annotation
  .registers 9
  .line 223
    invoke-virtual { p1, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p3
    const/16 v0, 10
    invoke-virtual { p3, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 224
    invoke-virtual { p2 }, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;
    move-result-object p3
    array-length v1, p3
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L1
    aget-object v3, p3, v2
  .line 225
    const-string v4, "\t\tat "
    invoke-virtual { p1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
  .line 227
    invoke-virtual { p2 }, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;
    move-result-object p3
    if-eqz p3, :L2
  .line 228
    const-string p3, "\tCaused by: "
    invoke-virtual { p1, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 229
    invoke-virtual { p2 }, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;
    move-result-object p2
    const-string p3, ""
    invoke-direct { p0, p1, p2, p3 }, Lio/reactivex/rxjava3/exceptions/CompositeException;->appendStackTrace(Ljava/lang/StringBuilder;Ljava/lang/Throwable;Ljava/lang/String;)V
  :L2
    return-void
.end method

.method private printStackTrace(Lio/reactivex/rxjava3/exceptions/CompositeException$PrintStreamOrWriter;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "s"
    }
  .end annotation
  .registers 9
  .line 208
    new-instance v0, Ljava/lang/StringBuilder;
    const/16 v1, 128
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
  .line 209
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    const/16 v2, 10
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 210
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/exceptions/CompositeException;->getStackTrace()[Ljava/lang/StackTraceElement;
    move-result-object v1
    array-length v3, v1
    const/4 v4, 0
  :L0
    if-ge v4, v3, :L1
    aget-object v5, v1, v4
  .line 211
    const-string v6, "\tat "
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v4, v4, 1
    goto :L0
  :L1
  .line 214
    iget-object v1, p0, Lio/reactivex/rxjava3/exceptions/CompositeException;->exceptions:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
    const/4 v2, 1
    move v3, v2
  :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/Throwable;
  .line 215
    const-string v5, "  ComposedException "
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v6, " :\n"
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 216
    const-string v5, "\t"
    invoke-direct { p0, v0, v4, v5 }, Lio/reactivex/rxjava3/exceptions/CompositeException;->appendStackTrace(Ljava/lang/StringBuilder;Ljava/lang/Throwable;Ljava/lang/String;)V
    add-int/2addr v3, v2
    goto :L2
  :L3
  .line 219
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/exceptions/CompositeException$PrintStreamOrWriter;->println(Ljava/lang/Object;)V
    return-void
.end method

.method public declared-synchronized getCause()Ljava/lang/Throwable;
  .catchall { :L0 .. :L19 } :L20
  .catchall { :L21 .. :L22 } :L20
  .registers 15
    monitor-enter p0
  :L0
  .line 107
    iget-object v0, p0, Lio/reactivex/rxjava3/exceptions/CompositeException;->cause:Ljava/lang/Throwable;
    if-nez v0, :L18
  .line 108
    const-string v0, "line.separator"
    invoke-static { v0 }, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 109
    iget-object v1, p0, Lio/reactivex/rxjava3/exceptions/CompositeException;->exceptions:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    const/4 v2, 0
    const/4 v3, 1
    if-le v1, v3, :L17
  .line 110
    new-instance v1, Ljava/util/IdentityHashMap;
    invoke-direct { v1 }, Ljava/util/IdentityHashMap;-><init>()V
  .line 112
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
  .line 113
    const-string v5, "Multiple exceptions ("
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    iget-object v6, p0, Lio/reactivex/rxjava3/exceptions/CompositeException;->exceptions:Ljava/util/List;
    invoke-interface { v6 }, Ljava/util/List;->size()I
    move-result v6
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v6, ")"
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 115
    iget-object v5, p0, Lio/reactivex/rxjava3/exceptions/CompositeException;->exceptions:Ljava/util/List;
    invoke-interface { v5 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v5
  :L1
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v6
    if-eqz v6, :L16
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/Throwable;
    move v7, v2
  :L2
    if-eqz v6, :L1
    move v8, v2
  :L3
    if-ge v8, v7, :L4
  .line 119
    const-string v9, "  "
    invoke-virtual { v4, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v8, v8, 1
    goto :L3
  :L4
  .line 121
    const-string/jumbo v8, "|-- "
    invoke-virtual { v4, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 122
    invoke-virtual { v6 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v8
    invoke-virtual { v8 }, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v4, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    const-string v9, ": "
    invoke-virtual { v8, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 123
    invoke-virtual { v6 }, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    move-result-object v8
    if-eqz v8, :L8
  .line 124
    invoke-virtual { v8, v0 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v9
    if-eqz v9, :L8
  .line 125
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 126
    invoke-virtual { v8, v0 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v8
    array-length v9, v8
    move v10, v2
  :L5
    if-ge v10, v9, :L9
    aget-object v11, v8, v10
    move v12, v2
  :L6
    add-int/lit8 v13, v7, 2
    if-ge v12, v13, :L7
  .line 128
    const-string v13, "  "
    invoke-virtual { v4, v13 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v12, v12, 1
    goto :L6
  :L7
  .line 130
    invoke-virtual { v4, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v11
    invoke-virtual { v11, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v10, v10, 1
    goto :L5
  :L8
  .line 133
    invoke-virtual { v4, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 134
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L9
    move v8, v2
  :L10
    add-int/lit8 v9, v7, 2
    if-ge v8, v9, :L11
  .line 138
    const-string v9, "  "
    invoke-virtual { v4, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v8, v8, 1
    goto :L10
  :L11
  .line 140
    invoke-virtual { v6 }, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;
    move-result-object v8
  .line 141
    array-length v10, v8
    if-lez v10, :L12
  .line 142
    const-string v10, "at "
    invoke-virtual { v4, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v10
    aget-object v8, v8, v2
    invoke-virtual { v10, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L12
  .line 145
    invoke-interface { v1, v6 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v8
    if-nez v8, :L13
  .line 146
    invoke-static { v3 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v8
    invoke-interface { v1, v6, v8 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 148
    invoke-virtual { v6 }, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;
    move-result-object v6
    add-int/lit8 v7, v7, 1
    goto/16 :L2
  :L13
  .line 151
    invoke-virtual { v6 }, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;
    move-result-object v6
    if-eqz v6, :L1
    move v7, v2
  :L14
    if-ge v7, v9, :L15
  .line 154
    const-string v8, "  "
    invoke-virtual { v4, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v7, v7, 1
    goto :L14
  :L15
  .line 156
    const-string/jumbo v7, "|-- "
    invoke-virtual { v4, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 157
    const-string v7, "(cause not expanded again) "
    invoke-virtual { v4, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 158
    invoke-virtual { v6 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v4, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v8, ": "
    invoke-virtual { v7, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 159
    invoke-virtual { v6 }, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 160
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto/16 :L1
  :L16
  .line 167
    new-instance v0, Lio/reactivex/rxjava3/exceptions/CompositeException$ExceptionOverview;
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Lio/reactivex/rxjava3/exceptions/CompositeException$ExceptionOverview;-><init>(Ljava/lang/String;)V
    iput-object v0, p0, Lio/reactivex/rxjava3/exceptions/CompositeException;->cause:Ljava/lang/Throwable;
    goto :L18
  :L17
  .line 169
    iget-object v0, p0, Lio/reactivex/rxjava3/exceptions/CompositeException;->exceptions:Ljava/util/List;
    invoke-interface { v0, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Throwable;
    iput-object v0, p0, Lio/reactivex/rxjava3/exceptions/CompositeException;->cause:Ljava/lang/Throwable;
  :L18
  .line 172
    iget-object v0, p0, Lio/reactivex/rxjava3/exceptions/CompositeException;->cause:Ljava/lang/Throwable;
  :L19
    monitor-exit p0
    return-object v0
  :L20
    move-exception v0
  :L21
    monitor-exit p0
  :L22
    throw v0
.end method

.method public getExceptions()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/Throwable;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 95
    iget-object v0, p0, Lio/reactivex/rxjava3/exceptions/CompositeException;->exceptions:Ljava/util/List;
    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
  .registers 2
  .line 101
    iget-object v0, p0, Lio/reactivex/rxjava3/exceptions/CompositeException;->message:Ljava/lang/String;
    return-object v0
.end method

.method public printStackTrace()V
  .registers 2
  .line 187
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/exceptions/CompositeException;->printStackTrace(Ljava/io/PrintStream;)V
    return-void
.end method

.method public printStackTrace(Ljava/io/PrintStream;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "s"
    }
  .end annotation
  .registers 3
  .line 192
    new-instance v0, Lio/reactivex/rxjava3/exceptions/CompositeException$WrappedPrintStream;
    invoke-direct { v0, p1 }, Lio/reactivex/rxjava3/exceptions/CompositeException$WrappedPrintStream;-><init>(Ljava/io/PrintStream;)V
    invoke-direct { p0, v0 }, Lio/reactivex/rxjava3/exceptions/CompositeException;->printStackTrace(Lio/reactivex/rxjava3/exceptions/CompositeException$PrintStreamOrWriter;)V
    return-void
.end method

.method public printStackTrace(Ljava/io/PrintWriter;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "s"
    }
  .end annotation
  .registers 3
  .line 197
    new-instance v0, Lio/reactivex/rxjava3/exceptions/CompositeException$WrappedPrintWriter;
    invoke-direct { v0, p1 }, Lio/reactivex/rxjava3/exceptions/CompositeException$WrappedPrintWriter;-><init>(Ljava/io/PrintWriter;)V
    invoke-direct { p0, v0 }, Lio/reactivex/rxjava3/exceptions/CompositeException;->printStackTrace(Lio/reactivex/rxjava3/exceptions/CompositeException$PrintStreamOrWriter;)V
    return-void
.end method

.method public size()I
  .registers 2
  .line 290
    iget-object v0, p0, Lio/reactivex/rxjava3/exceptions/CompositeException;->exceptions:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    return v0
.end method
