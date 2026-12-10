package org.p017jf.util.jcommander;

import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

@Retention(RetentionPolicy.RUNTIME)
/* loaded from: classes3.dex */
public @interface ExtendedParameters {
    String[] commandAliases() default {};

    String commandName();

    boolean includeParametersInUsage() default false;

    String postfixDescription() default "";
}
