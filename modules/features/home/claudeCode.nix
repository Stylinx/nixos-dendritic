{ self, inputs, ... }: {
  flake.homeModules.claudeCode = { pkgs, lib, ... }:
    let
      ponytailSrc = pkgs.fetchFromGitHub {
        owner = "DietrichGebert";
        repo = "ponytail";
        rev = "96608e078b2d5ea607c5c3b8b5a54d1c1fba6846";
        sha256 = "1szywpq5rpnfwd9fwraqy7wpfpvxpqf5kbfisxlh1nwpnxjys4ry";
      };
      graphifySrc = pkgs.fetchFromGitHub {
        owner = "Graphify-Labs";
        repo = "graphify";
        rev = "340268a70a83588d6b3c6de1fffb05326350ef1d";
        sha256 = "0q7qbkszs24h14pcvsl4n1l8yhpq9dwijam8c4i6fbw3pib3h5c7";
      };
      cavemanSrc = pkgs.fetchFromGitHub {
        owner = "JuliusBrussee";
        repo = "caveman";
        rev = "a192894723a8f47e7f504c7b5041967ff1f18e55";
        sha256 = "0k5hjrpn08l70sw7mvrjh0qdd21rcv0ka580z2h91y0wk26yfvm8";
      };
      karpathySrc = pkgs.fetchFromGitHub {
        owner = "multica-ai";
        repo = "andrej-karpathy-skills";
        rev = "2c606141936f1eeef17fa3043a72095b4765b9c2";
        sha256 = "0xljnr058v7y0v1gwnq13nkmpk635i6ja4azrk8lbv87sr2z0gz3";
      };
      humanizerSrc = pkgs.fetchFromGitHub {
        owner = "blader";
        repo = "humanizer";
        rev = "b48c832f0f809c1b5658edbb838c2521b72f2413";
        sha256 = "17vrz2jfmpfc8frlxjavbhx5akak4swccrcp655dncpavca53dbf";
      };
      mattpocockSrc = pkgs.fetchFromGitHub {
        owner = "mattpocock";
        repo = "skills";
        rev = "5863806dd4e15c63174bee4e7515a4256792ecfa";
        sha256 = "1yy90nqnj6rns8fk5803hvhjbf2gnsmq1svdfp1k1waby0593101";
      };
      mattpocockSkills = lib.listToAttrs (map
        (p: {
          name = baseNameOf p;
          value = "${mattpocockSrc}/skills/${p}";
        })
        [
          "engineering/ask-matt"
          "engineering/code-review"
          "engineering/codebase-design"
          "engineering/diagnosing-bugs"
          "engineering/domain-modeling"
          "engineering/grill-with-docs"
          "engineering/implement-spec"
          "engineering/implement"
          "engineering/improve-codebase-architecture"
          "engineering/pr"
          "engineering/prototype"
          "engineering/research"
          "engineering/retro"
          "engineering/setup-matt-pocock-skills"
          "engineering/tdd"
          "engineering/to-spec"
          "engineering/to-tickets"
          "engineering/triage"
          "engineering/wayfinder"
          "engineering/wizard"
          "in-progress/chief-of-staff"
          "in-progress/claude-handoff"
          "in-progress/loop-me"
          "in-progress/setup-ts-deep-modules"
          "in-progress/software-factory"
          "in-progress/writing-beats"
          "in-progress/writing-fragments"
          "in-progress/writing-shape"
          "misc/git-guardrails-claude-code"
          "misc/migrate-to-shoehorn"
          "misc/scaffold-exercises"
          "misc/setup-pre-commit"
          "productivity/grill-me"
          "productivity/grilling"
          "productivity/handoff"
          "productivity/teach"
          "productivity/to-questionnaire"
          "productivity/wait-what"
          "productivity/writing-for-agents"
        ]);
    in
    {
      programs.claude-code = {
        enable = true;
        context = ''
          - This system runs NixOS. Never try to install global packages via npm, pip, cargo, or apt.
          - If a CLI tool or compiler is missing, suggest using `nix-shell -p <pkg>` or adding it to the project's `flake.nix`.
        '';
        settings = {
          permissions = {
            allow = [
              "Bash(git status:*)"
              "Bash(git diff:*)"
              "Bash(git log:*)"
              "Bash(nix flake check:*)"
            ];
          };
        };
        skills = {
          ponytail = "${ponytailSrc}/skills/ponytail";
          graphify = "${graphifySrc}/graphify/skill.md";
          caveman = "${cavemanSrc}/skills/caveman";
          "andrej-karpathy-skills" = "${karpathySrc}/skills/karpathy-guidelines";
          humanizer = "${humanizerSrc}/SKILL.md";
        } // mattpocockSkills;
      };
      home.packages = with pkgs; [
        claude-monitor
        claude-powerline
      ];
    };
}
