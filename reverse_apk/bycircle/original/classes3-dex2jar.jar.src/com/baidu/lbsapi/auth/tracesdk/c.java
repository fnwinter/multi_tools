package com.baidu.lbsapi.auth.tracesdk;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.Signature;
import android.content.pm.SigningInfo;
import android.os.Build;
import java.io.ByteArrayInputStream;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.cert.CertificateEncodingException;
import java.security.cert.CertificateException;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.util.Locale;

class c {
  static String a() {
    return Locale.getDefault().getLanguage();
  }
  
  protected static String a(Context paramContext) {
    String str2 = paramContext.getPackageName();
    String str1 = a(paramContext, str2);
    return str1 + ";" + str2;
  }
  
  private static String a(Context paramContext, String paramString) {
    StringBuilder stringBuilder;
    String str2;
    byte b = 0;
    try {
      String str4;
      PackageInfo packageInfo;
      if (Build.VERSION.SDK_INT >= 28) {
        SigningInfo signingInfo = (paramContext.getPackageManager().getPackageInfo(paramString, 134217728)).signingInfo;
        if (signingInfo == null) {
          packageInfo = paramContext.getPackageManager().getPackageInfo(paramString, 64);
        } else {
          Signature[] arrayOfSignature1;
          if (signingInfo.hasMultipleSigners()) {
            arrayOfSignature1 = (packageInfo.getPackageManager().getPackageInfo(paramString, 134217728)).signingInfo.getApkContentsSigners();
          } else {
            arrayOfSignature1 = (arrayOfSignature1.getPackageManager().getPackageInfo(paramString, 134217728)).signingInfo.getSigningCertificateHistory();
          } 
          certificateFactory = CertificateFactory.getInstance("X.509");
          ByteArrayInputStream byteArrayInputStream1 = new ByteArrayInputStream();
          this(arrayOfSignature1[0].toByteArray());
          str4 = a((X509Certificate)certificateFactory.generateCertificate(byteArrayInputStream1));
        } 
      } else {
        packageInfo = str4.getPackageManager().getPackageInfo((String)certificateFactory, 64);
      } 
      Signature[] arrayOfSignature = packageInfo.signatures;
      CertificateFactory certificateFactory = CertificateFactory.getInstance("X.509");
      ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream();
      this(arrayOfSignature[0].toByteArray());
      String str3 = a((X509Certificate)certificateFactory.generateCertificate(byteArrayInputStream));
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      stringBuilder = new StringBuilder("getFingerPrint：");
      str2 = nameNotFoundException.toString();
    } catch (CertificateException certificateException) {
      stringBuilder = new StringBuilder("getFingerPrint：");
      str2 = certificateException.toString();
    } 
    a.a(stringBuilder.append(str2).toString());
    String str1 = "";
    StringBuffer stringBuffer = new StringBuffer();
    if (str1 != null)
      while (b < str1.length()) {
        stringBuffer.append(str1.charAt(b));
        if (b > 0 && b % 2 == 1 && b < str1.length() - 1)
          stringBuffer.append(":"); 
        b++;
      }  
    return stringBuffer.toString();
  }
  
  static String a(X509Certificate paramX509Certificate) {
    try {
      return a.a(a(paramX509Certificate.getEncoded()));
    } catch (CertificateEncodingException certificateEncodingException) {
      a.a("getFingerprintAs：" + certificateEncodingException.toString());
      return null;
    } 
  }
  
  static byte[] a(byte[] paramArrayOfbyte) {
    try {
      return MessageDigest.getInstance("SHA1").digest(paramArrayOfbyte);
    } catch (NoSuchAlgorithmException noSuchAlgorithmException) {
      a.a("generateSHA1：" + noSuchAlgorithmException.toString());
      return null;
    } 
  }
  
  protected static String[] b(Context paramContext) {
    String str = paramContext.getPackageName();
    String[] arrayOfString = b(paramContext, str);
    if (arrayOfString != null && arrayOfString.length > 0) {
      int i = arrayOfString.length;
      String[] arrayOfString1 = new String[i];
      byte b = 0;
      while (true) {
        String[] arrayOfString2 = arrayOfString1;
        if (b < i) {
          arrayOfString1[b] = arrayOfString[b] + ";" + str;
          if (a.a)
            a.a("mcode" + arrayOfString1[b]); 
          b++;
          continue;
        } 
        break;
      } 
    } else {
      paramContext = null;
    } 
    return (String[])paramContext;
  }
  
  private static String[] b(Context paramContext, String paramString) {
    // Byte code:
    //   0: aconst_null
    //   1: astore #5
    //   3: getstatic android/os/Build$VERSION.SDK_INT : I
    //   6: bipush #28
    //   8: if_icmplt -> 101
    //   11: aload_0
    //   12: invokevirtual getPackageManager : ()Landroid/content/pm/PackageManager;
    //   15: aload_1
    //   16: ldc 134217728
    //   18: invokevirtual getPackageInfo : (Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    //   21: getfield signingInfo : Landroid/content/pm/SigningInfo;
    //   24: astore #4
    //   26: aload #4
    //   28: ifnonnull -> 51
    //   31: aload_0
    //   32: invokevirtual getPackageManager : ()Landroid/content/pm/PackageManager;
    //   35: aload_1
    //   36: bipush #64
    //   38: invokevirtual getPackageInfo : (Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    //   41: astore_0
    //   42: aload_0
    //   43: getfield signatures : [Landroid/content/pm/Signature;
    //   46: astore #4
    //   48: goto -> 115
    //   51: aload #4
    //   53: invokevirtual hasMultipleSigners : ()Z
    //   56: ifeq -> 80
    //   59: aload_0
    //   60: invokevirtual getPackageManager : ()Landroid/content/pm/PackageManager;
    //   63: aload_1
    //   64: ldc 134217728
    //   66: invokevirtual getPackageInfo : (Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    //   69: getfield signingInfo : Landroid/content/pm/SigningInfo;
    //   72: invokevirtual getApkContentsSigners : ()[Landroid/content/pm/Signature;
    //   75: astore #4
    //   77: goto -> 115
    //   80: aload_0
    //   81: invokevirtual getPackageManager : ()Landroid/content/pm/PackageManager;
    //   84: aload_1
    //   85: ldc 134217728
    //   87: invokevirtual getPackageInfo : (Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    //   90: getfield signingInfo : Landroid/content/pm/SigningInfo;
    //   93: invokevirtual getSigningCertificateHistory : ()[Landroid/content/pm/Signature;
    //   96: astore #4
    //   98: goto -> 115
    //   101: aload_0
    //   102: invokevirtual getPackageManager : ()Landroid/content/pm/PackageManager;
    //   105: aload_1
    //   106: bipush #64
    //   108: invokevirtual getPackageInfo : (Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    //   111: astore_0
    //   112: goto -> 42
    //   115: aload #4
    //   117: ifnull -> 195
    //   120: aload #4
    //   122: arraylength
    //   123: ifle -> 195
    //   126: aload #4
    //   128: arraylength
    //   129: anewarray java/lang/String
    //   132: astore_0
    //   133: iconst_0
    //   134: istore_2
    //   135: aload_0
    //   136: astore_1
    //   137: iload_2
    //   138: aload #4
    //   140: arraylength
    //   141: if_icmpge -> 255
    //   144: ldc 'X.509'
    //   146: invokestatic getInstance : (Ljava/lang/String;)Ljava/security/cert/CertificateFactory;
    //   149: astore #6
    //   151: new java/io/ByteArrayInputStream
    //   154: astore_1
    //   155: aload_1
    //   156: aload #4
    //   158: iload_2
    //   159: aaload
    //   160: invokevirtual toByteArray : ()[B
    //   163: invokespecial <init> : ([B)V
    //   166: aload_0
    //   167: iload_2
    //   168: aload #6
    //   170: aload_1
    //   171: invokevirtual generateCertificate : (Ljava/io/InputStream;)Ljava/security/cert/Certificate;
    //   174: checkcast java/security/cert/X509Certificate
    //   177: invokestatic a : (Ljava/security/cert/X509Certificate;)Ljava/lang/String;
    //   180: aastore
    //   181: iinc #2, 1
    //   184: goto -> 135
    //   187: astore_1
    //   188: goto -> 203
    //   191: astore_1
    //   192: goto -> 225
    //   195: aconst_null
    //   196: astore_1
    //   197: goto -> 255
    //   200: astore_1
    //   201: aconst_null
    //   202: astore_0
    //   203: new java/lang/StringBuilder
    //   206: dup
    //   207: ldc 'getFingerPrint：'
    //   209: invokespecial <init> : (Ljava/lang/String;)V
    //   212: astore #4
    //   214: aload_1
    //   215: invokevirtual toString : ()Ljava/lang/String;
    //   218: astore_1
    //   219: goto -> 241
    //   222: astore_1
    //   223: aconst_null
    //   224: astore_0
    //   225: new java/lang/StringBuilder
    //   228: dup
    //   229: ldc 'getFingerPrint：'
    //   231: invokespecial <init> : (Ljava/lang/String;)V
    //   234: astore #4
    //   236: aload_1
    //   237: invokevirtual toString : ()Ljava/lang/String;
    //   240: astore_1
    //   241: aload #4
    //   243: aload_1
    //   244: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   247: invokevirtual toString : ()Ljava/lang/String;
    //   250: invokestatic a : (Ljava/lang/String;)V
    //   253: aload_0
    //   254: astore_1
    //   255: aload #5
    //   257: astore_0
    //   258: aload_1
    //   259: ifnull -> 370
    //   262: aload #5
    //   264: astore_0
    //   265: aload_1
    //   266: arraylength
    //   267: ifle -> 370
    //   270: aload_1
    //   271: arraylength
    //   272: anewarray java/lang/String
    //   275: astore #4
    //   277: iconst_0
    //   278: istore_2
    //   279: aload #4
    //   281: astore_0
    //   282: iload_2
    //   283: aload_1
    //   284: arraylength
    //   285: if_icmpge -> 370
    //   288: new java/lang/StringBuffer
    //   291: dup
    //   292: invokespecial <init> : ()V
    //   295: astore_0
    //   296: iconst_0
    //   297: istore_3
    //   298: iload_3
    //   299: aload_1
    //   300: iload_2
    //   301: aaload
    //   302: invokevirtual length : ()I
    //   305: if_icmpge -> 356
    //   308: aload_0
    //   309: aload_1
    //   310: iload_2
    //   311: aaload
    //   312: iload_3
    //   313: invokevirtual charAt : (I)C
    //   316: invokevirtual append : (C)Ljava/lang/StringBuffer;
    //   319: pop
    //   320: iload_3
    //   321: ifle -> 350
    //   324: iload_3
    //   325: iconst_2
    //   326: irem
    //   327: iconst_1
    //   328: if_icmpne -> 350
    //   331: iload_3
    //   332: aload_1
    //   333: iload_2
    //   334: aaload
    //   335: invokevirtual length : ()I
    //   338: iconst_1
    //   339: isub
    //   340: if_icmpge -> 350
    //   343: aload_0
    //   344: ldc ':'
    //   346: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   349: pop
    //   350: iinc #3, 1
    //   353: goto -> 298
    //   356: aload #4
    //   358: iload_2
    //   359: aload_0
    //   360: invokevirtual toString : ()Ljava/lang/String;
    //   363: aastore
    //   364: iinc #2, 1
    //   367: goto -> 279
    //   370: aload_0
    //   371: areturn
    // Exception table:
    //   from	to	target	type
    //   3	26	222	android/content/pm/PackageManager$NameNotFoundException
    //   3	26	200	java/security/cert/CertificateException
    //   31	42	222	android/content/pm/PackageManager$NameNotFoundException
    //   31	42	200	java/security/cert/CertificateException
    //   42	48	222	android/content/pm/PackageManager$NameNotFoundException
    //   42	48	200	java/security/cert/CertificateException
    //   51	77	222	android/content/pm/PackageManager$NameNotFoundException
    //   51	77	200	java/security/cert/CertificateException
    //   80	98	222	android/content/pm/PackageManager$NameNotFoundException
    //   80	98	200	java/security/cert/CertificateException
    //   101	112	222	android/content/pm/PackageManager$NameNotFoundException
    //   101	112	200	java/security/cert/CertificateException
    //   120	133	222	android/content/pm/PackageManager$NameNotFoundException
    //   120	133	200	java/security/cert/CertificateException
    //   137	181	191	android/content/pm/PackageManager$NameNotFoundException
    //   137	181	187	java/security/cert/CertificateException
  }
  
  static class a {
    public static String a(byte[] param1ArrayOfbyte) {
      char[] arrayOfChar = new char[16];
      arrayOfChar[0] = '0';
      arrayOfChar[1] = '1';
      arrayOfChar[2] = '2';
      arrayOfChar[3] = '3';
      arrayOfChar[4] = '4';
      arrayOfChar[5] = '5';
      arrayOfChar[6] = '6';
      arrayOfChar[7] = '7';
      arrayOfChar[8] = '8';
      arrayOfChar[9] = '9';
      arrayOfChar[10] = 'A';
      arrayOfChar[11] = 'B';
      arrayOfChar[12] = 'C';
      arrayOfChar[13] = 'D';
      arrayOfChar[14] = 'E';
      arrayOfChar[15] = 'F';
      StringBuilder stringBuilder = new StringBuilder(param1ArrayOfbyte.length << 1);
      for (byte b = 0; b < param1ArrayOfbyte.length; b++) {
        stringBuilder.append(arrayOfChar[(param1ArrayOfbyte[b] & 0xF0) >> 4]);
        stringBuilder.append(arrayOfChar[param1ArrayOfbyte[b] & 0xF]);
      } 
      return stringBuilder.toString();
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\lbsapi\auth\tracesdk\c.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */