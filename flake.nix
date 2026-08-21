{
  description = "Pure transactional planning and uncertain-outcome reconciliation";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/20535e48e12c86043b577b8518234ff5dbb26957";
    flake-utils.url = "github:numtide/flake-utils/11707dc2f618dd54ca8739b309ec4fc024de578b";
    rust-overlay = {
      url = "github:oxalica/rust-overlay/3c38e1e1ba9c8d7030f7b5a801398ea7d8a6fdc0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    crane.url = "github:ipetkov/crane/b556d7bbae5ff86e378451511873dfd07e4504cd";
    octet = {
      url = "github:OnixResearch/octet?rev=731571fbfffd0b7db11ac0cc9d3939105ddc71e2";
      inputs.crane.follows = "crane";
    };
    cairn.url = "github:OnixResearch/cairn?rev=b6759012db4dab0158936e995b7bad39ac10465b";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
      rust-overlay,
      crane,
      octet,
      cairn,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
          overlays = [ (import rust-overlay) ];
        };
        rustToolchain = pkgs.rust-bin.fromRustupToolchainFile ./rust-toolchain.toml;
        craneLib = (crane.mkLib pkgs).overrideToolchain rustToolchain;
        source = pkgs.lib.cleanSourceWith {
          src = self;
          filter = path: type: craneLib.filterCargoSources path type;
        };
        commonArgs = {
          pname = "transactional-reconciliation-core";
          version = "0.1.0";
          src = source;
          strictDeps = true;
        };
        cargoArtifacts = craneLib.buildDepsOnly commonArgs;
        octetLintNames = [
          "unknown_lints"
          "compound_assertion"
          "function_length"
          "acronym_style"
          "numeric_units"
          "magic_number"
          "excessive_file_length"
          "module_file_count"
          "underscore_in_module_filename"
          "non_trait_imports"
          "renamed_imports"
          "path_segment_repetition"
          "unbounded_loop"
          "compound_condition"
          "verified_purity"
          "unjustified_allow"
          "nested_conditionals"
          "assertion_density"
          "multi_lock_ordering"
          "ignored_join_handle"
          "explicit_defaults"
          "unbounded_channel"
          "unbounded_collection_growth"
          "sentinel_fallback"
          "usize_in_public_api"
          "borrowed_argument_types"
          "deref_polymorphism"
          "clone_then_borrow"
          "allocation_in_loop"
          "too_many_parameters"
          "fat_trait"
          "concrete_construction_in_core"
          "type_accumulation"
          "negated_predicate"
          "bool_naming"
          "ignored_result"
          "drop_must_use"
          "fallible_int_fallback"
          "unchecked_narrowing"
          "unchecked_division"
          "contradictory_time"
          "ambient_clock"
          "ambient_env"
          "ambient_random"
          "global_state_in_core"
          "impure_call_in_core"
          "interior_mutability_in_core"
          "logging_in_core"
          "missing_const_fn"
          "mutating_input_in_pure"
          "nondeterministic_output"
          "pure_attr_contract"
          "zero_alloc_attr_contract"
          "resource_return_from_core"
          "spawn_in_core"
          "catch_all_on_enum"
          "foreign_enum_catch_all"
          "fragile_exhaustive_enum_match"
          "state_machine_exhaustiveness"
          "platform_dependent_cast"
          "float_for_currency"
          "ambiguous_params"
          "primitive_domain_alias"
          "raw_domain_value"
          "newtype_invariant_bypass"
          "raw_arithmetic_overflow"
          "no_unwrap"
          "no_panic"
          "public_unsafe_api"
          "defaulting_trait_method"
          "no_todo"
          "unjustified_no_todo_allow"
          "no_recursion"
        ];
        octetFlags = builtins.concatStringsSep " " (map (lint: "-D ${lint}") octetLintNames);
        octetRunner = pkgs.writeShellApplication {
          name = "octet-deny-all";
          runtimeInputs = [ octet.packages.${system}.cargo-octet ];
          text = ''
            export DYLINT_RUSTFLAGS=${pkgs.lib.escapeShellArg octetFlags}
            exec cargo-octet check "$@"
          '';
        };
        octetCheck =
          (octet.lib.mkConsumerCheck {
            inherit system;
            src = self;
            cargoLock = ./Cargo.lock;
          }).overrideAttrs
            (_old: {
              DYLINT_RUSTFLAGS = octetFlags;
            });
        cairnValidate = pkgs.runCommand "transactional-reconciliation-core-cairn-validate" {
          nativeBuildInputs = [ cairn.packages.${system}.default ];
        } ''
          cp -r ${self} source
          chmod -R u+w source
          cd source
          cairn validate --root . > ../validation.json
          cd ..
          mkdir -p "$out"
          cp validation.json "$out/"
        '';
      in
      {
        packages = {
          default = craneLib.buildPackage (
            commonArgs
            // {
              inherit cargoArtifacts;
              cargoExtraArgs = "-p transactional-reconciliation-core";
              cargoTestExtraArgs = "--workspace --all-targets --all-features";
            }
          );
          octet-deny-all = octetRunner;
        };

        checks = {
          cargo-test = craneLib.cargoTest (
            commonArgs
            // {
              inherit cargoArtifacts;
              cargoTestExtraArgs = "--workspace --all-targets --all-features";
            }
          );
          cargo-clippy = craneLib.cargoClippy (
            commonArgs
            // {
              inherit cargoArtifacts;
              cargoClippyExtraArgs = "--workspace --all-targets --all-features -- -D warnings";
            }
          );
          cargo-format = craneLib.cargoFmt {
            pname = "transactional-reconciliation-core-format";
            src = source;
          };
          core-no-std-wasm = craneLib.cargoBuild (
            commonArgs
            // {
              inherit cargoArtifacts;
              cargoExtraArgs = "-p transactional-reconciliation-core --target wasm32-unknown-unknown";
            }
          );
          octet-deny-all = octetCheck;
          cairn-validate = cairnValidate;
        };

        devShells.default = pkgs.mkShell {
          packages = [
            octetRunner
            pkgs.nixfmt
            pkgs.pre-commit
            rustToolchain
          ];
        };

        formatter = pkgs.nixfmt;
      }
    );
}
