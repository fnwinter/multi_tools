package com.google.zxing.oned.rss.expanded;

import com.google.zxing.oned.rss.DataCharacter;
import com.google.zxing.oned.rss.FinderPattern;
import java.util.Objects;

final class ExpandedPair {
  private final FinderPattern finderPattern;
  
  private final DataCharacter leftChar;
  
  private final DataCharacter rightChar;
  
  ExpandedPair(DataCharacter paramDataCharacter1, DataCharacter paramDataCharacter2, FinderPattern paramFinderPattern) {
    this.leftChar = paramDataCharacter1;
    this.rightChar = paramDataCharacter2;
    this.finderPattern = paramFinderPattern;
  }
  
  public boolean equals(Object paramObject) {
    boolean bool = paramObject instanceof ExpandedPair;
    boolean bool1 = false;
    if (!bool)
      return false; 
    paramObject = paramObject;
    bool = bool1;
    if (Objects.equals(this.leftChar, ((ExpandedPair)paramObject).leftChar)) {
      bool = bool1;
      if (Objects.equals(this.rightChar, ((ExpandedPair)paramObject).rightChar)) {
        bool = bool1;
        if (Objects.equals(this.finderPattern, ((ExpandedPair)paramObject).finderPattern))
          bool = true; 
      } 
    } 
    return bool;
  }
  
  FinderPattern getFinderPattern() {
    return this.finderPattern;
  }
  
  DataCharacter getLeftChar() {
    return this.leftChar;
  }
  
  DataCharacter getRightChar() {
    return this.rightChar;
  }
  
  public int hashCode() {
    return Objects.hashCode(this.leftChar) ^ Objects.hashCode(this.rightChar) ^ Objects.hashCode(this.finderPattern);
  }
  
  boolean mustBeLast() {
    boolean bool;
    if (this.rightChar == null) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public String toString() {
    String str;
    Integer integer;
    StringBuilder stringBuilder = (new StringBuilder("[ ")).append(this.leftChar).append(" , ").append(this.rightChar).append(" : ");
    FinderPattern finderPattern = this.finderPattern;
    if (finderPattern == null) {
      str = "null";
    } else {
      integer = Integer.valueOf(str.getValue());
    } 
    return stringBuilder.append(integer).append(" ]").toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\rss\expanded\ExpandedPair.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */