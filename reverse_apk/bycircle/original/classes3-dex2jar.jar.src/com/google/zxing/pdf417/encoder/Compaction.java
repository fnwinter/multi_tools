package com.google.zxing.pdf417.encoder;

public enum Compaction {
  AUTO, BYTE, NUMERIC, TEXT;
  
  private static final Compaction[] $VALUES;
  
  static {
    Compaction compaction3 = new Compaction("AUTO", 0);
    AUTO = compaction3;
    Compaction compaction1 = new Compaction("TEXT", 1);
    TEXT = compaction1;
    Compaction compaction4 = new Compaction("BYTE", 2);
    BYTE = compaction4;
    Compaction compaction2 = new Compaction("NUMERIC", 3);
    NUMERIC = compaction2;
    $VALUES = new Compaction[] { compaction3, compaction1, compaction4, compaction2 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\pdf417\encoder\Compaction.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */