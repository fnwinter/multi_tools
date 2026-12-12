.class public Lcom/hbb20/InternationalPhoneTextWatcher;
.super Ljava/lang/Object;
.implements Landroid/text/TextWatcher;
.source "InternationalPhoneTextWatcher.java"

.field private final static TAG:Ljava/lang/String; = "Int'l Phone TextWatcher"

.field private countryNameCode:Ljava/lang/String;

.field private countryPhoneCode:I

.field private internationalOnly:Z

.field lastFormatted:Landroid/text/Editable;

.field private mFormatter:Lio/michaelrocks/libphonenumber/android/AsYouTypeFormatter;

.field private mSelfChange:Z

.field private mStopFormatting:Z

.field private needUpdateForCountryChange:Z

.field phoneNumberUtil:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "context",
      "countryNameCode",
      "countryPhoneCode"
    }
  .end annotation
  .registers 5
    const/4 v0, 1
  .line 45
    invoke-direct { p0, p1, p2, p3, v0 }, Lcom/hbb20/InternationalPhoneTextWatcher;-><init>(Landroid/content/Context;Ljava/lang/String;IZ)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;IZ)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "context",
      "countryNameCode",
      "countryPhoneCode",
      "internationalOnly"
    }
  .end annotation
  .registers 7
  .line 56
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 22
    iput-boolean v0, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->mSelfChange:Z
    const/4 v1, 0
  .line 29
    iput-object v1, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->lastFormatted:Landroid/text/Editable;
  .line 34
    iput-boolean v0, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->needUpdateForCountryChange:Z
    if-eqz p2, :L0
  .line 57
    invoke-virtual { p2 }, Ljava/lang/String;->length()I
    move-result v0
    if-eqz v0, :L0
  .line 59
    invoke-static { p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->createInstance(Landroid/content/Context;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;
    move-result-object p1
    iput-object p1, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->phoneNumberUtil:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;
  .line 60
    invoke-virtual { p0, p2, p3 }, Lcom/hbb20/InternationalPhoneTextWatcher;->updateCountry(Ljava/lang/String;I)V
  .line 61
    iput-boolean p4, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->internationalOnly:Z
    return-void
  :L0
  .line 58
    new-instance p1, Ljava/lang/IllegalArgumentException;
    invoke-direct { p1 }, Ljava/lang/IllegalArgumentException;-><init>()V
    throw p1
.end method

.method private hasSeparator(Ljava/lang/CharSequence;II)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16,
      16,
      16
    }
    names = {
      "s",
      "start",
      "count"
    }
  .end annotation
  .registers 6
    move v0, p2
  :L0
    add-int v1, p2, p3
    if-ge v0, v1, :L2
  .line 226
    invoke-interface { p1, v0 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v1
  .line 227
    invoke-static { v1 }, Landroid/telephony/PhoneNumberUtils;->isNonSeparator(C)Z
    move-result v1
    if-nez v1, :L1
    const/4 p1, 1
    return p1
  :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
    const/4 p1, 0
    return p1
.end method

.method private reformat(Ljava/lang/CharSequence;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "s"
    }
  .end annotation
  .registers 12
  .line 182
    iget-object v0, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->mFormatter:Lio/michaelrocks/libphonenumber/android/AsYouTypeFormatter;
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/AsYouTypeFormatter;->clear()V
  .line 185
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "+"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v1, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->countryPhoneCode:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 187
    iget-boolean v1, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->internationalOnly:Z
    const/16 v2, 48
    const/4 v3, 0
    if-nez v1, :L0
    invoke-interface { p1 }, Ljava/lang/CharSequence;->length()I
    move-result v1
    if-lez v1, :L1
    invoke-interface { p1, v3 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v1
    if-eq v1, v2, :L1
  :L0
  .line 189
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
  :L1
  .line 190
    invoke-interface { p1 }, Ljava/lang/CharSequence;->length()I
    move-result v1
  .line 192
    const-string v4, ""
    move v5, v3
    move v6, v5
    move-object v7, v4
  :L2
    if-ge v5, v1, :L5
  .line 193
    invoke-interface { p1, v5 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v8
  .line 194
    invoke-static { v8 }, Landroid/telephony/PhoneNumberUtils;->isNonSeparator(C)Z
    move-result v9
    if-eqz v9, :L4
    if-eqz v6, :L3
  .line 196
    iget-object v7, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->mFormatter:Lio/michaelrocks/libphonenumber/android/AsYouTypeFormatter;
    invoke-virtual { v7, v6 }, Lio/michaelrocks/libphonenumber/android/AsYouTypeFormatter;->inputDigit(C)Ljava/lang/String;
    move-result-object v6
    move-object v7, v6
  :L3
    move v6, v8
  :L4
    add-int/lit8 v5, v5, 1
    goto :L2
  :L5
    if-eqz v6, :L6
  .line 202
    iget-object v1, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->mFormatter:Lio/michaelrocks/libphonenumber/android/AsYouTypeFormatter;
    invoke-virtual { v1, v6 }, Lio/michaelrocks/libphonenumber/android/AsYouTypeFormatter;->inputDigit(C)Ljava/lang/String;
    move-result-object v7
  :L6
  .line 205
    invoke-virtual { v7 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
  .line 206
    iget-boolean v5, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->internationalOnly:Z
    if-nez v5, :L7
    invoke-interface { p1 }, Ljava/lang/CharSequence;->length()I
    move-result v5
    if-eqz v5, :L7
    invoke-interface { p1, v3 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result p1
    if-eq p1, v2, :L10
  :L7
  .line 207
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result p1
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v2
    if-le p1, v2, :L9
  .line 208
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result p1
    invoke-virtual { v1, p1 }, Ljava/lang/String;->charAt(I)C
    move-result p1
    const/16 v2, 32
    if-ne p1, v2, :L8
  .line 209
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result p1
    add-int/lit8 p1, p1, 1
    invoke-virtual { v1, p1 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v1
    goto :L10
  :L8
  .line 211
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result p1
    invoke-virtual { v1, p1 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v1
    goto :L10
  :L9
    move-object v1, v4
  :L10
  .line 216
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p1
    if-eqz p1, :L11
    return-object v4
  :L11
    return-object v1
.end method

.method private stopFormatting()V
  .registers 2
    const/4 v0, 1
  .line 220
    iput-boolean v0, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->mStopFormatting:Z
  .line 221
    iget-object v0, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->mFormatter:Lio/michaelrocks/libphonenumber/android/AsYouTypeFormatter;
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/AsYouTypeFormatter;->clear()V
    return-void
.end method

.method public declared-synchronized afterTextChanged(Landroid/text/Editable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "s"
    }
  .end annotation
  .catchall { :L0 .. :L3 } :L28
  .catchall { :L4 .. :L5 } :L28
  .catchall { :L6 .. :L21 } :L28
  .catch Ljava/lang/Exception; { :L23 .. :L24 } :L25
  .catchall { :L23 .. :L24 } :L28
  .catchall { :L26 .. :L27 } :L28
  .catchall { :L29 .. :L30 } :L28
  .registers 12
    monitor-enter p0
  :L0
  .line 102
    iget-boolean v0, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->mStopFormatting:Z
    const/4 v1, 1
    const/4 v2, 0
    if-eqz v0, :L4
  .line 104
    invoke-interface { p1 }, Landroid/text/Editable;->length()I
    move-result p1
    if-eqz p1, :L1
    goto :L2
  :L1
    move v1, v2
  :L2
    iput-boolean v1, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->mStopFormatting:Z
  :L3
  .line 105
    monitor-exit p0
    return-void
  :L4
  .line 107
    iget-boolean v0, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->mSelfChange:Z
  :L5
    if-eqz v0, :L6
  .line 109
    monitor-exit p0
    return-void
  :L6
  .line 113
    invoke-static { p1 }, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I
    move-result v0
  .line 114
    invoke-interface { p1 }, Landroid/text/Editable;->length()I
    move-result v3
    if-ne v0, v3, :L7
    move v3, v1
    goto :L8
  :L7
    move v3, v2
  :L8
  .line 117
    invoke-direct { p0, p1 }, Lcom/hbb20/InternationalPhoneTextWatcher;->reformat(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v7
  .line 121
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v7, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L9
    goto :L19
  :L9
    if-eqz v3, :L10
  .line 126
    invoke-virtual { v7 }, Ljava/lang/String;->length()I
    move-result v0
    goto :L19
  :L10
    move v4, v2
    move v5, v4
  :L11
  .line 131
    invoke-interface { p1 }, Landroid/text/Editable;->length()I
    move-result v6
    if-ge v4, v6, :L14
    if-lt v4, v0, :L12
    goto :L14
  :L12
  .line 135
    invoke-interface { p1, v4 }, Landroid/text/Editable;->charAt(I)C
    move-result v6
    invoke-static { v6 }, Landroid/telephony/PhoneNumberUtils;->isNonSeparator(C)Z
    move-result v6
    if-eqz v6, :L13
    add-int/lit8 v5, v5, 1
  :L13
    add-int/lit8 v4, v4, 1
    goto :L11
  :L14
    move v0, v2
    move v4, v0
  :L15
  .line 142
    invoke-virtual { v7 }, Ljava/lang/String;->length()I
    move-result v6
    if-ge v0, v6, :L18
    if-ne v4, v5, :L16
    goto :L19
  :L16
  .line 147
    invoke-virtual { v7, v0 }, Ljava/lang/String;->charAt(I)C
    move-result v6
    invoke-static { v6 }, Landroid/telephony/PhoneNumberUtils;->isNonSeparator(C)Z
    move-result v6
    if-eqz v6, :L17
    add-int/lit8 v4, v4, 1
  :L17
    add-int/lit8 v0, v0, 1
    goto :L15
  :L18
    move v0, v2
  :L19
    if-nez v3, :L22
  :L20
    add-int/lit8 v3, v0, -1
    if-lez v3, :L22
  .line 156
    invoke-virtual { v7, v3 }, Ljava/lang/String;->charAt(I)C
    move-result v3
    invoke-static { v3 }, Landroid/telephony/PhoneNumberUtils;->isNonSeparator(C)Z
    move-result v3
  :L21
    if-nez v3, :L22
    add-int/lit8 v0, v0, -1
    goto :L20
  :L22
    if-eqz v7, :L27
  :L23
  .line 164
    iput-boolean v1, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->mSelfChange:Z
  .line 165
    invoke-interface { p1 }, Landroid/text/Editable;->length()I
    move-result v6
    invoke-virtual { v7 }, Ljava/lang/String;->length()I
    move-result v9
    const/4 v5, 0
    const/4 v8, 0
    move-object v4, p1
    invoke-interface/range { v4 .. v9 }, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;
  .line 166
    iput-boolean v2, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->mSelfChange:Z
  .line 167
    iput-object v4, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->lastFormatted:Landroid/text/Editable;
  .line 168
    invoke-static { v4, v0 }, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;I)V
  :L24
    goto :L27
  :L25
    move-exception v0
    move-object p1, v0
  :L26
  .line 171
    invoke-virtual { p1 }, Ljava/lang/Exception;->printStackTrace()V
  :L27
  .line 174
    monitor-exit p0
    return-void
  :L28
    move-exception v0
    move-object p1, v0
  :L29
    monitor-exit p0
  :L30
    throw p1
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "s",
      "start",
      "count",
      "after"
    }
  .end annotation
  .registers 5
  .line 80
    iget-boolean p4, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->mSelfChange:Z
    if-nez p4, :L1
    iget-boolean p4, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->mStopFormatting:Z
    if-eqz p4, :L0
    goto :L1
  :L0
    if-lez p3, :L1
  .line 84
    invoke-direct { p0, p1, p2, p3 }, Lcom/hbb20/InternationalPhoneTextWatcher;->hasSeparator(Ljava/lang/CharSequence;II)Z
    move-result p1
    if-eqz p1, :L1
    iget-boolean p1, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->needUpdateForCountryChange:Z
    if-nez p1, :L1
  .line 85
    invoke-direct { p0 }, Lcom/hbb20/InternationalPhoneTextWatcher;->stopFormatting()V
  :L1
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "s",
      "start",
      "before",
      "count"
    }
  .end annotation
  .registers 5
  .line 91
    iget-boolean p3, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->mSelfChange:Z
    if-nez p3, :L1
    iget-boolean p3, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->mStopFormatting:Z
    if-eqz p3, :L0
    goto :L1
  :L0
    if-lez p4, :L1
  .line 95
    invoke-direct { p0, p1, p2, p4 }, Lcom/hbb20/InternationalPhoneTextWatcher;->hasSeparator(Ljava/lang/CharSequence;II)Z
    move-result p1
    if-eqz p1, :L1
  .line 96
    invoke-direct { p0 }, Lcom/hbb20/InternationalPhoneTextWatcher;->stopFormatting()V
  :L1
    return-void
.end method

.method public updateCountry(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "countryNameCode",
      "countryPhoneCode"
    }
  .end annotation
  .registers 9
  .line 65
    iput-object p1, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->countryNameCode:Ljava/lang/String;
  .line 66
    iput p2, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->countryPhoneCode:I
  .line 67
    iget-object p2, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->phoneNumberUtil:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;
    invoke-virtual { p2, p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getAsYouTypeFormatter(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/AsYouTypeFormatter;
    move-result-object p1
    iput-object p1, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->mFormatter:Lio/michaelrocks/libphonenumber/android/AsYouTypeFormatter;
  .line 68
    invoke-virtual { p1 }, Lio/michaelrocks/libphonenumber/android/AsYouTypeFormatter;->clear()V
  .line 69
    iget-object p1, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->lastFormatted:Landroid/text/Editable;
    if-eqz p1, :L0
    const/4 p2, 1
  .line 70
    iput-boolean p2, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->needUpdateForCountryChange:Z
  .line 71
    invoke-static { p1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->normalizeDigitsOnly(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v3
  .line 72
    iget-object v0, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->lastFormatted:Landroid/text/Editable;
    invoke-interface { v0 }, Landroid/text/Editable;->length()I
    move-result v2
    const/4 v4, 0
    invoke-virtual { v3 }, Ljava/lang/String;->length()I
    move-result v5
    const/4 v1, 0
    invoke-interface/range { v0 .. v5 }, Landroid/text/Editable;->replace(IILjava/lang/CharSequence;II)Landroid/text/Editable;
    const/4 p1, 0
  .line 73
    iput-boolean p1, p0, Lcom/hbb20/InternationalPhoneTextWatcher;->needUpdateForCountryChange:Z
  :L0
    return-void
.end method
