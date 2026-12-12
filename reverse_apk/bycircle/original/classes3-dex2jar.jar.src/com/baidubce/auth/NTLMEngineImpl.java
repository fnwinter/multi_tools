package com.baidubce.auth;

import android.util.Base64;
import java.io.UnsupportedEncodingException;
import java.nio.charset.Charset;
import java.security.Key;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Arrays;
import java.util.Locale;
import javax.crypto.Cipher;
import javax.crypto.spec.SecretKeySpec;

public final class NTLMEngineImpl {
  private static final Charset DEFAULT_CHARSET;
  
  protected static final int FLAG_DOMAIN_PRESENT = 4096;
  
  protected static final int FLAG_REQUEST_128BIT_KEY_EXCH = 536870912;
  
  protected static final int FLAG_REQUEST_56BIT_ENCRYPTION = -2147483648;
  
  protected static final int FLAG_REQUEST_ALWAYS_SIGN = 32768;
  
  protected static final int FLAG_REQUEST_EXPLICIT_KEY_EXCH = 1073741824;
  
  protected static final int FLAG_REQUEST_LAN_MANAGER_KEY = 128;
  
  protected static final int FLAG_REQUEST_NTLM2_SESSION = 524288;
  
  protected static final int FLAG_REQUEST_NTLMv1 = 512;
  
  protected static final int FLAG_REQUEST_SEAL = 32;
  
  protected static final int FLAG_REQUEST_SIGN = 16;
  
  protected static final int FLAG_REQUEST_TARGET = 4;
  
  protected static final int FLAG_REQUEST_UNICODE_ENCODING = 1;
  
  protected static final int FLAG_REQUEST_VERSION = 33554432;
  
  protected static final int FLAG_TARGETINFO_PRESENT = 8388608;
  
  protected static final int FLAG_WORKSTATION_PRESENT = 8192;
  
  private static final SecureRandom RND_GEN;
  
  private static final byte[] SIGNATURE;
  
  private static final String TYPE_1_MESSAGE;
  
  private static final Charset UNICODE_LITTLE_UNMARKED = Charset.forName("UnicodeLittleUnmarked");
  
  static {
    DEFAULT_CHARSET = Charset.forName("US-ASCII");
    try {
      SecureRandom secureRandom = SecureRandom.getInstance("SHA1PRNG");
    } catch (Exception exception) {
      exception = null;
    } 
    RND_GEN = (SecureRandom)exception;
    byte[] arrayOfByte2 = "NTLMSSP".getBytes(DEFAULT_CHARSET);
    byte[] arrayOfByte1 = new byte[arrayOfByte2.length + 1];
    SIGNATURE = arrayOfByte1;
    System.arraycopy(arrayOfByte2, 0, arrayOfByte1, 0, arrayOfByte2.length);
    arrayOfByte1[arrayOfByte2.length] = 0;
    TYPE_1_MESSAGE = (new Type1Message()).getResponse();
  }
  
  static int F(int paramInt1, int paramInt2, int paramInt3) {
    return (paramInt1 ^ 0xFFFFFFFF) & paramInt3 | paramInt2 & paramInt1;
  }
  
  static int G(int paramInt1, int paramInt2, int paramInt3) {
    return paramInt1 & (paramInt2 | paramInt3) | paramInt2 & paramInt3;
  }
  
  static int H(int paramInt1, int paramInt2, int paramInt3) {
    return paramInt1 ^ paramInt2 ^ paramInt3;
  }
  
  static byte[] RC4(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) throws NTLMEngineException {
    try {
      Cipher cipher = Cipher.getInstance("RC4");
      SecretKeySpec secretKeySpec = new SecretKeySpec();
      this(paramArrayOfbyte2, "RC4");
      cipher.init(1, secretKeySpec);
      return cipher.doFinal(paramArrayOfbyte1);
    } catch (Exception exception) {
      throw new NTLMEngineException(exception.getMessage(), exception);
    } 
  }
  
  private static String convertDomain(String paramString) {
    return stripDotSuffix(paramString);
  }
  
  private static String convertHost(String paramString) {
    return stripDotSuffix(paramString);
  }
  
  private static byte[] createBlob(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, byte[] paramArrayOfbyte3) {
    byte[] arrayOfByte = new byte[paramArrayOfbyte3.length + 20 + paramArrayOfbyte2.length + 4];
    System.arraycopy(new byte[] { 1, 1, 0, 0 }, 0, arrayOfByte, 0, 4);
    System.arraycopy(new byte[] { 0, 0, 0, 0 }, 0, arrayOfByte, 4, 4);
    System.arraycopy(paramArrayOfbyte3, 0, arrayOfByte, 8, paramArrayOfbyte3.length);
    int i = paramArrayOfbyte3.length;
    System.arraycopy(paramArrayOfbyte1, 0, arrayOfByte, 8 + i, 8);
    System.arraycopy(new byte[] { 0, 0, 0, 0 }, 0, arrayOfByte, i + 16, 4);
    i += 20;
    System.arraycopy(paramArrayOfbyte2, 0, arrayOfByte, i, paramArrayOfbyte2.length);
    int j = paramArrayOfbyte2.length;
    System.arraycopy(new byte[] { 0, 0, 0, 0 }, 0, arrayOfByte, i + j, 4);
    return arrayOfByte;
  }
  
  private static Key createDESKey(byte[] paramArrayOfbyte, int paramInt) {
    byte[] arrayOfByte = new byte[7];
    System.arraycopy(paramArrayOfbyte, paramInt, arrayOfByte, 0, 7);
    byte b7 = arrayOfByte[0];
    byte b9 = arrayOfByte[1];
    byte b5 = (byte)(b7 << 7 | (b9 & 0xFF) >>> 1);
    paramInt = arrayOfByte[2];
    byte b4 = (byte)(b9 << 6 | (paramInt & 0xFF) >>> 2);
    byte b10 = arrayOfByte[3];
    byte b1 = (byte)(paramInt << 5 | (b10 & 0xFF) >>> 3);
    b9 = arrayOfByte[4];
    byte b8 = (byte)(b10 << 4 | (b9 & 0xFF) >>> 4);
    paramInt = arrayOfByte[5];
    byte b6 = (byte)((paramInt & 0xFF) >>> 5 | b9 << 3);
    b9 = arrayOfByte[6];
    byte b3 = (byte)(paramInt << 2 | (b9 & 0xFF) >>> 6);
    byte b2 = (byte)(b9 << 1);
    paramArrayOfbyte = new byte[8];
    paramArrayOfbyte[0] = b7;
    paramArrayOfbyte[1] = b5;
    paramArrayOfbyte[2] = b4;
    paramArrayOfbyte[3] = b1;
    paramArrayOfbyte[4] = b8;
    paramArrayOfbyte[5] = b6;
    paramArrayOfbyte[6] = b3;
    paramArrayOfbyte[7] = b2;
    oddParity(paramArrayOfbyte);
    return new SecretKeySpec(paramArrayOfbyte, "DES");
  }
  
  static String getResponseFor(String paramString1, String paramString2, String paramString3, String paramString4, String paramString5) throws NTLMEngineException {
    if (paramString1 == null || paramString1.trim().equals(""))
      return getType1Message(paramString4, paramString5); 
    Type2Message type2Message = new Type2Message(paramString1);
    return getType3Message(paramString2, paramString3, paramString4, paramString5, type2Message.getChallenge(), type2Message.getFlags(), type2Message.getTarget(), type2Message.getTargetInfo());
  }
  
