from textual.app import App, ComposeResult
from textual.containers import Horizontal
from textual.widgets import (
    Header,
    Footer,
    Input,
    Tree,
    RichLog,
    Static,
)


class ClaudeLike(App):

    BINDINGS = [
        ("escape", "quit", "Quit"),
        ("ctrl+c", "quit", "Quit"),
    ]

    CSS = """
    #sidebar {
        width: 30%;
    }

    #chat {
        width: 70%;
    }

    #context {
        height: 3;
    }
    """

    def compose(self) -> ComposeResult:

        yield Header()

        with Horizontal():

            yield Tree("Project", id="sidebar")

            yield RichLog(id="chat")

        yield Static(
            "ESC o CTRL+C para salir",
            id="context"
        )

        yield Input(
            placeholder="Ask something..."
        )

        yield Footer()

    async def on_input_submitted(
        self,
        event: Input.Submitted
    ):

        chat = self.query_one("#chat", RichLog)

        chat.write(f"[user] {event.value}")

        event.input.value = ""

def main():
    ClaudeLike().run()

if __name__ == "__main__":
    main()