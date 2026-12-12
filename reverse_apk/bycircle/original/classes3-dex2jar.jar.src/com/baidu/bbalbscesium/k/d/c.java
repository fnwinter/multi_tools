package com.baidu.bbalbscesium.k.d;

import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.security.spec.AlgorithmParameterSpec;
import java.util.Locale;
import javax.crypto.BadPaddingException;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.NoSuchPaddingException;
import javax.crypto.spec.OAEPParameterSpec;

public final class c {
  private static final byte[] j = new byte[0];
  
  private static final int k = 1;
  
  private static final int l = 2;
  
  private static final int m = 3;
  
  private static final int n = 4;
  
  private static final String o = "NoPadding";
  
  public static final String p = "PKCS1Padding";
  
  private static final String q = "OAEP";
  
  private int a;
  
  private String b = "PKCS1Padding";
  
  private f c;
  
  private OAEPParameterSpec d = null;
  
  private byte[] e;
  
  private int f;
  
  private int g;
  
  private d h;
  
  private String i = "SHA-1";
  
  private void a(int paramInt, d paramd, SecureRandom paramSecureRandom, AlgorithmParameterSpec paramAlgorithmParameterSpec) throws InvalidKeyException, InvalidAlgorithmParameterException {
    // Byte code:
    //   0: iconst_2
    //   1: istore #6
    //   3: iload_1
    //   4: iconst_1
    //   5: if_icmpeq -> 55
    //   8: iload_1
    //   9: iconst_2
    //   10: if_icmpeq -> 50
    //   13: iload_1
    //   14: iconst_3
    //   15: if_icmpeq -> 55
    //   18: iload_1
    //   19: iconst_4
    //   20: if_icmpne -> 26
    //   23: goto -> 50
    //   26: new java/security/InvalidKeyException
    //   29: dup
    //   30: new java/lang/StringBuilder
    //   33: dup
    //   34: ldc 'Unknown mode: '
    //   36: invokespecial <init> : (Ljava/lang/String;)V
    //   39: iload_1
    //   40: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   43: invokevirtual toString : ()Ljava/lang/String;
    //   46: invokespecial <init> : (Ljava/lang/String;)V
    //   49: athrow
    //   50: iconst_0
    //   51: istore_1
    //   52: goto -> 57
    //   55: iconst_1
    //   56: istore_1
    //   57: aload_2
    //   58: instanceof com/baidu/bbalbscesium/k/d/d
    //   61: ifeq -> 359
    //   64: iload_1
    //   65: ifeq -> 74
    //   68: iconst_1
    //   69: istore #5
    //   71: goto -> 77
    //   74: iconst_4
    //   75: istore #5
    //   77: aload_0
    //   78: iload #5
    //   80: putfield a : I
    //   83: aload_0
    //   84: aload_2
    //   85: putfield h : Lcom/baidu/bbalbscesium/k/d/d;
    //   88: aload_2
    //   89: invokeinterface a : ()Ljava/math/BigInteger;
    //   94: invokestatic a : (Ljava/math/BigInteger;)I
    //   97: istore #7
    //   99: aload_0
    //   100: iload #7
    //   102: putfield g : I
    //   105: aload_0
    //   106: iconst_0
    //   107: putfield f : I
    //   110: aload_0
    //   111: getfield b : Ljava/lang/String;
    //   114: astore_2
    //   115: aload_2
    //   116: ldc 'NoPadding'
    //   118: if_acmpne -> 158
    //   121: aload #4
    //   123: ifnonnull -> 148
    //   126: aload_0
    //   127: iconst_3
    //   128: iload #7
    //   130: aload_3
    //   131: invokestatic a : (IILjava/security/SecureRandom;)Lcom/baidu/bbalbscesium/k/d/f;
    //   134: putfield c : Lcom/baidu/bbalbscesium/k/d/f;
    //   137: aload_0
    //   138: iload #7
    //   140: newarray byte
    //   142: putfield e : [B
    //   145: goto -> 348
    //   148: new java/security/InvalidAlgorithmParameterException
    //   151: dup
    //   152: ldc 'Parameters not supported'
    //   154: invokespecial <init> : (Ljava/lang/String;)V
    //   157: athrow
    //   158: aload_2
    //   159: ldc 'PKCS1Padding'
    //   161: if_acmpne -> 239
    //   164: aload #4
    //   166: ifnonnull -> 229
    //   169: aload_0
    //   170: getfield a : I
    //   173: iconst_2
    //   174: if_icmpgt -> 184
    //   177: iload #6
    //   179: istore #5
    //   181: goto -> 187
    //   184: iconst_1
    //   185: istore #5
    //   187: iload #5
    //   189: iload #7
    //   191: aload_3
    //   192: invokestatic a : (IILjava/security/SecureRandom;)Lcom/baidu/bbalbscesium/k/d/f;
    //   195: astore_2
    //   196: aload_0
    //   197: aload_2
    //   198: putfield c : Lcom/baidu/bbalbscesium/k/d/f;
    //   201: iload_1
    //   202: ifeq -> 218
    //   205: aload_0
    //   206: aload_2
    //   207: invokevirtual a : ()I
    //   210: newarray byte
    //   212: putfield e : [B
    //   215: goto -> 348
    //   218: aload_0
    //   219: iload #7
    //   221: newarray byte
    //   223: putfield e : [B
    //   226: goto -> 348
    //   229: new java/security/InvalidAlgorithmParameterException
    //   232: dup
    //   233: ldc 'Parameters not supported'
    //   235: invokespecial <init> : (Ljava/lang/String;)V
    //   238: athrow
    //   239: aload_0
    //   240: getfield a : I
    //   243: istore #5
    //   245: iload #5
    //   247: iconst_3
    //   248: if_icmpeq -> 349
    //   251: iload #5
    //   253: iconst_4
    //   254: if_icmpeq -> 349
    //   257: aload #4
    //   259: ifnull -> 289
    //   262: aload #4
    //   264: instanceof javax/crypto/spec/OAEPParameterSpec
    //   267: ifeq -> 279
    //   270: aload #4
    //   272: checkcast javax/crypto/spec/OAEPParameterSpec
    //   275: astore_2
    //   276: goto -> 309
    //   279: new java/security/InvalidAlgorithmParameterException
    //   282: dup
    //   283: ldc 'Wrong Parameters for OAEP Padding'
    //   285: invokespecial <init> : (Ljava/lang/String;)V
    //   288: athrow
    //   289: new javax/crypto/spec/OAEPParameterSpec
    //   292: dup
    //   293: aload_0
    //   294: getfield i : Ljava/lang/String;
    //   297: ldc 'MGF1'
    //   299: getstatic java/security/spec/MGF1ParameterSpec.SHA1 : Ljava/security/spec/MGF1ParameterSpec;
    //   302: getstatic javax/crypto/spec/PSource$PSpecified.DEFAULT : Ljavax/crypto/spec/PSource$PSpecified;
    //   305: invokespecial <init> : (Ljava/lang/String;Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;Ljavax/crypto/spec/PSource;)V
    //   308: astore_2
    //   309: iconst_4
    //   310: iload #7
    //   312: aload_3
    //   313: aload_2
    //   314: invokestatic a : (IILjava/security/SecureRandom;Ljavax/crypto/spec/OAEPParameterSpec;)Lcom/baidu/bbalbscesium/k/d/f;
    //   317: astore_2
    //   318: aload_0
    //   319: aload_2
    //   320: putfield c : Lcom/baidu/bbalbscesium/k/d/f;
    //   323: iload_1
    //   324: ifeq -> 340
    //   327: aload_0
    //   328: aload_2
    //   329: invokevirtual a : ()I
    //   332: newarray byte
    //   334: putfield e : [B
    //   337: goto -> 348
    //   340: aload_0
    //   341: iload #7
    //   343: newarray byte
    //   345: putfield e : [B
    //   348: return
    //   349: new java/security/InvalidKeyException
    //   352: dup
    //   353: ldc 'OAEP cannot be used to sign or verify signatures'
    //   355: invokespecial <init> : (Ljava/lang/String;)V
    //   358: athrow
    //   359: new java/security/InvalidKeyException
    //   362: dup
    //   363: ldc 'only support helios key'
    //   365: invokespecial <init> : (Ljava/lang/String;)V
    //   368: athrow
  }
  
  private byte[] a() throws BadPaddingException, IllegalBlockSizeException {
    int i = this.f;
    byte[] arrayOfByte = this.e;
    if (i <= arrayOfByte.length)
      try {
        UnsupportedOperationException unsupportedOperationException;
        int j = this.a;
        if (j != 1) {
          if (j != 2) {
            if (j != 3) {
              if (j == 4) {
                arrayOfByte = b.a(b.a(arrayOfByte, 0, i), this.h);
                arrayOfByte = this.c.d(arrayOfByte);
                return arrayOfByte;
              } 
              AssertionError assertionError = new AssertionError();
              this("Internal error");
              throw assertionError;
            } 
            UnsupportedOperationException unsupportedOperationException1 = new UnsupportedOperationException();
            this("only verify supported");
            throw unsupportedOperationException1;
          } 
          unsupportedOperationException = new UnsupportedOperationException();
          this("only verify supported");
          throw unsupportedOperationException;
        } 
        return b.a(this.c.a((byte[])unsupportedOperationException, 0, i), this.h);
      } finally {
        this.f = 0;
      }  
    throw new IllegalBlockSizeException("Data must not be longer than " + this.e.length + " bytes");
  }
  
  private void b(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) {
    if (paramInt2 == 0 || paramArrayOfbyte == null)
      return; 
    int i = this.f;
    byte[] arrayOfByte = this.e;
    if (i + paramInt2 > arrayOfByte.length) {
      paramInt1 = arrayOfByte.length + 1;
    } else {
      System.arraycopy(paramArrayOfbyte, paramInt1, arrayOfByte, i, paramInt2);
      paramInt1 = this.f + paramInt2;
    } 
    this.f = paramInt1;
  }
  
  public void a(int paramInt, d paramd, SecureRandom paramSecureRandom) throws InvalidKeyException {
    try {
      a(paramInt, paramd, paramSecureRandom, null);
      return;
    } catch (InvalidAlgorithmParameterException invalidAlgorithmParameterException) {
      InvalidKeyException invalidKeyException = new InvalidKeyException("Wrong parameters");
      invalidKeyException.initCause(invalidAlgorithmParameterException);
      throw invalidKeyException;
    } 
  }
  
  public void a(String paramString) throws NoSuchAlgorithmException {
    if (paramString.equalsIgnoreCase("ECB"))
      return; 
    throw new NoSuchAlgorithmException("Unsupported mode " + paramString);
  }
  
  public byte[] a(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) throws BadPaddingException, IllegalBlockSizeException {
    b(paramArrayOfbyte, paramInt1, paramInt2);
    return a();
  }
  
  public void b(String paramString) throws NoSuchPaddingException {
    String str = "NoPadding";
    if (paramString.equalsIgnoreCase("NoPadding")) {
      paramString = str;
    } else {
      str = "PKCS1Padding";
      if (paramString.equalsIgnoreCase("PKCS1Padding")) {
        paramString = str;
      } else {
        str = paramString.toLowerCase(Locale.ENGLISH);
        if (str.equals("oaeppadding")) {
          this.b = "OAEP";
          return;
        } 
        if (str.startsWith("oaepwith") && str.endsWith("andmgf1padding")) {
          this.b = "OAEP";
          this.i = paramString.substring(8, paramString.length() - 14);
          throw new NoSuchPaddingException("MessageDigest not available for " + paramString);
        } 
        throw new NoSuchPaddingException("Padding " + paramString + " not supported");
      } 
    } 
    this.b = paramString;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\k\d\c.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */