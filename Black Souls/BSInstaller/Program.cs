using System;
using System.IO;
using KGTrainer.BlackSouls;

internal static class Program
{
    private static int Main(string[] args)
    {
        string mode = args.Length > 0 ? args[0] : "install";
        string dir = args.Length > 1 ? args[1].TrimEnd('"') : Directory.GetCurrentDirectory();
        try
        {
            if (!File.Exists(Path.Combine(dir, "Game.rgss3a")))
            {
                Console.WriteLine("Game.rgss3a not found. Put these files next to Game.exe.");
                return 1;
            }
            if (mode == "uninstall")
            {
                Console.WriteLine(BlackSoulsPatcher.Uninstall(dir));
            }
            else
            {
                byte[] s = File.ReadAllBytes(Path.Combine(dir, "kg_menu.rb"));
                Console.WriteLine(BlackSoulsPatcher.Install(dir, s));
                Console.WriteLine("Start the game and press INSERT on the map.");
            }
            return 0;
        }
        catch (Exception e)
        {
            Console.WriteLine("Error: " + e.Message);
            return 2;
        }
    }
}
