Undo and Redo follow a completed branch switch even if a checkout hook reports an error. GitCraft skips older checkout history entries that lack the commit IDs needed to replay them safely.
