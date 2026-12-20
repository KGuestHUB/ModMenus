using System;
using System.Collections.Generic;
using System.IO;
using System.IO.Compression;
using System.Text;

namespace KGTrainer.BlackSouls
{
    public class BigRaw
    {
        public byte[] Raw;
    }

    public class ScriptEntry
    {
        public object Id;
        public byte[] Name;
        public byte[] Data;
    }

    public static class BlackSoulsPatcher
    {
        public const string MenuName = "KG Mod Menu";
        const string ScriptsPath = "Data\\Scripts.rvdata2";

        class ArcEntry
        {
            public byte[] Name;
            public uint FileKey;
            public byte[] Data;
        }

        public static string Install(string gameDir, byte[] menuScript)
        {
            string arc = Path.Combine(gameDir, "Game.rgss3a");
            if (!File.Exists(arc)) throw new Exception("Game.rgss3a not found in: " + gameDir);
            string bak = arc + ".kgbak";
            if (!File.Exists(bak)) File.Copy(arc, bak);
            uint seed;
            List<ArcEntry> entries = ReadArchive(bak, out seed);
            int si = -1;
            for (int i = 0; i < entries.Count; i++)
            {
                if (string.Equals(NameOf(entries[i]), ScriptsPath, StringComparison.OrdinalIgnoreCase)) { si = i; break; }
            }
            if (si < 0) throw new Exception("Data\\Scripts.rvdata2 not found in archive");
            List<ScriptEntry> scripts = LoadScripts(entries[si].Data);
            scripts.RemoveAll(delegate (ScriptEntry e) { return Encoding.UTF8.GetString(e.Name) == MenuName; });
            ScriptEntry menu = new ScriptEntry();
            menu.Id = 987654;
            menu.Name = Encoding.UTF8.GetBytes(MenuName);
            string txt = Encoding.UTF8.GetString(menuScript).Replace("\r\n", "\n");
            menu.Data = ZlibCompress(Encoding.UTF8.GetBytes(txt));
            int pos = scripts.Count > 0 ? scripts.Count - 1 : 0;
            scripts.Insert(pos, menu);
            entries[si].Data = DumpScripts(scripts);
            entries[si].FileKey = 0x5A5A1234;
            byte[] outArc = WriteArchive(entries, seed);
            string tmp = arc + ".kgtmp";
            File.WriteAllBytes(tmp, outArc);
            File.Delete(arc);
            File.Move(tmp, arc);
            RemoveLoose(gameDir);
            return "Installed. Scripts: " + scripts.Count;
        }

        public static string Uninstall(string gameDir)
        {
            string arc = Path.Combine(gameDir, "Game.rgss3a");
            string bak = arc + ".kgbak";
            RemoveLoose(gameDir);
            string msg;
            if (File.Exists(bak))
            {
                if (File.Exists(arc)) File.Delete(arc);
                File.Move(bak, arc);
                msg = "Original Game.rgss3a restored.";
            }
            else
            {
                msg = "No backup found.";
            }
            if (File.Exists(arc) && StripMenu(arc))
                msg += " KG menu script removed from Game.rgss3a.";
            else if (!File.Exists(bak) && msg == "No backup found.")
                msg = "Nothing to restore.";
            return msg;
        }

        static bool StripMenu(string arc)
        {
            uint seed;
            List<ArcEntry> entries = ReadArchive(arc, out seed);
            int si = -1;
            for (int i = 0; i < entries.Count; i++)
            {
                if (string.Equals(NameOf(entries[i]), ScriptsPath, StringComparison.OrdinalIgnoreCase)) { si = i; break; }
            }
            if (si < 0) return false;
            List<ScriptEntry> scripts = LoadScripts(entries[si].Data);
            int n = scripts.RemoveAll(delegate (ScriptEntry e) { return Encoding.UTF8.GetString(e.Name) == MenuName; });
            if (n == 0) return false;
            entries[si].Data = DumpScripts(scripts);
            entries[si].FileKey = 0x5A5A1234;
            byte[] outArc = WriteArchive(entries, seed);
            string tmp = arc + ".kgtmp";
            File.WriteAllBytes(tmp, outArc);
            File.Delete(arc);
            File.Move(tmp, arc);
            return true;
        }

        public static bool IsInstalled(string gameDir)
        {
            return File.Exists(Path.Combine(gameDir, "Game.rgss3a.kgbak"));
        }

        static void RemoveLoose(string gameDir)
        {
            string loose = Path.Combine(Path.Combine(gameDir, "Data"), "Scripts.rvdata2");
            if (!File.Exists(loose)) return;
            byte[] b = File.ReadAllBytes(loose);
            byte[] marker = Encoding.UTF8.GetBytes(MenuName);
            if (IndexOf(b, marker) >= 0)
            {
                File.Delete(loose);
                string d = Path.GetDirectoryName(loose);
                if (Directory.GetFileSystemEntries(d).Length == 0) Directory.Delete(d);
                string b2 = loose + ".kgbak";
                if (File.Exists(b2)) File.Move(b2, loose);
            }
        }

        static int IndexOf(byte[] h, byte[] n)
        {
            for (int i = 0; i + n.Length <= h.Length; i++)
            {
                int j = 0;
                while (j < n.Length && h[i + j] == n[j]) j++;
                if (j == n.Length) return i;
            }
            return -1;
        }

        static string NameOf(ArcEntry e)
        {
            return Encoding.UTF8.GetString(e.Name).Replace('/', '\\');
        }

        static uint U32(byte[] d, int p)
        {
            return (uint)(d[p] | (d[p + 1] << 8) | (d[p + 2] << 16) | (d[p + 3] << 24));
        }

        static void PutU32(List<byte> o, uint v)
        {
            o.Add((byte)v); o.Add((byte)(v >> 8)); o.Add((byte)(v >> 16)); o.Add((byte)(v >> 24));
        }

        static List<ArcEntry> ReadArchive(string path, out uint seed)
        {
            byte[] d = File.ReadAllBytes(path);
            if (d.Length < 12 || d[0] != 'R' || d[1] != 'G' || d[2] != 'S' || d[3] != 'S' || d[4] != 'A' || d[5] != 'D' || d[7] != 3)
                throw new Exception("Game.rgss3a is not RGSS3 format");
            seed = U32(d, 8);
            uint key = unchecked(seed * 9 + 3);
            int p = 12;
            List<ArcEntry> list = new List<ArcEntry>();
            while (true)
            {
                uint off = U32(d, p) ^ key;
                if (off == 0) break;
                uint size = U32(d, p + 4) ^ key;
                uint fk = U32(d, p + 8) ^ key;
                uint nl = U32(d, p + 12) ^ key;
                p += 16;
                byte[] name = new byte[nl];
                for (int i = 0; i < nl; i++)
                    name[i] = (byte)(d[p + i] ^ (byte)(key >> (8 * (i % 4))));
                p += (int)nl;
                byte[] data = new byte[size];
                Array.Copy(d, (int)off, data, 0, (int)size);
                Crypt(data, fk);
                ArcEntry e = new ArcEntry();
                e.Name = name; e.FileKey = fk; e.Data = data;
                list.Add(e);
            }
            return list;
        }

        static void Crypt(byte[] data, uint k)
        {
            for (int i = 0; i < data.Length; i += 4)
            {
                for (int j = 0; j < 4 && i + j < data.Length; j++)
                    data[i + j] ^= (byte)(k >> (8 * j));
                k = unchecked(k * 7 + 3);
            }
        }

        static byte[] WriteArchive(List<ArcEntry> entries, uint seed)
        {
            uint key = unchecked(seed * 9 + 3);
            int hdr = 12;
            foreach (ArcEntry e in entries) hdr += 16 + e.Name.Length;
            hdr += 16;
            List<byte> o = new List<byte>();
            o.AddRange(new byte[] { (byte)'R', (byte)'G', (byte)'S', (byte)'S', (byte)'A', (byte)'D', 0, 3 });
            PutU32(o, seed);
            uint off = (uint)hdr;
            List<byte[]> bodies = new List<byte[]>();
            foreach (ArcEntry e in entries)
            {
                byte[] enc = (byte[])e.Data.Clone();
                Crypt(enc, e.FileKey);
                bodies.Add(enc);
                PutU32(o, off ^ key);
                PutU32(o, (uint)enc.Length ^ key);
                PutU32(o, e.FileKey ^ key);
                PutU32(o, (uint)e.Name.Length ^ key);
                for (int i = 0; i < e.Name.Length; i++)
                    o.Add((byte)(e.Name[i] ^ (byte)(key >> (8 * (i % 4)))));
                off += (uint)enc.Length;
            }
            PutU32(o, 0 ^ key); PutU32(o, 0); PutU32(o, 0); PutU32(o, 0);
            foreach (byte[] b in bodies) o.AddRange(b);
            return o.ToArray();
        }

        class Rd
        {
            public byte[] B;
            public int P;
            public List<string> Syms = new List<string>();
            public List<object> Objs = new List<object>();

            public int Byte() { return B[P++]; }

            public int Fix()
            {
                int c = (sbyte)B[P++];
                if (c == 0) return 0;
                if (c > 5) return c - 5;
                if (c < -5) return c + 5;
                if (c > 0)
                {
                    int v = 0;
                    for (int i = 0; i < c; i++) v |= B[P++] << (8 * i);
                    return v;
                }
                int n = -c;
                int r = -1;
                for (int i = 0; i < n; i++)
                {
                    r &= ~(0xFF << (8 * i));
                    r |= B[P++] << (8 * i);
                }
                return r;
            }

            public byte[] Raw()
            {
                int n = Fix();
                byte[] r = new byte[n];
                Array.Copy(B, P, r, 0, n);
                P += n;
                return r;
            }

