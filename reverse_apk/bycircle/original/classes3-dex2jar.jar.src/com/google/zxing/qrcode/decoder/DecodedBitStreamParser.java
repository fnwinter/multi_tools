package com.google.zxing.qrcode.decoder;

import com.google.zxing.DecodeHintType;
import com.google.zxing.FormatException;
import com.google.zxing.common.BitSource;
import com.google.zxing.common.CharacterSetECI;
import com.google.zxing.common.DecoderResult;
import com.google.zxing.common.StringUtils;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Map;

final class DecodedBitStreamParser {
  private static final char[] ALPHANUMERIC_CHARS = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ $%*+-./:".toCharArray();
  
  private static final int GB2312_SUBSET = 1;
  
  static DecoderResult decode(byte[] paramArrayOfbyte, Version paramVersion, ErrorCorrectionLevel paramErrorCorrectionLevel, Map<DecodeHintType, ?> paramMap) throws FormatException {
    BitSource bitSource = new BitSource(paramArrayOfbyte);
    StringBuilder stringBuilder = new StringBuilder(50);
    ArrayList<byte[]> arrayList = new ArrayList(1);
    Object object = null;
    boolean bool3 = false;
    boolean bool2 = false;
    boolean bool1 = bool2;
    int i = -1;
    byte b = -1;
    CharacterSetECI characterSetECI = null;
    try {
      while (true) {
        int m;
        int n;
        Mode mode2;
        if (bitSource.available() < 4) {
          mode2 = Mode.TERMINATOR;
        } else {
          mode2 = Mode.forBits(bitSource.readBits(4));
        } 
        int k = i;
        int j = b;
        CharacterSetECI characterSetECI1 = characterSetECI;
        switch (mode2) {
          default:
            j = mode2.getCharacterCountBits(paramVersion);
            j = bitSource.readBits(j);
            k = null.$SwitchMap$com$google$zxing$qrcode$decoder$Mode[mode2.ordinal()];
            if (k != 1) {
              if (k != 2) {
                if (k != 3) {
                  if (k == 4) {
                    decodeKanjiSegment(bitSource, stringBuilder, j);
                    k = i;
                    j = b;
                    characterSetECI1 = characterSetECI;
                  } else {
                    throw FormatException.getFormatInstance();
                  } 
                } else {
                  decodeByteSegment(bitSource, stringBuilder, j, characterSetECI, (Collection<byte[]>)arrayList, paramMap);
                  j = b;
                  Mode mode = Mode.TERMINATOR;
                } 
              } else {
                decodeAlphanumericSegment(bitSource, stringBuilder, j, bool3);
                j = b;
                Mode mode = Mode.TERMINATOR;
              } 
            } else {
              decodeNumericSegment(bitSource, stringBuilder, j);
              j = b;
              Mode mode = Mode.TERMINATOR;
            } 
          case null:
            n = bitSource.readBits(4);
            m = bitSource.readBits(mode2.getCharacterCountBits(paramVersion));
            k = i;
            j = b;
            characterSetECI1 = characterSetECI;
            if (n == 1) {
              decodeHanziSegment(bitSource, stringBuilder, m);
              k = i;
              j = b;
              characterSetECI1 = characterSetECI;
            } 
          case null:
            characterSetECI1 = CharacterSetECI.getCharacterSetECIByValue(parseECIValue(bitSource));
            if (characterSetECI1 != null) {
              j = b;
              k = i;
            } else {
              throw FormatException.getFormatInstance();
            } 
          case null:
            i = k;
            characterSetECI = characterSetECI1;
            break;
          case null:
            if (bitSource.available() >= 16) {
              k = bitSource.readBits(8);
              j = bitSource.readBits(8);
              characterSetECI1 = characterSetECI;
            } else {
              throw FormatException.getFormatInstance();
            } 
          case null:
            bool1 = true;
            bool3 = true;
            j = b;
            break;
          case null:
            bool2 = true;
            bool3 = true;
            j = b;
            break;
        } 
        Mode mode1 = Mode.TERMINATOR;
      } 
    } catch (IllegalArgumentException illegalArgumentException) {
      throw FormatException.getFormatInstance();
    } 
  }
  
  private static void decodeAlphanumericSegment(BitSource paramBitSource, StringBuilder paramStringBuilder, int paramInt, boolean paramBoolean) throws FormatException {
    int i = paramStringBuilder.length();
    while (paramInt > 1) {
      if (paramBitSource.available() >= 11) {
        int j = paramBitSource.readBits(11);
        paramStringBuilder.append(toAlphaNumericChar(j / 45));
        paramStringBuilder.append(toAlphaNumericChar(j % 45));
        paramInt -= 2;
        continue;
      } 
      throw FormatException.getFormatInstance();
    } 
    if (paramInt == 1)
      if (paramBitSource.available() >= 6) {
        paramStringBuilder.append(toAlphaNumericChar(paramBitSource.readBits(6)));
      } else {
        throw FormatException.getFormatInstance();
      }  
    if (paramBoolean)
      for (paramInt = i; paramInt < paramStringBuilder.length(); paramInt++) {
        if (paramStringBuilder.charAt(paramInt) == '%') {
          if (paramInt < paramStringBuilder.length() - 1) {
            i = paramInt + 1;
            if (paramStringBuilder.charAt(i) == '%') {
              paramStringBuilder.deleteCharAt(i);
              continue;
            } 
          } 
          paramStringBuilder.setCharAt(paramInt, '\035');
        } 
        continue;
      }  
  }
  
  private static void decodeByteSegment(BitSource paramBitSource, StringBuilder paramStringBuilder, int paramInt, CharacterSetECI paramCharacterSetECI, Collection<byte[]> paramCollection, Map<DecodeHintType, ?> paramMap) throws FormatException {
    if (paramInt * 8 <= paramBitSource.available()) {
      Charset charset;
      byte[] arrayOfByte = new byte[paramInt];
      for (byte b = 0; b < paramInt; b++)
        arrayOfByte[b] = (byte)paramBitSource.readBits(8); 
      if (paramCharacterSetECI == null) {
        charset = StringUtils.guessCharset(arrayOfByte, paramMap);
      } else {
        charset = paramCharacterSetECI.getCharset();
      } 
      paramStringBuilder.append(new String(arrayOfByte, charset));
      paramCollection.add(arrayOfByte);
      return;
    } 
    throw FormatException.getFormatInstance();
  }
  
  private static void decodeHanziSegment(BitSource paramBitSource, StringBuilder paramStringBuilder, int paramInt) throws FormatException {
    if (StringUtils.GB2312_CHARSET != null) {
      if (paramInt * 13 <= paramBitSource.available()) {
        byte[] arrayOfByte = new byte[paramInt * 2];
        byte b = 0;
        while (paramInt > 0) {
          int i = paramBitSource.readBits(13);
          int j = i % 96 | i / 96 << 8;
          if (j < 2560) {
            i = 41377;
          } else {
            i = 42657;
          } 
          i = j + i;
          arrayOfByte[b] = (byte)(i >> 8 & 0xFF);
          arrayOfByte[b + 1] = (byte)(i & 0xFF);
          b += 2;
          paramInt--;
        } 
        paramStringBuilder.append(new String(arrayOfByte, StringUtils.GB2312_CHARSET));
        return;
      } 
      throw FormatException.getFormatInstance();
    } 
    throw FormatException.getFormatInstance();
  }
  
  private static void decodeKanjiSegment(BitSource paramBitSource, StringBuilder paramStringBuilder, int paramInt) throws FormatException {
    if (StringUtils.SHIFT_JIS_CHARSET != null) {
      if (paramInt * 13 <= paramBitSource.available()) {
        byte[] arrayOfByte = new byte[paramInt * 2];
        byte b = 0;
        while (paramInt > 0) {
          int i = paramBitSource.readBits(13);
          int j = i % 192 | i / 192 << 8;
          if (j < 7936) {
            i = 33088;
          } else {
            i = 49472;
          } 
          i = j + i;
          arrayOfByte[b] = (byte)(i >> 8);
          arrayOfByte[b + 1] = (byte)i;
          b += 2;
          paramInt--;
        } 
        paramStringBuilder.append(new String(arrayOfByte, StringUtils.SHIFT_JIS_CHARSET));
        return;
      } 
      throw FormatException.getFormatInstance();
    } 
    throw FormatException.getFormatInstance();
  }
  
  private static void decodeNumericSegment(BitSource paramBitSource, StringBuilder paramStringBuilder, int paramInt) throws FormatException {
    while (paramInt >= 3) {
      if (paramBitSource.available() >= 10) {
        int i = paramBitSource.readBits(10);
        if (i < 1000) {
          paramStringBuilder.append(toAlphaNumericChar(i / 100));
          paramStringBuilder.append(toAlphaNumericChar(i / 10 % 10));
          paramStringBuilder.append(toAlphaNumericChar(i % 10));
          paramInt -= 3;
          continue;
        } 
        throw FormatException.getFormatInstance();
      } 
      throw FormatException.getFormatInstance();
    } 
    if (paramInt == 2) {
      if (paramBitSource.available() >= 7) {
        paramInt = paramBitSource.readBits(7);
        if (paramInt < 100) {
          paramStringBuilder.append(toAlphaNumericChar(paramInt / 10));
          paramStringBuilder.append(toAlphaNumericChar(paramInt % 10));
        } else {
          throw FormatException.getFormatInstance();
        } 
      } else {
        throw FormatException.getFormatInstance();
      } 
    } else if (paramInt == 1) {
      if (paramBitSource.available() >= 4) {
        paramInt = paramBitSource.readBits(4);
        if (paramInt < 10) {
          paramStringBuilder.append(toAlphaNumericChar(paramInt));
        } else {
          throw FormatException.getFormatInstance();
        } 
      } else {
        throw FormatException.getFormatInstance();
      } 
    } 
  }
  
  private static int parseECIValue(BitSource paramBitSource) throws FormatException {
    int i = paramBitSource.readBits(8);
    if ((i & 0x80) == 0)
      return i & 0x7F; 
    if ((i & 0xC0) == 128)
      return paramBitSource.readBits(8) | (i & 0x3F) << 8; 
    if ((i & 0xE0) == 192)
      return paramBitSource.readBits(16) | (i & 0x1F) << 16; 
    throw FormatException.getFormatInstance();
  }
  
  private static char toAlphaNumericChar(int paramInt) throws FormatException {
    char[] arrayOfChar = ALPHANUMERIC_CHARS;
    if (paramInt < arrayOfChar.length)
      return arrayOfChar[paramInt]; 
    throw FormatException.getFormatInstance();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\qrcode\decoder\DecodedBitStreamParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */