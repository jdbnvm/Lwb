package org.p017jf.baksmali;

import com.beust.jcommander.JCommander;
import com.beust.jcommander.Parameters;
import java.util.List;
import org.p017jf.util.jcommander.ExtendedParameters;

@ExtendedParameters(commandAliases = {"string", "str", "s"}, commandName = "strings")
@Parameters(commandDescription = "Lists the strings in a dex file's string table.")
/* loaded from: classes3.dex */
public class ListStringsCommand extends ListReferencesCommand {
    public ListStringsCommand(List<JCommander> list) {
        super(list, 0);
    }
}
