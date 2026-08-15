using DojoMojo.Core.Identity;

namespace DojoMojo.Core.Tests.Identity;

[TestClass]
public sealed class EntityIdTests
{
    private sealed class TestTag
    {
    }

    [TestMethod]
    public void EqualValuesAreEqual()
    {
        var value = Guid.Parse("f36abf62-d10e-47a2-9ca4-fc4672652707");

        Assert.AreEqual(new EntityId<TestTag>(value), new EntityId<TestTag>(value));
    }

    [TestMethod]
    public void DifferentValuesAreNotEqual()
    {
        var first = new EntityId<TestTag>(Guid.Parse("f36abf62-d10e-47a2-9ca4-fc4672652707"));
        var second = new EntityId<TestTag>(Guid.Parse("9ad7b5fb-6972-49b9-84de-8c017165fbfd"));

        Assert.AreNotEqual(first, second);
    }

    [TestMethod]
    public void EmptyValueIsRepresentableAndDetectable()
    {
        var identity = new EntityId<TestTag>(Guid.Empty);

        Assert.IsTrue(identity.IsEmpty);
        Assert.AreEqual(default, identity);
    }

    [TestMethod]
    public void ToStringUsesCanonicalGuidFormat()
    {
        var identity = new EntityId<TestTag>(Guid.Parse("f36abf62-d10e-47a2-9ca4-fc4672652707"));

        Assert.AreEqual("f36abf62-d10e-47a2-9ca4-fc4672652707", identity.ToString());
    }
}
