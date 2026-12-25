using System.Text.Json;
using Uremot;
using Uremot.Client;
using Uremot.Model;

var uremot = new UremotClient(baseUrl: Environment.GetEnvironmentVariable("UREMOT_URL")!);
var agent = await uremot.Agents.HireAsync(new HireAgent(name: "Ada", instructions: "You sort support tickets for Acme.", connection: "anthropic-prod", idempotencyKey: "support-agent"));
var message = await uremot.Messages.SendAsync(new SendMessage(
    agentId: agent.Id, text: "Sort ticket 4812: the export button does nothing.", idempotencyKey: "ticket-4812",
    resultSchema: new Dictionary<string, object> { ["type"] = "object", ["required"] = new[] { "category" } }));
while (message.Answer!.State is AnswerState.Open or AnswerState.Working)
{
    await Task.Delay(1000);
    message = await uremot.Messages.GetAsync(message.Id);
}
Console.WriteLine($"cs {message.Answer.State} {message.Answer.Result}");
Console.WriteLine($"cs unknown state: {(await uremot.Agents.GetAsync(agent.Id)).State}");
foreach (var id in new[] { "missing", "limited" }) try { await uremot.Agents.GetAsync(id); }
catch (ApiException e) { Console.WriteLine($"cs error: {e.Message}"); }
await uremot.Me.GetAsync();
Console.WriteLine($"cs models: {(await uremot.Models.ListAsync("anthropic-prod")).Items.Count}");
var click = new Uremot.Model.Action(new LeftClick(LeftClick.KindEnum.LeftClick));
try { await uremot.Desks.ActAsync(agent.Id, new Act(new ActScreen(1280, 800), [click])); throw new InvalidOperationException("act was answered"); }
catch (HttpRequestException) { Console.WriteLine("cs act: lost"); }
