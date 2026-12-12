package com.google.zxing.common;

import java.nio.charset.Charset;
import java.nio.charset.CharsetEncoder;
import java.nio.charset.UnsupportedCharsetException;
import java.util.ArrayList;
import java.util.List;

public final class ECIEncoderSet {
  static final boolean $assertionsDisabled = false;
  
  private static final List<CharsetEncoder> ENCODERS = new ArrayList<>();
  
  private final CharsetEncoder[] encoders;
  
  private final int priorityEncoderIndex;
  
  static {
    byte b = 0;
    while (true) {
      if (b < 20) {
        (new String[20])[0] = "IBM437";
        (new String[20])[1] = "ISO-8859-2";
        (new String[20])[2] = "ISO-8859-3";
        (new String[20])[3] = "ISO-8859-4";
        (new String[20])[4] = "ISO-8859-5";
        (new String[20])[5] = "ISO-8859-6";
        (new String[20])[6] = "ISO-8859-7";
        (new String[20])[7] = "ISO-8859-8";
        (new String[20])[8] = "ISO-8859-9";
        (new String[20])[9] = "ISO-8859-10";
        (new String[20])[10] = "ISO-8859-11";
        (new String[20])[11] = "ISO-8859-13";
        (new String[20])[12] = "ISO-8859-14";
        (new String[20])[13] = "ISO-8859-15";
        (new String[20])[14] = "ISO-8859-16";
        (new String[20])[15] = "windows-1250";
        (new String[20])[16] = "windows-1251";
        (new String[20])[17] = "windows-1252";
        (new String[20])[18] = "windows-1256";
        (new String[20])[19] = "Shift_JIS";
        String str = (new String[20])[b];
        if (CharacterSetECI.getCharacterSetECIByName(str) != null)
          try {
            ENCODERS.add(Charset.forName(str).newEncoder());
          } catch (UnsupportedCharsetException unsupportedCharsetException) {} 
        b++;
        continue;
      } 
      return;
    } 
  }
  
  public ECIEncoderSet(String paramString, Charset paramCharset, int paramInt) {
    // Byte code:
    //   0: aload_0
    //   1: invokespecial <init> : ()V
    //   4: new java/util/ArrayList
    //   7: dup
    //   8: invokespecial <init> : ()V
    //   11: astore #10
    //   13: aload #10
    //   15: getstatic java/nio/charset/StandardCharsets.ISO_8859_1 : Ljava/nio/charset/Charset;
    //   18: invokevirtual newEncoder : ()Ljava/nio/charset/CharsetEncoder;
    //   21: invokeinterface add : (Ljava/lang/Object;)Z
    //   26: pop
    //   27: iconst_0
    //   28: istore #9
    //   30: aload_2
    //   31: ifnull -> 52
    //   34: aload_2
    //   35: invokevirtual name : ()Ljava/lang/String;
    //   38: ldc 'UTF'
    //   40: invokevirtual startsWith : (Ljava/lang/String;)Z
    //   43: ifeq -> 52
    //   46: iconst_1
    //   47: istore #5
    //   49: goto -> 55
    //   52: iconst_0
    //   53: istore #5
    //   55: iconst_0
    //   56: istore #6
    //   58: iload #5
    //   60: istore #7
    //   62: iload #6
    //   64: aload_1
    //   65: invokevirtual length : ()I
    //   68: if_icmpge -> 221
    //   71: aload #10
    //   73: invokeinterface iterator : ()Ljava/util/Iterator;
    //   78: astore #11
    //   80: aload #11
    //   82: invokeinterface hasNext : ()Z
    //   87: ifeq -> 132
    //   90: aload #11
    //   92: invokeinterface next : ()Ljava/lang/Object;
    //   97: checkcast java/nio/charset/CharsetEncoder
    //   100: astore #12
    //   102: aload_1
    //   103: iload #6
    //   105: invokevirtual charAt : (I)C
    //   108: istore #4
    //   110: iload #4
    //   112: iload_3
    //   113: if_icmpeq -> 126
    //   116: aload #12
    //   118: iload #4
    //   120: invokevirtual canEncode : (C)Z
    //   123: ifeq -> 80
    //   126: iconst_1
    //   127: istore #5
    //   129: goto -> 135
    //   132: iconst_0
    //   133: istore #5
    //   135: iload #5
    //   137: istore #8
    //   139: iload #5
    //   141: ifne -> 207
    //   144: getstatic com/google/zxing/common/ECIEncoderSet.ENCODERS : Ljava/util/List;
    //   147: invokeinterface iterator : ()Ljava/util/Iterator;
    //   152: astore #12
    //   154: iload #5
    //   156: istore #8
    //   158: aload #12
    //   160: invokeinterface hasNext : ()Z
    //   165: ifeq -> 207
    //   168: aload #12
    //   170: invokeinterface next : ()Ljava/lang/Object;
    //   175: checkcast java/nio/charset/CharsetEncoder
    //   178: astore #11
    //   180: aload #11
    //   182: aload_1
    //   183: iload #6
    //   185: invokevirtual charAt : (I)C
    //   188: invokevirtual canEncode : (C)Z
    //   191: ifeq -> 154
    //   194: aload #10
    //   196: aload #11
    //   198: invokeinterface add : (Ljava/lang/Object;)Z
    //   203: pop
    //   204: iconst_1
    //   205: istore #8
    //   207: iload #8
    //   209: ifne -> 215
    //   212: iconst_1
    //   213: istore #7
    //   215: iinc #6, 1
    //   218: goto -> 62
    //   221: aload #10
    //   223: invokeinterface size : ()I
    //   228: iconst_1
    //   229: if_icmpne -> 262
    //   232: iload #7
    //   234: ifne -> 262
    //   237: aload_0
    //   238: iconst_1
    //   239: anewarray java/nio/charset/CharsetEncoder
    //   242: dup
    //   243: iconst_0
    //   244: aload #10
    //   246: iconst_0
    //   247: invokeinterface get : (I)Ljava/lang/Object;
    //   252: checkcast java/nio/charset/CharsetEncoder
    //   255: aastore
    //   256: putfield encoders : [Ljava/nio/charset/CharsetEncoder;
    //   259: goto -> 349
    //   262: aload_0
    //   263: aload #10
    //   265: invokeinterface size : ()I
    //   270: iconst_2
    //   271: iadd
    //   272: anewarray java/nio/charset/CharsetEncoder
    //   275: putfield encoders : [Ljava/nio/charset/CharsetEncoder;
    //   278: aload #10
    //   280: invokeinterface iterator : ()Ljava/util/Iterator;
    //   285: astore #10
    //   287: iconst_0
    //   288: istore_3
    //   289: aload #10
    //   291: invokeinterface hasNext : ()Z
    //   296: ifeq -> 323
    //   299: aload #10
    //   301: invokeinterface next : ()Ljava/lang/Object;
    //   306: checkcast java/nio/charset/CharsetEncoder
    //   309: astore_1
    //   310: aload_0
    //   311: getfield encoders : [Ljava/nio/charset/CharsetEncoder;
    //   314: iload_3
    //   315: aload_1
    //   316: aastore
    //   317: iinc #3, 1
    //   320: goto -> 289
    //   323: aload_0
    //   324: getfield encoders : [Ljava/nio/charset/CharsetEncoder;
    //   327: iload_3
    //   328: getstatic java/nio/charset/StandardCharsets.UTF_8 : Ljava/nio/charset/Charset;
    //   331: invokevirtual newEncoder : ()Ljava/nio/charset/CharsetEncoder;
    //   334: aastore
    //   335: aload_0
    //   336: getfield encoders : [Ljava/nio/charset/CharsetEncoder;
    //   339: iload_3
    //   340: iconst_1
    //   341: iadd
    //   342: getstatic java/nio/charset/StandardCharsets.UTF_16BE : Ljava/nio/charset/Charset;
    //   345: invokevirtual newEncoder : ()Ljava/nio/charset/CharsetEncoder;
    //   348: aastore
    //   349: aload_2
    //   350: ifnull -> 404
    //   353: iload #9
    //   355: istore_3
    //   356: aload_0
    //   357: getfield encoders : [Ljava/nio/charset/CharsetEncoder;
    //   360: astore_1
    //   361: iload_3
    //   362: aload_1
    //   363: arraylength
    //   364: if_icmpge -> 404
    //   367: aload_1
    //   368: iload_3
    //   369: aaload
    //   370: ifnull -> 398
    //   373: aload_2
    //   374: invokevirtual name : ()Ljava/lang/String;
    //   377: aload_0
    //   378: getfield encoders : [Ljava/nio/charset/CharsetEncoder;
    //   381: iload_3
    //   382: aaload
    //   383: invokevirtual charset : ()Ljava/nio/charset/Charset;
    //   386: invokevirtual name : ()Ljava/lang/String;
    //   389: invokevirtual equals : (Ljava/lang/Object;)Z
    //   392: ifeq -> 398
    //   395: goto -> 406
    //   398: iinc #3, 1
    //   401: goto -> 356
    //   404: iconst_m1
    //   405: istore_3
    //   406: aload_0
    //   407: iload_3
    //   408: putfield priorityEncoderIndex : I
    //   411: return
  }
  
  public boolean canEncode(char paramChar, int paramInt) {
    return this.encoders[paramInt].canEncode("" + paramChar);
  }
  
  public byte[] encode(char paramChar, int paramInt) {
    CharsetEncoder charsetEncoder = this.encoders[paramInt];
    return ("" + paramChar).getBytes(charsetEncoder.charset());
  }
  
  public byte[] encode(String paramString, int paramInt) {
    return paramString.getBytes(this.encoders[paramInt].charset());
  }
  
  public Charset getCharset(int paramInt) {
    return this.encoders[paramInt].charset();
  }
  
  public String getCharsetName(int paramInt) {
    return this.encoders[paramInt].charset().name();
  }
  
  public int getECIValue(int paramInt) {
    return CharacterSetECI.getCharacterSetECI(this.encoders[paramInt].charset()).getValue();
  }
  
  public int getPriorityEncoderIndex() {
    return this.priorityEncoderIndex;
  }
  
  public int length() {
    return this.encoders.length;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\common\ECIEncoderSet.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */