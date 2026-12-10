package com.reandroid.jcommand.exceptions;

import com.reandroid.jcommand.CommandStrings;

/* loaded from: classes2.dex */
public class DuplicateOptionException extends CommandException {
    public DuplicateOptionException(String str) {
        super(CommandStrings.duplicate_option_exception, str);
    }

    @Override // java.lang.Throwable
    public String getMessage() {
        return format("Duplicate option: '%s'");
    }
}
