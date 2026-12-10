.class public Lorg/jf/baksmali/Adaptors/ClassDefinition;
.super Ljava/lang/Object;
.source "ClassDefinition.java"


# instance fields
.field public final classDef:Lorg/jf/dexlib2/iface/ClassDef;

.field private final fieldsSetInStaticConstructor:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final formatter:Lorg/jf/baksmali/formatter/BaksmaliFormatter;

.field public final options:Lorg/jf/baksmali/BaksmaliOptions;

.field protected validationErrors:Z


# direct methods
.method public constructor <init>(Lorg/jf/baksmali/BaksmaliOptions;Lorg/jf/dexlib2/iface/ClassDef;)V
    .locals 1

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p1, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->options:Lorg/jf/baksmali/BaksmaliOptions;

    .line 63
    iput-object p2, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    .line 64
    new-instance v0, Lorg/jf/baksmali/formatter/BaksmaliFormatter;

    iget-boolean p1, p1, Lorg/jf/baksmali/BaksmaliOptions;->implicitReferences:Z

    if-eqz p1, :cond_0

    invoke-interface {p2}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-direct {v0, p1}, Lorg/jf/baksmali/formatter/BaksmaliFormatter;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->formatter:Lorg/jf/baksmali/formatter/BaksmaliFormatter;

    .line 65
    invoke-direct {p0, p2}, Lorg/jf/baksmali/Adaptors/ClassDefinition;->findFieldsSetInStaticConstructor(Lorg/jf/dexlib2/iface/ClassDef;)Ljava/util/HashSet;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->fieldsSetInStaticConstructor:Ljava/util/HashSet;

    return-void
.end method

.method private findFieldsSetInStaticConstructor(Lorg/jf/dexlib2/iface/ClassDef;)Ljava/util/HashSet;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/dexlib2/iface/ClassDef;",
            ")",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 74
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 76
    invoke-interface {p1}, Lorg/jf/dexlib2/iface/ClassDef;->getDirectMethods()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/iface/Method;

    .line 77
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "<clinit>"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 78
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/Method;->getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 80
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :catch_0
    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jf/dexlib2/iface/instruction/Instruction;

    .line 81
    sget-object v4, Lorg/jf/baksmali/Adaptors/ClassDefinition$1;->$SwitchMap$org$jf$dexlib2$Opcode:[I

    invoke-interface {v3}, Lorg/jf/dexlib2/iface/instruction/Instruction;->getOpcode()Lorg/jf/dexlib2/Opcode;

    move-result-object v5

    invoke-virtual {v5}, Lorg/jf/dexlib2/Opcode;->ordinal()I

    move-result v5

    aget v4, v4, v5

    packed-switch v4, :pswitch_data_0

    goto :goto_0

    .line 89
    :pswitch_0
    check-cast v3, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21c;

    .line 90
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/instruction/formats/Instruction21c;->getReference()Lorg/jf/dexlib2/iface/reference/Reference;

    move-result-object v3

    check-cast v3, Lorg/jf/dexlib2/iface/reference/FieldReference;

    .line 92
    :try_start_0
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/reference/FieldReference;->validateReference()V

    .line 93
    invoke-interface {v3}, Lorg/jf/dexlib2/iface/reference/FieldReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 94
    iget-object v4, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->formatter:Lorg/jf/baksmali/formatter/BaksmaliFormatter;

    .line 95
    invoke-virtual {v4, v3}, Lorg/jf/baksmali/formatter/BaksmaliFormatter;->getShortFieldDescriptor(Lorg/jf/dexlib2/iface/reference/FieldReference;)Ljava/lang/String;

    move-result-object v3

    .line 94
    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/jf/dexlib2/iface/reference/Reference$InvalidReferenceException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_2
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private writeAccessFlags(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 130
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getAccessFlags()I

    move-result p0

    invoke-static {p0}, Lorg/jf/dexlib2/AccessFlags;->getAccessFlagsForClass(I)[Lorg/jf/dexlib2/AccessFlags;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p0, v1

    .line 131
    invoke-virtual {v2}, Lorg/jf/dexlib2/AccessFlags;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    const/16 v2, 0x20

    .line 132
    invoke-virtual {p1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeAnnotations(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 169
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getAnnotations()Ljava/util/Set;

    move-result-object p0

    .line 170
    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    if-eqz v0, :cond_0

    .line 171
    const-string v0, "\n\n"

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 172
    const-string v0, "# annotations\n"

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 174
    invoke-static {p1, p0}, Lorg/jf/baksmali/Adaptors/AnnotationFormatter;->writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;Ljava/util/Collection;)V

    :cond_0
    return-void
.end method

.method private writeClass(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 123
    const-string v0, ".class "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 124
    invoke-direct {p0, p1}, Lorg/jf/baksmali/Adaptors/ClassDefinition;->writeAccessFlags(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    .line 125
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeType(Ljava/lang/CharSequence;)V

    const/16 p0, 0xa

    .line 126
    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    return-void
.end method

.method private writeDirectMethods(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/baksmali/formatter/BaksmaliWriter;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 252
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 255
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    instance-of v2, v1, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 256
    check-cast v1, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    invoke-virtual {v1, v3}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->getDirectMethods(Z)Ljava/lang/Iterable;

    move-result-object v1

    goto :goto_0

    .line 258
    :cond_0
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/ClassDef;->getDirectMethods()Ljava/lang/Iterable;

    move-result-object v1

    .line 261
    :goto_0
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/iface/Method;

    if-nez v3, :cond_1

    .line 263
    const-string v3, "\n\n"

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 264
    const-string v3, "# direct methods"

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    const/4 v3, 0x1

    :cond_1
    const/16 v4, 0xa

    .line 267
    invoke-virtual {p1, v4}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    .line 270
    iget-object v4, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->formatter:Lorg/jf/baksmali/formatter/BaksmaliFormatter;

    invoke-virtual {v4, v2}, Lorg/jf/baksmali/formatter/BaksmaliFormatter;->getShortMethodDescriptor(Lorg/jf/dexlib2/iface/reference/MethodReference;)Ljava/lang/String;

    move-result-object v4

    .line 273
    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 274
    const-string v4, "# duplicate method ignored\n"

    invoke-virtual {p1, v4}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 275
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/ClassDefinition;->getCommentingWriter(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Lorg/jf/baksmali/formatter/BaksmaliWriter;

    move-result-object v4

    goto :goto_2

    :cond_2
    move-object v4, p1

    .line 278
    :goto_2
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/Method;->getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v5

    if-nez v5, :cond_3

    .line 280
    invoke-static {v4, v2, p0}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->writeEmptyMethodTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/Method;Lorg/jf/baksmali/Adaptors/ClassDefinition;)V

    goto :goto_1

    .line 282
    :cond_3
    new-instance v6, Lorg/jf/baksmali/Adaptors/MethodDefinition;

    invoke-direct {v6, p0, v2, v5}, Lorg/jf/baksmali/Adaptors/MethodDefinition;-><init>(Lorg/jf/baksmali/Adaptors/ClassDefinition;Lorg/jf/dexlib2/iface/Method;Lorg/jf/dexlib2/iface/MethodImplementation;)V

    .line 283
    invoke-virtual {v6, v4}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    goto :goto_1

    :cond_4
    return-object v0
.end method

.method private writeInstanceFields(Lorg/jf/baksmali/formatter/BaksmaliWriter;Ljava/util/Set;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/baksmali/formatter/BaksmaliWriter;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 215
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 218
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    instance-of v2, v1, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 219
    check-cast v1, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    invoke-virtual {v1, v3}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->getInstanceFields(Z)Ljava/lang/Iterable;

    move-result-object v1

    goto :goto_0

    .line 221
    :cond_0
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/ClassDef;->getInstanceFields()Ljava/lang/Iterable;

    move-result-object v1

    .line 224
    :goto_0
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v2, v3

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/iface/Field;

    if-nez v2, :cond_1

    .line 226
    const-string v2, "\n\n"

    invoke-virtual {p1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 227
    const-string v2, "# instance fields"

    invoke-virtual {p1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    const/4 v2, 0x1

    :cond_1
    const/16 v5, 0xa

    .line 230
    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    .line 233
    iget-object v5, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->formatter:Lorg/jf/baksmali/formatter/BaksmaliFormatter;

    invoke-virtual {v5, v4}, Lorg/jf/baksmali/formatter/BaksmaliFormatter;->getShortFieldDescriptor(Lorg/jf/dexlib2/iface/reference/FieldReference;)Ljava/lang/String;

    move-result-object v5

    .line 234
    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 235
    const-string v6, "# duplicate field ignored\n"

    invoke-virtual {p1, v6}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 236
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/ClassDefinition;->getCommentingWriter(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Lorg/jf/baksmali/formatter/BaksmaliWriter;

    move-result-object v6

    .line 237
    sget-object v7, Ljava/lang/System;->err:Ljava/io/PrintStream;

    iget-object v8, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    invoke-interface {v8}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v8

    filled-new-array {v8, v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v8, "Ignoring duplicate field: %s->%s"

    invoke-static {v8, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_2

    .line 238
    :cond_2
    invoke-interface {p2, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 239
    sget-object v6, Ljava/lang/System;->err:Ljava/io/PrintStream;

    iget-object v7, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    .line 240
    invoke-interface {v7}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v7, v5}, [Ljava/lang/Object;

    move-result-object v5

    .line 239
    const-string v7, "Duplicate static+instance field found: %s->%s"

    invoke-static {v7, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 241
    sget-object v5, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v6, "You will need to rename one of these fields, including all references."

    invoke-virtual {v5, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 243
    const-string v5, "# There is both a static and instance field with this signature.\n# You will need to rename one of these fields, including all references.\n"

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    :cond_3
    move-object v6, p1

    .line 246
    :goto_2
    invoke-static {v6, v4, v3}, Lorg/jf/baksmali/Adaptors/FieldDefinition;->writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/Field;Z)V

    goto :goto_1

    :cond_4
    return-void
.end method

.method private writeInterfaces(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 155
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getInterfaces()Ljava/util/List;

    move-result-object p0

    .line 157
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xa

    .line 158
    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    .line 159
    const-string v1, "# interfaces\n"

    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 160
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 161
    const-string v2, ".implements "

    invoke-virtual {p1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 162
    invoke-virtual {p1, v1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeType(Ljava/lang/CharSequence;)V

    .line 163
    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeSourceFile(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 146
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getSourceFile()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 148
    const-string v0, ".source "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 149
    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeQuotedString(Ljava/lang/CharSequence;)V

    .line 150
    const-string p0, "\n"

    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private writeStaticFields(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Ljava/util/Set;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/baksmali/formatter/BaksmaliWriter;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 180
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 183
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    instance-of v2, v1, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 184
    check-cast v1, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    invoke-virtual {v1, v3}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->getStaticFields(Z)Ljava/lang/Iterable;

    move-result-object v1

    goto :goto_0

    .line 186
    :cond_0
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/ClassDef;->getStaticFields()Ljava/lang/Iterable;

    move-result-object v1

    .line 189
    :goto_0
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v2, v3

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jf/dexlib2/iface/Field;

    if-nez v2, :cond_1

    .line 191
    const-string v2, "\n\n"

    invoke-virtual {p1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 192
    const-string v2, "# static fields"

    invoke-virtual {p1, v2}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    const/4 v2, 0x1

    :cond_1
    const/16 v5, 0xa

    .line 195
    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    .line 199
    iget-object v5, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->formatter:Lorg/jf/baksmali/formatter/BaksmaliFormatter;

    invoke-virtual {v5, v4}, Lorg/jf/baksmali/formatter/BaksmaliFormatter;->getShortFieldDescriptor(Lorg/jf/dexlib2/iface/reference/FieldReference;)Ljava/lang/String;

    move-result-object v5

    .line 200
    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 201
    const-string v6, "# duplicate field ignored\n"

    invoke-virtual {p1, v6}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 202
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/ClassDefinition;->getCommentingWriter(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Lorg/jf/baksmali/formatter/BaksmaliWriter;

    move-result-object v6

    .line 203
    sget-object v7, Ljava/lang/System;->err:Ljava/io/PrintStream;

    iget-object v8, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    invoke-interface {v8}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v8

    filled-new-array {v8, v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v8, "Ignoring duplicate field: %s->%s"

    invoke-static {v8, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    move v5, v3

    goto :goto_2

    .line 206
    :cond_2
    iget-object v6, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->fieldsSetInStaticConstructor:Ljava/util/HashSet;

    invoke-virtual {v6, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    move-object v6, p1

    .line 208
    :goto_2
    invoke-static {v6, v4, v5}, Lorg/jf/baksmali/Adaptors/FieldDefinition;->writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/Field;Z)V

    goto :goto_1

    :cond_3
    return-object v0
.end method

.method private writeSuper(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 137
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lorg/jf/dexlib2/iface/ClassDef;->getSuperclass()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 139
    const-string v0, ".super "

    invoke-virtual {p1, v0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 140
    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->writeType(Ljava/lang/CharSequence;)V

    const/16 p0, 0xa

    .line 141
    invoke-virtual {p1, p0}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    :cond_0
    return-void
.end method

.method private writeVirtualMethods(Lorg/jf/baksmali/formatter/BaksmaliWriter;Ljava/util/Set;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jf/baksmali/formatter/BaksmaliWriter;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 292
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 295
    iget-object v1, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    instance-of v2, v1, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 296
    check-cast v1, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    invoke-virtual {v1, v3}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;->getVirtualMethods(Z)Ljava/lang/Iterable;

    move-result-object v1

    goto :goto_0

    .line 298
    :cond_0
    invoke-interface {v1}, Lorg/jf/dexlib2/iface/ClassDef;->getVirtualMethods()Ljava/lang/Iterable;

    move-result-object v1

    .line 301
    :goto_0
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jf/dexlib2/iface/Method;

    if-nez v3, :cond_1

    .line 303
    const-string v3, "\n\n"

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 304
    const-string v3, "# virtual methods"

    invoke-virtual {p1, v3}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    const/4 v3, 0x1

    :cond_1
    const/16 v4, 0xa

    .line 307
    invoke-virtual {p1, v4}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(I)V

    .line 310
    iget-object v4, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->formatter:Lorg/jf/baksmali/formatter/BaksmaliFormatter;

    invoke-virtual {v4, v2}, Lorg/jf/baksmali/formatter/BaksmaliFormatter;->getShortMethodDescriptor(Lorg/jf/dexlib2/iface/reference/MethodReference;)Ljava/lang/String;

    move-result-object v4

    .line 313
    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 314
    const-string v4, "# duplicate method ignored\n"

    invoke-virtual {p1, v4}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 315
    invoke-virtual {p0, p1}, Lorg/jf/baksmali/Adaptors/ClassDefinition;->getCommentingWriter(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Lorg/jf/baksmali/formatter/BaksmaliWriter;

    move-result-object v4

    goto :goto_2

    .line 316
    :cond_2
    invoke-interface {p2, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 317
    const-string v5, "# There is both a direct and virtual method with this signature.\n# You will need to rename one of these methods, including all references.\n"

    invoke-virtual {p1, v5}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->write(Ljava/lang/String;)V

    .line 319
    sget-object v5, Ljava/lang/System;->err:Ljava/io/PrintStream;

    iget-object v6, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    .line 320
    invoke-interface {v6}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v6, v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 319
    const-string v6, "Duplicate direct+virtual method found: %s->%s"

    invoke-static {v6, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 321
    sget-object v4, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v5, "You will need to rename one of these methods, including all references."

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_3
    move-object v4, p1

    .line 324
    :goto_2
    invoke-interface {v2}, Lorg/jf/dexlib2/iface/Method;->getImplementation()Lorg/jf/dexlib2/iface/MethodImplementation;

    move-result-object v5

    if-nez v5, :cond_4

    .line 326
    invoke-static {v4, v2, p0}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->writeEmptyMethodTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;Lorg/jf/dexlib2/iface/Method;Lorg/jf/baksmali/Adaptors/ClassDefinition;)V

    goto :goto_1

    .line 328
    :cond_4
    new-instance v6, Lorg/jf/baksmali/Adaptors/MethodDefinition;

    invoke-direct {v6, p0, v2, v5}, Lorg/jf/baksmali/Adaptors/MethodDefinition;-><init>(Lorg/jf/baksmali/Adaptors/ClassDefinition;Lorg/jf/dexlib2/iface/Method;Lorg/jf/dexlib2/iface/MethodImplementation;)V

    .line 329
    invoke-virtual {v6, v4}, Lorg/jf/baksmali/Adaptors/MethodDefinition;->writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    goto :goto_1

    :cond_5
    return-void
.end method


# virtual methods
.method public getCommentingWriter(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Lorg/jf/baksmali/formatter/BaksmaliWriter;
    .locals 1

    .line 335
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->formatter:Lorg/jf/baksmali/formatter/BaksmaliFormatter;

    new-instance v0, Lorg/jf/baksmali/Adaptors/CommentingIndentingWriter;

    invoke-virtual {p1}, Lorg/jf/baksmali/formatter/BaksmaliWriter;->indentingWriter()Lorg/jf/util/IndentingWriter;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/jf/baksmali/Adaptors/CommentingIndentingWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {p0, v0}, Lorg/jf/baksmali/formatter/BaksmaliFormatter;->getWriter(Ljava/io/Writer;)Lorg/jf/baksmali/formatter/BaksmaliWriter;

    move-result-object p0

    return-object p0
.end method

.method public getFormatter()Lorg/jf/baksmali/formatter/BaksmaliFormatter;
    .locals 0

    .line 339
    iget-object p0, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->formatter:Lorg/jf/baksmali/formatter/BaksmaliFormatter;

    return-object p0
.end method

.method public hadValidationErrors()Z
    .locals 0

    .line 69
    iget-boolean p0, p0, Lorg/jf/baksmali/Adaptors/ClassDefinition;->validationErrors:Z

    return p0
.end method

.method public writeTo(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 111
    invoke-direct {p0, p1}, Lorg/jf/baksmali/Adaptors/ClassDefinition;->writeClass(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    .line 112
    invoke-direct {p0, p1}, Lorg/jf/baksmali/Adaptors/ClassDefinition;->writeSuper(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    .line 113
    invoke-direct {p0, p1}, Lorg/jf/baksmali/Adaptors/ClassDefinition;->writeSourceFile(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    .line 114
    invoke-direct {p0, p1}, Lorg/jf/baksmali/Adaptors/ClassDefinition;->writeInterfaces(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    .line 115
    invoke-direct {p0, p1}, Lorg/jf/baksmali/Adaptors/ClassDefinition;->writeAnnotations(Lorg/jf/baksmali/formatter/BaksmaliWriter;)V

    .line 116
    invoke-direct {p0, p1}, Lorg/jf/baksmali/Adaptors/ClassDefinition;->writeStaticFields(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Ljava/util/Set;

    move-result-object v0

    .line 117
    invoke-direct {p0, p1, v0}, Lorg/jf/baksmali/Adaptors/ClassDefinition;->writeInstanceFields(Lorg/jf/baksmali/formatter/BaksmaliWriter;Ljava/util/Set;)V

    .line 118
    invoke-direct {p0, p1}, Lorg/jf/baksmali/Adaptors/ClassDefinition;->writeDirectMethods(Lorg/jf/baksmali/formatter/BaksmaliWriter;)Ljava/util/Set;

    move-result-object v0

    .line 119
    invoke-direct {p0, p1, v0}, Lorg/jf/baksmali/Adaptors/ClassDefinition;->writeVirtualMethods(Lorg/jf/baksmali/formatter/BaksmaliWriter;Ljava/util/Set;)V

    return-void
.end method
