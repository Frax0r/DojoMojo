namespace DojoMojo.Core.Persistence;

/// <summary>
/// Keeps a schema version with an opaque payload independently of serialization.
/// </summary>
public sealed class SaveEnvelope<TPayload>
{
    /// <param name="version">
    /// A schema-owned integer retained exactly; this envelope does not interpret
    /// or validate its range.
    /// </param>
    /// <param name="payload">The opaque payload retained by the envelope.</param>
    public SaveEnvelope(int version, TPayload payload)
    {
        Version = version;
        Payload = payload;
    }

    public int Version { get; }

    public TPayload Payload { get; }
}
