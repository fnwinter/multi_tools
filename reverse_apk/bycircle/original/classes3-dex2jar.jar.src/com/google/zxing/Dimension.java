package com.google.zxing;

public final class Dimension {
  private final int height;
  
  private final int width;
  
  public Dimension(int paramInt1, int paramInt2) {
    if (paramInt1 >= 0 && paramInt2 >= 0) {
      this.width = paramInt1;
      this.height = paramInt2;
      return;
    } 
    throw new IllegalArgumentException();
  }
  
  public boolean equals(Object paramObject) {
    boolean bool = paramObject instanceof Dimension;
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (bool) {
      paramObject = paramObject;
      bool1 = bool2;
      if (this.width == ((Dimension)paramObject).width) {
        bool1 = bool2;
        if (this.height == ((Dimension)paramObject).height)
          bool1 = true; 
      } 
    } 
    return bool1;
  }
  
  public int getHeight() {
    return this.height;
  }
  
  public int getWidth() {
    return this.width;
  }
  
  public int hashCode() {
    return this.width * 32713 + this.height;
  }
  
  public String toString() {
    return this.width + "x" + this.height;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\Dimension.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */