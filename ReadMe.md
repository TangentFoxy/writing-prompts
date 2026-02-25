# writing-prompts
Just a widdl' script to randomly select writing prompts.

A similar project: https://codeberg.org/Freedom-to-Write/prompts

## Usage
- Add prompts: `./prompt-me.lua add "This is a writing prompt."`
- Bulk add prompts: `./prompt-me.lua add_list file_name` will add every non-empty line in `file_name` as a prompt.
- Remove duplicate prompts: `./prompt-me.lua deduplicate`
- Remove a prompt: `./prompt-me.lua remove <id>` (`<id>` must be a hexadecimal identifier that matches the prompt to be removed)
- Display random prompt: `./prompt-me.lua random` (this is also the default action, if the script is called without arguments)
