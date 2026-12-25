import { Uremot, UremotError } from "../../typescript/src/uremot";
const uremot = new Uremot({ baseUrl: process.env.UREMOT_URL });
const agent = await uremot.agents.hire({ name: "Ada", instructions: "You sort support tickets for Acme.", connection: "anthropic-prod", idempotency_key: "support-agent" });
let message = await uremot.messages.send({
  agent_id: agent.id, text: "Sort ticket 4812: the export button does nothing.", idempotency_key: "ticket-4812",
  result_schema: { type: "object", required: ["category"] },
});
while (message.answer?.state === "open" || message.answer?.state === "working") {
  await new Promise((done) => setTimeout(done, 1000));
  message = await uremot.messages.get(message.id);
}
console.log("ts", message.answer?.state, JSON.stringify(message.answer?.result));
console.log("ts unknown state:", (await uremot.agents.get(agent.id)).state);
for (const id of ["missing", "limited"])
  try { await uremot.agents.get(id); } catch (e) { if (e instanceof UremotError) console.log("ts error:", e.reason?.code, e.message); }
await uremot.me.get();
console.log("ts models:", (await uremot.models.list("anthropic-prod")).items.length);
await uremot.desks.act(agent.id, { screen: { width: 1280, height: 800 }, actions: [{ kind: "left_click" }] }).then(() => { throw new Error("act was answered"); }, () => console.log("ts act: lost"));
