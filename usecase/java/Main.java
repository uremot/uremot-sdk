import com.uremot.ApiException;
import com.uremot.Uremot;
import com.uremot.model.*;
import java.util.List;
import java.util.Map;

public class Main {
  public static void main(String[] args) throws Exception {
    Uremot uremot = new Uremot().baseUrl(System.getenv("UREMOT_URL"));
    var agent = uremot.agents().hire(new HireAgent().name("Ada").instructions("You sort support tickets for Acme.")
        .connection("anthropic-prod").idempotencyKey("support-agent"));
    var message = uremot.messages().send(new SendMessage().agentId(agent.getId())
        .text("Sort ticket 4812: the export button does nothing.").idempotencyKey("ticket-4812")
        .resultSchema(Map.of("type", "object", "required", List.of("category"))));
    while (message.getAnswer().getState() == AnswerState.OPEN || message.getAnswer().getState() == AnswerState.WORKING) {
      Thread.sleep(1000);
      message = uremot.messages().get(message.getId());
    }
    System.out.println("java " + message.getAnswer().getState() + " " + message.getAnswer().getResult());
    System.out.println("java unknown state: " + uremot.agents().get(agent.getId()).getState());
    for (String id : new String[] {"missing", "limited"}) try { uremot.agents().get(id); }
    catch (ApiException e) { System.out.println("java error: " + e.getMessage()); }
    uremot.me().get();
    System.out.println("java models: " + uremot.models().list("anthropic-prod", null, null, null).getItems().size());
    var act = new Act().screen(new ActScreen().width(1280).height(800)).addActionsItem(new Action(new LeftClick().kind(LeftClick.KindEnum.LEFT_CLICK)));
    try { uremot.desks().act(agent.getId(), act); throw new IllegalStateException("act was answered"); }
    catch (ApiException e) { System.out.println("java act: lost"); }
    System.exit(0);
  }
}
