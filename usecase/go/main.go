package main

import (
	"context"
	"errors"
	"fmt"
	"os"
	"time"

	uremot "github.com/uremot/uremot-sdk/go"
)

func main() {
	ctx := context.Background()
	c := uremot.New(os.Getenv("UREMOT_API_KEY"))
	c.GetConfig().Servers[0].URL = os.Getenv("UREMOT_URL")
	agent, _, err := c.AgentsAPI.AgentsHire(ctx).HireAgent(*uremot.NewHireAgent("Ada", "You sort support tickets for Acme.", "anthropic-prod", "support-agent")).Execute()
	check(err)
	send := uremot.NewSendMessage(agent.Id, "Sort ticket 4812: the export button does nothing.", "ticket-4812")
	send.ResultSchema = map[string]any{"type": "object", "required": []string{"category"}}
	message, _, err := c.MessagesAPI.MessagesSend(ctx).SendMessage(*send).Execute()
	check(err)
	answer := message.Answer.Get()
	for answer.State == uremot.ANSWERSTATE_OPEN || answer.State == uremot.ANSWERSTATE_WORKING {
		time.Sleep(time.Second)
		message, _, err = c.MessagesAPI.MessagesGet(ctx, message.Id).Execute()
		check(err)
		answer = message.Answer.Get()
	}
	fmt.Println("go", answer.State, answer.Result)
	agent, _, err = c.AgentsAPI.AgentsGet(ctx, agent.Id).Execute()
	check(err)
	fmt.Println("go unknown state:", agent.State)
	for _, id := range []string{"missing", "limited"} {
		_, _, err = c.AgentsAPI.AgentsGet(ctx, id).Execute()
		var e *uremot.GenericOpenAPIError
		fmt.Println("go error:", errors.As(err, &e), err)
	}
	_, _, err = c.MeAPI.MeGet(ctx).Execute()
	check(err)
	models, _, err := c.ModelsAPI.ModelsList(ctx).Connection("anthropic-prod").Execute()
	check(err)
	fmt.Println("go models:", len(models.Items))
	click := uremot.LeftClickAsAction(uremot.NewLeftClick("left_click"))
	_, _, err = c.DesksAPI.DesksAct(ctx, agent.Id).Act(*uremot.NewAct(*uremot.NewActScreen(1280, 800), []uremot.Action{click})).Execute()
	if err == nil {
		panic("act was answered")
	}
	fmt.Println("go act: lost")
}

func check(err error) {
	if err != nil {
		panic(err)
	}
}
