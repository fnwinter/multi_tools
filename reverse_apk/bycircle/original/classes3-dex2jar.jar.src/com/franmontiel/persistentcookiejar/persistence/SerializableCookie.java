package com.franmontiel.persistentcookiejar.persistence;

import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.io.Serializable;
import okhttp3.Cookie;

public class SerializableCookie implements Serializable {
  private static long NON_VALID_EXPIRES_AT = -1L;
  
  private static final String TAG = "SerializableCookie";
  
  private static final long serialVersionUID = -8594045714036645534L;
  
  private transient Cookie cookie;
  
  private static String byteArrayToHexString(byte[] paramArrayOfbyte) {
    StringBuilder stringBuilder = new StringBuilder(paramArrayOfbyte.length * 2);
    int i = paramArrayOfbyte.length;
    for (byte b = 0; b < i; b++) {
      int j = paramArrayOfbyte[b] & 0xFF;
      if (j < 16)
        stringBuilder.append('0'); 
      stringBuilder.append(Integer.toHexString(j));
    } 
    return stringBuilder.toString();
  }
  
  private static byte[] hexStringToByteArray(String paramString) {
    int i = paramString.length();
    byte[] arrayOfByte = new byte[i / 2];
    for (byte b = 0; b < i; b += 2)
      arrayOfByte[b / 2] = (byte)((Character.digit(paramString.charAt(b), 16) << 4) + Character.digit(paramString.charAt(b + 1), 16)); 
    return arrayOfByte;
  }
  
  private void readObject(ObjectInputStream paramObjectInputStream) throws IOException, ClassNotFoundException {
    Cookie.Builder builder = new Cookie.Builder();
    builder.name((String)paramObjectInputStream.readObject());
    builder.value((String)paramObjectInputStream.readObject());
    long l = paramObjectInputStream.readLong();
    if (l != NON_VALID_EXPIRES_AT)
      builder.expiresAt(l); 
    String str = (String)paramObjectInputStream.readObject();
    builder.domain(str);
    builder.path((String)paramObjectInputStream.readObject());
    if (paramObjectInputStream.readBoolean())
      builder.secure(); 
    if (paramObjectInputStream.readBoolean())
      builder.httpOnly(); 
    if (paramObjectInputStream.readBoolean())
      builder.hostOnlyDomain(str); 
    this.cookie = builder.build();
  }
  
  private void writeObject(ObjectOutputStream paramObjectOutputStream) throws IOException {
    long l;
    paramObjectOutputStream.writeObject(this.cookie.name());
    paramObjectOutputStream.writeObject(this.cookie.value());
    if (this.cookie.persistent()) {
      l = this.cookie.expiresAt();
    } else {
      l = NON_VALID_EXPIRES_AT;
    } 
    paramObjectOutputStream.writeLong(l);
    paramObjectOutputStream.writeObject(this.cookie.domain());
    paramObjectOutputStream.writeObject(this.cookie.path());
    paramObjectOutputStream.writeBoolean(this.cookie.secure());
    paramObjectOutputStream.writeBoolean(this.cookie.httpOnly());
    paramObjectOutputStream.writeBoolean(this.cookie.hostOnly());
  }
  
  public Cookie decode(String paramString) {
    // Byte code:
    //   0: new java/io/ByteArrayInputStream
    //   3: dup
    //   4: aload_1
    //   5: invokestatic hexStringToByteArray : (Ljava/lang/String;)[B
    //   8: invokespecial <init> : ([B)V
    //   11: astore_1
    //   12: aconst_null
    //   13: astore #4
    //   15: aconst_null
    //   16: astore #5
    //   18: new java/io/ObjectInputStream
    //   21: astore_2
    //   22: aload_2
    //   23: aload_1
    //   24: invokespecial <init> : (Ljava/io/InputStream;)V
    //   27: aload_2
    //   28: astore_1
    //   29: aload_2
    //   30: invokevirtual readObject : ()Ljava/lang/Object;
    //   33: checkcast com/franmontiel/persistentcookiejar/persistence/SerializableCookie
    //   36: getfield cookie : Lokhttp3/Cookie;
    //   39: astore_3
    //   40: aload_3
    //   41: astore_1
    //   42: aload_2
    //   43: invokevirtual close : ()V
    //   46: aload_3
    //   47: astore_1
    //   48: goto -> 146
    //   51: astore_2
    //   52: getstatic com/franmontiel/persistentcookiejar/persistence/SerializableCookie.TAG : Ljava/lang/String;
    //   55: ldc 'Stream not closed in decodeCookie'
    //   57: aload_2
    //   58: invokestatic d : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    //   61: pop
    //   62: goto -> 146
    //   65: astore_3
    //   66: goto -> 82
    //   69: astore_3
    //   70: goto -> 117
    //   73: astore_2
    //   74: aconst_null
    //   75: astore_1
    //   76: goto -> 149
    //   79: astore_3
    //   80: aconst_null
    //   81: astore_2
    //   82: aload_2
    //   83: astore_1
    //   84: getstatic com/franmontiel/persistentcookiejar/persistence/SerializableCookie.TAG : Ljava/lang/String;
    //   87: ldc 'ClassNotFoundException in decodeCookie'
    //   89: aload_3
    //   90: invokestatic d : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    //   93: pop
    //   94: aload #4
    //   96: astore_1
    //   97: aload_2
    //   98: ifnull -> 146
    //   101: aload #5
    //   103: astore_1
    //   104: aload_2
    //   105: invokevirtual close : ()V
    //   108: aload #4
    //   110: astore_1
    //   111: goto -> 146
    //   114: astore_3
    //   115: aconst_null
    //   116: astore_2
    //   117: aload_2
    //   118: astore_1
    //   119: getstatic com/franmontiel/persistentcookiejar/persistence/SerializableCookie.TAG : Ljava/lang/String;
    //   122: ldc 'IOException in decodeCookie'
    //   124: aload_3
    //   125: invokestatic d : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    //   128: pop
    //   129: aload #4
    //   131: astore_1
    //   132: aload_2
    //   133: ifnull -> 146
    //   136: aload #5
    //   138: astore_1
    //   139: aload_2
    //   140: invokevirtual close : ()V
    //   143: aload #4
    //   145: astore_1
    //   146: aload_1
    //   147: areturn
    //   148: astore_2
    //   149: aload_1
    //   150: ifnull -> 171
    //   153: aload_1
    //   154: invokevirtual close : ()V
    //   157: goto -> 171
    //   160: astore_1
    //   161: getstatic com/franmontiel/persistentcookiejar/persistence/SerializableCookie.TAG : Ljava/lang/String;
    //   164: ldc 'Stream not closed in decodeCookie'
    //   166: aload_1
    //   167: invokestatic d : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    //   170: pop
    //   171: aload_2
    //   172: athrow
    // Exception table:
    //   from	to	target	type
    //   18	27	114	java/io/IOException
    //   18	27	79	java/lang/ClassNotFoundException
    //   18	27	73	finally
    //   29	40	69	java/io/IOException
    //   29	40	65	java/lang/ClassNotFoundException
    //   29	40	148	finally
    //   42	46	51	java/io/IOException
    //   84	94	148	finally
    //   104	108	51	java/io/IOException
    //   119	129	148	finally
    //   139	143	51	java/io/IOException
    //   153	157	160	java/io/IOException
  }
  
