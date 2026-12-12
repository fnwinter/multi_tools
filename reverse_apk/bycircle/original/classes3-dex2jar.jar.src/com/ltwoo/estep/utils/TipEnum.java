package com.ltwoo.estep.utils;

import kotlin.Metadata;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;

@Metadata(d1 = {"\000\f\n\002\030\002\n\002\020\020\n\002\b\005\b\002\030\0002\b\022\004\022\0020\0000\001B\t\b\002¢\006\004\b\002\020\003j\002\b\004j\002\b\005¨\006\006"}, d2 = {"Lcom/ltwoo/estep/utils/TipEnum;", "", "<init>", "(Ljava/lang/String;I)V", "NOT_LOGIN", "OFFLINE", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public enum TipEnum {
  NOT_LOGIN, OFFLINE;
  
  private static final EnumEntries $ENTRIES;
  
  private static final TipEnum[] $VALUES;
  
  static {
    TipEnum[] arrayOfTipEnum = $values();
    $VALUES = arrayOfTipEnum;
    $ENTRIES = EnumEntriesKt.enumEntries((Enum[])arrayOfTipEnum);
  }
  
  public static EnumEntries<TipEnum> getEntries() {
    return $ENTRIES;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\este\\utils\TipEnum.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */