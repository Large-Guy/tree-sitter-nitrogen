package tree_sitter_nitrogen_test

import (
	"testing"

	tree_sitter "github.com/tree-sitter/go-tree-sitter"
	tree_sitter_nitrogen "github.com/tree-sitter/tree-sitter-nitrogen/bindings/go"
)

func TestCanLoadGrammar(t *testing.T) {
	language := tree_sitter.NewLanguage(tree_sitter_nitrogen.Language())
	if language == nil {
		t.Errorf("Error loading Nitrogen grammar")
	}
}