  public String encode(Cookie paramCookie) {
    // Byte code:
    //   0: aload_0
    //   1: aload_1
    //   2: putfield cookie : Lokhttp3/Cookie;
    //   5: new java/io/ByteArrayOutputStream
    //   8: dup
    //   9: invokespecial <init> : ()V
    //   12: astore #4
    //   14: aconst_null
    //   15: astore_3
    //   16: new java/io/ObjectOutputStream
    //   19: astore_2
    //   20: aload_2
    //   21: aload #4
    //   23: invokespecial <init> : (Ljava/io/OutputStream;)V
    //   26: aload_2
    //   27: astore_1
    //   28: aload_2
    //   29: aload_0
    //   30: invokevirtual writeObject : (Ljava/lang/Object;)V
    //   33: aload_2
    //   34: invokevirtual close : ()V
    //   37: goto -> 51
    //   40: astore_1
    //   41: getstatic com/franmontiel/persistentcookiejar/persistence/SerializableCookie.TAG : Ljava/lang/String;
    //   44: ldc 'Stream not closed in encodeCookie'
    //   46: aload_1
    //   47: invokestatic d : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    //   50: pop
    //   51: aload #4
    //   53: invokevirtual toByteArray : ()[B
    //   56: invokestatic byteArrayToHexString : ([B)Ljava/lang/String;
    //   59: areturn
    //   60: astore_3
    //   61: goto -> 71
    //   64: astore_1
    //   65: goto -> 112
    //   68: astore_3
    //   69: aconst_null
    //   70: astore_2
    //   71: aload_2
    //   72: astore_1
    //   73: getstatic com/franmontiel/persistentcookiejar/persistence/SerializableCookie.TAG : Ljava/lang/String;
    //   76: ldc 'IOException in encodeCookie'
    //   78: aload_3
    //   79: invokestatic d : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    //   82: pop
    //   83: aload_2
    //   84: ifnull -> 105
    //   87: aload_2
    //   88: invokevirtual close : ()V
    //   91: goto -> 105
    //   94: astore_1
    //   95: getstatic com/franmontiel/persistentcookiejar/persistence/SerializableCookie.TAG : Ljava/lang/String;
    //   98: ldc 'Stream not closed in encodeCookie'
    //   100: aload_1
    //   101: invokestatic d : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    //   104: pop
    //   105: aconst_null
    //   106: areturn
    //   107: astore_2
    //   108: aload_1
    //   109: astore_3
    //   110: aload_2
    //   111: astore_1
    //   112: aload_3
    //   113: ifnull -> 134
    //   116: aload_3
    //   117: invokevirtual close : ()V
    //   120: goto -> 134
    //   123: astore_2
    //   124: getstatic com/franmontiel/persistentcookiejar/persistence/SerializableCookie.TAG : Ljava/lang/String;
    //   127: ldc 'Stream not closed in encodeCookie'
    //   129: aload_2
    //   130: invokestatic d : (Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    //   133: pop
    //   134: aload_1
    //   135: athrow
    // Exception table:
    //   from	to	target	type
    //   16	26	68	java/io/IOException
    //   16	26	64	finally
    //   28	33	60	java/io/IOException
    //   28	33	107	finally
    //   33	37	40	java/io/IOException
    //   73	83	107	finally
    //   87	91	94	java/io/IOException
    //   116	120	123	java/io/IOException
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\franmontiel\persistentcookiejar\persistence\SerializableCookie.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */