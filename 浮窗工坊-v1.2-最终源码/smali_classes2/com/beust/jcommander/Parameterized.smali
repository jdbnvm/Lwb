.class public Lcom/beust/jcommander/Parameterized;
.super Ljava/lang/Object;
.source "Parameterized.java"


# instance fields
.field private m_field:Ljava/lang/reflect/Field;

.field private m_getter:Ljava/lang/reflect/Method;

.field private m_method:Ljava/lang/reflect/Method;

.field private m_parametersDelegate:Lcom/beust/jcommander/ParametersDelegate;

.field private m_wrappedParameter:Lcom/beust/jcommander/WrappedParameter;


# direct methods
.method public constructor <init>(Lcom/beust/jcommander/WrappedParameter;Lcom/beust/jcommander/ParametersDelegate;Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/beust/jcommander/Parameterized;->m_wrappedParameter:Lcom/beust/jcommander/WrappedParameter;

    .line 30
    iput-object p4, p0, Lcom/beust/jcommander/Parameterized;->m_method:Ljava/lang/reflect/Method;

    .line 31
    iput-object p3, p0, Lcom/beust/jcommander/Parameterized;->m_field:Ljava/lang/reflect/Field;

    if-eqz p3, :cond_0

    const/4 p1, 0x1

    .line 33
    invoke-virtual {p3, p1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 35
    :cond_0
    iput-object p2, p0, Lcom/beust/jcommander/Parameterized;->m_parametersDelegate:Lcom/beust/jcommander/ParametersDelegate;

    return-void
.end method

.method public static parseArg(Ljava/lang/Object;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Lcom/beust/jcommander/Parameterized;",
            ">;"
        }
    .end annotation

    .line 39
    invoke-static {}, Lcom/beust/jcommander/internal/Lists;->newArrayList()Ljava/util/List;

    move-result-object v0

    .line 41
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 42
    :goto_0
    const-class v2, Ljava/lang/Object;

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-nez v2, :cond_4

    .line 43
    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v2

    array-length v5, v2

    :goto_1
    if-ge v3, v5, :cond_3

    aget-object v6, v2, v3

    .line 44
    const-class v7, Lcom/beust/jcommander/Parameter;

    invoke-virtual {v6, v7}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v7

    .line 45
    const-class v8, Lcom/beust/jcommander/ParametersDelegate;

    invoke-virtual {v6, v8}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v8

    .line 46
    const-class v9, Lcom/beust/jcommander/DynamicParameter;

    invoke-virtual {v6, v9}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v9

    if-eqz v7, :cond_0

    .line 48
    new-instance v8, Lcom/beust/jcommander/Parameterized;

    new-instance v9, Lcom/beust/jcommander/WrappedParameter;

    check-cast v7, Lcom/beust/jcommander/Parameter;

    invoke-direct {v9, v7}, Lcom/beust/jcommander/WrappedParameter;-><init>(Lcom/beust/jcommander/Parameter;)V

    invoke-direct {v8, v9, v4, v6, v4}, Lcom/beust/jcommander/Parameterized;-><init>(Lcom/beust/jcommander/WrappedParameter;Lcom/beust/jcommander/ParametersDelegate;Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;)V

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_0
    if-eqz v9, :cond_1

    .line 51
    new-instance v7, Lcom/beust/jcommander/Parameterized;

    new-instance v8, Lcom/beust/jcommander/WrappedParameter;

    check-cast v9, Lcom/beust/jcommander/DynamicParameter;

    invoke-direct {v8, v9}, Lcom/beust/jcommander/WrappedParameter;-><init>(Lcom/beust/jcommander/DynamicParameter;)V

    invoke-direct {v7, v8, v4, v6, v4}, Lcom/beust/jcommander/Parameterized;-><init>(Lcom/beust/jcommander/WrappedParameter;Lcom/beust/jcommander/ParametersDelegate;Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;)V

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_1
    if-eqz v8, :cond_2

    .line 54
    new-instance v7, Lcom/beust/jcommander/Parameterized;

    check-cast v8, Lcom/beust/jcommander/ParametersDelegate;

    invoke-direct {v7, v4, v8, v6, v4}, Lcom/beust/jcommander/Parameterized;-><init>(Lcom/beust/jcommander/WrappedParameter;Lcom/beust/jcommander/ParametersDelegate;Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;)V

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 58
    :cond_3
    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    goto :goto_0

    .line 62
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    .line 63
    :goto_3
    const-class v1, Ljava/lang/Object;

    invoke-virtual {v1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 64
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    array-length v2, v1

    move v5, v3

    :goto_4
    if-ge v5, v2, :cond_8

    aget-object v6, v1, v5

    .line 65
    const-class v7, Lcom/beust/jcommander/Parameter;

    invoke-virtual {v6, v7}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v7

    .line 66
    const-class v8, Lcom/beust/jcommander/ParametersDelegate;

    invoke-virtual {v6, v8}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v8

    .line 67
    const-class v9, Lcom/beust/jcommander/DynamicParameter;

    invoke-virtual {v6, v9}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v9

    if-eqz v7, :cond_5

    .line 69
    new-instance v8, Lcom/beust/jcommander/Parameterized;

    new-instance v9, Lcom/beust/jcommander/WrappedParameter;

    check-cast v7, Lcom/beust/jcommander/Parameter;

    invoke-direct {v9, v7}, Lcom/beust/jcommander/WrappedParameter;-><init>(Lcom/beust/jcommander/Parameter;)V

    invoke-direct {v8, v9, v4, v4, v6}, Lcom/beust/jcommander/Parameterized;-><init>(Lcom/beust/jcommander/WrappedParameter;Lcom/beust/jcommander/ParametersDelegate;Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;)V

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_5
    if-eqz v9, :cond_6

    .line 72
    new-instance v8, Lcom/beust/jcommander/Parameterized;

    new-instance v9, Lcom/beust/jcommander/WrappedParameter;

    check-cast v7, Lcom/beust/jcommander/DynamicParameter;

    invoke-direct {v9, v7}, Lcom/beust/jcommander/WrappedParameter;-><init>(Lcom/beust/jcommander/DynamicParameter;)V

    invoke-direct {v8, v9, v4, v4, v6}, Lcom/beust/jcommander/Parameterized;-><init>(Lcom/beust/jcommander/WrappedParameter;Lcom/beust/jcommander/ParametersDelegate;Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;)V

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_6
    if-eqz v8, :cond_7

    .line 75
    new-instance v7, Lcom/beust/jcommander/Parameterized;

    check-cast v8, Lcom/beust/jcommander/ParametersDelegate;

    invoke-direct {v7, v4, v8, v4, v6}, Lcom/beust/jcommander/Parameterized;-><init>(Lcom/beust/jcommander/WrappedParameter;Lcom/beust/jcommander/ParametersDelegate;Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;)V

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    :goto_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 79
    :cond_8
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    goto :goto_3

    :cond_9
    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 160
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 162
    :cond_2
    check-cast p1, Lcom/beust/jcommander/Parameterized;

    .line 163
    iget-object v2, p0, Lcom/beust/jcommander/Parameterized;->m_field:Ljava/lang/reflect/Field;

    if-nez v2, :cond_3

    .line 164
    iget-object v2, p1, Lcom/beust/jcommander/Parameterized;->m_field:Ljava/lang/reflect/Field;

    if-eqz v2, :cond_4

    return v1

    .line 166
    :cond_3
    iget-object v3, p1, Lcom/beust/jcommander/Parameterized;->m_field:Ljava/lang/reflect/Field;

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    return v1

    .line 168
    :cond_4
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->m_method:Ljava/lang/reflect/Method;

    if-nez p0, :cond_5

    .line 169
    iget-object p0, p1, Lcom/beust/jcommander/Parameterized;->m_method:Ljava/lang/reflect/Method;

    if-eqz p0, :cond_6

    return v1

    .line 171
    :cond_5
    iget-object p1, p1, Lcom/beust/jcommander/Parameterized;->m_method:Ljava/lang/reflect/Method;

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Method;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    return v1

    :cond_6
    return v0
.end method

.method public findFieldGenericType()Ljava/lang/reflect/Type;
    .locals 2

    .line 225
    iget-object v0, p0, Lcom/beust/jcommander/Parameterized;->m_method:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 228
    :cond_0
    iget-object v0, p0, Lcom/beust/jcommander/Parameterized;->m_field:Ljava/lang/reflect/Field;

    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getGenericType()Ljava/lang/reflect/Type;

    move-result-object v0

    instance-of v0, v0, Ljava/lang/reflect/ParameterizedType;

    if-eqz v0, :cond_1

    .line 229
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->m_field:Ljava/lang/reflect/Field;

    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getGenericType()Ljava/lang/reflect/Type;

    move-result-object p0

    check-cast p0, Ljava/lang/reflect/ParameterizedType;

    .line 230
    invoke-interface {p0}, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;

    move-result-object p0

    const/4 v0, 0x0

    aget-object p0, p0, v0

    .line 231
    instance-of v0, p0, Ljava/lang/Class;

    if-eqz v0, :cond_1

    return-object p0

    :cond_1
    return-object v1
.end method

.method public get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    const-string v0, "g"

    const/4 v1, 0x1

    .line 107
    :try_start_0
    iget-object v2, p0, Lcom/beust/jcommander/Parameterized;->m_method:Ljava/lang/reflect/Method;

    if-eqz v2, :cond_1

    .line 108
    iget-object v3, p0, Lcom/beust/jcommander/Parameterized;->m_getter:Ljava/lang/reflect/Method;

    const/4 v4, 0x0

    if-nez v3, :cond_0

    .line 109
    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/beust/jcommander/Parameterized;->m_method:Ljava/lang/reflect/Method;

    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v3, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    iput-object v3, p0, Lcom/beust/jcommander/Parameterized;->m_getter:Ljava/lang/reflect/Method;

    .line 113
    :cond_0
    new-array v0, v4, [Ljava/lang/Object;

    invoke-virtual {v3, p1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 115
    :cond_1
    iget-object v0, p0, Lcom/beust/jcommander/Parameterized;->m_field:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 141
    new-instance p1, Lcom/beust/jcommander/ParameterException;

    invoke-direct {p1, p0}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :catch_1
    move-exception p0

    .line 139
    new-instance p1, Lcom/beust/jcommander/ParameterException;

    invoke-direct {p1, p0}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :catch_2
    move-exception p0

    .line 137
    new-instance p1, Lcom/beust/jcommander/ParameterException;

    invoke-direct {p1, p0}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 121
    :catch_3
    iget-object v0, p0, Lcom/beust/jcommander/Parameterized;->m_method:Ljava/lang/reflect/Method;

    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    .line 122
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x3

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x4

    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    .line 125
    :try_start_1
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->m_method:Ljava/lang/reflect/Method;

    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 127
    invoke-virtual {p0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 128
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_4

    move-object v2, p0

    :catch_4
    :cond_2
    return-object v2

    :catch_5
    move-exception p0

    .line 118
    new-instance p1, Lcom/beust/jcommander/ParameterException;

    invoke-direct {p1, p0}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public getDelegateAnnotation()Lcom/beust/jcommander/ParametersDelegate;
    .locals 0

    .line 206
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->m_parametersDelegate:Lcom/beust/jcommander/ParametersDelegate;

    return-object p0
.end method

.method public getGenericType()Ljava/lang/reflect/Type;
    .locals 1

    .line 210
    iget-object v0, p0, Lcom/beust/jcommander/Parameterized;->m_method:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    .line 211
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getGenericParameterTypes()[Ljava/lang/reflect/Type;

    move-result-object p0

    const/4 v0, 0x0

    aget-object p0, p0, v0

    return-object p0

    .line 213
    :cond_0
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->m_field:Ljava/lang/reflect/Field;

    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getGenericType()Ljava/lang/reflect/Type;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/beust/jcommander/Parameterized;->m_method:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    .line 99
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 101
    :cond_0
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->m_field:Ljava/lang/reflect/Field;

    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getParameter()Lcom/beust/jcommander/Parameter;
    .locals 0

    .line 218
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->m_wrappedParameter:Lcom/beust/jcommander/WrappedParameter;

    invoke-virtual {p0}, Lcom/beust/jcommander/WrappedParameter;->getParameter()Lcom/beust/jcommander/Parameter;

    move-result-object p0

    return-object p0
.end method

.method public getType()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 90
    iget-object v0, p0, Lcom/beust/jcommander/Parameterized;->m_method:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    .line 91
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object p0

    const/4 v0, 0x0

    aget-object p0, p0, v0

    return-object p0

    .line 93
    :cond_0
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->m_field:Ljava/lang/reflect/Field;

    invoke-virtual {p0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object p0

    return-object p0
.end method

.method public getWrappedParameter()Lcom/beust/jcommander/WrappedParameter;
    .locals 0

    .line 86
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->m_wrappedParameter:Lcom/beust/jcommander/WrappedParameter;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    .line 149
    iget-object v0, p0, Lcom/beust/jcommander/Parameterized;->m_field:Ljava/lang/reflect/Field;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/reflect/Field;->hashCode()I

    move-result v0

    :goto_0
    const/16 v2, 0x1f

    add-int/2addr v0, v2

    mul-int/2addr v0, v2

    .line 150
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->m_method:Ljava/lang/reflect/Method;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/reflect/Method;->hashCode()I

    move-result v1

    :cond_1
    add-int/2addr v0, v1

    return v0
.end method

.method public isDynamicParameter()Z
    .locals 0

    .line 241
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->m_wrappedParameter:Lcom/beust/jcommander/WrappedParameter;

    invoke-virtual {p0}, Lcom/beust/jcommander/WrappedParameter;->getDynamicParameter()Lcom/beust/jcommander/DynamicParameter;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isDynamicParameter(Ljava/lang/reflect/Field;)Z
    .locals 2

    .line 177
    iget-object p1, p0, Lcom/beust/jcommander/Parameterized;->m_method:Ljava/lang/reflect/Method;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 178
    const-class p0, Lcom/beust/jcommander/DynamicParameter;

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p0

    if-eqz p0, :cond_0

    return v0

    :cond_0
    return v1

    .line 180
    :cond_1
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->m_field:Ljava/lang/reflect/Field;

    const-class p1, Lcom/beust/jcommander/DynamicParameter;

    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p0

    if-eqz p0, :cond_2

    return v0

    :cond_2
    return v1
.end method

.method public set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    .line 186
    :try_start_0
    iget-object v0, p0, Lcom/beust/jcommander/Parameterized;->m_method:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    .line 187
    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 189
    :cond_0
    iget-object p0, p0, Lcom/beust/jcommander/Parameterized;->m_field:Ljava/lang/reflect/Field;

    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 197
    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object p1

    instance-of p1, p1, Lcom/beust/jcommander/ParameterException;

    if-eqz p1, :cond_1

    .line 198
    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object p0

    check-cast p0, Lcom/beust/jcommander/ParameterException;

    throw p0

    .line 200
    :cond_1
    new-instance p1, Lcom/beust/jcommander/ParameterException;

    invoke-direct {p1, p0}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :catch_1
    move-exception p0

    .line 194
    new-instance p1, Lcom/beust/jcommander/ParameterException;

    invoke-direct {p1, p0}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :catch_2
    move-exception p0

    .line 192
    new-instance p1, Lcom/beust/jcommander/ParameterException;

    invoke-direct {p1, p0}, Lcom/beust/jcommander/ParameterException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method
