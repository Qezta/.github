_: {
  # Managed by Qezta/infra (terranix/qezta-actions-environments.nix):
  # production/METRICS_TOKEN comes from Qezta/secrets forge/github/metrics.age,
  # a Personal Access Token (classic) with scopes: public_repo, read:user,
  # read:org. Don't set it by hand. The
  # default ${{ secrets.GITHUB_TOKEN }} authenticates as github-actions[bot]
  # and is rejected by the GraphQL queries lowlighter/metrics raises
  # ("Bad credentials" 401). See: https://github.com/lowlighter/metrics#-using-the-github-action-on-githubcom
  flake.actions-nix.workflows.".github/workflows/metrics.yml" = {
    name = "Metrics";
    on = {
      schedule = [{cron = "0 * * * *";}]; # hourly
      workflow_dispatch = {};
    };
    jobs.metrics-job = {
      name = "Generates github-metrics.svg";
      environment.name = "production";
      permissions.contents = "write";
      steps = [
        {
          uses = "lowlighter/metrics@65836723097537a54cd8eb90f61839426b4266b6"; # v3.34
          "with" = {
            token = "\${{ secrets.METRICS_TOKEN }}";
            committer_token = "\${{ secrets.GITHUB_TOKEN }}";
            ## main's ruleset requires pull requests, so the bot commits the
            ## SVG to an unprotected branch instead. Embed it from
            ## raw.githubusercontent.com/Qezta/.github/metrics/github-metrics.svg
            committer_branch = "metrics";

            user = "Qezta";
            template = "classic";

            base = "header, activity, community, repositories, metadata";
            base_indepth = "no";

            config_octicon = "yes";
            config_timezone = "Asia/Kolkata";
            config_twemoji = "yes";

            ## Isocalendar
            ## Isocalendar reads a user's contribution calendar; for an org
            ## it renders "Unsupported context organization".
            plugin_isocalendar = "no";
            plugin_isocalendar_duration = "half-year";

            ## Languages
            plugin_languages = "yes";
            plugin_languages_analysis_timeout = 15;
            plugin_languages_analysis_timeout_repositories = 7.5;
            plugin_languages_categories = "markup, programming";
            plugin_languages_colors = "github";
            plugin_languages_limit = 20;
            plugin_languages_recent_categories = "markup, programming";
            plugin_languages_recent_days = 14;
            plugin_languages_recent_load = 300;
            plugin_languages_sections = "most-used";
            plugin_languages_threshold = "0%";
          };
        }
      ];
    };
  };
}
