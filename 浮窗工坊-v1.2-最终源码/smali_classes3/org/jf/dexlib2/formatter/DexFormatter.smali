.class public Lorg/jf/dexlib2/formatter/DexFormatter;
.super Ljava/lang/Object;
.source "DexFormatter.java"


# static fields
.field public static final INSTANCE:Lorg/jf/dexlib2/formatter/DexFormatter;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 46
    new-instance v0, Lorg/jf/dexlib2/formatter/DexFormatter;

    invoke-direct {v0}, Lorg/jf/dexlib2/formatter/DexFormatter;-><init>()V

    sput-object v0, Lorg/jf/dexlib2/formatter/DexFormatter;->INSTANCE:Lorg/jf/dexlib2/formatter/DexFormatter;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCallSite(Lorg/jf/dexlib2/iface/reference/CallSiteReference;)Ljava/lang/String;
    .locals 1

    .line 118
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 120
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/formatter/DexFormatter;->getWriter(Ljava/io/Writer;)Lorg/jf/dexlib2/formatter/DexFormattedWriter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeCallSite(Lorg/jf/dexlib2/iface/reference/CallSiteReference;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 124
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 122
    :catch_0
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "Unexpected IOException"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public getEncodedValue(Lorg/jf/dexlib2/iface/value/EncodedValue;)Ljava/lang/String;
    .locals 1

    .line 148
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 150
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/formatter/DexFormatter;->getWriter(Ljava/io/Writer;)Lorg/jf/dexlib2/formatter/DexFormattedWriter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeEncodedValue(Lorg/jf/dexlib2/iface/value/EncodedValue;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 154
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 152
    :catch_0
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "Unexpected IOException"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public getFieldDescriptor(Lorg/jf/dexlib2/iface/reference/FieldReference;)Ljava/lang/String;
    .locals 1

    .line 88
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 90
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/formatter/DexFormatter;->getWriter(Ljava/io/Writer;)Lorg/jf/dexlib2/formatter/DexFormattedWriter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeFieldDescriptor(Lorg/jf/dexlib2/iface/reference/FieldReference;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 94
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 92
    :catch_0
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "Unexpected IOException"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public getMethodDescriptor(Lorg/jf/dexlib2/iface/reference/MethodReference;)Ljava/lang/String;
    .locals 1

    .line 58
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 60
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/formatter/DexFormatter;->getWriter(Ljava/io/Writer;)Lorg/jf/dexlib2/formatter/DexFormattedWriter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeMethodDescriptor(Lorg/jf/dexlib2/iface/reference/MethodReference;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 64
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 62
    :catch_0
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "Unexpected IOException"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public getMethodHandle(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)Ljava/lang/String;
    .locals 1

    .line 108
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 110
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/formatter/DexFormatter;->getWriter(Ljava/io/Writer;)Lorg/jf/dexlib2/formatter/DexFormattedWriter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeMethodHandle(Lorg/jf/dexlib2/iface/reference/MethodHandleReference;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 114
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 112
    :catch_0
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "Unexpected IOException"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public getMethodProtoDescriptor(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)Ljava/lang/String;
    .locals 1

    .line 78
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 80
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/formatter/DexFormatter;->getWriter(Ljava/io/Writer;)Lorg/jf/dexlib2/formatter/DexFormattedWriter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeMethodProtoDescriptor(Lorg/jf/dexlib2/iface/reference/MethodProtoReference;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 84
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 82
    :catch_0
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "Unexpected IOException"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public getQuotedString(Ljava/lang/CharSequence;)Ljava/lang/String;
    .locals 1

    .line 138
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 140
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/formatter/DexFormatter;->getWriter(Ljava/io/Writer;)Lorg/jf/dexlib2/formatter/DexFormattedWriter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeQuotedString(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 144
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 142
    :catch_0
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "Unexpected IOException"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public getReference(Lorg/jf/dexlib2/iface/reference/Reference;)Ljava/lang/String;
    .locals 1

    .line 158
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 160
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/formatter/DexFormatter;->getWriter(Ljava/io/Writer;)Lorg/jf/dexlib2/formatter/DexFormattedWriter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeReference(Lorg/jf/dexlib2/iface/reference/Reference;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 164
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 162
    :catch_0
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "Unexpected IOException"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public getShortFieldDescriptor(Lorg/jf/dexlib2/iface/reference/FieldReference;)Ljava/lang/String;
    .locals 1

    .line 98
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 100
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/formatter/DexFormatter;->getWriter(Ljava/io/Writer;)Lorg/jf/dexlib2/formatter/DexFormattedWriter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeShortFieldDescriptor(Lorg/jf/dexlib2/iface/reference/FieldReference;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 104
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 102
    :catch_0
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "Unexpected IOException"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public getShortMethodDescriptor(Lorg/jf/dexlib2/iface/reference/MethodReference;)Ljava/lang/String;
    .locals 1

    .line 68
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 70
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/formatter/DexFormatter;->getWriter(Ljava/io/Writer;)Lorg/jf/dexlib2/formatter/DexFormattedWriter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeShortMethodDescriptor(Lorg/jf/dexlib2/iface/reference/MethodReference;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 74
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 72
    :catch_0
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "Unexpected IOException"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public getType(Ljava/lang/CharSequence;)Ljava/lang/String;
    .locals 1

    .line 128
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 130
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/jf/dexlib2/formatter/DexFormatter;->getWriter(Ljava/io/Writer;)Lorg/jf/dexlib2/formatter/DexFormattedWriter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;->writeType(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 134
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 132
    :catch_0
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "Unexpected IOException"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public getWriter(Ljava/io/Writer;)Lorg/jf/dexlib2/formatter/DexFormattedWriter;
    .locals 0

    .line 54
    new-instance p0, Lorg/jf/dexlib2/formatter/DexFormattedWriter;

    invoke-direct {p0, p1}, Lorg/jf/dexlib2/formatter/DexFormattedWriter;-><init>(Ljava/io/Writer;)V

    return-object p0
.end method
