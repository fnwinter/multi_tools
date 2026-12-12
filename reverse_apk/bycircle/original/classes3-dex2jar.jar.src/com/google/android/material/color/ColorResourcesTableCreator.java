package com.google.android.material.color;

import android.content.Context;
import android.util.Pair;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;

final class ColorResourcesTableCreator {
  private static final byte ANDROID_PACKAGE_ID = 1;
  
  private static final PackageInfo ANDROID_PACKAGE_INFO = new PackageInfo(1, "android");
  
  private static final byte APPLICATION_PACKAGE_ID = 127;
  
  private static final Comparator<ColorResource> COLOR_RESOURCE_COMPARATOR = new Comparator<ColorResource>() {
      public int compare(ColorResourcesTableCreator.ColorResource param1ColorResource1, ColorResourcesTableCreator.ColorResource param1ColorResource2) {
        return param1ColorResource1.entryId - param1ColorResource2.entryId;
      }
    };
  
  private static final short HEADER_TYPE_PACKAGE = 512;
  
  private static final short HEADER_TYPE_RES_TABLE = 2;
  
  private static final short HEADER_TYPE_STRING_POOL = 1;
  
  private static final short HEADER_TYPE_TYPE = 513;
  
  private static final short HEADER_TYPE_TYPE_SPEC = 514;
  
  private static final String RESOURCE_TYPE_NAME_COLOR = "color";
  
  private static byte typeIdColor;
  
  private static byte[] charToByteArray(char paramChar) {
    return new byte[] { (byte)(paramChar & 0xFF), (byte)(paramChar >> 8 & 0xFF) };
  }
  
  private static byte[] concat(byte[]... paramVarArgs) {
    int k = paramVarArgs.length;
    int i = 0;
    int j = 0;
    while (i < k) {
      j += (paramVarArgs[i]).length;
      i++;
    } 
    byte[] arrayOfByte = new byte[j];
    k = paramVarArgs.length;
    j = 0;
    i = 0;
    while (j < k) {
      byte[] arrayOfByte1 = paramVarArgs[j];
      System.arraycopy(arrayOfByte1, 0, arrayOfByte, i, arrayOfByte1.length);
      i += arrayOfByte1.length;
      j++;
    } 
    return arrayOfByte;
  }
  
  static byte[] create(Context paramContext, Map<Integer, Integer> paramMap) throws IOException {
    if (!paramMap.entrySet().isEmpty()) {
      ColorResource colorResource;
      PackageInfo packageInfo = new PackageInfo(127, paramContext.getPackageName());
      HashMap<Object, Object> hashMap = new HashMap<>();
      Iterator<Map.Entry> iterator = paramMap.entrySet().iterator();
      paramMap = null;
      while (iterator.hasNext()) {
        Map.Entry entry = iterator.next();
        ColorResource colorResource1 = new ColorResource(((Integer)entry.getKey()).intValue(), paramContext.getResources().getResourceEntryName(((Integer)entry.getKey()).intValue()), ((Integer)entry.getValue()).intValue());
        if (paramContext.getResources().getResourceTypeName(((Integer)entry.getKey()).intValue()).equals("color")) {
          PackageInfo packageInfo1;
          if (colorResource1.packageId == 1) {
            packageInfo1 = ANDROID_PACKAGE_INFO;
          } else if (colorResource1.packageId == Byte.MAX_VALUE) {
            packageInfo1 = packageInfo;
          } else {
            throw new IllegalArgumentException("Not supported with unknown package id: " + colorResource1.packageId);
          } 
          if (!hashMap.containsKey(packageInfo1))
            hashMap.put(packageInfo1, new ArrayList()); 
          ((List<ColorResource>)hashMap.get(packageInfo1)).add(colorResource1);
          colorResource = colorResource1;
          continue;
        } 
        throw new IllegalArgumentException("Non color resource found: name=" + colorResource1.name + ", typeId=" + Integer.toHexString(colorResource1.typeId & 0xFF));
      } 
      byte b = colorResource.typeId;
      typeIdColor = b;
      if (b != 0) {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        (new ResTable((Map)hashMap)).writeTo(byteArrayOutputStream);
        return byteArrayOutputStream.toByteArray();
      } 
      throw new IllegalArgumentException("No color resources found for harmonization.");
    } 
    throw new IllegalArgumentException("No color resources provided for harmonization.");
  }
  
  private static byte[] encodeLengthUtf8(short paramShort) {
    byte[] arrayOfByte;
    if (paramShort > 127) {
      arrayOfByte = new byte[2];
      arrayOfByte[0] = (byte)(0x7F & paramShort >> 8 | 0x80);
      arrayOfByte[1] = (byte)(paramShort & 0xFF);
    } else {
      arrayOfByte = new byte[1];
      arrayOfByte[0] = (byte)(paramShort & 0xFF);
    } 
    return arrayOfByte;
  }
  
  private static byte[] intToByteArray(int paramInt) {
    return new byte[] { (byte)(paramInt & 0xFF), (byte)(paramInt >> 8 & 0xFF), (byte)(paramInt >> 16 & 0xFF), (byte)(paramInt >> 24 & 0xFF) };
  }
  
  private static byte[] shortToByteArray(short paramShort) {
    return new byte[] { (byte)(paramShort & 0xFF), (byte)(paramShort >> 8 & 0xFF) };
  }
  
  private static byte[] stringToByteArray(String paramString) {
    char[] arrayOfChar = paramString.toCharArray();
    int i = arrayOfChar.length * 2;
    byte[] arrayOfByte1 = new byte[i + 4];
    byte[] arrayOfByte2 = shortToByteArray((short)arrayOfChar.length);
    arrayOfByte1[0] = arrayOfByte2[0];
    arrayOfByte1[1] = arrayOfByte2[1];
    for (byte b = 0; b < arrayOfChar.length; b++) {
      arrayOfByte2 = charToByteArray(arrayOfChar[b]);
      int j = b * 2;
      arrayOfByte1[j + 2] = arrayOfByte2[0];
      arrayOfByte1[j + 3] = arrayOfByte2[1];
    } 
    arrayOfByte1[i + 2] = 0;
    arrayOfByte1[i + 3] = 0;
    return arrayOfByte1;
  }
  
  private static byte[] stringToByteArrayUtf8(String paramString) {
    byte[] arrayOfByte = paramString.getBytes(StandardCharsets.UTF_8);
    return concat(new byte[][] { encodeLengthUtf8((short)paramString.length()), encodeLengthUtf8((short)arrayOfByte.length), arrayOfByte, { 0 } });
  }
  
  static class ColorResource {
    private final short entryId;
    
    private final String name;
    
    private final byte packageId;
    
    private final byte typeId;
    
    private final int value;
    
    ColorResource(int param1Int1, String param1String, int param1Int2) {
      this.name = param1String;
      this.value = param1Int2;
      this.entryId = (short)(0xFFFF & param1Int1);
      this.typeId = (byte)(param1Int1 >> 16 & 0xFF);
      this.packageId = (byte)(param1Int1 >> 24 & 0xFF);
    }
  }
  
  private static class PackageChunk {
    private static final short HEADER_SIZE = 288;
    
    private static final int PACKAGE_NAME_MAX_LENGTH = 128;
    
    private final ColorResourcesTableCreator.ResChunkHeader header;
    
    private final ColorResourcesTableCreator.StringPoolChunk keyStrings;
    
    private final ColorResourcesTableCreator.PackageInfo packageInfo;
    
    private final ColorResourcesTableCreator.TypeSpecChunk typeSpecChunk;
    
    private final ColorResourcesTableCreator.StringPoolChunk typeStrings;
    
    PackageChunk(ColorResourcesTableCreator.PackageInfo param1PackageInfo, List<ColorResourcesTableCreator.ColorResource> param1List) {
      this.packageInfo = param1PackageInfo;
      this.typeStrings = new ColorResourcesTableCreator.StringPoolChunk(false, generateTypeStrings(param1List));
      this.keyStrings = new ColorResourcesTableCreator.StringPoolChunk(true, generateKeyStrings(param1List));
      this.typeSpecChunk = new ColorResourcesTableCreator.TypeSpecChunk(param1List);
      this.header = new ColorResourcesTableCreator.ResChunkHeader((short)512, (short)288, getChunkSize());
    }
    
