package com.blankj.utilcode.util;

import android.os.Build;
import java.io.File;
import java.security.InvalidKeyException;
import java.security.KeyFactory;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.PrivateKey;
import java.security.PublicKey;
import java.security.spec.PKCS8EncodedKeySpec;
import java.security.spec.X509EncodedKeySpec;
import javax.crypto.Cipher;
import javax.crypto.Mac;
import javax.crypto.SecretKey;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.DESKeySpec;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;

public final class EncryptUtils {
  private EncryptUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static byte[] decrypt3DES(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, String paramString, byte[] paramArrayOfbyte3) {
    return symmetricTemplate(paramArrayOfbyte1, paramArrayOfbyte2, "DESede", paramString, paramArrayOfbyte3, false);
  }
  
  public static byte[] decryptAES(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, String paramString, byte[] paramArrayOfbyte3) {
    return symmetricTemplate(paramArrayOfbyte1, paramArrayOfbyte2, "AES", paramString, paramArrayOfbyte3, false);
  }
  
  public static byte[] decryptBase64AES(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, String paramString, byte[] paramArrayOfbyte3) {
    return decryptAES(UtilsBridge.base64Decode(paramArrayOfbyte1), paramArrayOfbyte2, paramString, paramArrayOfbyte3);
  }
  
  public static byte[] decryptBase64DES(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, String paramString, byte[] paramArrayOfbyte3) {
    return decryptDES(UtilsBridge.base64Decode(paramArrayOfbyte1), paramArrayOfbyte2, paramString, paramArrayOfbyte3);
  }
  
  public static byte[] decryptBase64RSA(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, int paramInt, String paramString) {
    return decryptRSA(UtilsBridge.base64Decode(paramArrayOfbyte1), paramArrayOfbyte2, paramInt, paramString);
  }
  
  public static byte[] decryptBase64_3DES(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, String paramString, byte[] paramArrayOfbyte3) {
    return decrypt3DES(UtilsBridge.base64Decode(paramArrayOfbyte1), paramArrayOfbyte2, paramString, paramArrayOfbyte3);
  }
  
  public static byte[] decryptDES(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, String paramString, byte[] paramArrayOfbyte3) {
    return symmetricTemplate(paramArrayOfbyte1, paramArrayOfbyte2, "DES", paramString, paramArrayOfbyte3, false);
  }
  
  public static byte[] decryptHexString3DES(String paramString1, byte[] paramArrayOfbyte1, String paramString2, byte[] paramArrayOfbyte2) {
    return decrypt3DES(UtilsBridge.hexString2Bytes(paramString1), paramArrayOfbyte1, paramString2, paramArrayOfbyte2);
  }
  
  public static byte[] decryptHexStringAES(String paramString1, byte[] paramArrayOfbyte1, String paramString2, byte[] paramArrayOfbyte2) {
    return decryptAES(UtilsBridge.hexString2Bytes(paramString1), paramArrayOfbyte1, paramString2, paramArrayOfbyte2);
  }
  
  public static byte[] decryptHexStringDES(String paramString1, byte[] paramArrayOfbyte1, String paramString2, byte[] paramArrayOfbyte2) {
    return decryptDES(UtilsBridge.hexString2Bytes(paramString1), paramArrayOfbyte1, paramString2, paramArrayOfbyte2);
  }
  
  public static byte[] decryptHexStringRSA(String paramString1, byte[] paramArrayOfbyte, int paramInt, String paramString2) {
    return decryptRSA(UtilsBridge.hexString2Bytes(paramString1), paramArrayOfbyte, paramInt, paramString2);
  }
  
  public static byte[] decryptRSA(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, int paramInt, String paramString) {
    return rsaTemplate(paramArrayOfbyte1, paramArrayOfbyte2, paramInt, paramString, false);
  }
  
  public static byte[] encrypt3DES(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, String paramString, byte[] paramArrayOfbyte3) {
    return symmetricTemplate(paramArrayOfbyte1, paramArrayOfbyte2, "DESede", paramString, paramArrayOfbyte3, true);
  }
  
  public static byte[] encrypt3DES2Base64(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, String paramString, byte[] paramArrayOfbyte3) {
    return UtilsBridge.base64Encode(encrypt3DES(paramArrayOfbyte1, paramArrayOfbyte2, paramString, paramArrayOfbyte3));
  }
  
  public static String encrypt3DES2HexString(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, String paramString, byte[] paramArrayOfbyte3) {
    return UtilsBridge.bytes2HexString(encrypt3DES(paramArrayOfbyte1, paramArrayOfbyte2, paramString, paramArrayOfbyte3));
  }
  
  public static byte[] encryptAES(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, String paramString, byte[] paramArrayOfbyte3) {
    return symmetricTemplate(paramArrayOfbyte1, paramArrayOfbyte2, "AES", paramString, paramArrayOfbyte3, true);
  }
  
  public static byte[] encryptAES2Base64(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, String paramString, byte[] paramArrayOfbyte3) {
    return UtilsBridge.base64Encode(encryptAES(paramArrayOfbyte1, paramArrayOfbyte2, paramString, paramArrayOfbyte3));
  }
  
  public static String encryptAES2HexString(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, String paramString, byte[] paramArrayOfbyte3) {
    return UtilsBridge.bytes2HexString(encryptAES(paramArrayOfbyte1, paramArrayOfbyte2, paramString, paramArrayOfbyte3));
  }
  
  public static byte[] encryptDES(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, String paramString, byte[] paramArrayOfbyte3) {
    return symmetricTemplate(paramArrayOfbyte1, paramArrayOfbyte2, "DES", paramString, paramArrayOfbyte3, true);
  }
  
  public static byte[] encryptDES2Base64(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, String paramString, byte[] paramArrayOfbyte3) {
    return UtilsBridge.base64Encode(encryptDES(paramArrayOfbyte1, paramArrayOfbyte2, paramString, paramArrayOfbyte3));
  }
  
  public static String encryptDES2HexString(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, String paramString, byte[] paramArrayOfbyte3) {
    return UtilsBridge.bytes2HexString(encryptDES(paramArrayOfbyte1, paramArrayOfbyte2, paramString, paramArrayOfbyte3));
  }
  
  public static byte[] encryptHmacMD5(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) {
    return hmacTemplate(paramArrayOfbyte1, paramArrayOfbyte2, "HmacMD5");
  }
  
  public static String encryptHmacMD5ToString(String paramString1, String paramString2) {
    return (paramString1 == null || paramString1.length() == 0 || paramString2 == null || paramString2.length() == 0) ? "" : encryptHmacMD5ToString(paramString1.getBytes(), paramString2.getBytes());
  }
  
  public static String encryptHmacMD5ToString(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) {
    return UtilsBridge.bytes2HexString(encryptHmacMD5(paramArrayOfbyte1, paramArrayOfbyte2));
  }
  
  public static byte[] encryptHmacSHA1(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) {
    return hmacTemplate(paramArrayOfbyte1, paramArrayOfbyte2, "HmacSHA1");
  }
  
  public static String encryptHmacSHA1ToString(String paramString1, String paramString2) {
    return (paramString1 == null || paramString1.length() == 0 || paramString2 == null || paramString2.length() == 0) ? "" : encryptHmacSHA1ToString(paramString1.getBytes(), paramString2.getBytes());
  }
  
  public static String encryptHmacSHA1ToString(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) {
    return UtilsBridge.bytes2HexString(encryptHmacSHA1(paramArrayOfbyte1, paramArrayOfbyte2));
  }
  
  public static byte[] encryptHmacSHA224(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) {
    return hmacTemplate(paramArrayOfbyte1, paramArrayOfbyte2, "HmacSHA224");
  }
  
  public static String encryptHmacSHA224ToString(String paramString1, String paramString2) {
    return (paramString1 == null || paramString1.length() == 0 || paramString2 == null || paramString2.length() == 0) ? "" : encryptHmacSHA224ToString(paramString1.getBytes(), paramString2.getBytes());
  }
  
  public static String encryptHmacSHA224ToString(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) {
    return UtilsBridge.bytes2HexString(encryptHmacSHA224(paramArrayOfbyte1, paramArrayOfbyte2));
  }
  
  public static byte[] encryptHmacSHA256(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) {
    return hmacTemplate(paramArrayOfbyte1, paramArrayOfbyte2, "HmacSHA256");
  }
  
  public static String encryptHmacSHA256ToString(String paramString1, String paramString2) {
    return (paramString1 == null || paramString1.length() == 0 || paramString2 == null || paramString2.length() == 0) ? "" : encryptHmacSHA256ToString(paramString1.getBytes(), paramString2.getBytes());
  }
  
  public static String encryptHmacSHA256ToString(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) {
    return UtilsBridge.bytes2HexString(encryptHmacSHA256(paramArrayOfbyte1, paramArrayOfbyte2));
  }
  
  public static byte[] encryptHmacSHA384(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) {
    return hmacTemplate(paramArrayOfbyte1, paramArrayOfbyte2, "HmacSHA384");
  }
  
  public static String encryptHmacSHA384ToString(String paramString1, String paramString2) {
    return (paramString1 == null || paramString1.length() == 0 || paramString2 == null || paramString2.length() == 0) ? "" : encryptHmacSHA384ToString(paramString1.getBytes(), paramString2.getBytes());
  }
  
  public static String encryptHmacSHA384ToString(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) {
    return UtilsBridge.bytes2HexString(encryptHmacSHA384(paramArrayOfbyte1, paramArrayOfbyte2));
  }
  
  public static byte[] encryptHmacSHA512(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) {
    return hmacTemplate(paramArrayOfbyte1, paramArrayOfbyte2, "HmacSHA512");
  }
  
  public static String encryptHmacSHA512ToString(String paramString1, String paramString2) {
    return (paramString1 == null || paramString1.length() == 0 || paramString2 == null || paramString2.length() == 0) ? "" : encryptHmacSHA512ToString(paramString1.getBytes(), paramString2.getBytes());
  }
  
  public static String encryptHmacSHA512ToString(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) {
    return UtilsBridge.bytes2HexString(encryptHmacSHA512(paramArrayOfbyte1, paramArrayOfbyte2));
  }
  
  public static byte[] encryptMD2(byte[] paramArrayOfbyte) {
    return hashTemplate(paramArrayOfbyte, "MD2");
  }
  
  public static String encryptMD2ToString(String paramString) {
    return (paramString == null || paramString.length() == 0) ? "" : encryptMD2ToString(paramString.getBytes());
  }
  
  public static String encryptMD2ToString(byte[] paramArrayOfbyte) {
    return UtilsBridge.bytes2HexString(encryptMD2(paramArrayOfbyte));
  }
  
  public static byte[] encryptMD5(byte[] paramArrayOfbyte) {
    return hashTemplate(paramArrayOfbyte, "MD5");
  }
  
