package org.p017jf.baksmali;

import com.beust.jcommander.JCommander;
import com.beust.jcommander.Parameters;
import java.util.List;
import org.p017jf.util.jcommander.ExtendedParameters;

@ExtendedParameters(commandAliases = {"field", "f"}, commandName = "fields")
@Parameters(commandDescription = "Lists the fields in a dex file's field table.")
/* loaded from: classes3.dex */
public class ListFieldsCommand extends ListReferencesCommand {
    public ListFieldsCommand(List<JCommander> list) {
        super(list, 2);
    }
}
