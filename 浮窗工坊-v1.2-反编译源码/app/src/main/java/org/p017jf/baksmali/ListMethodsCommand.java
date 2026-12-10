package org.p017jf.baksmali;

import com.beust.jcommander.JCommander;
import com.beust.jcommander.Parameters;
import java.util.List;
import org.p017jf.util.jcommander.ExtendedParameters;

@ExtendedParameters(commandAliases = {"method", "m"}, commandName = "methods")
@Parameters(commandDescription = "Lists the methods in a dex file's method table.")
/* loaded from: classes3.dex */
public class ListMethodsCommand extends ListReferencesCommand {
    public ListMethodsCommand(List<JCommander> list) {
        super(list, 3);
    }
}
