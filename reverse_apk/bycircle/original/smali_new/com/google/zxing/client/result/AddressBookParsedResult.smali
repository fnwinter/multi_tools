.class public final Lcom/google/zxing/client/result/AddressBookParsedResult;
.super Lcom/google/zxing/client/result/ParsedResult;
.source "AddressBookParsedResult.java"

.field private final addressTypes:[Ljava/lang/String;

.field private final addresses:[Ljava/lang/String;

.field private final birthday:Ljava/lang/String;

.field private final emailTypes:[Ljava/lang/String;

.field private final emails:[Ljava/lang/String;

.field private final geo:[Ljava/lang/String;

.field private final instantMessenger:Ljava/lang/String;

.field private final names:[Ljava/lang/String;

.field private final nicknames:[Ljava/lang/String;

.field private final note:Ljava/lang/String;

.field private final org:Ljava/lang/String;

.field private final phoneNumbers:[Ljava/lang/String;

.field private final phoneTypes:[Ljava/lang/String;

.field private final pronunciation:Ljava/lang/String;

.field private final title:Ljava/lang/String;

.field private final urls:[Ljava/lang/String;

.method public constructor <init>([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
  .registers 19
  .line 85
    sget-object v0, Lcom/google/zxing/client/result/ParsedResultType;->ADDRESSBOOK:Lcom/google/zxing/client/result/ParsedResultType;
    invoke-direct { p0, v0 }, Lcom/google/zxing/client/result/ParsedResult;-><init>(Lcom/google/zxing/client/result/ParsedResultType;)V
    if-eqz p4, :L1
    if-eqz p5, :L1
  .line 86
    array-length v0, p4
    array-length v1, p5
    if-ne v0, v1, :L0
    goto :L1
  :L0
  .line 87
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "Phone numbers and types lengths differ"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
    if-eqz p6, :L3
    if-eqz p7, :L3
  .line 89
    array-length v0, p6
    array-length v1, p7
    if-ne v0, v1, :L2
    goto :L3
  :L2
  .line 90
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "Emails and types lengths differ"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L3
    if-eqz p10, :L5
    if-eqz p11, :L5
  .line 92
    array-length v0, p10
    array-length v1, p11
    if-ne v0, v1, :L4
    goto :L5
  :L4
  .line 93
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "Addresses and types lengths differ"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L5
  .line 95
    iput-object p1, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->names:[Ljava/lang/String;
  .line 96
    iput-object p2, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->nicknames:[Ljava/lang/String;
  .line 97
    iput-object p3, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->pronunciation:Ljava/lang/String;
  .line 98
    iput-object p4, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->phoneNumbers:[Ljava/lang/String;
  .line 99
    iput-object p5, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->phoneTypes:[Ljava/lang/String;
  .line 100
    iput-object p6, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->emails:[Ljava/lang/String;
  .line 101
    iput-object p7, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->emailTypes:[Ljava/lang/String;
  .line 102
    iput-object p8, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->instantMessenger:Ljava/lang/String;
  .line 103
    iput-object p9, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->note:Ljava/lang/String;
  .line 104
    iput-object p10, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->addresses:[Ljava/lang/String;
  .line 105
    iput-object p11, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->addressTypes:[Ljava/lang/String;
    move-object p1, p12
  .line 106
    iput-object p1, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->org:Ljava/lang/String;
    move-object p1, p13
  .line 107
    iput-object p1, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->birthday:Ljava/lang/String;
    move-object/from16 p1, p14
  .line 108
    iput-object p1, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->title:Ljava/lang/String;
    move-object/from16 p1, p15
  .line 109
    iput-object p1, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->urls:[Ljava/lang/String;
    move-object/from16 p1, p16
  .line 110
    iput-object p1, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->geo:[Ljava/lang/String;
    return-void
.end method

.method public constructor <init>([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
  .registers 25
    const/4 v15, 0
    const/16 v16, 0
    const/4 v2, 0
    const/4 v3, 0
    const/4 v8, 0
    const/4 v9, 0
    const/4 v12, 0
    const/4 v13, 0
    const/4 v14, 0
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v4, p2
    move-object/from16 v5, p3
    move-object/from16 v6, p4
    move-object/from16 v7, p5
    move-object/from16 v10, p6
    move-object/from16 v11, p7
  .line 51
    invoke-direct/range { v0 .. v16 }, Lcom/google/zxing/client/result/AddressBookParsedResult;-><init>([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
    return-void
.end method

.method public getAddressTypes()[Ljava/lang/String;
  .registers 2
  .line 172
    iget-object v0, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->addressTypes:[Ljava/lang/String;
    return-object v0
.end method

.method public getAddresses()[Ljava/lang/String;
  .registers 2
  .line 164
    iget-object v0, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->addresses:[Ljava/lang/String;
    return-object v0
.end method

.method public getBirthday()Ljava/lang/String;
  .registers 2
  .line 191
    iget-object v0, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->birthday:Ljava/lang/String;
    return-object v0
.end method

.method public getDisplayResult()Ljava/lang/String;
  .registers 3
  .line 203
    new-instance v0, Ljava/lang/StringBuilder;
    const/16 v1, 100
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
  .line 204
    iget-object v1, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->names:[Ljava/lang/String;
    invoke-static { v1, v0 }, Lcom/google/zxing/client/result/AddressBookParsedResult;->maybeAppend([Ljava/lang/String;Ljava/lang/StringBuilder;)V
  .line 205
    iget-object v1, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->nicknames:[Ljava/lang/String;
    invoke-static { v1, v0 }, Lcom/google/zxing/client/result/AddressBookParsedResult;->maybeAppend([Ljava/lang/String;Ljava/lang/StringBuilder;)V
  .line 206
    iget-object v1, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->pronunciation:Ljava/lang/String;
    invoke-static { v1, v0 }, Lcom/google/zxing/client/result/AddressBookParsedResult;->maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V
  .line 207
    iget-object v1, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->title:Ljava/lang/String;
    invoke-static { v1, v0 }, Lcom/google/zxing/client/result/AddressBookParsedResult;->maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V
  .line 208
    iget-object v1, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->org:Ljava/lang/String;
    invoke-static { v1, v0 }, Lcom/google/zxing/client/result/AddressBookParsedResult;->maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V
  .line 209
    iget-object v1, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->addresses:[Ljava/lang/String;
    invoke-static { v1, v0 }, Lcom/google/zxing/client/result/AddressBookParsedResult;->maybeAppend([Ljava/lang/String;Ljava/lang/StringBuilder;)V
  .line 210
    iget-object v1, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->phoneNumbers:[Ljava/lang/String;
    invoke-static { v1, v0 }, Lcom/google/zxing/client/result/AddressBookParsedResult;->maybeAppend([Ljava/lang/String;Ljava/lang/StringBuilder;)V
  .line 211
    iget-object v1, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->emails:[Ljava/lang/String;
    invoke-static { v1, v0 }, Lcom/google/zxing/client/result/AddressBookParsedResult;->maybeAppend([Ljava/lang/String;Ljava/lang/StringBuilder;)V
  .line 212
    iget-object v1, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->instantMessenger:Ljava/lang/String;
    invoke-static { v1, v0 }, Lcom/google/zxing/client/result/AddressBookParsedResult;->maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V
  .line 213
    iget-object v1, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->urls:[Ljava/lang/String;
    invoke-static { v1, v0 }, Lcom/google/zxing/client/result/AddressBookParsedResult;->maybeAppend([Ljava/lang/String;Ljava/lang/StringBuilder;)V
  .line 214
    iget-object v1, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->birthday:Ljava/lang/String;
    invoke-static { v1, v0 }, Lcom/google/zxing/client/result/AddressBookParsedResult;->maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V
  .line 215
    iget-object v1, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->geo:[Ljava/lang/String;
    invoke-static { v1, v0 }, Lcom/google/zxing/client/result/AddressBookParsedResult;->maybeAppend([Ljava/lang/String;Ljava/lang/StringBuilder;)V
  .line 216
    iget-object v1, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->note:Ljava/lang/String;
    invoke-static { v1, v0 }, Lcom/google/zxing/client/result/AddressBookParsedResult;->maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V
  .line 217
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getEmailTypes()[Ljava/lang/String;
  .registers 2
  .line 152
    iget-object v0, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->emailTypes:[Ljava/lang/String;
    return-object v0
.end method

.method public getEmails()[Ljava/lang/String;
  .registers 2
  .line 144
    iget-object v0, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->emails:[Ljava/lang/String;
    return-object v0
.end method

.method public getGeo()[Ljava/lang/String;
  .registers 2
  .line 198
    iget-object v0, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->geo:[Ljava/lang/String;
    return-object v0
.end method

.method public getInstantMessenger()Ljava/lang/String;
  .registers 2
  .line 156
    iget-object v0, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->instantMessenger:Ljava/lang/String;
    return-object v0
.end method

.method public getNames()[Ljava/lang/String;
  .registers 2
  .line 114
    iget-object v0, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->names:[Ljava/lang/String;
    return-object v0
.end method

.method public getNicknames()[Ljava/lang/String;
  .registers 2
  .line 118
    iget-object v0, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->nicknames:[Ljava/lang/String;
    return-object v0
.end method

.method public getNote()Ljava/lang/String;
  .registers 2
  .line 160
    iget-object v0, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->note:Ljava/lang/String;
    return-object v0
.end method

.method public getOrg()Ljava/lang/String;
  .registers 2
  .line 180
    iget-object v0, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->org:Ljava/lang/String;
    return-object v0
.end method

.method public getPhoneNumbers()[Ljava/lang/String;
  .registers 2
  .line 132
    iget-object v0, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->phoneNumbers:[Ljava/lang/String;
    return-object v0
.end method

.method public getPhoneTypes()[Ljava/lang/String;
  .registers 2
  .line 140
    iget-object v0, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->phoneTypes:[Ljava/lang/String;
    return-object v0
.end method

.method public getPronunciation()Ljava/lang/String;
  .registers 2
  .line 128
    iget-object v0, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->pronunciation:Ljava/lang/String;
    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
  .registers 2
  .line 176
    iget-object v0, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->title:Ljava/lang/String;
    return-object v0
.end method

.method public getURLs()[Ljava/lang/String;
  .registers 2
  .line 184
    iget-object v0, p0, Lcom/google/zxing/client/result/AddressBookParsedResult;->urls:[Ljava/lang/String;
    return-object v0
.end method