            public string Sym()
            {
                int t = Byte();
                if (t == ':')
                {
                    string s = Encoding.UTF8.GetString(Raw());
                    Syms.Add(s);
                    return s;
                }
                if (t == ';') return Syms[Fix()];
                throw new Exception("bad symbol");
            }

            public object Val()
            {
                int t = Byte();
                switch (t)
                {
                    case '0': return null;
                    case 'T': return true;
                    case 'F': return false;
                    case 'i': return Fix();
                    case ':': P--; return Sym();
                    case ';': P--; return Sym();
                    case '"': { byte[] s = Raw(); Objs.Add(s); return s; }
                    case 'I':
                        {
                            object v = Val();
                            int n = Fix();
                            for (int i = 0; i < n; i++) { Sym(); Val(); }
                            return v;
                        }
                    case '[':
                        {
                            int n = Fix();
                            List<object> a = new List<object>();
                            Objs.Add(a);
                            for (int i = 0; i < n; i++) a.Add(Val());
                            return a;
                        }
                    case 'l':
                        {
                            int st = P;
                            P++;
                            int n = Fix();
                            P += n * 2;
                            byte[] raw = new byte[P - st];
                            Array.Copy(B, st, raw, 0, raw.Length);
                            BigRaw br = new BigRaw();
                            br.Raw = raw;
                            Objs.Add(br);
                            return br;
                        }
                    case '@': return Objs[Fix()];
                }
                throw new Exception("unsupported marshal type " + (char)t);
            }
        }

        static List<ScriptEntry> LoadScripts(byte[] b)
        {
            if (b.Length < 2 || b[0] != 4 || b[1] != 8) throw new Exception("Unexpected Scripts format");
            Rd r = new Rd();
            r.B = b; r.P = 2;
            List<object> arr = (List<object>)r.Val();
            List<ScriptEntry> res = new List<ScriptEntry>();
            foreach (object o in arr)
            {
                List<object> e = (List<object>)o;
                ScriptEntry s = new ScriptEntry();
                s.Id = e[0];
                s.Name = (byte[])e[1];
                s.Data = (byte[])e[2];
                res.Add(s);
            }
            return res;
        }

        static void WFix(List<byte> o, int n)
        {
            if (n == 0) { o.Add(0); return; }
            if (n > 0 && n < 123) { o.Add((byte)(n + 5)); return; }
            if (n < 0 && n > -124) { o.Add((byte)((n - 5) & 0xFF)); return; }
            List<byte> t = new List<byte>();
            int x = n;
            for (int i = 0; i < 4; i++)
            {
                t.Add((byte)(x & 0xFF));
                x >>= 8;
                if (x == 0 && n > 0) break;
                if (x == -1 && n < 0) break;
            }
            o.Add(n > 0 ? (byte)t.Count : (byte)((-t.Count) & 0xFF));
            o.AddRange(t);
        }

        static byte[] DumpScripts(List<ScriptEntry> list)
        {
            List<byte> o = new List<byte>();
            o.Add(4); o.Add(8); o.Add((byte)'[');
            WFix(o, list.Count);
            bool first = true;
            foreach (ScriptEntry s in list)
            {
                o.Add((byte)'['); WFix(o, 3);
                if (s.Id is int) { o.Add((byte)'i'); WFix(o, (int)s.Id); }
                else if (s.Id is byte[]) { byte[] ib = (byte[])s.Id; o.Add((byte)'"'); WFix(o, ib.Length); o.AddRange(ib); }
                else if (s.Id is BigRaw) { o.Add((byte)'l'); o.AddRange(((BigRaw)s.Id).Raw); }
                else if (s.Id == null) o.Add((byte)'0');
                else throw new Exception("Unsupported script id type");
                o.Add((byte)'I'); o.Add((byte)'"'); WFix(o, s.Name.Length); o.AddRange(s.Name); WFix(o, 1);
                if (first) { o.Add((byte)':'); o.Add(6); o.Add((byte)'E'); first = false; }
                else { o.Add((byte)';'); o.Add(0); }
                o.Add((byte)'T');
                o.Add((byte)'"'); WFix(o, s.Data.Length); o.AddRange(s.Data);
            }
            return o.ToArray();
        }

        static byte[] ZlibCompress(byte[] data)
        {
            MemoryStream ms = new MemoryStream();
            ms.WriteByte(0x78); ms.WriteByte(0xDA);
            using (DeflateStream ds = new DeflateStream(ms, CompressionMode.Compress, true))
            {
                ds.Write(data, 0, data.Length);
            }
            uint a = 1, b = 0;
            foreach (byte x in data) { a = (a + x) % 65521; b = (b + a) % 65521; }
            uint ad = (b << 16) | a;
            ms.WriteByte((byte)(ad >> 24)); ms.WriteByte((byte)(ad >> 16)); ms.WriteByte((byte)(ad >> 8)); ms.WriteByte((byte)ad);
            return ms.ToArray();
        }
    }
}
