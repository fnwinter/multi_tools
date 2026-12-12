package com.bumptech.glide;

public enum MemoryCategory {
  HIGH, LOW, NORMAL;
  
  private static final MemoryCategory[] $VALUES;
  
  private final float multiplier;
  
  static {
    MemoryCategory memoryCategory2 = new MemoryCategory("LOW", 0, 0.5F);
    LOW = memoryCategory2;
    MemoryCategory memoryCategory3 = new MemoryCategory("NORMAL", 1, 1.0F);
    NORMAL = memoryCategory3;
    MemoryCategory memoryCategory1 = new MemoryCategory("HIGH", 2, 1.5F);
    HIGH = memoryCategory1;
    $VALUES = new MemoryCategory[] { memoryCategory2, memoryCategory3, memoryCategory1 };
  }
  
  MemoryCategory(float paramFloat) {
    this.multiplier = paramFloat;
  }
  
  public float getMultiplier() {
    return this.multiplier;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\MemoryCategory.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */