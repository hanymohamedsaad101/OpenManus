"""Run OpenManus once, non-interactively, from prompt.txt and save the answer to answer.md."""
import asyncio
import pathlib
import sys

from app.agent.manus import Manus


async def main() -> int:
    prompt = pathlib.Path("prompt.txt").read_text(encoding="utf-8").strip()
    if not prompt:
        pathlib.Path("answer.md").write_text("(empty prompt.txt)", encoding="utf-8")
        return 0
    agent = await Manus.create()
    result = await agent.run(prompt)
    text = (result or "").strip()
    if not text:
        for msg in reversed(getattr(agent, "messages", []) or []):
            if getattr(msg, "role", "") == "assistant" and (msg.content or "").strip():
                text = msg.content.strip()
                break
    pathlib.Path("answer.md").write_text(text or "(no answer produced)", encoding="utf-8")
    return 0


if __name__ == "__main__":
    sys.exit(asyncio.run(main()))
