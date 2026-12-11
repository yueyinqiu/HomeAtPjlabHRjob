{ ... }: {
  programs.pi-coding-agent = {
    enable = true;

    settings = {
      defaultProvider = "intern-ai";
      defaultModel = "deepseek-v4.1-flash-1017";
      defaultThinkingLevel = "low";

      retry = {
        maxRetries = 30;
      };
    };

    models = {
      providers = {
        "intern-ai" = {
          baseUrl = "https://discovery-api.intern-ai.org.cn/v1";
          api = "openai-completions";
          compat = {
            supportsDeveloperRole = false;
          };
          models = [
            {
              id = "deepseek-v4.1-flash-1017";
              name = "deepseek-v4.1-flash-1017";
              contextWindow = 900000;
              maxTokens = 384000;
              reasoning = true;
              input = [
                "text"
                "image"
              ];
            }
            {
              id = "Atria-Dawn";
              name = "Atria-Dawn";
              contextWindow = 500000;
              maxTokens = 65536;
              reasoning = true;
              input = [ "text" ];
            }
          ];
        };
      };
    };
  };
}