  public static byte[] encryptMD5File(File paramFile) {
    // Byte code:
    //   0: aconst_null
    //   1: astore_2
    //   2: aload_0
    //   3: ifnonnull -> 8
    //   6: aconst_null
    //   7: areturn
    //   8: new java/io/FileInputStream
    //   11: astore_1
    //   12: aload_1
    //   13: aload_0
    //   14: invokespecial <init> : (Ljava/io/File;)V
    //   17: aload_1
    //   18: astore_0
    //   19: ldc 'MD5'
    //   21: invokestatic getInstance : (Ljava/lang/String;)Ljava/security/MessageDigest;
    //   24: astore_3
    //   25: aload_1
    //   26: astore_0
    //   27: new java/security/DigestInputStream
    //   30: astore_2
    //   31: aload_1
    //   32: astore_0
    //   33: aload_2
    //   34: aload_1
    //   35: aload_3
    //   36: invokespecial <init> : (Ljava/io/InputStream;Ljava/security/MessageDigest;)V
    //   39: aload_1
    //   40: astore_0
    //   41: ldc 262144
    //   43: newarray byte
    //   45: astore_3
    //   46: aload_1
    //   47: astore_0
    //   48: aload_2
    //   49: aload_3
    //   50: invokevirtual read : ([B)I
    //   53: ifgt -> 46
    //   56: aload_1
    //   57: astore_0
    //   58: aload_2
    //   59: invokevirtual getMessageDigest : ()Ljava/security/MessageDigest;
    //   62: invokevirtual digest : ()[B
    //   65: astore_2
    //   66: aload_1
    //   67: invokevirtual close : ()V
    //   70: goto -> 78
    //   73: astore_0
    //   74: aload_0
    //   75: invokevirtual printStackTrace : ()V
    //   78: aload_2
    //   79: areturn
    //   80: astore_2
    //   81: goto -> 101
    //   84: astore_2
    //   85: goto -> 101
    //   88: astore_0
    //   89: aload_2
    //   90: astore_1
    //   91: goto -> 132
    //   94: astore_2
    //   95: goto -> 99
    //   98: astore_2
    //   99: aconst_null
    //   100: astore_1
    //   101: aload_1
    //   102: astore_0
    //   103: aload_2
    //   104: invokevirtual printStackTrace : ()V
    //   107: aload_1
    //   108: ifnull -> 123
    //   111: aload_1
    //   112: invokevirtual close : ()V
    //   115: goto -> 123
    //   118: astore_0
    //   119: aload_0
    //   120: invokevirtual printStackTrace : ()V
    //   123: aconst_null
    //   124: areturn
    //   125: astore_1
    //   126: aload_0
    //   127: astore_2
    //   128: aload_1
    //   129: astore_0
    //   130: aload_2
    //   131: astore_1
    //   132: aload_1
    //   133: ifnull -> 148
    //   136: aload_1
    //   137: invokevirtual close : ()V
    //   140: goto -> 148
    //   143: astore_1
    //   144: aload_1
    //   145: invokevirtual printStackTrace : ()V
    //   148: aload_0
    //   149: athrow
    // Exception table:
    //   from	to	target	type
    //   8	17	98	java/security/NoSuchAlgorithmException
    //   8	17	94	java/io/IOException
    //   8	17	88	finally
    //   19	25	84	java/security/NoSuchAlgorithmException
    //   19	25	80	java/io/IOException
    //   19	25	125	finally
    //   27	31	84	java/security/NoSuchAlgorithmException
    //   27	31	80	java/io/IOException
    //   27	31	125	finally
    //   33	39	84	java/security/NoSuchAlgorithmException
    //   33	39	80	java/io/IOException
    //   33	39	125	finally
    //   41	46	84	java/security/NoSuchAlgorithmException
    //   41	46	80	java/io/IOException
    //   41	46	125	finally
    //   48	56	84	java/security/NoSuchAlgorithmException
    //   48	56	80	java/io/IOException
    //   48	56	125	finally
    //   58	66	84	java/security/NoSuchAlgorithmException
    //   58	66	80	java/io/IOException
    //   58	66	125	finally
    //   66	70	73	java/io/IOException
    //   103	107	125	finally
    //   111	115	118	java/io/IOException
    //   136	140	143	java/io/IOException
  }
  
  public static byte[] encryptMD5File(String paramString) {
    File file;
    if (UtilsBridge.isSpace(paramString)) {
      paramString = null;
    } else {
      file = new File(paramString);
    } 
    return encryptMD5File(file);
  }
  
  public static String encryptMD5File2String(File paramFile) {
    return UtilsBridge.bytes2HexString(encryptMD5File(paramFile));
  }
  
  public static String encryptMD5File2String(String paramString) {
    File file;
    if (UtilsBridge.isSpace(paramString)) {
      paramString = null;
    } else {
      file = new File(paramString);
    } 
    return encryptMD5File2String(file);
  }
  
  public static String encryptMD5ToString(String paramString) {
    return (paramString == null || paramString.length() == 0) ? "" : encryptMD5ToString(paramString.getBytes());
  }
  
  public static String encryptMD5ToString(String paramString1, String paramString2) {
    return (paramString1 == null && paramString2 == null) ? "" : ((paramString2 == null) ? UtilsBridge.bytes2HexString(encryptMD5(paramString1.getBytes())) : ((paramString1 == null) ? UtilsBridge.bytes2HexString(encryptMD5(paramString2.getBytes())) : UtilsBridge.bytes2HexString(encryptMD5((paramString1 + paramString2).getBytes()))));
  }
  
  public static String encryptMD5ToString(byte[] paramArrayOfbyte) {
    return UtilsBridge.bytes2HexString(encryptMD5(paramArrayOfbyte));
  }
  
  public static String encryptMD5ToString(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) {
    if (paramArrayOfbyte1 == null && paramArrayOfbyte2 == null)
      return ""; 
    if (paramArrayOfbyte2 == null)
      return UtilsBridge.bytes2HexString(encryptMD5(paramArrayOfbyte1)); 
    if (paramArrayOfbyte1 == null)
      return UtilsBridge.bytes2HexString(encryptMD5(paramArrayOfbyte2)); 
    byte[] arrayOfByte = new byte[paramArrayOfbyte1.length + paramArrayOfbyte2.length];
    System.arraycopy(paramArrayOfbyte1, 0, arrayOfByte, 0, paramArrayOfbyte1.length);
    System.arraycopy(paramArrayOfbyte2, 0, arrayOfByte, paramArrayOfbyte1.length, paramArrayOfbyte2.length);
    return UtilsBridge.bytes2HexString(encryptMD5(arrayOfByte));
  }
  
  public static byte[] encryptRSA(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, int paramInt, String paramString) {
    return rsaTemplate(paramArrayOfbyte1, paramArrayOfbyte2, paramInt, paramString, true);
  }
  
  public static byte[] encryptRSA2Base64(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, int paramInt, String paramString) {
    return UtilsBridge.base64Encode(encryptRSA(paramArrayOfbyte1, paramArrayOfbyte2, paramInt, paramString));
  }
  
  public static String encryptRSA2HexString(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, int paramInt, String paramString) {
    return UtilsBridge.bytes2HexString(encryptRSA(paramArrayOfbyte1, paramArrayOfbyte2, paramInt, paramString));
  }
  
  public static byte[] encryptSHA1(byte[] paramArrayOfbyte) {
    return hashTemplate(paramArrayOfbyte, "SHA-1");
  }
  
  public static String encryptSHA1ToString(String paramString) {
    return (paramString == null || paramString.length() == 0) ? "" : encryptSHA1ToString(paramString.getBytes());
  }
  
  public static String encryptSHA1ToString(byte[] paramArrayOfbyte) {
    return UtilsBridge.bytes2HexString(encryptSHA1(paramArrayOfbyte));
  }
  
  public static byte[] encryptSHA224(byte[] paramArrayOfbyte) {
    return hashTemplate(paramArrayOfbyte, "SHA224");
  }
  
  public static String encryptSHA224ToString(String paramString) {
    return (paramString == null || paramString.length() == 0) ? "" : encryptSHA224ToString(paramString.getBytes());
  }
  
  public static String encryptSHA224ToString(byte[] paramArrayOfbyte) {
    return UtilsBridge.bytes2HexString(encryptSHA224(paramArrayOfbyte));
  }
  
  public static byte[] encryptSHA256(byte[] paramArrayOfbyte) {
    return hashTemplate(paramArrayOfbyte, "SHA-256");
  }
  
  public static String encryptSHA256ToString(String paramString) {
    return (paramString == null || paramString.length() == 0) ? "" : encryptSHA256ToString(paramString.getBytes());
  }
  
  public static String encryptSHA256ToString(byte[] paramArrayOfbyte) {
    return UtilsBridge.bytes2HexString(encryptSHA256(paramArrayOfbyte));
  }
  
  public static byte[] encryptSHA384(byte[] paramArrayOfbyte) {
    return hashTemplate(paramArrayOfbyte, "SHA-384");
  }
  
  public static String encryptSHA384ToString(String paramString) {
    return (paramString == null || paramString.length() == 0) ? "" : encryptSHA384ToString(paramString.getBytes());
  }
  
  public static String encryptSHA384ToString(byte[] paramArrayOfbyte) {
    return UtilsBridge.bytes2HexString(encryptSHA384(paramArrayOfbyte));
  }
  
  public static byte[] encryptSHA512(byte[] paramArrayOfbyte) {
    return hashTemplate(paramArrayOfbyte, "SHA-512");
  }
  
  public static String encryptSHA512ToString(String paramString) {
    return (paramString == null || paramString.length() == 0) ? "" : encryptSHA512ToString(paramString.getBytes());
  }
  
  public static String encryptSHA512ToString(byte[] paramArrayOfbyte) {
    return UtilsBridge.bytes2HexString(encryptSHA512(paramArrayOfbyte));
  }
  
  static byte[] hashTemplate(byte[] paramArrayOfbyte, String paramString) {
    if (paramArrayOfbyte != null && paramArrayOfbyte.length > 0)
      try {
        MessageDigest messageDigest = MessageDigest.getInstance(paramString);
        messageDigest.update(paramArrayOfbyte);
        return messageDigest.digest();
      } catch (NoSuchAlgorithmException noSuchAlgorithmException) {
        noSuchAlgorithmException.printStackTrace();
      }  
    return null;
  }
  
  private static byte[] hmacTemplate(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, String paramString) {
    if (paramArrayOfbyte1 != null && paramArrayOfbyte1.length != 0 && paramArrayOfbyte2 != null && paramArrayOfbyte2.length != 0) {
      try {
        SecretKeySpec secretKeySpec = new SecretKeySpec();
        this(paramArrayOfbyte2, paramString);
        Mac mac = Mac.getInstance(paramString);
        mac.init(secretKeySpec);
        return mac.doFinal(paramArrayOfbyte1);
      } catch (InvalidKeyException invalidKeyException) {
      
      } catch (NoSuchAlgorithmException noSuchAlgorithmException) {}
      noSuchAlgorithmException.printStackTrace();
    } 
    return null;
  }
  
  private static byte[] joins(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) {
    byte[] arrayOfByte = new byte[paramArrayOfbyte1.length + paramArrayOfbyte2.length];
    System.arraycopy(paramArrayOfbyte1, 0, arrayOfByte, 0, paramArrayOfbyte1.length);
    System.arraycopy(paramArrayOfbyte2, 0, arrayOfByte, paramArrayOfbyte1.length, paramArrayOfbyte2.length);
    return arrayOfByte;
  }
  
  public static byte[] rc4(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) {
    if (paramArrayOfbyte1 == null || paramArrayOfbyte1.length == 0 || paramArrayOfbyte2 == null)
      return null; 
    if (paramArrayOfbyte2.length >= 1 && paramArrayOfbyte2.length <= 256) {
      byte[] arrayOfByte1 = new byte[256];
      byte[] arrayOfByte2 = new byte[256];
      int j = paramArrayOfbyte2.length;
      int k = 0;
      int i;
      for (i = 0; i < 256; i++) {
        arrayOfByte1[i] = (byte)i;
        arrayOfByte2[i] = paramArrayOfbyte2[i % j];
      } 
      j = 0;
      i = 0;
      while (j < 256) {
        byte b1 = arrayOfByte1[j];
        i = i + b1 + arrayOfByte2[j] & 0xFF;
        byte b2 = arrayOfByte1[i];
        arrayOfByte1[i] = b1;
        arrayOfByte1[j] = b2;
        j++;
      } 
      paramArrayOfbyte2 = new byte[paramArrayOfbyte1.length];
      byte b = 0;
      j = k;
      k = b;
      while (j < paramArrayOfbyte1.length) {
        k = k + 1 & 0xFF;
        byte b2 = arrayOfByte1[k];
        i = i + b2 & 0xFF;
        byte b1 = arrayOfByte1[i];
        arrayOfByte1[i] = b2;
        arrayOfByte1[k] = b1;
        paramArrayOfbyte2[j] = (byte)(arrayOfByte1[b1 + arrayOfByte1[i] & 0xFF] ^ paramArrayOfbyte1[j]);
        j++;
      } 
      return paramArrayOfbyte2;
    } 
    throw new IllegalArgumentException("key must be between 1 and 256 bytes");
  }
  
  private static byte[] rsaTemplate(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, int paramInt, String paramString, boolean paramBoolean) {
    if (paramArrayOfbyte1 != null && paramArrayOfbyte1.length != 0 && paramArrayOfbyte2 != null && paramArrayOfbyte2.length != 0)
      try {
        PublicKey publicKey;
        PrivateKey privateKey;
        KeyFactory keyFactory;
        int i = Build.VERSION.SDK_INT;
        if (i < 28) {
          keyFactory = KeyFactory.getInstance("RSA", "BC");
        } else {
          keyFactory = KeyFactory.getInstance("RSA");
        } 
        if (paramBoolean) {
          X509EncodedKeySpec x509EncodedKeySpec = new X509EncodedKeySpec();
          this(paramArrayOfbyte2);
          publicKey = keyFactory.generatePublic(x509EncodedKeySpec);
        } else {
          PKCS8EncodedKeySpec pKCS8EncodedKeySpec = new PKCS8EncodedKeySpec();
          this((byte[])publicKey);
          privateKey = keyFactory.generatePrivate(pKCS8EncodedKeySpec);
        } 
        if (privateKey == null)
          return null; 
        Cipher cipher = Cipher.getInstance(paramString);
        if (paramBoolean) {
          i = 1;
        } else {
          i = 2;
        } 
        cipher.init(i, privateKey);
        int j = paramArrayOfbyte1.length;
        i = paramInt / 8;
        paramInt = i;
        if (paramBoolean) {
          paramInt = i;
          if (paramString.toLowerCase().endsWith("pkcs1padding"))
            paramInt = i - 11; 
        } 
        int k = j / paramInt;
        if (k > 0) {
          byte[] arrayOfByte1 = new byte[0];
          byte[] arrayOfByte2 = new byte[paramInt];
          byte b = 0;
          i = 0;
          while (b < k) {
            System.arraycopy(paramArrayOfbyte1, i, arrayOfByte2, 0, paramInt);
            arrayOfByte1 = joins(arrayOfByte1, cipher.doFinal(arrayOfByte2));
            i += paramInt;
            b++;
          } 
          arrayOfByte2 = arrayOfByte1;
          if (i != j) {
            paramInt = j - i;
            arrayOfByte2 = new byte[paramInt];
            System.arraycopy(paramArrayOfbyte1, i, arrayOfByte2, 0, paramInt);
            arrayOfByte2 = joins(arrayOfByte1, cipher.doFinal(arrayOfByte2));
          } 
          return arrayOfByte2;
        } 
        return cipher.doFinal(paramArrayOfbyte1);
      } catch (Exception exception) {
        exception.printStackTrace();
      }  
    return null;
  }
  
  private static byte[] symmetricTemplate(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, String paramString1, String paramString2, byte[] paramArrayOfbyte3, boolean paramBoolean) {
    if (paramArrayOfbyte1 != null && paramArrayOfbyte1.length != 0 && paramArrayOfbyte2 != null && paramArrayOfbyte2.length != 0)
      try {
        SecretKey secretKey;
        if ("DES".equals(paramString1)) {
          DESKeySpec dESKeySpec = new DESKeySpec();
          this(paramArrayOfbyte2);
          secretKey = SecretKeyFactory.getInstance(paramString1).generateSecret(dESKeySpec);
        } else {
          secretKey = new SecretKeySpec((byte[])secretKey, paramString1);
        } 
        Cipher cipher = Cipher.getInstance(paramString2);
        byte b2 = 1;
        byte b1 = 1;
        if (paramArrayOfbyte3 == null || paramArrayOfbyte3.length == 0) {
          if (paramBoolean) {
            b1 = b2;
          } else {
            b1 = 2;
          } 
          return cipher.doFinal(paramArrayOfbyte1);
        } 
        IvParameterSpec ivParameterSpec = new IvParameterSpec();
        this(paramArrayOfbyte3);
        if (!paramBoolean)
          b1 = 2; 
        return cipher.doFinal(paramArrayOfbyte1);
      } finally {
        paramArrayOfbyte1 = null;
      }  
    return null;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\EncryptUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */