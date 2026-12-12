.class final Lio/reactivex/rxjava3/exceptions/CompositeException$WrappedPrintWriter;
.super Lio/reactivex/rxjava3/exceptions/CompositeException$PrintStreamOrWriter;
.source "CompositeException.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lio/reactivex/rxjava3/exceptions/CompositeException;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "WrappedPrintWriter"
.end annotation

.field private final printWriter:Ljava/io/PrintWriter;

.method constructor <init>(Ljava/io/PrintWriter;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "printWriter"
    }
  .end annotation
  .registers 2
  .line 257
    invoke-direct { p0 }, Lio/reactivex/rxjava3/exceptions/CompositeException$PrintStreamOrWriter;-><init>()V
  .line 258
    iput-object p1, p0, Lio/reactivex/rxjava3/exceptions/CompositeException$WrappedPrintWriter;->printWriter:Ljava/io/PrintWriter;
    return-void
.end method

.method println(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "o"
    }
  .end annotation
  .registers 3
  .line 263
    iget-object v0, p0, Lio/reactivex/rxjava3/exceptions/CompositeException$WrappedPrintWriter;->printWriter:Ljava/io/PrintWriter;
    invoke-virtual { v0, p1 }, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V
    return-void
.end method
