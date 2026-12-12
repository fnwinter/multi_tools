package com.google.zxing.oned.rss.expanded;

import java.util.ArrayList;
import java.util.List;

final class ExpandedRow {
  private final List<ExpandedPair> pairs;
  
  private final int rowNumber;
  
  ExpandedRow(List<ExpandedPair> paramList, int paramInt) {
    this.pairs = new ArrayList<>(paramList);
    this.rowNumber = paramInt;
  }
  
  public boolean equals(Object paramObject) {
    if (!(paramObject instanceof ExpandedRow))
      return false; 
    paramObject = paramObject;
    return this.pairs.equals(((ExpandedRow)paramObject).pairs);
  }
  
  List<ExpandedPair> getPairs() {
    return this.pairs;
  }
  
  int getRowNumber() {
    return this.rowNumber;
  }
  
  public int hashCode() {
    return this.pairs.hashCode();
  }
  
  boolean isEquivalent(List<ExpandedPair> paramList) {
    return this.pairs.equals(paramList);
  }
  
  public String toString() {
    return "{ " + this.pairs + " }";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\rss\expanded\ExpandedRow.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */