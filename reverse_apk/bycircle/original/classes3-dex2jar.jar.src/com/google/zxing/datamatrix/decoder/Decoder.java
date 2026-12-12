package com.google.zxing.datamatrix.decoder;

import com.google.zxing.ChecksumException;
import com.google.zxing.FormatException;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.common.DecoderResult;
import com.google.zxing.common.reedsolomon.GenericGF;
import com.google.zxing.common.reedsolomon.ReedSolomonDecoder;
import com.google.zxing.common.reedsolomon.ReedSolomonException;

public final class Decoder {
  private final ReedSolomonDecoder rsDecoder = new ReedSolomonDecoder(GenericGF.DATA_MATRIX_FIELD_256);
  
  private int correctErrors(byte[] paramArrayOfbyte, int paramInt) throws ChecksumException {
    int i = paramArrayOfbyte.length;
    int[] arrayOfInt = new int[i];
    boolean bool = false;
    byte b;
    for (b = 0; b < i; b++)
      arrayOfInt[b] = paramArrayOfbyte[b] & 0xFF; 
    try {
      i = this.rsDecoder.decodeWithECCount(arrayOfInt, paramArrayOfbyte.length - paramInt);
      for (b = bool; b < paramInt; b++)
        paramArrayOfbyte[b] = (byte)arrayOfInt[b]; 
      return i;
    } catch (ReedSolomonException reedSolomonException) {
      throw ChecksumException.getChecksumInstance();
    } 
  }
  
  public DecoderResult decode(BitMatrix paramBitMatrix) throws FormatException, ChecksumException {
    BitMatrixParser bitMatrixParser = new BitMatrixParser(paramBitMatrix);
    Version version = bitMatrixParser.getVersion();
    DataBlock[] arrayOfDataBlock = DataBlock.getDataBlocks(bitMatrixParser.readCodewords(), version);
    int j = arrayOfDataBlock.length;
    byte b = 0;
    int i = 0;
    while (b < j) {
      i += arrayOfDataBlock[b].getNumDataCodewords();
      b++;
    } 
    byte[] arrayOfByte = new byte[i];
    int k = arrayOfDataBlock.length;
    b = 0;
    for (i = 0; b < k; i = j) {
      DataBlock dataBlock = arrayOfDataBlock[b];
      byte[] arrayOfByte1 = dataBlock.getCodewords();
      int m = dataBlock.getNumDataCodewords();
      j = i + correctErrors(arrayOfByte1, m);
      for (i = 0; i < m; i++)
        arrayOfByte[i * k + b] = arrayOfByte1[i]; 
      b++;
    } 
    DecoderResult decoderResult = DecodedBitStreamParser.decode(arrayOfByte);
    decoderResult.setErrorsCorrected(Integer.valueOf(i));
    return decoderResult;
  }
  
  public DecoderResult decode(boolean[][] paramArrayOfboolean) throws FormatException, ChecksumException {
    return decode(BitMatrix.parse(paramArrayOfboolean));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\datamatrix\decoder\Decoder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */