package org.p017jf.baksmali;

import androidx.compose.p000ui.text.android.LayoutCompat;
import com.beust.jcommander.JCommander;
import com.beust.jcommander.Parameter;
import com.beust.jcommander.Parameters;
import java.util.List;
import org.p017jf.baksmali.ListHelpCommand;
import org.p017jf.util.jcommander.Command;
import org.p017jf.util.jcommander.ExtendedCommands;
import org.p017jf.util.jcommander.ExtendedParameters;

@ExtendedParameters(commandAliases = {"l"}, commandName = "list")
@Parameters(commandDescription = "Lists various objects in a dex file.")
/* loaded from: classes3.dex */
public class ListCommand extends Command {

    @Parameter(description = "Show usage information", help = LayoutCompat.DEFAULT_FALLBACK_LINE_SPACING, names = {"-h", "-?", "--help"})
    private boolean help;

    public ListCommand(List<JCommander> list) {
        super(list);
    }

    @Override // org.p017jf.util.jcommander.Command
    protected void setupCommand(JCommander jCommander) {
        List<JCommander> commandHierarchy = getCommandHierarchy();
        ExtendedCommands.addExtendedCommand(jCommander, new ListStringsCommand(commandHierarchy));
        ExtendedCommands.addExtendedCommand(jCommander, new ListMethodsCommand(commandHierarchy));
        ExtendedCommands.addExtendedCommand(jCommander, new ListFieldsCommand(commandHierarchy));
        ExtendedCommands.addExtendedCommand(jCommander, new ListTypesCommand(commandHierarchy));
        ExtendedCommands.addExtendedCommand(jCommander, new ListClassesCommand(commandHierarchy));
        ExtendedCommands.addExtendedCommand(jCommander, new ListDexCommand(commandHierarchy));
        ExtendedCommands.addExtendedCommand(jCommander, new ListVtablesCommand(commandHierarchy));
        ExtendedCommands.addExtendedCommand(jCommander, new ListFieldOffsetsCommand(commandHierarchy));
        ExtendedCommands.addExtendedCommand(jCommander, new ListDependenciesCommand(commandHierarchy));
        ExtendedCommands.addExtendedCommand(jCommander, new ListHelpCommand(commandHierarchy));
        ExtendedCommands.addExtendedCommand(jCommander, new ListHelpCommand.ListHlepCommand(commandHierarchy));
    }

    @Override // org.p017jf.util.jcommander.Command
    public void run() {
        JCommander jCommander = getJCommander();
        if (this.help || jCommander.getParsedCommand() == null) {
            usage();
        } else {
            ((Command) jCommander.getCommands().get(jCommander.getParsedCommand()).getObjects().get(0)).run();
        }
    }
}
