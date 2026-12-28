namespace CareLanka.Api.Common.Auth;

public sealed class DemoAccountOptions
{
    public const string SectionName = "DemoAccounts";

    public List<string> Emails { get; set; } = [];

    public bool Includes(string email) => Emails.Contains(email, StringComparer.OrdinalIgnoreCase);
}
