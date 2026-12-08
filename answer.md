# OpenManus run did not produce an answer (exit code 1)

```
    return await self._request(
           ^^^^^^^^^^^^^^^^^^^^
  File "/home/vscode/.local/lib/python3.12/site-packages/openai/_base_client.py", line 1547, in _request
    return await self._retry_request(
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/vscode/.local/lib/python3.12/site-packages/openai/_base_client.py", line 1594, in _retry_request
    return await self._request(
           ^^^^^^^^^^^^^^^^^^^^
  File "/home/vscode/.local/lib/python3.12/site-packages/openai/_base_client.py", line 1562, in _request
    raise self._make_status_error_from_response(err.response) from None
openai.BadRequestError: Error code: 400 - {'error': {'message': 'Model called python tool which was not enabled for this request', 'type': 'invalid_request_error', 'code': 'tool_use_failed', 'failed_generation': '{"name": "python", "arguments": {"code":"import requests, bs4, re, html, json, sys, textwrap, urllib.parse\\nurl = \'https://www.egyptianfoodbank.org\'  # guess domain\\ntry:\\n    r = requests.get(url, timeout=10, headers={\'User-Agent\':\'Mozilla/5.0\'})\\n    print(\'status\', r.status_code)\\n    print(\'len\', len(r.text))\\n    # find research lab mention\\n    if r.status_code==200:\\n        soup = bs4.BeautifulSoup(r.text, \'html.parser\')\\n        text = soup.get_text(separator=\'\\\\n\')\\n        # search for keywords\\n        pattern = re.compile(r\'مختبر|ابحاث|بحث\', re.I)\\n        matches = pattern.findall(text)\\n        print(\'keyword count\', len(matches))\\n        # find sections containing \'مختبر\'\\n        sections = []\\n        for tag in soup.find_all(string=pattern):\\n            parent = tag.parent\\n            sections.append(parent.get_text(separator=\' \', strip=True))\\n        print(\'sections found\', len(sections))\\n        for sec in sections[:5]:\\n            print(\'---\')\\n            print(sec[:200])\\nexcept Exception as e:\\n    print(\'error\', e)\\n"}}'}}

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/workspaces/OpenManus/run_prompt.py", line 27, in <module>
    sys.exit(asyncio.run(main()))
             ^^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.12/asyncio/runners.py", line 195, in run
    return runner.run(main)
           ^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.12/asyncio/runners.py", line 118, in run
    return self._loop.run_until_complete(task)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.12/asyncio/base_events.py", line 691, in run_until_complete
    return future.result()
           ^^^^^^^^^^^^^^^
  File "/workspaces/OpenManus/run_prompt.py", line 15, in main
    result = await agent.run(prompt)
             ^^^^^^^^^^^^^^^^^^^^^^^
  File "/workspaces/OpenManus/app/agent/toolcall.py", line 256, in run
    return await super().run(request)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/workspaces/OpenManus/app/agent/base.py", line 141, in run
    step_result = await self.step()
                  ^^^^^^^^^^^^^^^^^
  File "/workspaces/OpenManus/app/agent/react.py", line 35, in step
    should_act = await self.think()
                 ^^^^^^^^^^^^^^^^^^
  File "/workspaces/OpenManus/app/agent/manus.py", line 203, in think
    return await super().think()
           ^^^^^^^^^^^^^^^^^^^^^
  File "/workspaces/OpenManus/app/agent/toolcall.py", line 47, in think
    response = await self.llm.ask_tool(
               ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/vscode/.local/lib/python3.12/site-packages/tenacity/asyncio/__init__.py", line 189, in async_wrapped
    return await copy(fn, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/vscode/.local/lib/python3.12/site-packages/tenacity/asyncio/__init__.py", line 111, in __call__
    do = await self.iter(retry_state=retry_state)
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/vscode/.local/lib/python3.12/site-packages/tenacity/asyncio/__init__.py", line 153, in iter
    result = await action(retry_state)
             ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/vscode/.local/lib/python3.12/site-packages/tenacity/_utils.py", line 99, in inner
    return call(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/home/vscode/.local/lib/python3.12/site-packages/tenacity/__init__.py", line 419, in exc_check
    raise retry_exc from fut.exception()
tenacity.RetryError: RetryError[<Future at 0x7d289b514ad0 state=finished raised BadRequestError>]
```
