.class public final Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;
.super Ljava/lang/Object;
.source "PhoneNumberMatch.java"

.field private final number:Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;

.field private final rawString:Ljava/lang/String;

.field private final start:I

.method constructor <init>(ILjava/lang/String;Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "start",
      "rawString",
      "number"
    }
  .end annotation
  .registers 4
  .line 70
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    if-ltz p1, :L1
    if-eqz p2, :L0
    if-eqz p3, :L0
  .line 77
    iput p1, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;->start:I
  .line 78
    iput-object p2, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;->rawString:Ljava/lang/String;
  .line 79
    iput-object p3, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;->number:Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    return-void
  :L0
    const/4 p1, 0
  .line 75
    throw p1
  :L1
  .line 72
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "Start index must be >= 0."
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public end()I
  .registers 3
  .line 94
    iget v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;->start:I
    iget-object v1, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;->rawString:Ljava/lang/String;
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v1
    add-int/2addr v0, v1
    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "obj"
    }
  .end annotation
  .registers 6
    const/4 v0, 1
    if-ne p0, p1, :L0
    return v0
  :L0
  .line 112
    instance-of v1, p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;
    const/4 v2, 0
    if-nez v1, :L1
    return v2
  :L1
  .line 115
    check-cast p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;
  .line 116
    iget-object v1, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;->rawString:Ljava/lang/String;
    iget-object v3, p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;->rawString:Ljava/lang/String;
    invoke-virtual { v1, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
    iget v1, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;->start:I
    iget v3, p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;->start:I
    if-ne v1, v3, :L2
    iget-object v1, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;->number:Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    iget-object p1, p1, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;->number:Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  .line 117
    invoke-virtual { v1, p1 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L2
    goto :L3
  :L2
    move v0, v2
  :L3
    return v0
.end method

.method public hashCode()I
  .registers 4
  .line 104
    iget v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;->start:I
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    iget-object v1, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;->rawString:Ljava/lang/String;
    iget-object v2, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;->number:Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    filled-new-array { v0, v1, v2 }, [Ljava/lang/Object;
    move-result-object v0
    invoke-static { v0 }, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I
    move-result v0
    return v0
.end method

.method public number()Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  .registers 2
  .line 84
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;->number:Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    return-object v0
.end method

.method public rawString()Ljava/lang/String;
  .registers 2
  .line 99
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;->rawString:Ljava/lang/String;
    return-object v0
.end method

.method public start()I
  .registers 2
  .line 89
    iget v0, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;->start:I
    return v0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 122
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "PhoneNumberMatch ["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;->start()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ","
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;->end()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ") "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lio/michaelrocks/libphonenumber/android/PhoneNumberMatch;->rawString:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
