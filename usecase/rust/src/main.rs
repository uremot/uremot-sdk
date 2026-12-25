use serde_json::json;
use uremot::{models::{left_click, Act, ActScreen, Action, AnswerState, HireAgent, LeftClick, SendMessage}, Uremot};

#[tokio::main]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let uremot = Uremot::with_base_url(std::env::var("UREMOT_API_KEY")?, std::env::var("UREMOT_URL")?);
    let agent = uremot.agents().hire(HireAgent::new("Ada".into(), "You sort support tickets for Acme.".into(), "anthropic-prod".into(), "support-agent".into())).await?;
    let mut message = uremot.messages().send(SendMessage {
        result_schema: serde_json::from_value(json!({"type": "object", "required": ["category"]}))?,
        ..SendMessage::new(agent.id.clone(), "Sort ticket 4812: the export button does nothing.".into(), "ticket-4812".into())
    }).await?;
    while matches!(message.answer.as_ref().map(|answer| answer.state), Some(AnswerState::Open | AnswerState::Working)) {
        tokio::time::sleep(std::time::Duration::from_secs(1)).await;
        message = uremot.messages().get(&message.id).await?;
    }
    let answer = message.answer.unwrap();
    println!("rust {} {:?}", answer.state, answer.result);
    println!("rust unknown state: {}", uremot.agents().get(&agent.id).await?.state);
    for id in ["missing", "limited"] {
        println!("rust error: {}", uremot.agents().get(id).await.unwrap_err());
    }
    uremot.me().get().await?;
    println!("rust models: {}", uremot.models().list("anthropic-prod", None, None, None).await?.items.len());
    let click = Action::LeftClick(Box::new(LeftClick::new(left_click::Kind::LeftClick)));
    uremot.desks().act(&agent.id, Act::new(ActScreen::new(1280, 800), vec![click])).await.expect_err("act was answered");
    println!("rust act: lost");
    Ok(())
}
