.class Lcom/baidu/lbsapi/auth/tracesdk/c;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/lbsapi/auth/tracesdk/c$a;
  }
.end annotation

.method static a()Ljava/lang/String;
  .registers 1
    invoke-static { }, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/util/Locale;->getLanguage()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method protected static a(Landroid/content/Context;)Ljava/lang/String;
  .registers 3
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0 }, Lcom/baidu/lbsapi/auth/tracesdk/c;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v1, ";"
    invoke-virtual { p0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L0 .. :L6 } :L8
  .catch Ljava/security/cert/CertificateException; { :L0 .. :L6 } :L7
  .registers 7
    const-string v0, "getFingerPrint\uff1a"
    const/4 v1, 0
  :L0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v3, 28
    const/16 v4, 64
    if-lt v2, v3, :L4
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v2
    const/high16 v3, 2048
    invoke-virtual { v2, p1, v3 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object v2
    iget-object v2, v2, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;
    if-nez v2, :L2
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object p0
    invoke-virtual { p0, p1, v4 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object p0
  :L1
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;
    goto :L5
  :L2
    invoke-virtual { v2 }, Landroid/content/pm/SigningInfo;->hasMultipleSigners()Z
    move-result v2
    if-eqz v2, :L3
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object p0
    invoke-virtual { p0, p1, v3 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object p0
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;
    invoke-virtual { p0 }, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;
    move-result-object p0
    goto :L5
  :L3
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object p0
    invoke-virtual { p0, p1, v3 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object p0
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;
    invoke-virtual { p0 }, Landroid/content/pm/SigningInfo;->getSigningCertificateHistory()[Landroid/content/pm/Signature;
    move-result-object p0
    goto :L5
  :L4
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object p0
    invoke-virtual { p0, p1, v4 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object p0
    goto :L1
  :L5
    const-string p1, "X.509"
    invoke-static { p1 }, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;
    move-result-object p1
    new-instance v2, Ljava/io/ByteArrayInputStream;
    aget-object p0, p0, v1
    invoke-virtual { p0 }, Landroid/content/pm/Signature;->toByteArray()[B
    move-result-object p0
    invoke-direct { v2, p0 }, Ljava/io/ByteArrayInputStream;-><init>([B)V
    invoke-virtual { p1, v2 }, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;
    move-result-object p0
    check-cast p0, Ljava/security/cert/X509Certificate;
    invoke-static { p0 }, Lcom/baidu/lbsapi/auth/tracesdk/c;->a(Ljava/security/cert/X509Certificate;)Ljava/lang/String;
    move-result-object p0
  :L6
    goto :L10
  :L7
    move-exception p0
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/security/cert/CertificateException;->toString()Ljava/lang/String;
    move-result-object p0
    goto :L9
  :L8
    move-exception p0
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Landroid/content/pm/PackageManager$NameNotFoundException;->toString()Ljava/lang/String;
    move-result-object p0
  :L9
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    const-string p0, ""
  :L10
    new-instance p1, Ljava/lang/StringBuffer;
    invoke-direct { p1 }, Ljava/lang/StringBuffer;-><init>()V
    if-eqz p0, :L13
  :L11
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    if-ge v1, v0, :L13
    invoke-virtual { p0, v1 }, Ljava/lang/String;->charAt(I)C
    move-result v0
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
    if-lez v1, :L12
    rem-int/lit8 v0, v1, 2
    const/4 v2, 1
    if-ne v0, v2, :L12
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    sub-int/2addr v0, v2
    if-ge v1, v0, :L12
    const-string v0, ":"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L12
    add-int/lit8 v1, v1, 1
    goto :L11
  :L13
    invoke-virtual { p1 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static a(Ljava/security/cert/X509Certificate;)Ljava/lang/String;
  .catch Ljava/security/cert/CertificateEncodingException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
    invoke-virtual { p0 }, Ljava/security/cert/X509Certificate;->getEncoded()[B
    move-result-object p0
    invoke-static { p0 }, Lcom/baidu/lbsapi/auth/tracesdk/c;->a([B)[B
    move-result-object p0
    invoke-static { p0 }, Lcom/baidu/lbsapi/auth/tracesdk/c$a;->a([B)Ljava/lang/String;
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception p0
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "getFingerprintAs\uff1a"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/security/cert/CertificateEncodingException;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    const/4 p0, 0
    return-object p0
.end method

.method static a([B)[B
  .catch Ljava/security/NoSuchAlgorithmException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
    const-string v0, "SHA1"
    invoke-static { v0 }, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    move-result-object v0
    invoke-virtual { v0, p0 }, Ljava/security/MessageDigest;->digest([B)[B
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception p0
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "generateSHA1\uff1a"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/security/NoSuchAlgorithmException;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    const/4 p0, 0
    return-object p0
.end method

.method protected static b(Landroid/content/Context;)[Ljava/lang/String;
  .registers 7
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0 }, Lcom/baidu/lbsapi/auth/tracesdk/c;->b(Landroid/content/Context;Ljava/lang/String;)[Ljava/lang/String;
    move-result-object p0
    if-eqz p0, :L3
    array-length v1, p0
    if-lez v1, :L3
    array-length v1, p0
    new-array v2, v1, [Ljava/lang/String;
    const/4 v3, 0
  :L0
    if-ge v3, v1, :L2
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    aget-object v5, p0, v3
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, ";"
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    aput-object v4, v2, v3
    sget-boolean v4, Lcom/baidu/lbsapi/auth/tracesdk/a;->a:Z
    if-eqz v4, :L1
    new-instance v4, Ljava/lang/StringBuilder;
    const-string v5, "mcode"
    invoke-direct { v4, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    aget-object v5, v2, v3
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-static { v4 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
  :L1
    add-int/lit8 v3, v3, 1
    goto :L0
  :L2
    return-object v2
  :L3
    const/4 p0, 0
    return-object p0
.end method

.method private static b(Landroid/content/Context;Ljava/lang/String;)[Ljava/lang/String;
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L0 .. :L6 } :L14
  .catch Ljava/security/cert/CertificateException; { :L0 .. :L6 } :L12
  .catch Landroid/content/pm/PackageManager$NameNotFoundException; { :L7 .. :L8 } :L10
  .catch Ljava/security/cert/CertificateException; { :L7 .. :L8 } :L9
  .registers 9
    const-string v0, "getFingerPrint\uff1a"
    const/4 v1, 0
    const/4 v2, 0
  :L0
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v4, 28
    const/16 v5, 64
    if-lt v3, v4, :L4
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v3
    const/high16 v4, 2048
    invoke-virtual { v3, p1, v4 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object v3
    iget-object v3, v3, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;
    if-nez v3, :L2
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object p0
    invoke-virtual { p0, p1, v5 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object p0
  :L1
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;
    goto :L5
  :L2
    invoke-virtual { v3 }, Landroid/content/pm/SigningInfo;->hasMultipleSigners()Z
    move-result v3
    if-eqz v3, :L3
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object p0
    invoke-virtual { p0, p1, v4 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object p0
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;
    invoke-virtual { p0 }, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;
    move-result-object p0
    goto :L5
  :L3
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object p0
    invoke-virtual { p0, p1, v4 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object p0
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;
    invoke-virtual { p0 }, Landroid/content/pm/SigningInfo;->getSigningCertificateHistory()[Landroid/content/pm/Signature;
    move-result-object p0
    goto :L5
  :L4
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object p0
    invoke-virtual { p0, p1, v5 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object p0
    goto :L1
  :L5
    if-eqz p0, :L11
    array-length p1, p0
    if-lez p1, :L11
    array-length p1, p0
    new-array p1, p1, [Ljava/lang/String;
  :L6
    move v3, v1
  :L7
    array-length v4, p0
    if-ge v3, v4, :L17
    const-string v4, "X.509"
    invoke-static { v4 }, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;
    move-result-object v4
    new-instance v5, Ljava/io/ByteArrayInputStream;
    aget-object v6, p0, v3
    invoke-virtual { v6 }, Landroid/content/pm/Signature;->toByteArray()[B
    move-result-object v6
    invoke-direct { v5, v6 }, Ljava/io/ByteArrayInputStream;-><init>([B)V
    invoke-virtual { v4, v5 }, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;
    move-result-object v4
    check-cast v4, Ljava/security/cert/X509Certificate;
    invoke-static { v4 }, Lcom/baidu/lbsapi/auth/tracesdk/c;->a(Ljava/security/cert/X509Certificate;)Ljava/lang/String;
    move-result-object v4
    aput-object v4, p1, v3
  :L8
    add-int/lit8 v3, v3, 1
    goto :L7
  :L9
    move-exception p0
    goto :L13
  :L10
    move-exception p0
    goto :L15
  :L11
    move-object p1, v2
    goto :L17
  :L12
    move-exception p0
    move-object p1, v2
  :L13
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/security/cert/CertificateException;->toString()Ljava/lang/String;
    move-result-object p0
    goto :L16
  :L14
    move-exception p0
    move-object p1, v2
  :L15
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Landroid/content/pm/PackageManager$NameNotFoundException;->toString()Ljava/lang/String;
    move-result-object p0
  :L16
    invoke-virtual { v3, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
  :L17
    if-eqz p1, :L22
    array-length p0, p1
    if-lez p0, :L22
    array-length p0, p1
    new-array v2, p0, [Ljava/lang/String;
    move p0, v1
  :L18
    array-length v0, p1
    if-ge p0, v0, :L22
    new-instance v0, Ljava/lang/StringBuffer;
    invoke-direct { v0 }, Ljava/lang/StringBuffer;-><init>()V
    move v3, v1
  :L19
    aget-object v4, p1, p0
    invoke-virtual { v4 }, Ljava/lang/String;->length()I
    move-result v4
    if-ge v3, v4, :L21
    aget-object v4, p1, p0
    invoke-virtual { v4, v3 }, Ljava/lang/String;->charAt(I)C
    move-result v4
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
    if-lez v3, :L20
    rem-int/lit8 v4, v3, 2
    const/4 v5, 1
    if-ne v4, v5, :L20
    aget-object v4, p1, p0
    invoke-virtual { v4 }, Ljava/lang/String;->length()I
    move-result v4
    sub-int/2addr v4, v5
    if-ge v3, v4, :L20
    const-string v4, ":"
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L20
    add-int/lit8 v3, v3, 1
    goto :L19
  :L21
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v0
    aput-object v0, v2, p0
    add-int/lit8 p0, p0, 1
    goto :L18
  :L22
    return-object v2
.end method
