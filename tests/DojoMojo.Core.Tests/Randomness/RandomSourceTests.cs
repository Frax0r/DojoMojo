using DojoMojo.Core.Randomness;

namespace DojoMojo.Core.Tests.Randomness;

[TestClass]
public sealed class RandomSourceTests
{
    [TestMethod]
    public void SameSeedProducesTheSameSequenceWithinTheProcess()
    {
        IRandomSource first = new SeededRandomSource(1789);
        IRandomSource second = new SeededRandomSource(1789);

        var firstSequence = Enumerable.Range(0, 8).Select(_ => first.NextInt(10, 100)).ToArray();
        var secondSequence = Enumerable.Range(0, 8).Select(_ => second.NextInt(10, 100)).ToArray();

        CollectionAssert.AreEqual(firstSequence, secondSequence);
    }

    [TestMethod]
    public void RequestedRangeIsForwardedToTheSubstitute()
    {
        var source = new SeededRandomSource(1789);

        var value = source.NextInt(7, 13);

        Assert.AreEqual(7, source.LastMinimumInclusive);
        Assert.AreEqual(13, source.LastMaximumExclusive);
        Assert.IsTrue(value is >= 7 and < 13);
    }

    [TestMethod]
    public void EmptyRangeIsRejectedByTheSubstitute()
    {
        var source = new SeededRandomSource(1789);

        Assert.ThrowsExactly<ArgumentOutOfRangeException>(() => source.NextInt(7, 7));
    }

    private sealed class SeededRandomSource(int seed) : IRandomSource
    {
        private readonly Random random = new(seed);

        public int LastMinimumInclusive { get; private set; }

        public int LastMaximumExclusive { get; private set; }

        public int NextInt(int minimumInclusive, int maximumExclusive)
        {
            if (minimumInclusive >= maximumExclusive)
            {
                throw new ArgumentOutOfRangeException(
                    nameof(maximumExclusive),
                    "The maximum must be greater than the minimum.");
            }

            LastMinimumInclusive = minimumInclusive;
            LastMaximumExclusive = maximumExclusive;

            return random.Next(minimumInclusive, maximumExclusive);
        }
    }
}