  static String getType1Message(String paramString1, String paramString2) throws NTLMEngineException {
    return TYPE_1_MESSAGE;
  }
  
  static String getType3Message(String paramString1, String paramString2, String paramString3, String paramString4, byte[] paramArrayOfbyte1, int paramInt, String paramString5, byte[] paramArrayOfbyte2) throws NTLMEngineException {
    return (new Type3Message(paramString4, paramString3, paramString1, paramString2, paramArrayOfbyte1, paramInt, paramString5, paramArrayOfbyte2)).getResponse();
  }
  
  static byte[] hmacMD5(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) throws NTLMEngineException {
    HMACMD5 hMACMD5 = new HMACMD5(paramArrayOfbyte2);
    hMACMD5.update(paramArrayOfbyte1);
    return hMACMD5.getOutput();
  }
  
  private static byte[] lmHash(String paramString) throws NTLMEngineException {
    try {
      String str = paramString.toUpperCase(Locale.ROOT);
      Charset charset = DEFAULT_CHARSET;
      byte[] arrayOfByte3 = str.getBytes(charset);
      int i = Math.min(arrayOfByte3.length, 14);
      byte[] arrayOfByte5 = new byte[14];
      System.arraycopy(arrayOfByte3, 0, arrayOfByte5, 0, i);
      Key key1 = createDESKey(arrayOfByte5, 0);
      Key key2 = createDESKey(arrayOfByte5, 7);
      byte[] arrayOfByte6 = "KGS!@#$%".getBytes(charset);
      Cipher cipher = Cipher.getInstance("DES/ECB/NoPadding");
      cipher.init(1, key1);
      byte[] arrayOfByte1 = cipher.doFinal(arrayOfByte6);
      cipher.init(1, key2);
      byte[] arrayOfByte2 = cipher.doFinal(arrayOfByte6);
      byte[] arrayOfByte4 = new byte[16];
      System.arraycopy(arrayOfByte1, 0, arrayOfByte4, 0, 8);
      System.arraycopy(arrayOfByte2, 0, arrayOfByte4, 8, 8);
      return arrayOfByte4;
    } catch (Exception exception) {
      throw new NTLMEngineException(exception.getMessage(), exception);
    } 
  }
  
  private static byte[] lmResponse(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) throws NTLMEngineException {
    try {
      byte[] arrayOfByte4 = new byte[21];
      System.arraycopy(paramArrayOfbyte1, 0, arrayOfByte4, 0, 16);
      Key key1 = createDESKey(arrayOfByte4, 0);
      Key key2 = createDESKey(arrayOfByte4, 7);
      Key key3 = createDESKey(arrayOfByte4, 14);
      Cipher cipher = Cipher.getInstance("DES/ECB/NoPadding");
      cipher.init(1, key1);
      byte[] arrayOfByte1 = cipher.doFinal(paramArrayOfbyte2);
      cipher.init(1, key2);
      byte[] arrayOfByte2 = cipher.doFinal(paramArrayOfbyte2);
      cipher.init(1, key3);
      byte[] arrayOfByte3 = cipher.doFinal(paramArrayOfbyte2);
      paramArrayOfbyte2 = new byte[24];
      System.arraycopy(arrayOfByte1, 0, paramArrayOfbyte2, 0, 8);
      System.arraycopy(arrayOfByte2, 0, paramArrayOfbyte2, 8, 8);
      System.arraycopy(arrayOfByte3, 0, paramArrayOfbyte2, 16, 8);
      return paramArrayOfbyte2;
    } catch (Exception exception) {
      throw new NTLMEngineException(exception.getMessage(), exception);
    } 
  }
  
  private static byte[] lmv2Hash(String paramString1, String paramString2, byte[] paramArrayOfbyte) throws NTLMEngineException {
    Charset charset = UNICODE_LITTLE_UNMARKED;
    if (charset != null) {
      HMACMD5 hMACMD5 = new HMACMD5(paramArrayOfbyte);
      hMACMD5.update(paramString2.toUpperCase(Locale.ROOT).getBytes(charset));
      if (paramString1 != null)
        hMACMD5.update(paramString1.toUpperCase(Locale.ROOT).getBytes(charset)); 
      return hMACMD5.getOutput();
    } 
    throw new NTLMEngineException("Unicode not supported");
  }
  
  private static byte[] lmv2Response(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, byte[] paramArrayOfbyte3) throws NTLMEngineException {
    HMACMD5 hMACMD5 = new HMACMD5(paramArrayOfbyte1);
    hMACMD5.update(paramArrayOfbyte2);
    hMACMD5.update(paramArrayOfbyte3);
    byte[] arrayOfByte = hMACMD5.getOutput();
    paramArrayOfbyte2 = new byte[arrayOfByte.length + paramArrayOfbyte3.length];
    System.arraycopy(arrayOfByte, 0, paramArrayOfbyte2, 0, arrayOfByte.length);
    System.arraycopy(paramArrayOfbyte3, 0, paramArrayOfbyte2, arrayOfByte.length, paramArrayOfbyte3.length);
    return paramArrayOfbyte2;
  }
  
  private static byte[] makeRandomChallenge() throws NTLMEngineException {
    SecureRandom secureRandom = RND_GEN;
    if (secureRandom != null)
      synchronized (new byte[8]) {
        secureRandom.nextBytes(null);
        /* monitor exit ClassFileLocalVariableReferenceExpression{type=ObjectType{java/security/SecureRandom}, name=null} */
        return null;
      }  
    throw new NTLMEngineException("Random generator not available");
  }
  
  private static byte[] makeSecondaryKey() throws NTLMEngineException {
    SecureRandom secureRandom = RND_GEN;
    if (secureRandom != null)
      synchronized (new byte[16]) {
        secureRandom.nextBytes(null);
        /* monitor exit ClassFileLocalVariableReferenceExpression{type=ObjectType{java/security/SecureRandom}, name=null} */
        return null;
      }  
    throw new NTLMEngineException("Random generator not available");
  }
  
  static byte[] ntlm2SessionResponse(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, byte[] paramArrayOfbyte3) throws NTLMEngineException {
    try {
      MessageDigest messageDigest = MessageDigest.getInstance("MD5");
      messageDigest.update(paramArrayOfbyte2);
      messageDigest.update(paramArrayOfbyte3);
      paramArrayOfbyte3 = messageDigest.digest();
      paramArrayOfbyte2 = new byte[8];
      System.arraycopy(paramArrayOfbyte3, 0, paramArrayOfbyte2, 0, 8);
      return lmResponse(paramArrayOfbyte1, paramArrayOfbyte2);
    } catch (Exception exception) {
      if (exception instanceof NTLMEngineException)
        throw (NTLMEngineException)exception; 
      throw new NTLMEngineException(exception.getMessage(), exception);
    } 
  }
  
  private static byte[] ntlmHash(String paramString) throws NTLMEngineException {
    Charset charset = UNICODE_LITTLE_UNMARKED;
    if (charset != null) {
      byte[] arrayOfByte = paramString.getBytes(charset);
      MD4 mD4 = new MD4();
      mD4.update(arrayOfByte);
      return mD4.getOutput();
    } 
    throw new NTLMEngineException("Unicode not supported");
  }
  
  private static byte[] ntlmv2Hash(String paramString1, String paramString2, byte[] paramArrayOfbyte) throws NTLMEngineException {
    Charset charset = UNICODE_LITTLE_UNMARKED;
    if (charset != null) {
      HMACMD5 hMACMD5 = new HMACMD5(paramArrayOfbyte);
      hMACMD5.update(paramString2.toUpperCase(Locale.ROOT).getBytes(charset));
      if (paramString1 != null)
        hMACMD5.update(paramString1.getBytes(charset)); 
      return hMACMD5.getOutput();
    } 
    throw new NTLMEngineException("Unicode not supported");
  }
  
  private static void oddParity(byte[] paramArrayOfbyte) {
    for (byte b = 0; b < paramArrayOfbyte.length; b++) {
      byte b1 = paramArrayOfbyte[b];
      if (((b1 >>> 7 ^ b1 >>> 6 ^ b1 >>> 5 ^ b1 >>> 4 ^ b1 >>> 3 ^ b1 >>> 2 ^ b1 >>> 1) & 0x1) == 0) {
        paramArrayOfbyte[b] = (byte)(b1 | 0x1);
      } else {
        paramArrayOfbyte[b] = (byte)(b1 & 0xFFFFFFFE);
      } 
    } 
  }
  
  private static byte[] readSecurityBuffer(byte[] paramArrayOfbyte, int paramInt) throws NTLMEngineException {
    int i = readUShort(paramArrayOfbyte, paramInt);
    paramInt = readULong(paramArrayOfbyte, paramInt + 4);
    if (paramArrayOfbyte.length >= paramInt + i) {
      byte[] arrayOfByte = new byte[i];
      System.arraycopy(paramArrayOfbyte, paramInt, arrayOfByte, 0, i);
      return arrayOfByte;
    } 
    throw new NTLMEngineException("NTLM authentication - buffer too small for data item");
  }
  
  private static int readULong(byte[] paramArrayOfbyte, int paramInt) throws NTLMEngineException {
    if (paramArrayOfbyte.length >= paramInt + 4) {
      byte b2 = paramArrayOfbyte[paramInt];
      byte b3 = paramArrayOfbyte[paramInt + 1];
      byte b1 = paramArrayOfbyte[paramInt + 2];
      return (paramArrayOfbyte[paramInt + 3] & 0xFF) << 24 | b2 & 0xFF | (b3 & 0xFF) << 8 | (b1 & 0xFF) << 16;
    } 
    throw new NTLMEngineException("NTLM authentication - buffer too small for DWORD");
  }
  
  private static int readUShort(byte[] paramArrayOfbyte, int paramInt) throws NTLMEngineException {
    if (paramArrayOfbyte.length >= paramInt + 2) {
      byte b = paramArrayOfbyte[paramInt];
      return (paramArrayOfbyte[paramInt + 1] & 0xFF) << 8 | b & 0xFF;
    } 
    throw new NTLMEngineException("NTLM authentication - buffer too small for WORD");
  }
  
  static int rotintlft(int paramInt1, int paramInt2) {
    return paramInt1 >>> 32 - paramInt2 | paramInt1 << paramInt2;
  }
  
  private static String stripDotSuffix(String paramString) {
    if (paramString == null)
      return null; 
    int i = paramString.indexOf(".");
    String str = paramString;
    if (i != -1)
      str = paramString.substring(0, i); 
    return str;
  }
  
  static void writeULong(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) {
    paramArrayOfbyte[paramInt2] = (byte)(paramInt1 & 0xFF);
    paramArrayOfbyte[paramInt2 + 1] = (byte)(paramInt1 >> 8 & 0xFF);
    paramArrayOfbyte[paramInt2 + 2] = (byte)(paramInt1 >> 16 & 0xFF);
    paramArrayOfbyte[paramInt2 + 3] = (byte)(paramInt1 >> 24 & 0xFF);
  }
  
  public String generateType1Msg(String paramString1, String paramString2) throws NTLMEngineException {
    return getType1Message(paramString2, paramString1);
  }
  
  public String generateType3Msg(String paramString1, String paramString2, String paramString3, String paramString4, String paramString5) throws NTLMEngineException {
    Type2Message type2Message = new Type2Message(paramString5);
    return getType3Message(paramString1, paramString2, paramString4, paramString3, type2Message.getChallenge(), type2Message.getFlags(), type2Message.getTarget(), type2Message.getTargetInfo());
  }
  
  protected static class CipherGen {
    protected final byte[] challenge;
    
    protected byte[] clientChallenge;
    
    protected byte[] clientChallenge2;
    
    protected final String domain;
    
    protected byte[] lanManagerSessionKey = null;
    
    protected byte[] lm2SessionResponse = null;
    
    protected byte[] lmHash = null;
    
    protected byte[] lmResponse = null;
    
    protected byte[] lmUserSessionKey = null;
    
    protected byte[] lmv2Hash = null;
    
    protected byte[] lmv2Response = null;
    
    protected byte[] ntlm2SessionResponse = null;
    
    protected byte[] ntlm2SessionResponseUserSessionKey = null;
    
    protected byte[] ntlmHash = null;
    
    protected byte[] ntlmResponse = null;
    
    protected byte[] ntlmUserSessionKey = null;
    
    protected byte[] ntlmv2Blob = null;
    
    protected byte[] ntlmv2Hash = null;
    
    protected byte[] ntlmv2Response = null;
    
    protected byte[] ntlmv2UserSessionKey = null;
    
    protected final String password;
    
    protected byte[] secondaryKey;
    
    protected final String target;
    
    protected final byte[] targetInformation;
    
    protected byte[] timestamp;
    
    protected final String user;
    
    public CipherGen(String param1String1, String param1String2, String param1String3, byte[] param1ArrayOfbyte1, String param1String4, byte[] param1ArrayOfbyte2) {
      this(param1String1, param1String2, param1String3, param1ArrayOfbyte1, param1String4, param1ArrayOfbyte2, null, null, null, null);
    }
    
    public CipherGen(String param1String1, String param1String2, String param1String3, byte[] param1ArrayOfbyte1, String param1String4, byte[] param1ArrayOfbyte2, byte[] param1ArrayOfbyte3, byte[] param1ArrayOfbyte4, byte[] param1ArrayOfbyte5, byte[] param1ArrayOfbyte6) {
      this.domain = param1String1;
      this.target = param1String4;
      this.user = param1String2;
      this.password = param1String3;
      this.challenge = param1ArrayOfbyte1;
      this.targetInformation = param1ArrayOfbyte2;
      this.clientChallenge = param1ArrayOfbyte3;
      this.clientChallenge2 = param1ArrayOfbyte4;
      this.secondaryKey = param1ArrayOfbyte5;
      this.timestamp = param1ArrayOfbyte6;
    }
    
    public byte[] getClientChallenge() throws NTLMEngineImpl.NTLMEngineException {
      if (this.clientChallenge == null)
        this.clientChallenge = NTLMEngineImpl.makeRandomChallenge(); 
      return this.clientChallenge;
    }
    
    public byte[] getClientChallenge2() throws NTLMEngineImpl.NTLMEngineException {
      if (this.clientChallenge2 == null)
        this.clientChallenge2 = NTLMEngineImpl.makeRandomChallenge(); 
      return this.clientChallenge2;
    }
    
    public byte[] getLM2SessionResponse() throws NTLMEngineImpl.NTLMEngineException {
      if (this.lm2SessionResponse == null) {
        byte[] arrayOfByte1 = getClientChallenge();
        byte[] arrayOfByte2 = new byte[24];
        this.lm2SessionResponse = arrayOfByte2;
        System.arraycopy(arrayOfByte1, 0, arrayOfByte2, 0, arrayOfByte1.length);
        arrayOfByte2 = this.lm2SessionResponse;
        Arrays.fill(arrayOfByte2, arrayOfByte1.length, arrayOfByte2.length, (byte)0);
      } 
      return this.lm2SessionResponse;
    }
    
    public byte[] getLMHash() throws NTLMEngineImpl.NTLMEngineException {
      if (this.lmHash == null)
        this.lmHash = NTLMEngineImpl.lmHash(this.password); 
      return this.lmHash;
    }
    
    public byte[] getLMResponse() throws NTLMEngineImpl.NTLMEngineException {
      if (this.lmResponse == null)
        this.lmResponse = NTLMEngineImpl.lmResponse(getLMHash(), this.challenge); 
      return this.lmResponse;
    }
    
    public byte[] getLMUserSessionKey() throws NTLMEngineImpl.NTLMEngineException {
      if (this.lmUserSessionKey == null) {
        this.lmUserSessionKey = new byte[16];
        System.arraycopy(getLMHash(), 0, this.lmUserSessionKey, 0, 8);
        Arrays.fill(this.lmUserSessionKey, 8, 16, (byte)0);
      } 
      return this.lmUserSessionKey;
    }
    
    public byte[] getLMv2Hash() throws NTLMEngineImpl.NTLMEngineException {
      if (this.lmv2Hash == null)
        this.lmv2Hash = NTLMEngineImpl.lmv2Hash(this.domain, this.user, getNTLMHash()); 
      return this.lmv2Hash;
    }
    
    public byte[] getLMv2Response() throws NTLMEngineImpl.NTLMEngineException {
      if (this.lmv2Response == null)
        this.lmv2Response = NTLMEngineImpl.lmv2Response(getLMv2Hash(), this.challenge, getClientChallenge()); 
      return this.lmv2Response;
    }
    
    public byte[] getLanManagerSessionKey() throws NTLMEngineImpl.NTLMEngineException {
      if (this.lanManagerSessionKey == null)
        try {
          byte[] arrayOfByte1 = new byte[14];
          System.arraycopy(getLMHash(), 0, arrayOfByte1, 0, 8);
          Arrays.fill(arrayOfByte1, 8, 14, (byte)-67);
          Key key1 = NTLMEngineImpl.createDESKey(arrayOfByte1, 0);
          Key key2 = NTLMEngineImpl.createDESKey(arrayOfByte1, 7);
          arrayOfByte1 = new byte[8];
          System.arraycopy(getLMResponse(), 0, arrayOfByte1, 0, 8);
          Cipher cipher = Cipher.getInstance("DES/ECB/NoPadding");
          cipher.init(1, key1);
          byte[] arrayOfByte2 = cipher.doFinal(arrayOfByte1);
          cipher = Cipher.getInstance("DES/ECB/NoPadding");
          cipher.init(1, key2);
          arrayOfByte1 = cipher.doFinal(arrayOfByte1);
          byte[] arrayOfByte3 = new byte[16];
          this.lanManagerSessionKey = arrayOfByte3;
          System.arraycopy(arrayOfByte2, 0, arrayOfByte3, 0, arrayOfByte2.length);
          System.arraycopy(arrayOfByte1, 0, this.lanManagerSessionKey, arrayOfByte2.length, arrayOfByte1.length);
        } catch (Exception exception) {
          throw new NTLMEngineImpl.NTLMEngineException(exception.getMessage(), exception);
        }  
      return this.lanManagerSessionKey;
    }
    
    public byte[] getNTLM2SessionResponse() throws NTLMEngineImpl.NTLMEngineException {
      if (this.ntlm2SessionResponse == null)
        this.ntlm2SessionResponse = NTLMEngineImpl.ntlm2SessionResponse(getNTLMHash(), this.challenge, getClientChallenge()); 
      return this.ntlm2SessionResponse;
    }
    
    public byte[] getNTLM2SessionResponseUserSessionKey() throws NTLMEngineImpl.NTLMEngineException {
      if (this.ntlm2SessionResponseUserSessionKey == null) {
        byte[] arrayOfByte2 = getLM2SessionResponse();
        byte[] arrayOfByte1 = this.challenge;
        byte[] arrayOfByte3 = new byte[arrayOfByte1.length + arrayOfByte2.length];
        System.arraycopy(arrayOfByte1, 0, arrayOfByte3, 0, arrayOfByte1.length);
        System.arraycopy(arrayOfByte2, 0, arrayOfByte3, this.challenge.length, arrayOfByte2.length);
        this.ntlm2SessionResponseUserSessionKey = NTLMEngineImpl.hmacMD5(arrayOfByte3, getNTLMUserSessionKey());
      } 
      return this.ntlm2SessionResponseUserSessionKey;
    }
    
    public byte[] getNTLMHash() throws NTLMEngineImpl.NTLMEngineException {
      if (this.ntlmHash == null)
        this.ntlmHash = NTLMEngineImpl.ntlmHash(this.password); 
      return this.ntlmHash;
    }
    
    public byte[] getNTLMResponse() throws NTLMEngineImpl.NTLMEngineException {
      if (this.ntlmResponse == null)
        this.ntlmResponse = NTLMEngineImpl.lmResponse(getNTLMHash(), this.challenge); 
      return this.ntlmResponse;
    }
    
    public byte[] getNTLMUserSessionKey() throws NTLMEngineImpl.NTLMEngineException {
      if (this.ntlmUserSessionKey == null) {
        NTLMEngineImpl.MD4 mD4 = new NTLMEngineImpl.MD4();
        mD4.update(getNTLMHash());
        this.ntlmUserSessionKey = mD4.getOutput();
      } 
      return this.ntlmUserSessionKey;
    }
    
    public byte[] getNTLMv2Blob() throws NTLMEngineImpl.NTLMEngineException {
      if (this.ntlmv2Blob == null)
        this.ntlmv2Blob = NTLMEngineImpl.createBlob(getClientChallenge2(), this.targetInformation, getTimestamp()); 
      return this.ntlmv2Blob;
    }
    
    public byte[] getNTLMv2Hash() throws NTLMEngineImpl.NTLMEngineException {
      if (this.ntlmv2Hash == null)
        this.ntlmv2Hash = NTLMEngineImpl.ntlmv2Hash(this.domain, this.user, getNTLMHash()); 
      return this.ntlmv2Hash;
    }
    
    public byte[] getNTLMv2Response() throws NTLMEngineImpl.NTLMEngineException {
      if (this.ntlmv2Response == null)
        this.ntlmv2Response = NTLMEngineImpl.lmv2Response(getNTLMv2Hash(), this.challenge, getNTLMv2Blob()); 
      return this.ntlmv2Response;
    }
    
    public byte[] getNTLMv2UserSessionKey() throws NTLMEngineImpl.NTLMEngineException {
      if (this.ntlmv2UserSessionKey == null) {
        byte[] arrayOfByte1 = getNTLMv2Hash();
        byte[] arrayOfByte2 = new byte[16];
        System.arraycopy(getNTLMv2Response(), 0, arrayOfByte2, 0, 16);
        this.ntlmv2UserSessionKey = NTLMEngineImpl.hmacMD5(arrayOfByte2, arrayOfByte1);
      } 
      return this.ntlmv2UserSessionKey;
    }
    
    public byte[] getSecondaryKey() throws NTLMEngineImpl.NTLMEngineException {
      if (this.secondaryKey == null)
        this.secondaryKey = NTLMEngineImpl.makeSecondaryKey(); 
      return this.secondaryKey;
    }
    
    public byte[] getTimestamp() {
      if (this.timestamp == null) {
        long l = (System.currentTimeMillis() + 11644473600000L) * 10000L;
        this.timestamp = new byte[8];
        for (byte b = 0; b < 8; b++) {
          this.timestamp[b] = (byte)(int)l;
          l >>>= 8L;
        } 
      } 
      return this.timestamp;
    }
  }
  
  static class HMACMD5 {
    protected byte[] ipad;
    
    protected MessageDigest md5;
    
    protected byte[] opad;
    
    HMACMD5(byte[] param1ArrayOfbyte) throws NTLMEngineImpl.NTLMEngineException {
      try {
        int k;
        MessageDigest messageDigest = MessageDigest.getInstance("MD5");
        this.md5 = messageDigest;
        this.ipad = new byte[64];
        this.opad = new byte[64];
        int i = param1ArrayOfbyte.length;
        int j = i;
        byte[] arrayOfByte = param1ArrayOfbyte;
        if (i > 64) {
          messageDigest.update(param1ArrayOfbyte);
          arrayOfByte = this.md5.digest();
          j = arrayOfByte.length;
        } 
        i = 0;
        while (true) {
          k = i;
          if (i < j) {
            this.ipad[i] = (byte)(0x36 ^ arrayOfByte[i]);
            this.opad[i] = (byte)(0x5C ^ arrayOfByte[i]);
            i++;
            continue;
          } 
          break;
        } 
        while (k < 64) {
          this.ipad[k] = 54;
          this.opad[k] = 92;
          k++;
        } 
        this.md5.reset();
        this.md5.update(this.ipad);
        return;
      } catch (Exception exception) {
        throw new NTLMEngineImpl.NTLMEngineException("Error getting md5 message digest implementation: " + exception.getMessage(), exception);
      } 
    }
    
    byte[] getOutput() {
      byte[] arrayOfByte = this.md5.digest();
      this.md5.update(this.opad);
      return this.md5.digest(arrayOfByte);
    }
    
    void update(byte[] param1ArrayOfbyte) {
      this.md5.update(param1ArrayOfbyte);
    }
    
    void update(byte[] param1ArrayOfbyte, int param1Int1, int param1Int2) {
      this.md5.update(param1ArrayOfbyte, param1Int1, param1Int2);
    }
  }
  
  static class MD4 {
    protected int A = 1732584193;
    
    protected int B = -271733879;
    
    protected int C = -1732584194;
    
    protected int D = 271733878;
    
    protected long count = 0L;
    
    protected byte[] dataBuffer = new byte[64];
    
    byte[] getOutput() {
      int i = (int)(this.count & 0x3FL);
      if (i < 56) {
        i = 56 - i;
      } else {
        i = 120 - i;
      } 
      byte[] arrayOfByte = new byte[i + 8];
      arrayOfByte[0] = Byte.MIN_VALUE;
      for (byte b = 0; b < 8; b++)
        arrayOfByte[i + b] = (byte)(int)(this.count * 8L >>> b * 8); 
      update(arrayOfByte);
      arrayOfByte = new byte[16];
      NTLMEngineImpl.writeULong(arrayOfByte, this.A, 0);
      NTLMEngineImpl.writeULong(arrayOfByte, this.B, 4);
      NTLMEngineImpl.writeULong(arrayOfByte, this.C, 8);
      NTLMEngineImpl.writeULong(arrayOfByte, this.D, 12);
      return arrayOfByte;
    }
    
    protected void processBuffer() {
      int[] arrayOfInt = new int[16];
      int i;
      for (i = 0; i < 16; i++) {
        byte[] arrayOfByte = this.dataBuffer;
        int n = i * 4;
        arrayOfInt[i] = (arrayOfByte[n] & 0xFF) + ((arrayOfByte[n + 1] & 0xFF) << 8) + ((arrayOfByte[n + 2] & 0xFF) << 16) + ((arrayOfByte[n + 3] & 0xFF) << 24);
      } 
      int k = this.A;
      i = this.B;
      int m = this.C;
      int j = this.D;
      round1(arrayOfInt);
      round2(arrayOfInt);
      round3(arrayOfInt);
      this.A += k;
      this.B += i;
      this.C += m;
      this.D += j;
    }
    
    protected void round1(int[] param1ArrayOfint) {
      int i = NTLMEngineImpl.rotintlft(this.A + NTLMEngineImpl.F(this.B, this.C, this.D) + param1ArrayOfint[0], 3);
      this.A = i;
      i = NTLMEngineImpl.rotintlft(this.D + NTLMEngineImpl.F(i, this.B, this.C) + param1ArrayOfint[1], 7);
      this.D = i;
      i = NTLMEngineImpl.rotintlft(this.C + NTLMEngineImpl.F(i, this.A, this.B) + param1ArrayOfint[2], 11);
      this.C = i;
      i = NTLMEngineImpl.rotintlft(this.B + NTLMEngineImpl.F(i, this.D, this.A) + param1ArrayOfint[3], 19);
      this.B = i;
      i = NTLMEngineImpl.rotintlft(this.A + NTLMEngineImpl.F(i, this.C, this.D) + param1ArrayOfint[4], 3);
      this.A = i;
      i = NTLMEngineImpl.rotintlft(this.D + NTLMEngineImpl.F(i, this.B, this.C) + param1ArrayOfint[5], 7);
      this.D = i;
      i = NTLMEngineImpl.rotintlft(this.C + NTLMEngineImpl.F(i, this.A, this.B) + param1ArrayOfint[6], 11);
      this.C = i;
      i = NTLMEngineImpl.rotintlft(this.B + NTLMEngineImpl.F(i, this.D, this.A) + param1ArrayOfint[7], 19);
      this.B = i;
      i = NTLMEngineImpl.rotintlft(this.A + NTLMEngineImpl.F(i, this.C, this.D) + param1ArrayOfint[8], 3);
      this.A = i;
      i = NTLMEngineImpl.rotintlft(this.D + NTLMEngineImpl.F(i, this.B, this.C) + param1ArrayOfint[9], 7);
      this.D = i;
      i = NTLMEngineImpl.rotintlft(this.C + NTLMEngineImpl.F(i, this.A, this.B) + param1ArrayOfint[10], 11);
      this.C = i;
      i = NTLMEngineImpl.rotintlft(this.B + NTLMEngineImpl.F(i, this.D, this.A) + param1ArrayOfint[11], 19);
      this.B = i;
      i = NTLMEngineImpl.rotintlft(this.A + NTLMEngineImpl.F(i, this.C, this.D) + param1ArrayOfint[12], 3);
      this.A = i;
      i = NTLMEngineImpl.rotintlft(this.D + NTLMEngineImpl.F(i, this.B, this.C) + param1ArrayOfint[13], 7);
      this.D = i;
      i = NTLMEngineImpl.rotintlft(this.C + NTLMEngineImpl.F(i, this.A, this.B) + param1ArrayOfint[14], 11);
      this.C = i;
      this.B = NTLMEngineImpl.rotintlft(this.B + NTLMEngineImpl.F(i, this.D, this.A) + param1ArrayOfint[15], 19);
    }
    
    protected void round2(int[] param1ArrayOfint) {
      int i = NTLMEngineImpl.rotintlft(this.A + NTLMEngineImpl.G(this.B, this.C, this.D) + param1ArrayOfint[0] + 1518500249, 3);
      this.A = i;
      i = NTLMEngineImpl.rotintlft(this.D + NTLMEngineImpl.G(i, this.B, this.C) + param1ArrayOfint[4] + 1518500249, 5);
      this.D = i;
      i = NTLMEngineImpl.rotintlft(this.C + NTLMEngineImpl.G(i, this.A, this.B) + param1ArrayOfint[8] + 1518500249, 9);
      this.C = i;
      i = NTLMEngineImpl.rotintlft(this.B + NTLMEngineImpl.G(i, this.D, this.A) + param1ArrayOfint[12] + 1518500249, 13);
      this.B = i;
      i = NTLMEngineImpl.rotintlft(this.A + NTLMEngineImpl.G(i, this.C, this.D) + param1ArrayOfint[1] + 1518500249, 3);
      this.A = i;
      i = NTLMEngineImpl.rotintlft(this.D + NTLMEngineImpl.G(i, this.B, this.C) + param1ArrayOfint[5] + 1518500249, 5);
      this.D = i;
      i = NTLMEngineImpl.rotintlft(this.C + NTLMEngineImpl.G(i, this.A, this.B) + param1ArrayOfint[9] + 1518500249, 9);
      this.C = i;
      i = NTLMEngineImpl.rotintlft(this.B + NTLMEngineImpl.G(i, this.D, this.A) + param1ArrayOfint[13] + 1518500249, 13);
      this.B = i;
      i = NTLMEngineImpl.rotintlft(this.A + NTLMEngineImpl.G(i, this.C, this.D) + param1ArrayOfint[2] + 1518500249, 3);
      this.A = i;
      i = NTLMEngineImpl.rotintlft(this.D + NTLMEngineImpl.G(i, this.B, this.C) + param1ArrayOfint[6] + 1518500249, 5);
      this.D = i;
      i = NTLMEngineImpl.rotintlft(this.C + NTLMEngineImpl.G(i, this.A, this.B) + param1ArrayOfint[10] + 1518500249, 9);
      this.C = i;
      i = NTLMEngineImpl.rotintlft(this.B + NTLMEngineImpl.G(i, this.D, this.A) + param1ArrayOfint[14] + 1518500249, 13);
      this.B = i;
      i = NTLMEngineImpl.rotintlft(this.A + NTLMEngineImpl.G(i, this.C, this.D) + param1ArrayOfint[3] + 1518500249, 3);
      this.A = i;
      i = NTLMEngineImpl.rotintlft(this.D + NTLMEngineImpl.G(i, this.B, this.C) + param1ArrayOfint[7] + 1518500249, 5);
      this.D = i;
      i = NTLMEngineImpl.rotintlft(this.C + NTLMEngineImpl.G(i, this.A, this.B) + param1ArrayOfint[11] + 1518500249, 9);
      this.C = i;
      this.B = NTLMEngineImpl.rotintlft(this.B + NTLMEngineImpl.G(i, this.D, this.A) + param1ArrayOfint[15] + 1518500249, 13);
    }
    
    protected void round3(int[] param1ArrayOfint) {
      int i = NTLMEngineImpl.rotintlft(this.A + NTLMEngineImpl.H(this.B, this.C, this.D) + param1ArrayOfint[0] + 1859775393, 3);
      this.A = i;
      i = NTLMEngineImpl.rotintlft(this.D + NTLMEngineImpl.H(i, this.B, this.C) + param1ArrayOfint[8] + 1859775393, 9);
      this.D = i;
      i = NTLMEngineImpl.rotintlft(this.C + NTLMEngineImpl.H(i, this.A, this.B) + param1ArrayOfint[4] + 1859775393, 11);
      this.C = i;
      i = NTLMEngineImpl.rotintlft(this.B + NTLMEngineImpl.H(i, this.D, this.A) + param1ArrayOfint[12] + 1859775393, 15);
      this.B = i;
      i = NTLMEngineImpl.rotintlft(this.A + NTLMEngineImpl.H(i, this.C, this.D) + param1ArrayOfint[2] + 1859775393, 3);
      this.A = i;
      i = NTLMEngineImpl.rotintlft(this.D + NTLMEngineImpl.H(i, this.B, this.C) + param1ArrayOfint[10] + 1859775393, 9);
      this.D = i;
      i = NTLMEngineImpl.rotintlft(this.C + NTLMEngineImpl.H(i, this.A, this.B) + param1ArrayOfint[6] + 1859775393, 11);
      this.C = i;
      i = NTLMEngineImpl.rotintlft(this.B + NTLMEngineImpl.H(i, this.D, this.A) + param1ArrayOfint[14] + 1859775393, 15);
      this.B = i;
      i = NTLMEngineImpl.rotintlft(this.A + NTLMEngineImpl.H(i, this.C, this.D) + param1ArrayOfint[1] + 1859775393, 3);
      this.A = i;
      i = NTLMEngineImpl.rotintlft(this.D + NTLMEngineImpl.H(i, this.B, this.C) + param1ArrayOfint[9] + 1859775393, 9);
      this.D = i;
      i = NTLMEngineImpl.rotintlft(this.C + NTLMEngineImpl.H(i, this.A, this.B) + param1ArrayOfint[5] + 1859775393, 11);
      this.C = i;
      i = NTLMEngineImpl.rotintlft(this.B + NTLMEngineImpl.H(i, this.D, this.A) + param1ArrayOfint[13] + 1859775393, 15);
      this.B = i;
      i = NTLMEngineImpl.rotintlft(this.A + NTLMEngineImpl.H(i, this.C, this.D) + param1ArrayOfint[3] + 1859775393, 3);
      this.A = i;
      i = NTLMEngineImpl.rotintlft(this.D + NTLMEngineImpl.H(i, this.B, this.C) + param1ArrayOfint[11] + 1859775393, 9);
      this.D = i;
      i = NTLMEngineImpl.rotintlft(this.C + NTLMEngineImpl.H(i, this.A, this.B) + param1ArrayOfint[7] + 1859775393, 11);
      this.C = i;
      this.B = NTLMEngineImpl.rotintlft(this.B + NTLMEngineImpl.H(i, this.D, this.A) + param1ArrayOfint[15] + 1859775393, 15);
    }
    
    void update(byte[] param1ArrayOfbyte) {
      int j = (int)(this.count & 0x3FL);
      int i = 0;
      while (true) {
        int k = param1ArrayOfbyte.length;
        byte[] arrayOfByte = this.dataBuffer;
        if (k - i + j >= arrayOfByte.length) {
          k = arrayOfByte.length - j;
          System.arraycopy(param1ArrayOfbyte, i, arrayOfByte, j, k);
          this.count += k;
          i += k;
          processBuffer();
          j = 0;
          continue;
        } 
        if (i < param1ArrayOfbyte.length) {
          k = param1ArrayOfbyte.length - i;
          System.arraycopy(param1ArrayOfbyte, i, arrayOfByte, j, k);
          this.count += k;
        } 
        return;
      } 
    }
  }
  