    private String[] generateKeyStrings(List<ColorResourcesTableCreator.ColorResource> param1List) {
      String[] arrayOfString = new String[param1List.size()];
      for (byte b = 0; b < param1List.size(); b++)
        arrayOfString[b] = (param1List.get(b)).name; 
      return arrayOfString;
    }
    
    private String[] generateTypeStrings(List<ColorResourcesTableCreator.ColorResource> param1List) {
      boolean bool = param1List.isEmpty();
      int i = 0;
      if (!bool) {
        byte b = (param1List.get(0)).typeId;
        String[] arrayOfString = new String[b];
        while (true) {
          int j = b - 1;
          if (i < j) {
            StringBuilder stringBuilder = new StringBuilder("?");
            j = i + 1;
            arrayOfString[i] = stringBuilder.append(j).toString();
            i = j;
            continue;
          } 
          arrayOfString[j] = "color";
          return arrayOfString;
        } 
      } 
      return new String[0];
    }
    
    int getChunkSize() {
      return this.typeStrings.getChunkSize() + 288 + this.keyStrings.getChunkSize() + this.typeSpecChunk.getChunkSizeWithTypeChunk();
    }
    
    void writeTo(ByteArrayOutputStream param1ByteArrayOutputStream) throws IOException {
      this.header.writeTo(param1ByteArrayOutputStream);
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(this.packageInfo.id));
      char[] arrayOfChar = this.packageInfo.name.toCharArray();
      for (byte b = 0; b < ''; b++) {
        if (b < arrayOfChar.length) {
          param1ByteArrayOutputStream.write(ColorResourcesTableCreator.charToByteArray(arrayOfChar[b]));
        } else {
          param1ByteArrayOutputStream.write(ColorResourcesTableCreator.charToByteArray(false));
        } 
      } 
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(288));
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(0));
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(this.typeStrings.getChunkSize() + 288));
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(0));
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(0));
      this.typeStrings.writeTo(param1ByteArrayOutputStream);
      this.keyStrings.writeTo(param1ByteArrayOutputStream);
      this.typeSpecChunk.writeTo(param1ByteArrayOutputStream);
    }
  }
  
  static class PackageInfo {
    private final int id;
    
    private final String name;
    
    PackageInfo(int param1Int, String param1String) {
      this.id = param1Int;
      this.name = param1String;
    }
  }
  
  private static class ResChunkHeader {
    private final int chunkSize;
    
    private final short headerSize;
    
    private final short type;
    
    ResChunkHeader(short param1Short1, short param1Short2, int param1Int) {
      this.type = param1Short1;
      this.headerSize = param1Short2;
      this.chunkSize = param1Int;
    }
    
    void writeTo(ByteArrayOutputStream param1ByteArrayOutputStream) throws IOException {
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.shortToByteArray(this.type));
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.shortToByteArray(this.headerSize));
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(this.chunkSize));
    }
  }
  
  private static class ResEntry {
    private static final byte DATA_TYPE_AARRGGBB = 28;
    
    private static final short ENTRY_SIZE = 8;
    
    private static final short FLAG_PUBLIC = 2;
    
    private static final int SIZE = 16;
    
    private static final short VALUE_SIZE = 8;
    
    private final int data;
    
    private final int keyStringIndex;
    
    ResEntry(int param1Int1, int param1Int2) {
      this.keyStringIndex = param1Int1;
      this.data = param1Int2;
    }
    
    void writeTo(ByteArrayOutputStream param1ByteArrayOutputStream) throws IOException {
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.shortToByteArray((short)8));
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.shortToByteArray((short)2));
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(this.keyStringIndex));
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.shortToByteArray((short)8));
      param1ByteArrayOutputStream.write(new byte[] { 0, 28 });
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(this.data));
    }
  }
  
  private static class ResTable {
    private static final short HEADER_SIZE = 12;
    
    private final ColorResourcesTableCreator.ResChunkHeader header;
    
    private final List<ColorResourcesTableCreator.PackageChunk> packageChunks = new ArrayList<>();
    
    private final int packageCount;
    
    private final ColorResourcesTableCreator.StringPoolChunk stringPool;
    
    ResTable(Map<ColorResourcesTableCreator.PackageInfo, List<ColorResourcesTableCreator.ColorResource>> param1Map) {
      this.packageCount = param1Map.size();
      this.stringPool = new ColorResourcesTableCreator.StringPoolChunk(new String[0]);
      for (Map.Entry<ColorResourcesTableCreator.PackageInfo, List<ColorResourcesTableCreator.ColorResource>> entry : param1Map.entrySet()) {
        List<?> list = (List)entry.getValue();
        Collections.sort(list, ColorResourcesTableCreator.COLOR_RESOURCE_COMPARATOR);
        this.packageChunks.add(new ColorResourcesTableCreator.PackageChunk((ColorResourcesTableCreator.PackageInfo)entry.getKey(), (List)list));
      } 
      this.header = new ColorResourcesTableCreator.ResChunkHeader((short)2, (short)12, getOverallSize());
    }
    
    private int getOverallSize() {
      Iterator<ColorResourcesTableCreator.PackageChunk> iterator = this.packageChunks.iterator();
      int i;
      for (i = 0; iterator.hasNext(); i += ((ColorResourcesTableCreator.PackageChunk)iterator.next()).getChunkSize());
      return this.stringPool.getChunkSize() + 12 + i;
    }
    
    void writeTo(ByteArrayOutputStream param1ByteArrayOutputStream) throws IOException {
      this.header.writeTo(param1ByteArrayOutputStream);
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(this.packageCount));
      this.stringPool.writeTo(param1ByteArrayOutputStream);
      Iterator<ColorResourcesTableCreator.PackageChunk> iterator = this.packageChunks.iterator();
      while (iterator.hasNext())
        ((ColorResourcesTableCreator.PackageChunk)iterator.next()).writeTo(param1ByteArrayOutputStream); 
    }
  }
  
  private static class StringPoolChunk {
    private static final int FLAG_UTF8 = 256;
    
    private static final short HEADER_SIZE = 28;
    
    private static final int STYLED_SPAN_LIST_END = -1;
    
    private final int chunkSize;
    
    private final ColorResourcesTableCreator.ResChunkHeader header;
    
    private final int stringCount;
    
    private final List<Integer> stringIndex = new ArrayList<>();
    
    private final List<byte[]> strings = (List)new ArrayList<>();
    
    private final int stringsPaddingSize;
    
    private final int stringsStart;
    
    private final int styledSpanCount;
    
    private final List<Integer> styledSpanIndex = new ArrayList<>();
    
    private final List<List<ColorResourcesTableCreator.StringStyledSpan>> styledSpans = new ArrayList<>();
    
    private final int styledSpansStart;
    
    private final boolean utf8Encode;
    
    StringPoolChunk(boolean param1Boolean, String... param1VarArgs) {
      this.utf8Encode = param1Boolean;
      int k = param1VarArgs.length;
      boolean bool = false;
      int j = 0;
      int i = 0;
      while (j < k) {
        Pair<byte[], List<ColorResourcesTableCreator.StringStyledSpan>> pair = processString(param1VarArgs[j]);
        this.stringIndex.add(Integer.valueOf(i));
        i += ((byte[])pair.first).length;
        this.strings.add((byte[])pair.first);
        this.styledSpans.add((List<ColorResourcesTableCreator.StringStyledSpan>)pair.second);
        j++;
      } 
      Iterator<List<ColorResourcesTableCreator.StringStyledSpan>> iterator = this.styledSpans.iterator();
      k = 0;
      j = i;
      for (i = k; iterator.hasNext(); i += list.size() * 12 + 4) {
        List list = iterator.next();
        for (ColorResourcesTableCreator.StringStyledSpan stringStyledSpan : list) {
          this.stringIndex.add(Integer.valueOf(j));
          j += stringStyledSpan.styleString.length;
          this.strings.add(stringStyledSpan.styleString);
        } 
        this.styledSpanIndex.add(Integer.valueOf(i));
      } 
      k = j % 4;
      if (k == 0) {
        m = 0;
      } else {
        m = 4 - k;
      } 
      this.stringsPaddingSize = m;
      int n = this.strings.size();
      this.stringCount = n;
      this.styledSpanCount = this.strings.size() - param1VarArgs.length;
      if (this.strings.size() - param1VarArgs.length > 0) {
        k = 1;
      } else {
        k = 0;
      } 
      if (k == 0) {
        this.styledSpanIndex.clear();
        this.styledSpans.clear();
      } 
      n = n * 4 + 28 + this.styledSpanIndex.size() * 4;
      this.stringsStart = n;
      int m = j + m;
      if (k != 0) {
        j = n + m;
      } else {
        j = 0;
      } 
      this.styledSpansStart = j;
      j = bool;
      if (k != 0)
        j = i; 
      i = n + m + j;
      this.chunkSize = i;
      this.header = new ColorResourcesTableCreator.ResChunkHeader((short)1, (short)28, i);
    }
    
    StringPoolChunk(String... param1VarArgs) {
      this(false, param1VarArgs);
    }
    
    private Pair<byte[], List<ColorResourcesTableCreator.StringStyledSpan>> processString(String param1String) {
      byte[] arrayOfByte;
      if (this.utf8Encode) {
        arrayOfByte = ColorResourcesTableCreator.stringToByteArrayUtf8(param1String);
      } else {
        arrayOfByte = ColorResourcesTableCreator.stringToByteArray((String)arrayOfByte);
      } 
      return new Pair(arrayOfByte, Collections.emptyList());
    }
    
    int getChunkSize() {
      return this.chunkSize;
    }
    
    void writeTo(ByteArrayOutputStream param1ByteArrayOutputStream) throws IOException {
      this.header.writeTo(param1ByteArrayOutputStream);
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(this.stringCount));
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(this.styledSpanCount));
      if (this.utf8Encode) {
        i = 256;
      } else {
        i = 0;
      } 
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(i));
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(this.stringsStart));
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(this.styledSpansStart));
      Iterator<Integer> iterator = this.stringIndex.iterator();
      while (iterator.hasNext())
        param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(((Integer)iterator.next()).intValue())); 
      iterator = this.styledSpanIndex.iterator();
      while (iterator.hasNext())
        param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(((Integer)iterator.next()).intValue())); 
      iterator = (Iterator)this.strings.iterator();
      while (iterator.hasNext())
        param1ByteArrayOutputStream.write((byte[])iterator.next()); 
      int i = this.stringsPaddingSize;
      if (i > 0)
        param1ByteArrayOutputStream.write(new byte[i]); 
      iterator = (Iterator)this.styledSpans.iterator();
      while (iterator.hasNext()) {
        Iterator<ColorResourcesTableCreator.StringStyledSpan> iterator1 = ((List)iterator.next()).iterator();
        while (iterator1.hasNext())
          ((ColorResourcesTableCreator.StringStyledSpan)iterator1.next()).writeTo(param1ByteArrayOutputStream); 
        param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(-1));
      } 
    }
  }
  
  private static class StringStyledSpan {
    private int firstCharacterIndex;
    
    private int lastCharacterIndex;
    
    private int nameReference;
    
    private byte[] styleString;
    
    void writeTo(ByteArrayOutputStream param1ByteArrayOutputStream) throws IOException {
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(this.nameReference));
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(this.firstCharacterIndex));
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(this.lastCharacterIndex));
    }
  }
  
  private static class TypeChunk {
    private static final byte CONFIG_SIZE = 64;
    
    private static final short HEADER_SIZE = 84;
    
    private static final int OFFSET_NO_ENTRY = -1;
    
    private final byte[] config;
    
    private final int entryCount;
    
    private final ColorResourcesTableCreator.ResChunkHeader header;
    
    private final int[] offsetTable;
    
    private final ColorResourcesTableCreator.ResEntry[] resEntries;
    
    TypeChunk(List<ColorResourcesTableCreator.ColorResource> param1List, Set<Short> param1Set, int param1Int) {
      byte[] arrayOfByte = new byte[64];
      this.config = arrayOfByte;
      this.entryCount = param1Int;
      short s = 0;
      arrayOfByte[0] = 64;
      this.resEntries = new ColorResourcesTableCreator.ResEntry[param1List.size()];
      byte b;
      for (b = 0; b < param1List.size(); b++) {
        ColorResourcesTableCreator.ColorResource colorResource = param1List.get(b);
        this.resEntries[b] = new ColorResourcesTableCreator.ResEntry(b, colorResource.value);
      } 
      this.offsetTable = new int[param1Int];
      b = 0;
      while (s < param1Int) {
        if (param1Set.contains(Short.valueOf(s))) {
          this.offsetTable[s] = b;
          b += 16;
        } else {
          this.offsetTable[s] = -1;
        } 
        s = (short)(s + 1);
      } 
      this.header = new ColorResourcesTableCreator.ResChunkHeader((short)513, (short)84, getChunkSize());
    }
    
    private int getEntryStart() {
      return getOffsetTableSize() + 84;
    }
    
    private int getOffsetTableSize() {
      return this.offsetTable.length * 4;
    }
    
    int getChunkSize() {
      return getEntryStart() + this.resEntries.length * 16;
    }
    
    void writeTo(ByteArrayOutputStream param1ByteArrayOutputStream) throws IOException {
      this.header.writeTo(param1ByteArrayOutputStream);
      byte b = ColorResourcesTableCreator.typeIdColor;
      boolean bool = false;
      param1ByteArrayOutputStream.write(new byte[] { b, 0, 0, 0 });
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(this.entryCount));
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(getEntryStart()));
      param1ByteArrayOutputStream.write(this.config);
      int[] arrayOfInt = this.offsetTable;
      int i = arrayOfInt.length;
      byte b1;
      for (b1 = 0; b1 < i; b1++)
        param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(arrayOfInt[b1])); 
      ColorResourcesTableCreator.ResEntry[] arrayOfResEntry = this.resEntries;
      i = arrayOfResEntry.length;
      for (b1 = bool; b1 < i; b1++)
        arrayOfResEntry[b1].writeTo(param1ByteArrayOutputStream); 
    }
  }
  
  private static class TypeSpecChunk {
    private static final short HEADER_SIZE = 16;
    
    private static final int SPEC_PUBLIC = 1073741824;
    
    private final int entryCount;
    
    private final int[] entryFlags;
    
    private final ColorResourcesTableCreator.ResChunkHeader header;
    
    private final ColorResourcesTableCreator.TypeChunk typeChunk;
    
    TypeSpecChunk(List<ColorResourcesTableCreator.ColorResource> param1List) {
      this.entryCount = (param1List.get(param1List.size() - 1)).entryId + 1;
      HashSet<Short> hashSet = new HashSet();
      Iterator<ColorResourcesTableCreator.ColorResource> iterator = param1List.iterator();
      while (iterator.hasNext())
        hashSet.add(Short.valueOf((iterator.next()).entryId)); 
      this.entryFlags = new int[this.entryCount];
      for (short s = 0; s < this.entryCount; s = (short)(s + 1)) {
        if (hashSet.contains(Short.valueOf(s)))
          this.entryFlags[s] = 1073741824; 
      } 
      this.header = new ColorResourcesTableCreator.ResChunkHeader((short)514, (short)16, getChunkSize());
      this.typeChunk = new ColorResourcesTableCreator.TypeChunk(param1List, hashSet, this.entryCount);
    }
    
    private int getChunkSize() {
      return this.entryCount * 4 + 16;
    }
    
    int getChunkSizeWithTypeChunk() {
      return getChunkSize() + this.typeChunk.getChunkSize();
    }
    
    void writeTo(ByteArrayOutputStream param1ByteArrayOutputStream) throws IOException {
      this.header.writeTo(param1ByteArrayOutputStream);
      byte b = ColorResourcesTableCreator.typeIdColor;
      byte b1 = 0;
      param1ByteArrayOutputStream.write(new byte[] { b, 0, 0, 0 });
      param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(this.entryCount));
      int[] arrayOfInt = this.entryFlags;
      int i = arrayOfInt.length;
      while (b1 < i) {
        param1ByteArrayOutputStream.write(ColorResourcesTableCreator.intToByteArray(arrayOfInt[b1]));
        b1++;
      } 
      this.typeChunk.writeTo(param1ByteArrayOutputStream);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\color\ColorResourcesTableCreator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */