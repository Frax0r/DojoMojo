using DojoMojo.Core.Time;

namespace DojoMojo.Core.Tests.Time;

[TestClass]
public sealed class TimeSourceTests
{
    [TestMethod]
    public void UtcNowComesFromTheSubstitutedSource()
    {
        var expected = new DateTimeOffset(2026, 8, 15, 18, 0, 0, TimeSpan.Zero);
        ITimeSource source = new FixedTimeSource(expected);

        Assert.AreEqual(expected, source.UtcNow);
        Assert.AreEqual(TimeSpan.Zero, source.UtcNow.Offset);
    }

    private sealed class FixedTimeSource(DateTimeOffset utcNow) : ITimeSource
    {
        public DateTimeOffset UtcNow { get; } = utcNow;
    }
}
