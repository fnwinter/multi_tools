package com.google.zxing.qrcode.encoder;

final class BlockPair {
  private final byte[] dataBytes;
  
  private final byte[] errorCorrectionBytes;
  
  BlockPair(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) {
    this.dataBytes = paramArrayOfbyte1;
    this.errorCorrectionBytes = paramArrayOfbyte2;
  }
  
  public byte[] getDataBytes() {
    return this.dataBytes;
  }
  
  public byte[] getErrorCorrectionBytes() {
    return this.errorCorrectionBytes;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\qrcode\encoder\BlockPair.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */