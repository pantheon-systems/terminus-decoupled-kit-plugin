#!/usr/bin/env bats

#
# confirm-install.bats
#
# Ensure that Terminus and the plugin have been installed correctly
#

@test "confirm terminus version" {
  terminus --version
}

@test "decoupled-kit:create command is registered" {
  run terminus list decoupled-kit
  [[ $output == *"decoupled-kit:create"* ]]
  [ "$status" -eq 0 ]
}

@test "get help on decoupled-kit:create command" {
  run terminus help decoupled-kit:create
  [[ $output == *"Creates a new Decoupled Kit project"* ]]
  [[ $output == *"--cms"* ]]
  [ "$status" -eq 0 ]
}