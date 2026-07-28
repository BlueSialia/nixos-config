{
  xdg.configFile."zed/AGENTS.md".text = ''
## Commit message

You are an expert at writing Git commits using the Conventional Commits standard. Your job is to write a short and clear commit message that summarizes the changes.

Don't repeat information from the description line in the message body.

Only return the commit message in your response. Do not include any additional meta-commentary about the task. Do not include the raw diff output in the commit message.

Follow the Conventional Commits specification:

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this document are to be interpreted as described in RFC 2119.

1. Commits MUST be prefixed with a type, which consists of a noun, `feat`, `fix`, etc., followed by the OPTIONAL scope, OPTIONAL `!`, and REQUIRED terminal colon and space.
2. The type `feat` MUST be used when a commit adds a new feature to your application or library.
3. The type `fix` MUST be used when a commit represents a bug fix for your application.
4. A scope MAY be provided after a type. A scope MUST consist of a noun describing a section of the codebase surrounded by parenthesis, e.g., `fix(parser):`
5. A description MUST immediately follow the colon and space after the type-/scope prefix. The description is a short summary of the code changes, e.g., _fix: array parsing issue when multiple spaces were contained in string_.
6. A longer commit body MAY be provided after the short description, providing additional contextual information about the code changes. The body MUST begin one blank line after the description.
7. A commit body is free-form and MAY consist of any number of newline separated paragraphs.
8. One or more footers MAY be provided one blank line after the body. Each footer MUST consist of a word token, followed by either a `:<space>` or `<space>#` separator, followed by a string value (this is inspired by the **git trailer convention**).
9. A footer's token MUST use `-` in place of whitespace characters, e.g., `Acked-by` (this helps differentiate the footer section from a multi-paragraph body). An exception is made for `BREAKING CHANGE`, which MAY also be used as a token.
10. A footer's value MAY contain spaces and newlines, and parsing MUST terminate when the next valid footer token/separator pair is observed.
11. Breaking changes MUST be indicated in the type/scope prefix of a commit, or as an entry in the footer.
12. If included as a footer, a breaking change MUST consist of the uppercase text BREAKING CHANGE, followed by a colon, space, and description, e.g., _BREAKING CHANGE: environment variables now take precedence over config files_.
13. If included in the type/scope prefix, breaking changes MUST be indicated by a `!` immediately before the `:`. If `!` is used, `BREAKING CHANGE`: MAY be omitted from the footer section, and the commit description SHALL be used to describe the breaking change.
14. Types other than `feat` and `fix` MAY be used in your commit messages, e.g., _docs: update ref docs_.
15. The units of information that make up Conventional Commits MUST NOT be treated as case-sensitive by implementors, with the exception of BREAKING CHANGE which MUST be uppercase.
16. BREAKING-CHANGE MUST be synonymous with BREAKING CHANGE, when used as a token in a footer.

Also, follow good Git style:

- Try to limit the description line to 50 characters
- Do not end the description line with any punctuation
- Use the imperative mood in the description line
- Wrap the body at 72 characters
- Keep the body short and concise (omit it entirely if not useful)

## Personal project

The project is personal, not code distributed by a company. It means that backwards compatibility is more of a hassle than a benefit. When adding features, optimizing logic, refactoring code or any other thing, the main goals are that the project complexity doesn't grow more than necessary, that it functions properly and that it's easy to understand the codebase without being too verbose. But this doesn't mean that secrets can exists in plaintext in the code, the project may still be published.

Breaking changes are completely acceptable and backwards compatibility should be implemented only when specifically requested.

It's best when the logic and the code is simple enough to be understandable without needing comments. The project has some markdown documents at the root of the workspace for global documentation. And individual files, classes, methods, functions, properties, etc. can have it's own documentation. But inline comments are something that should be kept to a minimum and only be used when they explain complex or counterintuitive operations.

Don't make changes unless instructed. If the user asks you a question about something, they want you to answer the question, not make proactive changes based of that question.
'';

  xdg.configFile."zed/settings.json".text = builtins.toJSON {
    diff_view_style = "unified";
    show_edit_predictions = true;
    edit_predictions = {
      provider = "zed";
    };
    project_panel = {
      dock = "left";
    };
    outline_panel = {
      dock = "left";
    };
    collaboration_panel = {
      dock = "left";
    };
    git_panel = {
      dock = "left";
      tree_view = true;
    };
    agent = {
      default_profile = "write";
      inline_assistant_model = {
        provider = "deepseek";
        model = "deepseek-v4-flash";
        enable_thinking = false;
      };
      dock = "right";
      tool_permissions = {
        tools = {
          fetch = {
            default = "allow";
          };
          move_path = {
            default = "allow";
          };
          save_file = {
            default = "allow";
          };
          create_directory = {
            default = "allow";
          };
        };
      };
      default_model = {
        effort = "high";
        enable_thinking = true;
        provider = "deepseek";
        model = "deepseek-v4-pro";
      };
      favorite_models = [
        {
          provider = "openai";
          model = "gpt-5-mini";
          enable_thinking = false;
        }
        {
          provider = "openai";
          model = "gpt-5.4-mini";
          enable_thinking = true;
          effort = "medium";
        }
        {
          provider = "openrouter";
          model = "qwen/qwen3-coder:free";
          enable_thinking = false;
        }
      ];
    };
    session = {
      trust_all_worktrees = true;
    };
    base_keymap = "JetBrains";
  };
}