  public static class NTLMEngineException extends Exception {
    public NTLMEngineException(String param1String) {
      super(param1String);
    }
    
    public NTLMEngineException(String param1String, Throwable param1Throwable) {
      super(param1String, param1Throwable);
    }
  }
  
  static class NTLMMessage {
    private int currentOutputPosition;
    
    private byte[] messageContents = null;
    
    NTLMMessage() {
      this.currentOutputPosition = 0;
    }
    
    NTLMMessage(String param1String, int param1Int) throws NTLMEngineImpl.NTLMEngineException {
      int i = 0;
      this.currentOutputPosition = 0;
      byte[] arrayOfByte = Base64.decode(param1String.getBytes(NTLMEngineImpl.DEFAULT_CHARSET), 2);
      this.messageContents = arrayOfByte;
      if (arrayOfByte.length >= NTLMEngineImpl.SIGNATURE.length) {
        while (i < NTLMEngineImpl.SIGNATURE.length) {
          if (this.messageContents[i] == NTLMEngineImpl.SIGNATURE[i]) {
            i++;
            continue;
          } 
          throw new NTLMEngineImpl.NTLMEngineException("NTLM message expected - instead got unrecognized bytes");
        } 
        i = readULong(NTLMEngineImpl.SIGNATURE.length);
        if (i == param1Int) {
          this.currentOutputPosition = this.messageContents.length;
          return;
        } 
        throw new NTLMEngineImpl.NTLMEngineException("NTLM type " + Integer.toString(param1Int) + " message expected - instead got type " + Integer.toString(i));
      } 
      throw new NTLMEngineImpl.NTLMEngineException("NTLM message decoding error - packet too short");
    }
    
    protected void addByte(byte param1Byte) {
      byte[] arrayOfByte = this.messageContents;
      int i = this.currentOutputPosition;
      arrayOfByte[i] = param1Byte;
      this.currentOutputPosition = i + 1;
    }
    
    protected void addBytes(byte[] param1ArrayOfbyte) {
      if (param1ArrayOfbyte == null)
        return; 
      int i = param1ArrayOfbyte.length;
      for (byte b = 0; b < i; b++) {
        byte b1 = param1ArrayOfbyte[b];
        byte[] arrayOfByte = this.messageContents;
        int j = this.currentOutputPosition;
        arrayOfByte[j] = b1;
        this.currentOutputPosition = j + 1;
      } 
    }
    
    protected void addULong(int param1Int) {
      addByte((byte)(param1Int & 0xFF));
      addByte((byte)(param1Int >> 8 & 0xFF));
      addByte((byte)(param1Int >> 16 & 0xFF));
      addByte((byte)(param1Int >> 24 & 0xFF));
    }
    
    protected void addUShort(int param1Int) {
      addByte((byte)(param1Int & 0xFF));
      addByte((byte)(param1Int >> 8 & 0xFF));
    }
    
    protected int getMessageLength() {
      return this.currentOutputPosition;
    }
    
    protected int getPreambleLength() {
      return NTLMEngineImpl.SIGNATURE.length + 4;
    }
    
    String getResponse() {
      byte[] arrayOfByte2 = this.messageContents;
      int j = arrayOfByte2.length;
      int i = this.currentOutputPosition;
      byte[] arrayOfByte1 = arrayOfByte2;
      if (j > i) {
        arrayOfByte1 = new byte[i];
        System.arraycopy(arrayOfByte2, 0, arrayOfByte1, 0, i);
      } 
      return Base64.encodeToString(arrayOfByte1, 2);
    }
    
    protected void prepareResponse(int param1Int1, int param1Int2) {
      this.messageContents = new byte[param1Int1];
      this.currentOutputPosition = 0;
      addBytes(NTLMEngineImpl.SIGNATURE);
      addULong(param1Int2);
    }
    
    protected byte readByte(int param1Int) throws NTLMEngineImpl.NTLMEngineException {
      byte[] arrayOfByte = this.messageContents;
      if (arrayOfByte.length >= param1Int + 1)
        return arrayOfByte[param1Int]; 
      throw new NTLMEngineImpl.NTLMEngineException("NTLM: Message too short");
    }
    
    protected void readBytes(byte[] param1ArrayOfbyte, int param1Int) throws NTLMEngineImpl.NTLMEngineException {
      byte[] arrayOfByte = this.messageContents;
      if (arrayOfByte.length >= param1ArrayOfbyte.length + param1Int) {
        System.arraycopy(arrayOfByte, param1Int, param1ArrayOfbyte, 0, param1ArrayOfbyte.length);
        return;
      } 
      throw new NTLMEngineImpl.NTLMEngineException("NTLM: Message too short");
    }
    
    protected byte[] readSecurityBuffer(int param1Int) throws NTLMEngineImpl.NTLMEngineException {
      return NTLMEngineImpl.readSecurityBuffer(this.messageContents, param1Int);
    }
    
    protected int readULong(int param1Int) throws NTLMEngineImpl.NTLMEngineException {
      return NTLMEngineImpl.readULong(this.messageContents, param1Int);
    }
    
    protected int readUShort(int param1Int) throws NTLMEngineImpl.NTLMEngineException {
      return NTLMEngineImpl.readUShort(this.messageContents, param1Int);
    }
  }
  
  static class Type1Message extends NTLMMessage {
    private final byte[] domainBytes;
    
    private final byte[] hostBytes;
    
    Type1Message() {
      this.hostBytes = null;
      this.domainBytes = null;
    }
    
    Type1Message(String param1String1, String param1String2) throws NTLMEngineImpl.NTLMEngineException {
      if (NTLMEngineImpl.UNICODE_LITTLE_UNMARKED != null) {
        byte[] arrayOfByte;
        String str2 = NTLMEngineImpl.convertHost(param1String2);
        String str1 = NTLMEngineImpl.convertDomain(param1String1);
        param1String2 = null;
        if (str2 != null) {
          arrayOfByte = str2.getBytes(NTLMEngineImpl.UNICODE_LITTLE_UNMARKED);
        } else {
          param1String1 = null;
        } 
        this.hostBytes = (byte[])param1String1;
        param1String1 = param1String2;
        if (str1 != null)
          arrayOfByte = str1.toUpperCase(Locale.ROOT).getBytes(NTLMEngineImpl.UNICODE_LITTLE_UNMARKED); 
        this.domainBytes = arrayOfByte;
        return;
      } 
      throw new NTLMEngineImpl.NTLMEngineException("Unicode not supported");
    }
    
    String getResponse() {
      prepareResponse(40, 1);
      addULong(-1576500735);
      addUShort(0);
      addUShort(0);
      addULong(40);
      addUShort(0);
      addUShort(0);
      addULong(40);
      addUShort(261);
      addULong(2600);
      addUShort(3840);
      byte[] arrayOfByte = this.hostBytes;
      if (arrayOfByte != null)
        addBytes(arrayOfByte); 
      arrayOfByte = this.domainBytes;
      if (arrayOfByte != null)
        addBytes(arrayOfByte); 
      return super.getResponse();
    }
  }
  
  static class Type2Message extends NTLMMessage {
    protected byte[] challenge;
    
    protected int flags;
    
    protected String target;
    
    protected byte[] targetInfo;
    
    Type2Message(String param1String) throws NTLMEngineImpl.NTLMEngineException {
      super(param1String, 2);
      byte[] arrayOfByte = new byte[8];
      this.challenge = arrayOfByte;
      readBytes(arrayOfByte, 24);
      int i = readULong(20);
      this.flags = i;
      if ((i & 0x1) != 0) {
        this.target = null;
        if (getMessageLength() >= 20) {
          byte[] arrayOfByte1 = readSecurityBuffer(12);
          if (arrayOfByte1.length != 0)
            try {
              String str = new String();
              this(arrayOfByte1, "UnicodeLittleUnmarked");
              this.target = str;
            } catch (UnsupportedEncodingException unsupportedEncodingException) {
              throw new NTLMEngineImpl.NTLMEngineException(unsupportedEncodingException.getMessage(), unsupportedEncodingException);
            }  
        } 
        this.targetInfo = null;
        if (getMessageLength() >= 48) {
          arrayOfByte = readSecurityBuffer(40);
          if (arrayOfByte.length != 0)
            this.targetInfo = arrayOfByte; 
        } 
        return;
      } 
      throw new NTLMEngineImpl.NTLMEngineException("NTLM type 2 message indicates no support for Unicode. Flags are: " + Integer.toString(this.flags));
    }
    
    byte[] getChallenge() {
      return this.challenge;
    }
    
    int getFlags() {
      return this.flags;
    }
    
    String getTarget() {
      return this.target;
    }
    
    byte[] getTargetInfo() {
      return this.targetInfo;
    }
  }
  
  static class Type3Message extends NTLMMessage {
    protected byte[] domainBytes;
    
    protected byte[] hostBytes;
    
    protected byte[] lmResp;
    
    protected byte[] ntResp;
    
    protected byte[] sessionKey;
    
    protected int type2Flags;
    
    protected byte[] userBytes;
    
    Type3Message(String param1String1, String param1String2, String param1String3, String param1String4, byte[] param1ArrayOfbyte1, int param1Int, String param1String5, byte[] param1ArrayOfbyte2) throws NTLMEngineImpl.NTLMEngineException {
      byte[] arrayOfByte;
      this.type2Flags = param1Int;
      String str2 = NTLMEngineImpl.convertHost(param1String2);
      String str1 = NTLMEngineImpl.convertDomain(param1String1);
      NTLMEngineImpl.CipherGen cipherGen = new NTLMEngineImpl.CipherGen(str1, param1String3, param1String4, param1ArrayOfbyte1, param1String5, param1ArrayOfbyte2);
      if ((0x800000 & param1Int) != 0 && param1ArrayOfbyte2 != null && param1String5 != null) {
        try {
          this.ntResp = cipherGen.getNTLMv2Response();
          this.lmResp = cipherGen.getLMv2Response();
          if ((param1Int & 0x80) != 0) {
            arrayOfByte = cipherGen.getLanManagerSessionKey();
          } else {
            arrayOfByte = cipherGen.getNTLMv2UserSessionKey();
          } 
        } catch (NTLMEngineException nTLMEngineException) {
          this.ntResp = new byte[0];
          this.lmResp = cipherGen.getLMResponse();
          if ((param1Int & 0x80) != 0) {
            arrayOfByte = cipherGen.getLanManagerSessionKey();
          } else {
            arrayOfByte = cipherGen.getLMUserSessionKey();
          } 
        } 
      } else if ((0x80000 & param1Int) != 0) {
        this.ntResp = cipherGen.getNTLM2SessionResponse();
        this.lmResp = cipherGen.getLM2SessionResponse();
        if ((param1Int & 0x80) != 0) {
          arrayOfByte = cipherGen.getLanManagerSessionKey();
        } else {
          arrayOfByte = cipherGen.getNTLM2SessionResponseUserSessionKey();
        } 
      } else {
        this.ntResp = cipherGen.getNTLMResponse();
        this.lmResp = cipherGen.getLMResponse();
        if ((param1Int & 0x80) != 0) {
          arrayOfByte = cipherGen.getLanManagerSessionKey();
        } else {
          arrayOfByte = cipherGen.getNTLMUserSessionKey();
        } 
      } 
      param1String2 = null;
      if ((param1Int & 0x10) != 0) {
        if ((param1Int & 0x40000000) != 0) {
          this.sessionKey = NTLMEngineImpl.RC4(cipherGen.getSecondaryKey(), arrayOfByte);
        } else {
          this.sessionKey = arrayOfByte;
        } 
      } else {
        this.sessionKey = null;
      } 
      if (NTLMEngineImpl.UNICODE_LITTLE_UNMARKED != null) {
        byte[] arrayOfByte1;
        if (str2 != null) {
          arrayOfByte = str2.getBytes(NTLMEngineImpl.UNICODE_LITTLE_UNMARKED);
        } else {
          arrayOfByte = null;
        } 
        this.hostBytes = arrayOfByte;
        String str = param1String2;
        if (str1 != null)
          arrayOfByte1 = str1.toUpperCase(Locale.ROOT).getBytes(NTLMEngineImpl.UNICODE_LITTLE_UNMARKED); 
        this.domainBytes = arrayOfByte1;
        this.userBytes = param1String3.getBytes(NTLMEngineImpl.UNICODE_LITTLE_UNMARKED);
        return;
      } 
      throw new NTLMEngineImpl.NTLMEngineException("Unicode not supported");
    }
    
    String getResponse() {
      byte b;
      int m = this.ntResp.length;
      int k = this.lmResp.length;
      byte[] arrayOfByte = this.domainBytes;
      int j = 0;
      if (arrayOfByte != null) {
        i = arrayOfByte.length;
      } else {
        i = 0;
      } 
      arrayOfByte = this.hostBytes;
      if (arrayOfByte != null) {
        b = arrayOfByte.length;
      } else {
        b = 0;
      } 
      int n = this.userBytes.length;
      arrayOfByte = this.sessionKey;
      if (arrayOfByte != null)
        j = arrayOfByte.length; 
      int i2 = k + 72;
      int i1 = i2 + m;
      int i5 = i1 + i;
      int i3 = i5 + n;
      int i4 = i3 + b;
      prepareResponse(i4 + j, 3);
      addUShort(k);
      addUShort(k);
      addULong(72);
      addUShort(m);
      addUShort(m);
      addULong(i2);
      addUShort(i);
      addUShort(i);
      addULong(i1);
      addUShort(n);
      addUShort(n);
      addULong(i5);
      addUShort(b);
      addUShort(b);
      addULong(i3);
      addUShort(j);
      addUShort(j);
      addULong(i4);
      int i = this.type2Flags;
      addULong(i & 0x4 | 0x80280 & i | 0x2000000 | 0x8000 & i | i & 0x20 | i & 0x10 | 0x20000000 & i | Integer.MIN_VALUE & i | 0x40000000 & i | 0x800000 & i | i & 0x1);
      addUShort(261);
      addULong(2600);
      addUShort(3840);
      addBytes(this.lmResp);
      addBytes(this.ntResp);
      addBytes(this.domainBytes);
      addBytes(this.userBytes);
      addBytes(this.hostBytes);
      arrayOfByte = this.sessionKey;
      if (arrayOfByte != null)
        addBytes(arrayOfByte); 
      return super.getResponse();
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\auth\NTLMEngineImpl.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */