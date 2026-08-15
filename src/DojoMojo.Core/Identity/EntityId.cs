namespace DojoMojo.Core.Identity;

/// <summary>
/// Provides value semantics and compile-time separation for an entity identity.
/// </summary>
/// <typeparam name="TTag">The identity category marker.</typeparam>
public readonly record struct EntityId<TTag>
{
    public EntityId(Guid value)
    {
        Value = value;
    }

    public Guid Value { get; }

    /// <summary>
    /// Gets whether this identity contains the deliberately representable empty value.
    /// </summary>
    public bool IsEmpty => Value == Guid.Empty;

    public override string ToString() => Value.ToString("D");
}
