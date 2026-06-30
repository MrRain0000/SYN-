using System;
using System.IO;

class Program {
    static void Main() {
        string[] files = new string[] {
            @"c:\Users\hi\Documents\sysThucTap\appWEB\Syn_Demo26_LogConsol\App_Data\ISWIFT\Dir\dmintern.xml",
            @"c:\Users\hi\Documents\sysThucTap\appWEB\Syn_Demo26_LogConsol\App_Data\ISWIFT\Grid\dmintern.xml",
            @"c:\Users\hi\Documents\sysThucTap\appWEB\Syn_Demo26_LogConsol\App_Data\ISWIFT\Filter\dmintern.xml",
            @"c:\Users\hi\Documents\sysThucTap\appWEB\Syn_Demo26_LogConsol\App_Data\ISWIFT\Lookup\dmintern.xml",
            @"c:\Users\hi\Documents\sysThucTap\appWEB\Syn_Demo26_LogConsol\App_Data\ISWIFT\Report\dmintern.xml"
        };
        foreach (var file in files) {
            if (File.Exists(file)) {
                string content = File.ReadAllText(file);
                content = content.Replace("Interns", "dmintern");
                content = content.Replace("interns", "dmintern");
                File.WriteAllText(file, content);
            }
        }
    }
}
