namespace DojoMojo.Core.Randomness;

/// <summary>
/// Supplies substitutable integer randomness without selecting a production algorithm.
/// </summary>
public interface IRandomSource
{
    /// <summary>
    /// Returns an integer from the non-empty range beginning at
    /// <paramref name="minimumInclusive"/> and ending before
    /// <paramref name="maximumExclusive"/>.
    /// </summary>
    /// <exception cref="ArgumentOutOfRangeException">
    /// <paramref name="minimumInclusive"/> is greater than or equal to
    /// <paramref name="maximumExclusive"/>.
    /// </exception>
    int NextInt(int minimumInclusive, int maximumExclusive);
}
