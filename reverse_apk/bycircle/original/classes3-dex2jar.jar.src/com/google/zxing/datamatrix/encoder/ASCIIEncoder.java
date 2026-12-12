package com.google.zxing.datamatrix.encoder;

final class ASCIIEncoder implements Encoder {
  private static char encodeASCIIDigits(char paramChar1, char paramChar2) {
    if (HighLevelEncoder.isDigit(paramChar1) && HighLevelEncoder.isDigit(paramChar2))
      return (char)((paramChar1 - 48) * 10 + paramChar2 - 48 + 130); 
    throw new IllegalArgumentException("not digits: " + paramChar1 + paramChar2);
  }
  
  public void encode(EncoderContext paramEncoderContext) {
    if (HighLevelEncoder.determineConsecutiveDigitCount(paramEncoderContext.getMessage(), paramEncoderContext.pos) >= 2) {
      paramEncoderContext.writeCodeword(encodeASCIIDigits(paramEncoderContext.getMessage().charAt(paramEncoderContext.pos), paramEncoderContext.getMessage().charAt(paramEncoderContext.pos + 1)));
      paramEncoderContext.pos += 2;
    } else {
      char c = paramEncoderContext.getCurrentChar();
      int i = HighLevelEncoder.lookAheadTest(paramEncoderContext.getMessage(), paramEncoderContext.pos, getEncodingMode());
      if (i != getEncodingMode()) {
        if (i != 1) {
          if (i != 2) {
            if (i != 3) {
              if (i != 4) {
                if (i == 5) {
                  paramEncoderContext.writeCodeword('ç');
                  paramEncoderContext.signalEncoderChange(5);
                  return;
                } 
                throw new IllegalStateException("Illegal mode: " + i);
              } 
              paramEncoderContext.writeCodeword('ð');
              paramEncoderContext.signalEncoderChange(4);
            } else {
              paramEncoderContext.writeCodeword('î');
              paramEncoderContext.signalEncoderChange(3);
            } 
          } else {
            paramEncoderContext.writeCodeword('ï');
            paramEncoderContext.signalEncoderChange(2);
          } 
        } else {
          paramEncoderContext.writeCodeword('æ');
          paramEncoderContext.signalEncoderChange(1);
          return;
        } 
      } else if (HighLevelEncoder.isExtendedASCII(c)) {
        paramEncoderContext.writeCodeword('ë');
        paramEncoderContext.writeCodeword((char)(c - 127));
        paramEncoderContext.pos++;
      } else {
        paramEncoderContext.writeCodeword((char)(c + 1));
        paramEncoderContext.pos++;
      } 
    } 
  }
  
  public int getEncodingMode() {
    return 0;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\datamatrix\encoder\ASCIIEncoder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */