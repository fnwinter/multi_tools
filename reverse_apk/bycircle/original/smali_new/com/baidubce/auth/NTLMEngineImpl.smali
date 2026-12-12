.class public final Lcom/baidubce/auth/NTLMEngineImpl;
.super Ljava/lang/Object;
.source "NTLMEngineImpl.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;,
    Lcom/baidubce/auth/NTLMEngineImpl$MD4;,
    Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;,
    Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;,
    Lcom/baidubce/auth/NTLMEngineImpl$Type1Message;,
    Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;,
    Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;,
    Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
  }
.end annotation

.field private final static DEFAULT_CHARSET:Ljava/nio/charset/Charset;

.field protected final static FLAG_DOMAIN_PRESENT:I = 4096

.field protected final static FLAG_REQUEST_128BIT_KEY_EXCH:I = 536870912

.field protected final static FLAG_REQUEST_56BIT_ENCRYPTION:I = 0x80000000

.field protected final static FLAG_REQUEST_ALWAYS_SIGN:I = 32768

.field protected final static FLAG_REQUEST_EXPLICIT_KEY_EXCH:I = 1073741824

.field protected final static FLAG_REQUEST_LAN_MANAGER_KEY:I = 128

.field protected final static FLAG_REQUEST_NTLM2_SESSION:I = 524288

.field protected final static FLAG_REQUEST_NTLMv1:I = 512

.field protected final static FLAG_REQUEST_SEAL:I = 32

.field protected final static FLAG_REQUEST_SIGN:I = 16

.field protected final static FLAG_REQUEST_TARGET:I = 4

.field protected final static FLAG_REQUEST_UNICODE_ENCODING:I = 1

.field protected final static FLAG_REQUEST_VERSION:I = 33554432

.field protected final static FLAG_TARGETINFO_PRESENT:I = 8388608

.field protected final static FLAG_WORKSTATION_PRESENT:I = 8192

.field private final static RND_GEN:Ljava/security/SecureRandom;

.field private final static SIGNATURE:[B

.field private final static TYPE_1_MESSAGE:Ljava/lang/String;

.field private final static UNICODE_LITTLE_UNMARKED:Ljava/nio/charset/Charset;

.method static constructor <clinit>()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 4
  .line 78
    const-string v0, "UnicodeLittleUnmarked"
    invoke-static { v0 }, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;
    move-result-object v0
    sput-object v0, Lcom/baidubce/auth/NTLMEngineImpl;->UNICODE_LITTLE_UNMARKED:Ljava/nio/charset/Charset;
  .line 82
    const-string v0, "US-ASCII"
    invoke-static { v0 }, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;
    move-result-object v0
    sput-object v0, Lcom/baidubce/auth/NTLMEngineImpl;->DEFAULT_CHARSET:Ljava/nio/charset/Charset;
  :L0
  .line 120
    const-string v0, "SHA1PRNG"
    invoke-static { v0 }, Ljava/security/SecureRandom;->getInstance(Ljava/lang/String;)Ljava/security/SecureRandom;
    move-result-object v0
  :L1
    goto :L3
  :L2
    const/4 v0, 0
  :L3
  .line 124
    sput-object v0, Lcom/baidubce/auth/NTLMEngineImpl;->RND_GEN:Ljava/security/SecureRandom;
  .line 133
    const-string v0, "NTLMSSP"
    sget-object v1, Lcom/baidubce/auth/NTLMEngineImpl;->DEFAULT_CHARSET:Ljava/nio/charset/Charset;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object v0
  .line 134
    array-length v1, v0
    add-int/lit8 v1, v1, 1
    new-array v1, v1, [B
    sput-object v1, Lcom/baidubce/auth/NTLMEngineImpl;->SIGNATURE:[B
  .line 135
    array-length v2, v0
    const/4 v3, 0
    invoke-static { v0, v3, v1, v3, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 136
    array-length v0, v0
    aput-byte v3, v1, v0
  .line 139
    new-instance v0, Lcom/baidubce/auth/NTLMEngineImpl$Type1Message;
    invoke-direct { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type1Message;-><init>()V
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type1Message;->getResponse()Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/baidubce/auth/NTLMEngineImpl;->TYPE_1_MESSAGE:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 63
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static F(III)I
  .registers 3
    and-int/2addr p1, p0
    not-int p0, p0
    and-int/2addr p0, p2
    or-int/2addr p0, p1
    return p0
.end method

.method static G(III)I
  .registers 4
    or-int v0, p1, p2
    and-int/2addr p0, v0
    and-int/2addr p1, p2
    or-int/2addr p0, p1
    return p0
.end method

.method static H(III)I
  .registers 3
    xor-int/2addr p0, p1
    xor-int/2addr p0, p2
    return p0
.end method

.method static RC4([B[B)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 5
  .line 623
    const-string v0, "RC4"
  :L0
    invoke-static { v0 }, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;
    move-result-object v1
  .line 624
    new-instance v2, Ljavax/crypto/spec/SecretKeySpec;
    invoke-direct { v2, p1, v0 }, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V
    const/4 p1, 1
    invoke-virtual { v1, p1, v2 }, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V
  .line 625
    invoke-virtual { v1, p0 }, Ljavax/crypto/Cipher;->doFinal([B)[B
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception p0
  .line 627
    new-instance p1, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    invoke-virtual { p0 }, Ljava/lang/Exception;->getMessage()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0, p0 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p1
.end method

.method static synthetic access$000()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 1
  .line 63
    invoke-static { }, Lcom/baidubce/auth/NTLMEngineImpl;->makeRandomChallenge()[B
    move-result-object v0
    return-object v0
.end method

.method static synthetic access$100()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 1
  .line 63
    invoke-static { }, Lcom/baidubce/auth/NTLMEngineImpl;->makeSecondaryKey()[B
    move-result-object v0
    return-object v0
.end method

.method static synthetic access$1000()Ljava/nio/charset/Charset;
  .registers 1
  .line 63
    sget-object v0, Lcom/baidubce/auth/NTLMEngineImpl;->DEFAULT_CHARSET:Ljava/nio/charset/Charset;
    return-object v0
.end method

.method static synthetic access$1100()[B
  .registers 1
  .line 63
    sget-object v0, Lcom/baidubce/auth/NTLMEngineImpl;->SIGNATURE:[B
    return-object v0
.end method

.method static synthetic access$1200([BI)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 2
  .line 63
    invoke-static { p0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl;->readUShort([BI)I
    move-result p0
    return p0
.end method

.method static synthetic access$1300([BI)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 2
  .line 63
    invoke-static { p0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl;->readULong([BI)I
    move-result p0
    return p0
.end method

.method static synthetic access$1400([BI)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 2
  .line 63
    invoke-static { p0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl;->readSecurityBuffer([BI)[B
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$1500()Ljava/nio/charset/Charset;
  .registers 1
  .line 63
    sget-object v0, Lcom/baidubce/auth/NTLMEngineImpl;->UNICODE_LITTLE_UNMARKED:Ljava/nio/charset/Charset;
    return-object v0
.end method

.method static synthetic access$1600(Ljava/lang/String;)Ljava/lang/String;
  .registers 1
  .line 63
    invoke-static { p0 }, Lcom/baidubce/auth/NTLMEngineImpl;->convertHost(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$1700(Ljava/lang/String;)Ljava/lang/String;
  .registers 1
  .line 63
    invoke-static { p0 }, Lcom/baidubce/auth/NTLMEngineImpl;->convertDomain(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$200(Ljava/lang/String;)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 1
  .line 63
    invoke-static { p0 }, Lcom/baidubce/auth/NTLMEngineImpl;->lmHash(Ljava/lang/String;)[B
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$300([B[B)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 2
  .line 63
    invoke-static { p0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl;->lmResponse([B[B)[B
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$400(Ljava/lang/String;)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 1
  .line 63
    invoke-static { p0 }, Lcom/baidubce/auth/NTLMEngineImpl;->ntlmHash(Ljava/lang/String;)[B
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$500(Ljava/lang/String;Ljava/lang/String;[B)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 3
  .line 63
    invoke-static { p0, p1, p2 }, Lcom/baidubce/auth/NTLMEngineImpl;->lmv2Hash(Ljava/lang/String;Ljava/lang/String;[B)[B
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$600(Ljava/lang/String;Ljava/lang/String;[B)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 3
  .line 63
    invoke-static { p0, p1, p2 }, Lcom/baidubce/auth/NTLMEngineImpl;->ntlmv2Hash(Ljava/lang/String;Ljava/lang/String;[B)[B
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$700([B[B[B)[B
  .registers 3
  .line 63
    invoke-static { p0, p1, p2 }, Lcom/baidubce/auth/NTLMEngineImpl;->createBlob([B[B[B)[B
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$800([B[B[B)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 3
  .line 63
    invoke-static { p0, p1, p2 }, Lcom/baidubce/auth/NTLMEngineImpl;->lmv2Response([B[B[B)[B
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$900([BI)Ljava/security/Key;
  .registers 2
  .line 63
    invoke-static { p0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl;->createDESKey([BI)Ljava/security/Key;
    move-result-object p0
    return-object p0
.end method

.method private static convertDomain(Ljava/lang/String;)Ljava/lang/String;
  .registers 1
  .line 233
    invoke-static { p0 }, Lcom/baidubce/auth/NTLMEngineImpl;->stripDotSuffix(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static convertHost(Ljava/lang/String;)Ljava/lang/String;
  .registers 1
  .line 226
    invoke-static { p0 }, Lcom/baidubce/auth/NTLMEngineImpl;->stripDotSuffix(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static createBlob([B[B[B)[B
  .registers 10
    const/4 v0, 4
  .line 813
    new-array v1, v0, [B
    fill-array-data v1, :L0
  .line 814
    new-array v2, v0, [B
    fill-array-data v2, :L1
  .line 815
    new-array v3, v0, [B
    fill-array-data v3, :L2
  .line 816
    new-array v4, v0, [B
    fill-array-data v4, :L3
  .line 817
    array-length v5, p2
    add-int/lit8 v5, v5, 20
    array-length v6, p1
    add-int/2addr v5, v6
    add-int/2addr v5, v0
    new-array v5, v5, [B
    const/4 v6, 0
  .line 820
    invoke-static { v1, v6, v5, v6, v0 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 822
    invoke-static { v2, v6, v5, v0, v0 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 824
    array-length v1, p2
    const/16 v2, 8
    invoke-static { p2, v6, v5, v2, v1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 825
    array-length p2, p2
    add-int v1, v2, p2
  .line 826
    invoke-static { p0, v6, v5, v1, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    add-int/lit8 p0, p2, 16
  .line 828
    invoke-static { v3, v6, v5, p0, v0 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    add-int/lit8 p2, p2, 20
  .line 830
    array-length p0, p1
    invoke-static { p1, v6, v5, p2, p0 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 831
    array-length p0, p1
    add-int/2addr p2, p0
  .line 832
    invoke-static { v4, v6, v5, p2, v0 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    return-object v5
  :L0
  .array-data 1
    1t
    1t
    0t
    0t
  .end array-data
  :L1
  .array-data 1
    0t
    0t
    0t
    0t
  .end array-data
  :L2
  .array-data 1
    0t
    0t
    0t
    0t
  .end array-data
  :L3
  .array-data 1
    0t
    0t
    0t
    0t
  .end array-data
.end method

.method private static createDESKey([BI)Ljava/security/Key;
  .registers 19
    const/4 v0, 7
  .line 848
    new-array v1, v0, [B
    const/4 v2, 0
    move-object/from16 v3, p0
    move/from16 v4, p1
  .line 849
    invoke-static { v3, v4, v1, v2, v0 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 851
    aget-byte v3, v1, v2
    shl-int/lit8 v4, v3, 7
    const/4 v5, 1
  .line 852
    aget-byte v6, v1, v5
    and-int/lit16 v7, v6, 255
    ushr-int/2addr v7, v5
    or-int/2addr v4, v7
    int-to-byte v4, v4
    const/4 v7, 6
    shl-int/2addr v6, v7
    const/4 v8, 2
  .line 853
    aget-byte v9, v1, v8
    and-int/lit16 v10, v9, 255
    ushr-int/2addr v10, v8
    or-int/2addr v6, v10
    int-to-byte v6, v6
    const/4 v10, 5
    shl-int/2addr v9, v10
    const/4 v11, 3
  .line 854
    aget-byte v12, v1, v11
    and-int/lit16 v13, v12, 255
    ushr-int/2addr v13, v11
    or-int/2addr v9, v13
    int-to-byte v9, v9
    const/4 v13, 4
    shl-int/2addr v12, v13
  .line 855
    aget-byte v14, v1, v13
    and-int/lit16 v15, v14, 255
    ushr-int/2addr v15, v13
    or-int/2addr v12, v15
    int-to-byte v12, v12
    shl-int/2addr v14, v11
  .line 856
    aget-byte v15, v1, v10
    move/from16 v16, v0
    and-int/lit16 v0, v15, 255
    ushr-int/2addr v0, v10
    or-int/2addr v0, v14
    int-to-byte v0, v0
    shl-int/lit8 v14, v15, 2
  .line 857
    aget-byte v1, v1, v7
    and-int/lit16 v15, v1, 255
    ushr-int/2addr v15, v7
    or-int/2addr v14, v15
    int-to-byte v14, v14
    shl-int/2addr v1, v5
    int-to-byte v1, v1
    const/16 v15, 8
  .line 858
    new-array v15, v15, [B
    aput-byte v3, v15, v2
    aput-byte v4, v15, v5
    aput-byte v6, v15, v8
    aput-byte v9, v15, v11
    aput-byte v12, v15, v13
    aput-byte v0, v15, v10
    aput-byte v14, v15, v7
    aput-byte v1, v15, v16
  .line 859
    invoke-static { v15 }, Lcom/baidubce/auth/NTLMEngineImpl;->oddParity([B)V
  .line 860
    new-instance v0, Ljavax/crypto/spec/SecretKeySpec;
    const-string v1, "DES"
    invoke-direct { v0, v15, v1 }, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V
    return-object v0
.end method

.method static getResponseFor(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 14
    if-eqz p0, :L1
  .line 158
    invoke-virtual { p0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    const-string v1, ""
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
  .line 161
    new-instance v0, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;
    invoke-direct { v0, p0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;-><init>(Ljava/lang/String;)V
  .line 162
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->getChallenge()[B
    move-result-object v5
  .line 163
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->getFlags()I
    move-result v6
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->getTarget()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->getTargetInfo()[B
    move-result-object v8
    move-object v1, p1
    move-object v2, p2
    move-object v3, p3
    move-object v4, p4
  .line 162
    invoke-static/range { v1 .. v8 }, Lcom/baidubce/auth/NTLMEngineImpl;->getType3Message(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BILjava/lang/String;[B)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L1
    move-object v3, p3
    move-object v4, p4
  .line 159
    invoke-static { v3, v4 }, Lcom/baidubce/auth/NTLMEngineImpl;->getType1Message(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static getType1Message(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 2
  .line 181
    sget-object p0, Lcom/baidubce/auth/NTLMEngineImpl;->TYPE_1_MESSAGE:Ljava/lang/String;
    return-object p0
.end method

.method static getType3Message(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BILjava/lang/String;[B)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 17
  .line 204
    new-instance v0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;
    move-object v3, p0
    move-object v4, p1
    move-object v2, p2
    move-object v1, p3
    move-object v5, p4
    move v6, p5
    move-object v7, p6
    move-object/from16 v8, p7
    invoke-direct/range { v0 .. v8 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BILjava/lang/String;[B)V
  .line 205
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->getResponse()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static hmacMD5([B[B)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 3
  .line 612
    new-instance v0, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;
    invoke-direct { v0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;-><init>([B)V
  .line 613
    invoke-virtual { v0, p0 }, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->update([B)V
  .line 614
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->getOutput()[B
    move-result-object p0
    return-object p0
.end method

.method private static lmHash(Ljava/lang/String;)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 6
  :L0
  .line 668
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p0, v0 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p0
    sget-object v0, Lcom/baidubce/auth/NTLMEngineImpl;->DEFAULT_CHARSET:Ljava/nio/charset/Charset;
    invoke-virtual { p0, v0 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p0
  .line 669
    array-length v1, p0
    const/16 v2, 14
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(II)I
    move-result v1
  .line 670
    new-array v2, v2, [B
    const/4 v3, 0
  .line 671
    invoke-static { p0, v3, v2, v3, v1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 672
    invoke-static { v2, v3 }, Lcom/baidubce/auth/NTLMEngineImpl;->createDESKey([BI)Ljava/security/Key;
    move-result-object p0
    const/4 v1, 7
  .line 673
    invoke-static { v2, v1 }, Lcom/baidubce/auth/NTLMEngineImpl;->createDESKey([BI)Ljava/security/Key;
    move-result-object v1
  .line 674
    const-string v2, "KGS!@#$%"
    invoke-virtual { v2, v0 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object v0
  .line 675
    const-string v2, "DES/ECB/NoPadding"
    invoke-static { v2 }, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;
    move-result-object v2
    const/4 v4, 1
  .line 676
    invoke-virtual { v2, v4, p0 }, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V
  .line 677
    invoke-virtual { v2, v0 }, Ljavax/crypto/Cipher;->doFinal([B)[B
    move-result-object p0
  .line 678
    invoke-virtual { v2, v4, v1 }, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V
  .line 679
    invoke-virtual { v2, v0 }, Ljavax/crypto/Cipher;->doFinal([B)[B
    move-result-object v0
    const/16 v1, 16
  .line 680
    new-array v1, v1, [B
    const/16 v2, 8
  .line 681
    invoke-static { p0, v3, v1, v3, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 682
    invoke-static { v0, v3, v1, v2, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  :L1
    return-object v1
  :L2
    move-exception p0
  .line 685
    new-instance v0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    invoke-virtual { p0 }, Ljava/lang/Exception;->getMessage()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1, p0 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v0
.end method

.method private static lmResponse([B[B)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 8
    const/16 v0, 21
  :L0
  .line 757
    new-array v0, v0, [B
    const/16 v1, 16
    const/4 v2, 0
  .line 758
    invoke-static { p0, v2, v0, v2, v1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 759
    invoke-static { v0, v2 }, Lcom/baidubce/auth/NTLMEngineImpl;->createDESKey([BI)Ljava/security/Key;
    move-result-object p0
    const/4 v3, 7
  .line 760
    invoke-static { v0, v3 }, Lcom/baidubce/auth/NTLMEngineImpl;->createDESKey([BI)Ljava/security/Key;
    move-result-object v3
    const/16 v4, 14
  .line 761
    invoke-static { v0, v4 }, Lcom/baidubce/auth/NTLMEngineImpl;->createDESKey([BI)Ljava/security/Key;
    move-result-object v0
  .line 762
    const-string v4, "DES/ECB/NoPadding"
    invoke-static { v4 }, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;
    move-result-object v4
    const/4 v5, 1
  .line 763
    invoke-virtual { v4, v5, p0 }, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V
  .line 764
    invoke-virtual { v4, p1 }, Ljavax/crypto/Cipher;->doFinal([B)[B
    move-result-object p0
  .line 765
    invoke-virtual { v4, v5, v3 }, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V
  .line 766
    invoke-virtual { v4, p1 }, Ljavax/crypto/Cipher;->doFinal([B)[B
    move-result-object v3
  .line 767
    invoke-virtual { v4, v5, v0 }, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V
  .line 768
    invoke-virtual { v4, p1 }, Ljavax/crypto/Cipher;->doFinal([B)[B
    move-result-object p1
    const/16 v0, 24
  .line 769
    new-array v0, v0, [B
    const/16 v4, 8
  .line 770
    invoke-static { p0, v2, v0, v2, v4 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 771
    invoke-static { v3, v2, v0, v4, v4 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 772
    invoke-static { p1, v2, v0, v1, v4 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  :L1
    return-object v0
  :L2
    move-exception p0
  .line 775
    new-instance p1, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    invoke-virtual { p0 }, Ljava/lang/Exception;->getMessage()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0, p0 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p1
.end method

.method private static lmv2Hash(Ljava/lang/String;Ljava/lang/String;[B)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 5
  .line 715
    sget-object v0, Lcom/baidubce/auth/NTLMEngineImpl;->UNICODE_LITTLE_UNMARKED:Ljava/nio/charset/Charset;
    if-eqz v0, :L1
  .line 718
    new-instance v1, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;
    invoke-direct { v1, p2 }, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;-><init>([B)V
  .line 720
    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p1, p2 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p1
    invoke-virtual { v1, p1 }, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->update([B)V
    if-eqz p0, :L0
  .line 722
    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p0, p1 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0, v0 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p0
    invoke-virtual { v1, p0 }, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->update([B)V
  :L0
  .line 724
    invoke-virtual { v1 }, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->getOutput()[B
    move-result-object p0
    return-object p0
  :L1
  .line 716
    new-instance p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    const-string p1, "Unicode not supported"
    invoke-direct { p0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method private static lmv2Response([B[B[B)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 5
  .line 792
    new-instance v0, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;
    invoke-direct { v0, p0 }, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;-><init>([B)V
  .line 793
    invoke-virtual { v0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->update([B)V
  .line 794
    invoke-virtual { v0, p2 }, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->update([B)V
  .line 795
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->getOutput()[B
    move-result-object p0
  .line 796
    array-length p1, p0
    array-length v0, p2
    add-int/2addr p1, v0
    new-array p1, p1, [B
  .line 797
    array-length v0, p0
    const/4 v1, 0
    invoke-static { p0, v1, p1, v1, v0 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 798
    array-length p0, p0
    array-length v0, p2
    invoke-static { p2, v1, p1, p0, v0 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    return-object p1
.end method

.method private static makeRandomChallenge()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L1
  .registers 2
  .line 267
    sget-object v0, Lcom/baidubce/auth/NTLMEngineImpl;->RND_GEN:Ljava/security/SecureRandom;
    if-eqz v0, :L3
    const/16 v1, 8
  .line 270
    new-array v1, v1, [B
  .line 271
    monitor-enter v0
  :L0
  .line 272
    invoke-virtual { v0, v1 }, Ljava/security/SecureRandom;->nextBytes([B)V
  .line 273
    monitor-exit v0
    return-object v1
  :L1
    move-exception v1
    monitor-exit v0
  :L2
    throw v1
  :L3
  .line 268
    new-instance v0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    const-string v1, "Random generator not available"
    invoke-direct { v0, v1 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private static makeSecondaryKey()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L1
  .registers 2
  .line 281
    sget-object v0, Lcom/baidubce/auth/NTLMEngineImpl;->RND_GEN:Ljava/security/SecureRandom;
    if-eqz v0, :L3
    const/16 v1, 16
  .line 284
    new-array v1, v1, [B
  .line 285
    monitor-enter v0
  :L0
  .line 286
    invoke-virtual { v0, v1 }, Ljava/security/SecureRandom;->nextBytes([B)V
  .line 287
    monitor-exit v0
    return-object v1
  :L1
    move-exception v1
    monitor-exit v0
  :L2
    throw v1
  :L3
  .line 282
    new-instance v0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    const-string v1, "Random generator not available"
    invoke-direct { v0, v1 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method static ntlm2SessionResponse([B[B[B)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 5
  :L0
  .line 642
    const-string v0, "MD5"
    invoke-static { v0 }, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    move-result-object v0
  .line 643
    invoke-virtual { v0, p1 }, Ljava/security/MessageDigest;->update([B)V
  .line 644
    invoke-virtual { v0, p2 }, Ljava/security/MessageDigest;->update([B)V
  .line 645
    invoke-virtual { v0 }, Ljava/security/MessageDigest;->digest()[B
    move-result-object p1
    const/16 p2, 8
  .line 647
    new-array v0, p2, [B
    const/4 v1, 0
  .line 648
    invoke-static { p1, v1, v0, v1, p2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 649
    invoke-static { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl;->lmResponse([B[B)[B
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception p0
  .line 651
    instance-of p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    if-eqz p1, :L3
  .line 652
    check-cast p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    throw p0
  :L3
  .line 654
    new-instance p1, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    invoke-virtual { p0 }, Ljava/lang/Exception;->getMessage()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2, p0 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p1
.end method

.method private static ntlmHash(Ljava/lang/String;)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 2
  .line 698
    sget-object v0, Lcom/baidubce/auth/NTLMEngineImpl;->UNICODE_LITTLE_UNMARKED:Ljava/nio/charset/Charset;
    if-eqz v0, :L0
  .line 701
    invoke-virtual { p0, v0 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p0
  .line 702
    new-instance v0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;
    invoke-direct { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$MD4;-><init>()V
  .line 703
    invoke-virtual { v0, p0 }, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->update([B)V
  .line 704
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->getOutput()[B
    move-result-object p0
    return-object p0
  :L0
  .line 699
    new-instance p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    const-string v0, "Unicode not supported"
    invoke-direct { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method private static ntlmv2Hash(Ljava/lang/String;Ljava/lang/String;[B)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 5
  .line 735
    sget-object v0, Lcom/baidubce/auth/NTLMEngineImpl;->UNICODE_LITTLE_UNMARKED:Ljava/nio/charset/Charset;
    if-eqz v0, :L1
  .line 738
    new-instance v1, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;
    invoke-direct { v1, p2 }, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;-><init>([B)V
  .line 740
    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p1, p2 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p1
    invoke-virtual { v1, p1 }, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->update([B)V
    if-eqz p0, :L0
  .line 742
    invoke-virtual { p0, v0 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p0
    invoke-virtual { v1, p0 }, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->update([B)V
  :L0
  .line 744
    invoke-virtual { v1 }, Lcom/baidubce/auth/NTLMEngineImpl$HMACMD5;->getOutput()[B
    move-result-object p0
    return-object p0
  :L1
  .line 736
    new-instance p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    const-string p1, "Unicode not supported"
    invoke-direct { p0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method private static oddParity([B)V
  .registers 5
    const/4 v0, 0
  :L0
  .line 869
    array-length v1, p0
    if-ge v0, v1, :L3
  .line 870
    aget-byte v1, p0, v0
    ushr-int/lit8 v2, v1, 7
    ushr-int/lit8 v3, v1, 6
    xor-int/2addr v2, v3
    ushr-int/lit8 v3, v1, 5
    xor-int/2addr v2, v3
    ushr-int/lit8 v3, v1, 4
    xor-int/2addr v2, v3
    ushr-int/lit8 v3, v1, 3
    xor-int/2addr v2, v3
    ushr-int/lit8 v3, v1, 2
    xor-int/2addr v2, v3
    ushr-int/lit8 v3, v1, 1
    xor-int/2addr v2, v3
    and-int/lit8 v2, v2, 1
    if-nez v2, :L1
    or-int/lit8 v1, v1, 1
    int-to-byte v1, v1
  .line 874
    aput-byte v1, p0, v0
    goto :L2
  :L1
    and-int/lit8 v1, v1, -2
    int-to-byte v1, v1
  .line 876
    aput-byte v1, p0, v0
  :L2
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
    return-void
.end method

.method private static readSecurityBuffer([BI)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 5
  .line 252
    invoke-static { p0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl;->readUShort([BI)I
    move-result v0
    add-int/lit8 p1, p1, 4
  .line 253
    invoke-static { p0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl;->readULong([BI)I
    move-result p1
  .line 254
    array-length v1, p0
    add-int v2, p1, v0
    if-lt v1, v2, :L0
  .line 258
    new-array v1, v0, [B
    const/4 v2, 0
  .line 259
    invoke-static { p0, p1, v1, v2, v0 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    return-object v1
  :L0
  .line 255
    new-instance p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    const-string p1, "NTLM authentication - buffer too small for data item"
    invoke-direct { p0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method private static readULong([BI)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 4
  .line 237
    array-length v0, p0
    add-int/lit8 v1, p1, 4
    if-lt v0, v1, :L0
  .line 240
    aget-byte v0, p0, p1
    and-int/lit16 v0, v0, 255
    add-int/lit8 v1, p1, 1
    aget-byte v1, p0, v1
    and-int/lit16 v1, v1, 255
    shl-int/lit8 v1, v1, 8
    or-int/2addr v0, v1
    add-int/lit8 v1, p1, 2
    aget-byte v1, p0, v1
    and-int/lit16 v1, v1, 255
    shl-int/lit8 v1, v1, 16
    or-int/2addr v0, v1
    add-int/lit8 p1, p1, 3
    aget-byte p0, p0, p1
    and-int/lit16 p0, p0, 255
    shl-int/lit8 p0, p0, 24
    or-int/2addr p0, v0
    return p0
  :L0
  .line 238
    new-instance p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    const-string p1, "NTLM authentication - buffer too small for DWORD"
    invoke-direct { p0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method private static readUShort([BI)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 4
  .line 245
    array-length v0, p0
    add-int/lit8 v1, p1, 2
    if-lt v0, v1, :L0
  .line 248
    aget-byte v0, p0, p1
    and-int/lit16 v0, v0, 255
    add-int/lit8 p1, p1, 1
    aget-byte p0, p0, p1
    and-int/lit16 p0, p0, 255
    shl-int/lit8 p0, p0, 8
    or-int/2addr p0, v0
    return p0
  :L0
  .line 246
    new-instance p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    const-string p1, "NTLM authentication - buffer too small for WORD"
    invoke-direct { p0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method static rotintlft(II)I
  .registers 3
    shl-int v0, p0, p1
    rsub-int/lit8 p1, p1, 32
    ushr-int/2addr p0, p1
    or-int/2addr p0, v0
    return p0
.end method

.method private static stripDotSuffix(Ljava/lang/String;)Ljava/lang/String;
  .registers 3
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 215
    const-string v0, "."
    invoke-virtual { p0, v0 }, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v0
    const/4 v1, -1
    if-eq v0, v1, :L1
    const/4 v1, 0
  .line 217
    invoke-virtual { p0, v1, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
  :L1
    return-object p0
.end method

.method static writeULong([BII)V
  .registers 5
    and-int/lit16 v0, p1, 255
    int-to-byte v0, v0
  .line 1483
    aput-byte v0, p0, p2
    add-int/lit8 v0, p2, 1
    shr-int/lit8 v1, p1, 8
    and-int/lit16 v1, v1, 255
    int-to-byte v1, v1
  .line 1484
    aput-byte v1, p0, v0
    add-int/lit8 v0, p2, 2
    shr-int/lit8 v1, p1, 16
    and-int/lit16 v1, v1, 255
    int-to-byte v1, v1
  .line 1485
    aput-byte v1, p0, v0
    add-int/lit8 p2, p2, 3
    shr-int/lit8 p1, p1, 24
    and-int/lit16 p1, p1, 255
    int-to-byte p1, p1
  .line 1486
    aput-byte p1, p0, p2
    return-void
.end method

.method public generateType1Msg(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 3
  .line 1749
    invoke-static { p2, p1 }, Lcom/baidubce/auth/NTLMEngineImpl;->getType1Message(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public generateType3Msg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 15
  .line 1758
    new-instance v0, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;
    invoke-direct { v0, p5 }, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;-><init>(Ljava/lang/String;)V
  .line 1764
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->getChallenge()[B
    move-result-object v5
  .line 1765
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->getFlags()I
    move-result v6
  .line 1766
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->getTarget()Ljava/lang/String;
    move-result-object v7
  .line 1767
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->getTargetInfo()[B
    move-result-object v8
    move-object v1, p1
    move-object v2, p2
    move-object v4, p3
    move-object v3, p4
  .line 1759
    invoke-static/range { v1 .. v8 }, Lcom/baidubce/auth/NTLMEngineImpl;->getType3Message(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BILjava/lang/String;[B)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method
