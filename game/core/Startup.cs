using Godot;

public partial class Startup : Node2D
{
    public override void _Ready()
    {
        GD.Print($"Tiamat's Descent | Phase 0 | .NET {System.Environment.Version} | {GetViewportRect().Size}");
    }
}
