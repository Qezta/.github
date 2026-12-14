## Reusable workflow any Qezta repository can call:
##   jobs.check.uses: Qezta/.github/.github/workflows/nix-check.yml@<commit SHA on main>
## Actions are pinned by commit SHA in infra-nixCfg's lib/gha-pins.nix.
{ghaPins, ...}: {
  flake.actions-nix.workflows.".github/workflows/nix-check.yml" = {
    name = "nix-check";
    on.workflow_call.inputs = {
      command = {
        description = "Command to run after Nix is installed.";
        type = "string";
        default = "nix flake check -L";
      };
      runs-on = {
        description = "Runner label.";
        type = "string";
        default = "ubuntu-latest";
      };
    };
    permissions.contents = "read";
    jobs.check = {
      runs-on = "\${{ inputs.runs-on }}";
      timeout-minutes = 60;
      steps = [
        {
          name = "Checkout";
          uses = ghaPins.checkout;
          "with".persist-credentials = false;
        }
        {
          name = "Install Nix";
          uses = ghaPins.nixQuickInstall;
        }
        {
          name = "Nix cache";
          uses = ghaPins.magicNixCache;
        }
        {
          name = "Run";
          ## Passed through the environment rather than interpolated into the
          ## script, so the input is never parsed as workflow syntax.
          env.CMD = "\${{ inputs.command }}";
          run = "bash -c \"$CMD\"";
        }
      ];
    };
  };
}
