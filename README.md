# xmake-repo

xmake package recipes for neverforward's projects.

Use it by registering the repository before requiring the package:

```lua
add_repositories("neverforward-repo https://github.com/neverforward/xmake-repo.git")
add_requires("bedrockuilib 26.60.1", {configs = {target_type = "client"}})
```

| Package | What it is |
| --- | --- |
| `bedrockuilib` | BedrockUILib, the client UI library (`neverforward/BedrockUILib`) |
