package com.google.zxing.qrcode.decoder;

public enum Mode {
  ALPHANUMERIC, BYTE, ECI, FNC1_FIRST_POSITION, FNC1_SECOND_POSITION, HANZI, KANJI, NUMERIC, STRUCTURED_APPEND, TERMINATOR;
  
  private static final Mode[] $VALUES;
  
  private final int bits;
  
  private final int[] characterCountBitsForVersions;
  
  static {
    Mode mode2 = new Mode("TERMINATOR", 0, new int[] { 0, 0, 0 }, 0);
    TERMINATOR = mode2;
    Mode mode10 = new Mode("NUMERIC", 1, new int[] { 10, 12, 14 }, 1);
    NUMERIC = mode10;
    Mode mode4 = new Mode("ALPHANUMERIC", 2, new int[] { 9, 11, 13 }, 2);
    ALPHANUMERIC = mode4;
    Mode mode9 = new Mode("STRUCTURED_APPEND", 3, new int[] { 0, 0, 0 }, 3);
    STRUCTURED_APPEND = mode9;
    Mode mode3 = new Mode("BYTE", 4, new int[] { 8, 16, 16 }, 4);
    BYTE = mode3;
    Mode mode7 = new Mode("ECI", 5, new int[] { 0, 0, 0 }, 7);
    ECI = mode7;
    Mode mode1 = new Mode("KANJI", 6, new int[] { 8, 10, 12 }, 8);
    KANJI = mode1;
    Mode mode8 = new Mode("FNC1_FIRST_POSITION", 7, new int[] { 0, 0, 0 }, 5);
    FNC1_FIRST_POSITION = mode8;
    Mode mode5 = new Mode("FNC1_SECOND_POSITION", 8, new int[] { 0, 0, 0 }, 9);
    FNC1_SECOND_POSITION = mode5;
    Mode mode6 = new Mode("HANZI", 9, new int[] { 8, 10, 12 }, 13);
    HANZI = mode6;
    $VALUES = new Mode[] { mode2, mode10, mode4, mode9, mode3, mode7, mode1, mode8, mode5, mode6 };
  }
  
  Mode(int[] paramArrayOfint, int paramInt1) {
    this.characterCountBitsForVersions = paramArrayOfint;
    this.bits = paramInt1;
  }
  
  public static Mode forBits(int paramInt) {
    if (paramInt != 0) {
      if (paramInt != 1) {
        if (paramInt != 2) {
          if (paramInt != 3) {
            if (paramInt != 4) {
              if (paramInt != 5) {
                if (paramInt != 7) {
                  if (paramInt != 8) {
                    if (paramInt != 9) {
                      if (paramInt == 13)
                        return HANZI; 
                      throw new IllegalArgumentException();
                    } 
                    return FNC1_SECOND_POSITION;
                  } 
                  return KANJI;
                } 
                return ECI;
              } 
              return FNC1_FIRST_POSITION;
            } 
            return BYTE;
          } 
          return STRUCTURED_APPEND;
        } 
        return ALPHANUMERIC;
      } 
      return NUMERIC;
    } 
    return TERMINATOR;
  }
  
  public int getBits() {
    return this.bits;
  }
  
  public int getCharacterCountBits(Version paramVersion) {
    int i = paramVersion.getVersionNumber();
    if (i <= 9) {
      i = 0;
    } else if (i <= 26) {
      i = 1;
    } else {
      i = 2;
    } 
    return this.characterCountBitsForVersions[i];
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\qrcode\decoder\Mode.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */