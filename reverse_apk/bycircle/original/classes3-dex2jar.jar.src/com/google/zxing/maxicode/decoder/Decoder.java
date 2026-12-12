package com.google.zxing.maxicode.decoder;

import com.google.zxing.ChecksumException;
import com.google.zxing.DecodeHintType;
import com.google.zxing.FormatException;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.common.DecoderResult;
import com.google.zxing.common.reedsolomon.GenericGF;
import com.google.zxing.common.reedsolomon.ReedSolomonDecoder;
import com.google.zxing.common.reedsolomon.ReedSolomonException;
import java.util.Map;

public final class Decoder {
  private static final int ALL = 0;
  
  private static final int EVEN = 1;
  
  private static final int ODD = 2;
  
  private final ReedSolomonDecoder rsDecoder = new ReedSolomonDecoder(GenericGF.MAXICODE_FIELD_64);
  
  private int correctErrors(byte[] paramArrayOfbyte, int paramInt1, int paramInt2, int paramInt3, int paramInt4) throws ChecksumException {
    byte b;
    int j = paramInt2 + paramInt3;
    if (paramInt4 == 0) {
      b = 1;
    } else {
      b = 2;
    } 
    int[] arrayOfInt = new int[j / b];
    boolean bool = false;
    int i;
    for (i = 0; i < j; i++) {
      if (paramInt4 == 0 || i % 2 == paramInt4 - 1)
        arrayOfInt[i / b] = paramArrayOfbyte[i + paramInt1] & 0xFF; 
    } 
    try {
      i = this.rsDecoder.decodeWithECCount(arrayOfInt, paramInt3 / b);
      for (paramInt3 = bool; paramInt3 < paramInt2; paramInt3++) {
        if (paramInt4 == 0 || paramInt3 % 2 == paramInt4 - 1)
          paramArrayOfbyte[paramInt3 + paramInt1] = (byte)arrayOfInt[paramInt3 / b]; 
      } 
      return i;
    } catch (ReedSolomonException reedSolomonException) {
      throw ChecksumException.getChecksumInstance();
    } 
  }
  
  public DecoderResult decode(BitMatrix paramBitMatrix) throws ChecksumException, FormatException {
    return decode(paramBitMatrix, null);
  }
  
  public DecoderResult decode(BitMatrix paramBitMatrix, Map<DecodeHintType, ?> paramMap) throws FormatException, ChecksumException {
    byte[] arrayOfByte1;
    byte[] arrayOfByte2 = (new BitMatrixParser(paramBitMatrix)).readCodewords();
    int i = correctErrors(arrayOfByte2, 0, 10, 10, 0);
    int j = arrayOfByte2[0] & 0xF;
    if (j != 2 && j != 3 && j != 4) {
      if (j == 5) {
        i = i + correctErrors(arrayOfByte2, 20, 68, 56, 1) + correctErrors(arrayOfByte2, 20, 68, 56, 2);
        arrayOfByte1 = new byte[78];
      } else {
        throw FormatException.getFormatInstance();
      } 
    } else {
      i = i + correctErrors(arrayOfByte2, 20, 84, 40, 1) + correctErrors(arrayOfByte2, 20, 84, 40, 2);
      arrayOfByte1 = new byte[94];
    } 
    System.arraycopy(arrayOfByte2, 0, arrayOfByte1, 0, 10);
    System.arraycopy(arrayOfByte2, 20, arrayOfByte1, 10, arrayOfByte1.length - 10);
    DecoderResult decoderResult = DecodedBitStreamParser.decode(arrayOfByte1, j);
    decoderResult.setErrorsCorrected(Integer.valueOf(i));
    return decoderResult;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\maxicode\decoder\Decoder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */