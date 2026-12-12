package com.google.zxing.datamatrix.encoder;

public enum SymbolShapeHint {
  FORCE_NONE, FORCE_RECTANGLE, FORCE_SQUARE;
  
  private static final SymbolShapeHint[] $VALUES;
  
  static {
    SymbolShapeHint symbolShapeHint1 = new SymbolShapeHint("FORCE_NONE", 0);
    FORCE_NONE = symbolShapeHint1;
    SymbolShapeHint symbolShapeHint2 = new SymbolShapeHint("FORCE_SQUARE", 1);
    FORCE_SQUARE = symbolShapeHint2;
    SymbolShapeHint symbolShapeHint3 = new SymbolShapeHint("FORCE_RECTANGLE", 2);
    FORCE_RECTANGLE = symbolShapeHint3;
    $VALUES = new SymbolShapeHint[] { symbolShapeHint1, symbolShapeHint2, symbolShapeHint3 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\datamatrix\encoder\SymbolShapeHint.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */