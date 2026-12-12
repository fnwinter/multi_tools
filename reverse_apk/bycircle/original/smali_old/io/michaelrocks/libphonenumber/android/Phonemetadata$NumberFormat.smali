.class public Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
.super Ljava/lang/Object;
.implements Ljava/io/Externalizable;
.source "Phonemetadata.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lio/michaelrocks/libphonenumber/android/Phonemetadata;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "NumberFormat"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;
  }
.end annotation

.field private final static serialVersionUID:J = 1L

.field private domesticCarrierCodeFormattingRule_:Ljava/lang/String;

.field private format_:Ljava/lang/String;

.field private hasDomesticCarrierCodeFormattingRule:Z

.field private hasFormat:Z

.field private hasNationalPrefixFormattingRule:Z

.field private hasNationalPrefixOptionalWhenFormatting:Z

.field private hasPattern:Z

.field private leadingDigitsPattern_:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private nationalPrefixFormattingRule_:Ljava/lang/String;

.field private nationalPrefixOptionalWhenFormatting_:Z

.field private pattern_:Ljava/lang/String;

.method public constructor <init>()V
  .registers 3
  .line 39
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 80
    const-string v0, ""
    iput-object v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->pattern_:Ljava/lang/String;
  .line 91
    iput-object v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->format_:Ljava/lang/String;
  .line 101
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    iput-object v1, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->leadingDigitsPattern_:Ljava/util/List;
  .line 119
    iput-object v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->nationalPrefixFormattingRule_:Ljava/lang/String;
    const/4 v1, 0
  .line 135
    iput-boolean v1, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->nationalPrefixOptionalWhenFormatting_:Z
  .line 148
    iput-object v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->domesticCarrierCodeFormattingRule_:Ljava/lang/String;
    return-void
.end method

.method public static newBuilder()Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;
  .registers 1
  .line 75
    new-instance v0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;
    invoke-direct { v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat$Builder;-><init>()V
    return-object v0
.end method

.method public addLeadingDigitsPattern(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "value"
    }
  .end annotation
  .registers 3
  .line 111
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
  .line 113
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->leadingDigitsPattern_:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-object p0
.end method

.method public clearNationalPrefixFormattingRule()Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
  .registers 2
    const/4 v0, 0
  .line 128
    iput-boolean v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->hasNationalPrefixFormattingRule:Z
  .line 129
    const-string v0, ""
    iput-object v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->nationalPrefixFormattingRule_:Ljava/lang/String;
    return-object p0
.end method

.method public getDomesticCarrierCodeFormattingRule()Ljava/lang/String;
  .registers 2
  .line 152
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->domesticCarrierCodeFormattingRule_:Ljava/lang/String;
    return-object v0
.end method

.method public getFormat()Ljava/lang/String;
  .registers 2
  .line 93
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->format_:Ljava/lang/String;
    return-object v0
.end method

.method public getLeadingDigitsPattern(I)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "index"
    }
  .end annotation
  .registers 3
  .line 107
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->leadingDigitsPattern_:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/String;
    return-object p1
.end method

.method public getNationalPrefixFormattingRule()Ljava/lang/String;
  .registers 2
  .line 121
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->nationalPrefixFormattingRule_:Ljava/lang/String;
    return-object v0
.end method

.method public getNationalPrefixOptionalWhenFormatting()Z
  .registers 2
  .line 139
    iget-boolean v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->nationalPrefixOptionalWhenFormatting_:Z
    return v0
.end method

.method public getPattern()Ljava/lang/String;
  .registers 2
  .line 82
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->pattern_:Ljava/lang/String;
    return-object v0
.end method

.method public hasDomesticCarrierCodeFormattingRule()Z
  .registers 2
  .line 150
    iget-boolean v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->hasDomesticCarrierCodeFormattingRule:Z
    return v0
.end method

.method public hasFormat()Z
  .registers 2
  .line 92
    iget-boolean v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->hasFormat:Z
    return v0
.end method

.method public hasNationalPrefixFormattingRule()Z
  .registers 2
  .line 120
    iget-boolean v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->hasNationalPrefixFormattingRule:Z
    return v0
.end method

.method public hasNationalPrefixOptionalWhenFormatting()Z
  .registers 2
  .line 137
    iget-boolean v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->hasNationalPrefixOptionalWhenFormatting:Z
    return v0
.end method

.method public hasPattern()Z
  .registers 2
  .line 81
    iget-boolean v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->hasPattern:Z
    return v0
.end method

.method public leadingDigitPatterns()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 103
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->leadingDigitsPattern_:Ljava/util/List;
    return-object v0
.end method

.method public leadingDigitsPatternSize()I
  .registers 2
  .line 105
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->leadingDigitsPattern_:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    return v0
.end method

.method public readExternal(Ljava/io/ObjectInput;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "objectInput"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 180
    invoke-interface { p1 }, Ljava/io/ObjectInput;->readUTF()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->setPattern(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
  .line 181
    invoke-interface { p1 }, Ljava/io/ObjectInput;->readUTF()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->setFormat(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
  .line 182
    invoke-interface { p1 }, Ljava/io/ObjectInput;->readInt()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 184
    iget-object v2, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->leadingDigitsPattern_:Ljava/util/List;
    invoke-interface { p1 }, Ljava/io/ObjectInput;->readUTF()Ljava/lang/String;
    move-result-object v3
    invoke-interface { v2, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 186
    invoke-interface { p1 }, Ljava/io/ObjectInput;->readBoolean()Z
    move-result v0
    if-eqz v0, :L2
  .line 187
    invoke-interface { p1 }, Ljava/io/ObjectInput;->readUTF()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->setNationalPrefixFormattingRule(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
  :L2
  .line 189
    invoke-interface { p1 }, Ljava/io/ObjectInput;->readBoolean()Z
    move-result v0
    if-eqz v0, :L3
  .line 190
    invoke-interface { p1 }, Ljava/io/ObjectInput;->readUTF()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->setDomesticCarrierCodeFormattingRule(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
  :L3
  .line 192
    invoke-interface { p1 }, Ljava/io/ObjectInput;->readBoolean()Z
    move-result p1
    invoke-virtual { p0, p1 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->setNationalPrefixOptionalWhenFormatting(Z)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
    return-void
.end method

.method public setDomesticCarrierCodeFormattingRule(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "value"
    }
  .end annotation
  .registers 3
    const/4 v0, 1
  .line 154
    iput-boolean v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->hasDomesticCarrierCodeFormattingRule:Z
  .line 155
    iput-object p1, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->domesticCarrierCodeFormattingRule_:Ljava/lang/String;
    return-object p0
.end method

.method public setFormat(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "value"
    }
  .end annotation
  .registers 3
    const/4 v0, 1
  .line 95
    iput-boolean v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->hasFormat:Z
  .line 96
    iput-object p1, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->format_:Ljava/lang/String;
    return-object p0
.end method

.method public setNationalPrefixFormattingRule(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "value"
    }
  .end annotation
  .registers 3
    const/4 v0, 1
  .line 123
    iput-boolean v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->hasNationalPrefixFormattingRule:Z
  .line 124
    iput-object p1, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->nationalPrefixFormattingRule_:Ljava/lang/String;
    return-object p0
.end method

.method public setNationalPrefixOptionalWhenFormatting(Z)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "value"
    }
  .end annotation
  .registers 3
    const/4 v0, 1
  .line 141
    iput-boolean v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->hasNationalPrefixOptionalWhenFormatting:Z
  .line 142
    iput-boolean p1, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->nationalPrefixOptionalWhenFormatting_:Z
    return-object p0
.end method

.method public setPattern(Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "value"
    }
  .end annotation
  .registers 3
    const/4 v0, 1
  .line 84
    iput-boolean v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->hasPattern:Z
  .line 85
    iput-object p1, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->pattern_:Ljava/lang/String;
    return-object p0
.end method

.method public writeExternal(Ljava/io/ObjectOutput;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "objectOutput"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 160
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->pattern_:Ljava/lang/String;
    invoke-interface { p1, v0 }, Ljava/io/ObjectOutput;->writeUTF(Ljava/lang/String;)V
  .line 161
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->format_:Ljava/lang/String;
    invoke-interface { p1, v0 }, Ljava/io/ObjectOutput;->writeUTF(Ljava/lang/String;)V
  .line 162
    invoke-virtual { p0 }, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->leadingDigitsPatternSize()I
    move-result v0
  .line 163
    invoke-interface { p1, v0 }, Ljava/io/ObjectOutput;->writeInt(I)V
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 165
    iget-object v2, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->leadingDigitsPattern_:Ljava/util/List;
    invoke-interface { v2, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    invoke-interface { p1, v2 }, Ljava/io/ObjectOutput;->writeUTF(Ljava/lang/String;)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 168
    iget-boolean v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->hasNationalPrefixFormattingRule:Z
    invoke-interface { p1, v0 }, Ljava/io/ObjectOutput;->writeBoolean(Z)V
  .line 169
    iget-boolean v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->hasNationalPrefixFormattingRule:Z
    if-eqz v0, :L2
  .line 170
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->nationalPrefixFormattingRule_:Ljava/lang/String;
    invoke-interface { p1, v0 }, Ljava/io/ObjectOutput;->writeUTF(Ljava/lang/String;)V
  :L2
  .line 172
    iget-boolean v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->hasDomesticCarrierCodeFormattingRule:Z
    invoke-interface { p1, v0 }, Ljava/io/ObjectOutput;->writeBoolean(Z)V
  .line 173
    iget-boolean v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->hasDomesticCarrierCodeFormattingRule:Z
    if-eqz v0, :L3
  .line 174
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->domesticCarrierCodeFormattingRule_:Ljava/lang/String;
    invoke-interface { p1, v0 }, Ljava/io/ObjectOutput;->writeUTF(Ljava/lang/String;)V
  :L3
  .line 176
    iget-boolean v0, p0, Lio/michaelrocks/libphonenumber/android/Phonemetadata$NumberFormat;->nationalPrefixOptionalWhenFormatting_:Z
    invoke-interface { p1, v0 }, Ljava/io/ObjectOutput;->writeBoolean(Z)V
    return-void
.end method
