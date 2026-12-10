package com.reandroid.jcommand.annotations;

import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

@Target({ElementType.TYPE})
@Retention(RetentionPolicy.RUNTIME)
/* loaded from: classes2.dex */
public @interface CommandOptions {
    String[] alternates() default {};

    String description();

    String[] examples() default {};

    String name();

    String[] notes() default {};

    String usage() default "";
}
