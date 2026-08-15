using System.Reflection;
using DojoMojo.Core.Identity;

namespace DojoMojo.Core.Tests.Architecture;

[TestClass]
public sealed class CoreDependencyTests
{
    [TestMethod]
    public void CompiledCoreReferencesNoGodotAssembly()
    {
        var godotReferences = FindGodotReferences(typeof(EntityId<>).Assembly.GetReferencedAssemblies());

        Assert.AreEqual(0, godotReferences.Length);
    }

    [TestMethod]
    public void GodotReferencePredicateDetectsASyntheticDependency()
    {
        var references = new[]
        {
            new AssemblyName("System.Runtime"),
            new AssemblyName("GodotSharp"),
        };

        CollectionAssert.AreEqual(new[] { "GodotSharp" }, FindGodotReferences(references));
    }

    private static string[] FindGodotReferences(IEnumerable<AssemblyName> references) => references
        .Where(reference => reference.Name?.StartsWith("Godot", StringComparison.Ordinal) == true)
        .Select(reference => reference.Name!)
        .ToArray();
}
