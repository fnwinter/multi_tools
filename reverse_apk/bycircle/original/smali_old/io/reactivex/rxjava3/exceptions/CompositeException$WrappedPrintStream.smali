.class final Lio/reactivex/rxjava3/exceptions/CompositeException$WrappedPrintStream;
.super Lio/reactivex/rxjava3/exceptions/CompositeException$PrintStreamOrWriter;
.source "CompositeException.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lio/reactivex/rxjava3/exceptions/CompositeException;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "WrappedPrintStream"
.end annotation

.field private final printStream:Ljava/io/PrintStream;

.method constructor <init>(Ljava/io/PrintStream;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "printStream"
    }
  .end annotation
  .registers 2
  .line 244
    invoke-direct { p0 }, Lio/reactivex/rxjava3/exceptions/CompositeException$PrintStreamOrWriter;-><init>()V
  .line 245
    iput-object p1, p0, Lio/reactivex/rxjava3/exceptions/CompositeException$WrappedPrintStream;->printStream:Ljava/io/PrintStream;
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
  .line 250
    iget-object v0, p0, Lio/reactivex/rxjava3/exceptions/CompositeException$WrappedPrintStream;->printStream:Ljava/io/PrintStream;
    invoke-virtual { v0, p1 }, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V
    return-void
.end method
