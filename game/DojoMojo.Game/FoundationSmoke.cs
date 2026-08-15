using Godot;

namespace DojoMojo.Game;

public partial class FoundationSmoke : Node
{
    public override void _Ready()
    {
        GD.Print("DOJO_FOUNDATION_SMOKE_OK");
        GetTree().Quit();
    }
}
