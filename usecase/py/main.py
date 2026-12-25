import os, time
from uremot.client import Uremot
from uremot import Act, Action, ApiException, HireAgent, LeftClick, SendMessage
uremot = Uremot(base_url=os.environ["UREMOT_URL"])
agent = uremot.agents.hire(HireAgent(name="Ada", instructions="You sort support tickets for Acme.", connection="anthropic-prod", idempotency_key="support-agent"))
message = uremot.messages.send(SendMessage(agent_id=agent.id, text="Sort ticket 4812: the export button does nothing.", idempotency_key="ticket-4812", result_schema={"type": "object", "required": ["category"]}))
while message.answer and message.answer.state in ("open", "working"):
    time.sleep(1)
    message = uremot.messages.get(message.id)
print("py", message.answer.state.value, message.answer.result)
print("py unknown state:", uremot.agents.get(agent.id).state)
for id in ("missing", "limited"):
    try: uremot.agents.get(id)
    except ApiException as e: print("py error:", e)
uremot.me.get()
print("py models:", len(uremot.models.list("anthropic-prod").items))
try: uremot.desks.act(agent.id, Act(screen={"width": 1280, "height": 800}, actions=[Action(LeftClick(kind="left_click"))]))
except Exception as e: print("py act: lost", type(e).__name__)
else: raise SystemExit("act was answered")
