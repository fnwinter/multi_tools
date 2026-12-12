.class final Lcom/blankj/utilcode/util/LogUtils$LogFormatter;
.super Ljava/lang/Object;
.source "LogUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/blankj/utilcode/util/LogUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "LogFormatter"
.end annotation

.method private constructor <init>()V
  .registers 1
  .line 915
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static array2String(Ljava/lang/Object;)Ljava/lang/String;
  .registers 4
  .line 1150
    instance-of v0, p0, [Ljava/lang/Object;
    if-eqz v0, :L0
  .line 1151
    check-cast p0, [Ljava/lang/Object;
    invoke-static { p0 }, Ljava/util/Arrays;->deepToString([Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L0
  .line 1152
    instance-of v0, p0, [Z
    if-eqz v0, :L1
  .line 1153
    check-cast p0, [Z
    invoke-static { p0 }, Ljava/util/Arrays;->toString([Z)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L1
  .line 1154
    instance-of v0, p0, [B
    if-eqz v0, :L2
  .line 1155
    check-cast p0, [B
    invoke-static { p0 }, Ljava/util/Arrays;->toString([B)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L2
  .line 1156
    instance-of v0, p0, [C
    if-eqz v0, :L3
  .line 1157
    check-cast p0, [C
    invoke-static { p0 }, Ljava/util/Arrays;->toString([C)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L3
  .line 1158
    instance-of v0, p0, [D
    if-eqz v0, :L4
  .line 1159
    check-cast p0, [D
    invoke-static { p0 }, Ljava/util/Arrays;->toString([D)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L4
  .line 1160
    instance-of v0, p0, [F
    if-eqz v0, :L5
  .line 1161
    check-cast p0, [F
    invoke-static { p0 }, Ljava/util/Arrays;->toString([F)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L5
  .line 1162
    instance-of v0, p0, [I
    if-eqz v0, :L6
  .line 1163
    check-cast p0, [I
    invoke-static { p0 }, Ljava/util/Arrays;->toString([I)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L6
  .line 1164
    instance-of v0, p0, [J
    if-eqz v0, :L7
  .line 1165
    check-cast p0, [J
    invoke-static { p0 }, Ljava/util/Arrays;->toString([J)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L7
  .line 1166
    instance-of v0, p0, [S
    if-eqz v0, :L8
  .line 1167
    check-cast p0, [S
    invoke-static { p0 }, Ljava/util/Arrays;->toString([S)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L8
  .line 1169
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Array has incompatible type: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object p0
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private static bundle2String(Landroid/os/Bundle;)Ljava/lang/String;
  .registers 6
  .line 936
    invoke-virtual { p0 }, Landroid/os/Bundle;->keySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
  .line 937
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-nez v1, :L0
  .line 938
    const-string p0, "Bundle {}"
    return-object p0
  :L0
  .line 940
    new-instance v1, Ljava/lang/StringBuilder;
    const/16 v2, 128
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(I)V
  .line 941
    const-string v2, "Bundle { "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L1
  .line 943
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
  .line 944
    invoke-virtual { p0, v2 }, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v3
  .line 945
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const/16 v4, 61
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 946
    instance-of v2, v3, Landroid/os/Bundle;
    if-eqz v2, :L4
    if-ne v3, p0, :L2
  .line 947
    const-string v2, "(this Bundle)"
    goto :L3
  :L2
    check-cast v3, Landroid/os/Bundle;
    invoke-static { v3 }, Lcom/blankj/utilcode/util/LogUtils$LogFormatter;->bundle2String(Landroid/os/Bundle;)Ljava/lang/String;
    move-result-object v2
  :L3
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L5
  :L4
  .line 949
    invoke-static { v3 }, Lcom/blankj/utilcode/util/LogUtils;->access$1500(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L5
  .line 951
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-nez v2, :L6
    const-string p0, " }"
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L6
  .line 952
    const-string v2, ", "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L1
.end method

.method private static clipData2String(Landroid/content/ClipData;Ljava/lang/StringBuilder;)V
  .registers 4
    const/4 v0, 0
  .line 1068
    invoke-virtual { p0, v0 }, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;
    move-result-object p0
    if-nez p0, :L0
  .line 1070
    const-string p0, "ClipData.Item {}"
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    return-void
  :L0
  .line 1073
    const-string v0, "ClipData.Item { "
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 1074
    invoke-virtual { p0 }, Landroid/content/ClipData$Item;->getHtmlText()Ljava/lang/String;
    move-result-object v0
  .line 1075
    const-string/jumbo v1, "}"
    if-eqz v0, :L1
  .line 1076
    const-string p0, "H:"
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 1077
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 1078
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    return-void
  :L1
  .line 1081
    invoke-virtual { p0 }, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;
    move-result-object v0
    if-eqz v0, :L2
  .line 1083
    const-string p0, "T:"
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 1084
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;
  .line 1085
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    return-void
  :L2
  .line 1088
    invoke-virtual { p0 }, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;
    move-result-object v0
    if-eqz v0, :L3
  .line 1090
    const-string p0, "U:"
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
  .line 1091
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    return-void
  :L3
  .line 1094
    invoke-virtual { p0 }, Landroid/content/ClipData$Item;->getIntent()Landroid/content/Intent;
    move-result-object p0
    if-eqz p0, :L4
  .line 1096
    const-string v0, "I:"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 1097
    invoke-static { p0 }, Lcom/blankj/utilcode/util/LogUtils$LogFormatter;->intent2String(Landroid/content/Intent;)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 1098
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    return-void
  :L4
  .line 1101
    const-string p0, "NULL"
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 1102
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    return-void
.end method

.method private static formatJson(Ljava/lang/String;)Ljava/lang/String;
  .catch Lorg/json/JSONException; { :L0 .. :L4 } :L6
  .registers 6
  :L0
  .line 1118
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    const/4 v1, 0
  :L1
    if-ge v1, v0, :L7
  .line 1119
    invoke-virtual { p0, v1 }, Ljava/lang/String;->charAt(I)C
    move-result v2
    const/16 v3, 123
    const/4 v4, 2
    if-ne v2, v3, :L2
  .line 1121
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct { v0, p0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v4 }, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L2
    const/16 v3, 91
    if-ne v2, v3, :L3
  .line 1123
    new-instance v0, Lorg/json/JSONArray;
    invoke-direct { v0, p0 }, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v4 }, Lorg/json/JSONArray;->toString(I)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L3
  .line 1124
    invoke-static { v2 }, Ljava/lang/Character;->isWhitespace(C)Z
    move-result v2
  :L4
    if-nez v2, :L5
    goto :L7
  :L5
    add-int/lit8 v1, v1, 1
    goto :L1
  :L6
    move-exception v0
  .line 1129
    invoke-virtual { v0 }, Lorg/json/JSONException;->printStackTrace()V
  :L7
    return-object p0
.end method

.method private static formatXml(Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 7
    const-string v0, ">"
  :L0
  .line 1136
    new-instance v1, Ljavax/xml/transform/stream/StreamSource;
    new-instance v2, Ljava/io/StringReader;
    invoke-direct { v2, p0 }, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V
    invoke-direct { v1, v2 }, Ljavax/xml/transform/stream/StreamSource;-><init>(Ljava/io/Reader;)V
  .line 1137
    new-instance v2, Ljavax/xml/transform/stream/StreamResult;
    new-instance v3, Ljava/io/StringWriter;
    invoke-direct { v3 }, Ljava/io/StringWriter;-><init>()V
    invoke-direct { v2, v3 }, Ljavax/xml/transform/stream/StreamResult;-><init>(Ljava/io/Writer;)V
  .line 1138
    invoke-static { }, Ljavax/xml/transform/TransformerFactory;->newInstance()Ljavax/xml/transform/TransformerFactory;
    move-result-object v3
    invoke-virtual { v3 }, Ljavax/xml/transform/TransformerFactory;->newTransformer()Ljavax/xml/transform/Transformer;
    move-result-object v3
  .line 1139
    const-string v4, "indent"
    const-string/jumbo v5, "yes"
    invoke-virtual { v3, v4, v5 }, Ljavax/xml/transform/Transformer;->setOutputProperty(Ljava/lang/String;Ljava/lang/String;)V
  .line 1140
    const-string/jumbo v4, "{http://xml.apache.org/xslt}indent-amount"
    const-string v5, "2"
    invoke-virtual { v3, v4, v5 }, Ljavax/xml/transform/Transformer;->setOutputProperty(Ljava/lang/String;Ljava/lang/String;)V
  .line 1141
    invoke-virtual { v3, v1, v2 }, Ljavax/xml/transform/Transformer;->transform(Ljavax/xml/transform/Source;Ljavax/xml/transform/Result;)V
  .line 1142
    invoke-virtual { v2 }, Ljavax/xml/transform/stream/StreamResult;->getWriter()Ljava/io/Writer;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-static { }, Lcom/blankj/utilcode/util/LogUtils;->access$1400()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception v0
  .line 1144
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
    return-object p0
.end method

.method private static intent2String(Landroid/content/Intent;)Ljava/lang/String;
  .registers 7
  .line 957
    new-instance v0, Ljava/lang/StringBuilder;
    const/16 v1, 128
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
  .line 958
    const-string v1, "Intent { "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 960
    invoke-virtual { p0 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0
    const/4 v3, 1
    if-eqz v1, :L0
  .line 962
    const-string v4, "act="
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move v1, v2
    goto :L1
  :L0
    move v1, v3
  :L1
  .line 965
    invoke-virtual { p0 }, Landroid/content/Intent;->getCategories()Ljava/util/Set;
    move-result-object v4
    const/16 v5, 32
    if-eqz v4, :L6
    if-nez v1, :L2
  .line 968
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L2
  .line 971
    const-string v1, "cat=["
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 973
    invoke-interface { v4 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L5
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    if-nez v3, :L4
    const/16 v3, 44
  .line 975
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L4
  .line 977
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move v3, v2
    goto :L3
  :L5
  .line 980
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move v1, v2
  :L6
  .line 982
    invoke-virtual { p0 }, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object v3
    if-eqz v3, :L8
    if-nez v1, :L7
  .line 985
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L7
  .line 988
    const-string v1, "dat="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move v1, v2
  :L8
  .line 990
    invoke-virtual { p0 }, Landroid/content/Intent;->getType()Ljava/lang/String;
    move-result-object v3
    if-eqz v3, :L10
    if-nez v1, :L9
  .line 993
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L9
  .line 996
    const-string/jumbo v1, "typ="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move v1, v2
  :L10
  .line 998
    invoke-virtual { p0 }, Landroid/content/Intent;->getFlags()I
    move-result v3
    if-eqz v3, :L12
    if-nez v1, :L11
  .line 1001
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L11
  .line 1004
    const-string v1, "flg=0x"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-static { v3 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move v1, v2
  :L12
  .line 1006
    invoke-virtual { p0 }, Landroid/content/Intent;->getPackage()Ljava/lang/String;
    move-result-object v3
    if-eqz v3, :L14
    if-nez v1, :L13
  .line 1009
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L13
  .line 1012
    const-string v1, "pkg="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move v1, v2
  :L14
  .line 1014
    invoke-virtual { p0 }, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;
    move-result-object v3
    if-eqz v3, :L16
    if-nez v1, :L15
  .line 1017
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L15
  .line 1020
    const-string v1, "cmp="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v3 }, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move v1, v2
  :L16
  .line 1022
    invoke-virtual { p0 }, Landroid/content/Intent;->getSourceBounds()Landroid/graphics/Rect;
    move-result-object v3
    if-eqz v3, :L18
    if-nez v1, :L17
  .line 1025
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L17
  .line 1028
    const-string v1, "bnds="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v3 }, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move v1, v2
  :L18
  .line 1031
    invoke-virtual { p0 }, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;
    move-result-object v3
    if-eqz v3, :L20
    if-nez v1, :L19
  .line 1034
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L19
  .line 1037
    invoke-static { v3, v0 }, Lcom/blankj/utilcode/util/LogUtils$LogFormatter;->clipData2String(Landroid/content/ClipData;Ljava/lang/StringBuilder;)V
    move v1, v2
  :L20
  .line 1040
    invoke-virtual { p0 }, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;
    move-result-object v3
    if-eqz v3, :L22
    if-nez v1, :L21
  .line 1043
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L21
  .line 1046
    const-string v1, "extras={"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 1047
    invoke-static { v3 }, Lcom/blankj/utilcode/util/LogUtils$LogFormatter;->bundle2String(Landroid/os/Bundle;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const/16 v1, 125
  .line 1048
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L23
  :L22
    move v2, v1
  :L23
  .line 1051
    invoke-virtual { p0 }, Landroid/content/Intent;->getSelector()Landroid/content/Intent;
    move-result-object v1
    if-eqz v1, :L27
    if-nez v2, :L24
  .line 1054
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L24
  .line 1057
    const-string v2, "sel={"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    if-ne v1, p0, :L25
  .line 1058
    const-string p0, "(this Intent)"
    goto :L26
  :L25
    invoke-static { v1 }, Lcom/blankj/utilcode/util/LogUtils$LogFormatter;->intent2String(Landroid/content/Intent;)Ljava/lang/String;
    move-result-object p0
  :L26
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 1059
    const-string/jumbo p0, "}"
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L27
  .line 1062
    const-string p0, " }"
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 1063
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static object2Json(Ljava/lang/Object;)Ljava/lang/String;
  .catchall { :L0 .. :L1 } :L2
  .registers 2
  .line 1106
    instance-of v0, p0, Ljava/lang/CharSequence;
    if-eqz v0, :L0
  .line 1107
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->formatJson(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L0
  .line 1110
    invoke-static { }, Lcom/blankj/utilcode/util/UtilsBridge;->getGson4LogUtils()Lcom/google/gson/Gson;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
  :L1
    return-object p0
  :L2
  .line 1112
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static object2String(Ljava/lang/Object;)Ljava/lang/String;
  .registers 2
    const/4 v0, -1
  .line 918
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/LogUtils$LogFormatter;->object2String(Ljava/lang/Object;I)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static object2String(Ljava/lang/Object;I)Ljava/lang/String;
  .registers 3
  .line 922
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->isArray()Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/LogUtils$LogFormatter;->array2String(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L0
  .line 923
    instance-of v0, p0, Ljava/lang/Throwable;
    if-eqz v0, :L1
  .line 924
    check-cast p0, Ljava/lang/Throwable;
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getFullStackTrace(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L1
  .line 925
    instance-of v0, p0, Landroid/os/Bundle;
    if-eqz v0, :L2
    check-cast p0, Landroid/os/Bundle;
    invoke-static { p0 }, Lcom/blankj/utilcode/util/LogUtils$LogFormatter;->bundle2String(Landroid/os/Bundle;)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L2
  .line 926
    instance-of v0, p0, Landroid/content/Intent;
    if-eqz v0, :L3
    check-cast p0, Landroid/content/Intent;
    invoke-static { p0 }, Lcom/blankj/utilcode/util/LogUtils$LogFormatter;->intent2String(Landroid/content/Intent;)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L3
    const/16 v0, 32
    if-ne p1, v0, :L4
  .line 928
    invoke-static { p0 }, Lcom/blankj/utilcode/util/LogUtils$LogFormatter;->object2Json(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L4
    const/16 v0, 48
    if-ne p1, v0, :L5
  .line 930
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/LogUtils$LogFormatter;->formatXml(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L5
  .line 932
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method
