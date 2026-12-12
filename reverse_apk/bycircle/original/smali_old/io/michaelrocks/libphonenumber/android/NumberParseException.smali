.class public Lio/michaelrocks/libphonenumber/android/NumberParseException;
.super Ljava/lang/Exception;
.source "NumberParseException.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;
  }
.end annotation

.field private errorType:Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;

.field private message:Ljava/lang/String;

.method public constructor <init>(Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "errorType",
      "message"
    }
  .end annotation
  .registers 3
  .line 61
    invoke-direct { p0, p2 }, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V
  .line 62
    iput-object p2, p0, Lio/michaelrocks/libphonenumber/android/NumberParseException;->message:Ljava/lang/String;
  .line 63
    iput-object p1, p0, Lio/michaelrocks/libphonenumber/android/NumberParseException;->errorType:Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;
    return-void
.end method

.method public getErrorType()Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;
  .registers 2
  .line 70
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/NumberParseException;->errorType:Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;
    return-object v0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 75
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Error type: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lio/michaelrocks/libphonenumber/android/NumberParseException;->errorType:Lio/michaelrocks/libphonenumber/android/NumberParseException$ErrorType;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ". "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lio/michaelrocks/libphonenumber/android/NumberParseException;->message:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
