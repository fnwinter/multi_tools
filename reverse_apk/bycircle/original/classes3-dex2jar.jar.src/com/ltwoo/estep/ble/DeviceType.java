package com.ltwoo.estep.ble;

import java.util.Iterator;
import kotlin.Metadata;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

@Metadata(d1 = {"\000\022\n\002\030\002\n\002\020\020\n\000\n\002\020\016\n\002\b\034\b\002\030\000 \0362\b\022\004\022\0020\0000\001:\001\036B\021\b\002\022\006\020\002\032\0020\003¢\006\004\b\004\020\005R\021\020\002\032\0020\003¢\006\b\n\000\032\004\b\006\020\007j\002\b\bj\002\b\tj\002\b\nj\002\b\013j\002\b\fj\002\b\rj\002\b\016j\002\b\017j\002\b\020j\002\b\021j\002\b\022j\002\b\023j\002\b\024j\002\b\025j\002\b\026j\002\b\027j\002\b\030j\002\b\031j\002\b\032j\002\b\033j\002\b\034j\002\b\035¨\006\037"}, d2 = {"Lcom/ltwoo/estep/ble/DeviceType;", "", "typeName", "", "<init>", "(Ljava/lang/String;ILjava/lang/String;)V", "getTypeName", "()Ljava/lang/String;", "TYPE_2601", "TYPE_2606", "TYPE_2501", "TYPE_2201", "TYPE_2202", "TYPE_7402", "TYPE_7114", "TYPE_2503", "TYPE_2502", "TYPE_2504", "TYPE_2503_B", "TYPE_2504_B", "TYPE_2300", "TYPE_2902", "TYPE_2101", "TYPE_2103", "TYPE_3001", "TYPE_2900", "TYPE_6300", "TYPE_2402", "TYPE_2401", "TYPE_2404", "Companion", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public enum DeviceType {
  TYPE_2101,
  TYPE_2103,
  TYPE_2201,
  TYPE_2202,
  TYPE_2300,
  TYPE_2401,
  TYPE_2402,
  TYPE_2404,
  TYPE_2501,
  TYPE_2502,
  TYPE_2503,
  TYPE_2503_B,
  TYPE_2504,
  TYPE_2504_B,
  TYPE_2601("2601"),
  TYPE_2606("2606"),
  TYPE_2900("2606"),
  TYPE_2902("2606"),
  TYPE_3001("2606"),
  TYPE_6300("2606"),
  TYPE_7114("2606"),
  TYPE_7402("2606");
  
  private static final EnumEntries $ENTRIES;
  
  private static final DeviceType[] $VALUES;
  
  public static final Companion Companion;
  
  private final String typeName;
  
  static {
    TYPE_2501 = new DeviceType("TYPE_2501", 2, "2501");
    TYPE_2201 = new DeviceType("TYPE_2201", 3, "2201");
    TYPE_2202 = new DeviceType("TYPE_2202", 4, "2202");
    TYPE_7402 = new DeviceType("TYPE_7402", 5, "7402");
    TYPE_7114 = new DeviceType("TYPE_7114", 6, "7114");
    TYPE_2503 = new DeviceType("TYPE_2503", 7, "2503");
    TYPE_2502 = new DeviceType("TYPE_2502", 8, "2502");
    TYPE_2504 = new DeviceType("TYPE_2504", 9, "2504");
    TYPE_2503_B = new DeviceType("TYPE_2503_B", 10, "25033");
    TYPE_2504_B = new DeviceType("TYPE_2504_B", 11, "25042");
    TYPE_2300 = new DeviceType("TYPE_2300", 12, "2300");
    TYPE_2902 = new DeviceType("TYPE_2902", 13, "2902");
    TYPE_2101 = new DeviceType("TYPE_2101", 14, "2101");
    TYPE_2103 = new DeviceType("TYPE_2103", 15, "2103");
    TYPE_3001 = new DeviceType("TYPE_3001", 16, "3001");
    TYPE_2900 = new DeviceType("TYPE_2900", 17, "2900");
    TYPE_6300 = new DeviceType("TYPE_6300", 18, "6300");
    TYPE_2402 = new DeviceType("TYPE_2402", 19, "2402");
    TYPE_2401 = new DeviceType("TYPE_2401", 20, "2401");
    TYPE_2404 = new DeviceType("TYPE_2404", 21, "2404");
    DeviceType[] arrayOfDeviceType = $values();
    $VALUES = arrayOfDeviceType;
    $ENTRIES = EnumEntriesKt.enumEntries((Enum[])arrayOfDeviceType);
    Companion = new Companion(null);
  }
  
  DeviceType(String paramString1) {
    this.typeName = paramString1;
  }
  
  public static EnumEntries<DeviceType> getEntries() {
    return $ENTRIES;
  }
  
  public final String getTypeName() {
    return this.typeName;
  }
  
  @Metadata(d1 = {"\000\032\n\002\030\002\n\002\020\000\n\002\b\003\n\002\030\002\n\000\n\002\020\016\n\002\b\002\b\003\030\0002\0020\001B\t\b\002¢\006\004\b\002\020\003J\030\020\004\032\0020\0052\006\020\006\032\0020\0072\b\b\002\020\b\032\0020\005¨\006\t"}, d2 = {"Lcom/ltwoo/estep/ble/DeviceType$Companion;", "", "<init>", "()V", "getType", "Lcom/ltwoo/estep/ble/DeviceType;", "numberStr", "", "default", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Companion {
    private Companion() {}
    
    public final DeviceType getType(String param1String, DeviceType param1DeviceType) {
      Intrinsics.checkNotNullParameter(param1String, "numberStr");
      Intrinsics.checkNotNullParameter(param1DeviceType, "default");
      CharSequence charSequence3 = param1String;
      CharSequence charSequence1 = "LTOED00";
      CharSequence charSequence2 = null;
      if (StringsKt.contains$default(charSequence3, charSequence1, false, 2, null))
        return DeviceType.TYPE_2601; 
      if (StringsKt.contains$default(charSequence3, "LT-PWR", false, 2, null))
        return DeviceType.TYPE_6300; 
      charSequence1 = param1String.substring(5, 9);
      Intrinsics.checkNotNullExpressionValue(charSequence1, "substring(...)");
      if (Intrinsics.areEqual(charSequence1, "2505"))
        return DeviceType.TYPE_2503_B; 
      if (param1String.length() >= 10) {
        charSequence1 = param1String.substring(5, 10);
        Intrinsics.checkNotNullExpressionValue(charSequence1, "substring(...)");
        if (Intrinsics.areEqual(charSequence1, "25033"))
          return DeviceType.TYPE_2503_B; 
        charSequence1 = param1String.substring(5, 10);
        Intrinsics.checkNotNullExpressionValue(charSequence1, "substring(...)");
        if (Intrinsics.areEqual(charSequence1, "25042"))
          return DeviceType.TYPE_2504_B; 
      } 
      Iterator<CharSequence> iterator = ((Iterable)DeviceType.getEntries()).iterator();
      while (true) {
        charSequence1 = charSequence2;
        if (iterator.hasNext()) {
          charSequence1 = iterator.next();
          DeviceType deviceType1 = (DeviceType)charSequence1;
          String str = param1String.substring(5, 9);
          Intrinsics.checkNotNullExpressionValue(str, "substring(...)");
          if (Intrinsics.areEqual(str, deviceType1.getTypeName()))
            break; 
          continue;
        } 
        break;
      } 
      DeviceType deviceType = (DeviceType)charSequence1;
      if (deviceType == null)
        deviceType = param1DeviceType; 
      return deviceType;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\ble\DeviceType.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */