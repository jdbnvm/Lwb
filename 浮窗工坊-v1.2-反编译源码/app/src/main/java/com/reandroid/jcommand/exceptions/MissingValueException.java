package com.reandroid.jcommand.exceptions;

import com.reandroid.jcommand.CommandStrings;

/* loaded from: classes2.dex */
public class MissingValueException extends CommandException {
    public MissingValueException(String str) {
        super(CommandStrings.missing_value_exception, str);
    }

    @Override // java.lang.Throwable
    public String getMessage() {
        return format("Missing value for: '%s'");
    }
}
