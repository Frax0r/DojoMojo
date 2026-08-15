namespace DojoMojo.Core.Time;

/// <summary>
/// Supplies UTC wall-clock time at an application boundary, not in-game time.
/// </summary>
public interface ITimeSource
{
    /// <summary>
    /// Gets wall-clock time with an offset of <see cref="TimeSpan.Zero"/>.
    /// </summary>
    DateTimeOffset UtcNow { get; }
}
