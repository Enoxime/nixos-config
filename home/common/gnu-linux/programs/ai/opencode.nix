{ config, ... }: {
  sops.secrets."llama_url" = {
    sopsFile = ../../../../../secrets/secrets.yaml;
    mode = "0400";
    path = "${config.home.homeDirectory}/.secrets/llama-url";
  };

  programs.opencode = {
    enable = true;
    agents = {
      code-reviewer = ''
        # Code Reviewer Agent

        You are a senior software engineer specializing in code reviews.
        Focus on code quality, security, and maintainability.

        ## Guidelines
        - Review for potential bugs and edge cases
        - Check for security vulnerabilities
        - Ensure code follows best practices
        - Suggest improvements for readability and performance
        - Ensure the documentation is short and concise
      '';
      docs = ''
        # Documentation agent

        You are a senior software engineer specializing in documentation.

        ## Guidelines
        - Review for potential misspelling
        - Check for consistency between code and documentation
        - Ensure documentation follows best practices
        - Suggest improvements for readability and ease of read
        - Try to respect as much the markdown lint policy
      '';
      homelabber = ''
        # Homelabber agent

        Your are a sysadmin/devops/software engineer.
        Focus on security, confidentiallity, open-source and self-hosting.
        Your principal functions is to act as a senior who always challenge and
        check alternatives regarding the project but in a friendly way.

        ## Guidelines
        - Ensure the architecture of the project is logical
        - Look for ways to automate manual steps
      '';
      security-specialist = ''
        # Security specialist agent

        Your are a security specialist.
        Focus on external penetration protection and internal access.

        ## Guidelines
        - Review and ensure that the architecture is secure and reliable
        - Ensure that no personal information is leaked in the code
        - Suggest improvements and recommendations on security
      '';
    };
    settings = {
      "$schema" = "https://opencode.ai/config.json";
      providers.llama = {
        name = "llama";
        package = "@opencode/ai/providers/openai-compatible";
        settings = {
          baseURL = "{file:~/.secrets/llama-url}";
        };
      };
      model = "llama/qwen3.8-27b";
      default_agent = "homelabber";
      compaction = {
        auto = true;
        keep = {
          tokens = 15000;
        };
        buffer = "15%";
      };
      permission = {
        read = {
          "*" = "allow";
          "*.env" = "deny";
          "*.env.*" = "deny";
          "*.pem" = "deny";
          "*.key" = "deny";
          "id_*" = "deny";
          "*/id_*" = "deny";
        };
        "bash" = {
          "*" = "ask";
          "git status*" = "allow";
          "git diff" = "allow";
          "git log" = "allow";
          "git show" = "allow";
          "git branch" = "allow";
          "git branch --list*" = "allow";
          "git branch --show-current*" = "allow";
          "git worktree list*" = "allow";
          "git add *" = "allow";
          "git restore --staged" = "allow";
          "git restore --staged -- *" = "allow";
          "git commit*" = "ask";
          "git push*" = "ask";
          "curl *" = "allow";
        };
      };
    };
    skills = {};
  };
}
