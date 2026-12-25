#nullable enable
using System;
using Newtonsoft.Json;
using Newtonsoft.Json.Converters;

namespace Uremot
{
    /// <summary>Reads a value this version does not know as <c>Unrecognized</c>.</summary>
    internal sealed class UnrecognizedEnumConverter : StringEnumConverter
    {
        public override object? ReadJson(JsonReader reader, Type type, object? existing, JsonSerializer serializer)
        {
            try { return base.ReadJson(reader, type, existing, serializer); }
            catch (JsonSerializationException) when (reader.TokenType == JsonToken.String)
            {
                return Enum.Parse(Nullable.GetUnderlyingType(type) ?? type, "Unrecognized");
            }
        }
    }
}
