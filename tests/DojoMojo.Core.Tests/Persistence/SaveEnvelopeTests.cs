using DojoMojo.Core.Persistence;

namespace DojoMojo.Core.Tests.Persistence;

[TestClass]
public sealed class SaveEnvelopeTests
{
    [TestMethod]
    public void RetainsVersionAndOpaquePayload()
    {
        var payload = new object();
        var envelope = new SaveEnvelope<object>(3, payload);

        Assert.AreEqual(3, envelope.Version);
        Assert.AreSame(payload, envelope.Payload);
    }

    [TestMethod]
    public void PublicPropertiesHaveNoSetters()
    {
        var writableProperties = typeof(SaveEnvelope<object>)
            .GetProperties()
            .Where(property => property.SetMethod is not null)
            .Select(property => property.Name)
            .ToArray();

        Assert.AreEqual(0, writableProperties.Length);
    }
}
