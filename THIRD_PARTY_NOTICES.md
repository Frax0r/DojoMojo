# Third-Party Notices

This file records tools and packages pinned by the repository foundation. It is
an inventory, not a replacement for the upstream licence texts.

| Component | Pinned version | Licence | Source and purpose |
| --- | --- | --- | --- |
| Godot Engine .NET editor | 4.7.1 stable | MIT | [Godot source](https://github.com/godotengine/godot), used for engine project generation and headless validation |
| Godot Windows .NET archive | 4.7.1 stable x86_64 | MIT | [Official release archive](https://github.com/godotengine/godot-builds/releases/tag/4.7.1-stable), optionally downloaded to ignored `.tools/**` |
| .NET SDK | 10.0.400 | MIT and bundled third-party notices | [.NET SDK source](https://github.com/dotnet/sdk), used to build and test C# projects |
| Godot.NET.Sdk | 4.7.1 | MIT | Supplied by Godot for C# project integration; introduced in Phase 2 |
| MSTest.Sdk / TestFX | 4.1.0 | MIT | [Microsoft TestFX](https://github.com/microsoft/testfx), introduced in Phase 2 for headless tests |

No third-party executable, archive, NuGet package, or generated output is
committed by Phase 1.
