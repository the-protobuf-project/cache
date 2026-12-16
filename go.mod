// protoc-gen-cache: the cache.v1 vocabulary, its reader, and the generator that
// emits typed read-through decorators over protoc-gen-store's generated stores.
//
// The dependency set is deliberately small and is worth reading as a statement of
// what this plugin is allowed to know:
//
//	protokit              the neutral IR engine. Pinned, not floated: the whole
//	                      claim of golden.IRAgreement is that two plugins on one
//	                      engine version derive one set of names.
//	store                 two things, one module. plugin/entity is the *shared*
//	                      neutral reader — imported, never reimplemented, see
//	                      plugin/cachev1/reader.go for why a second implementation
//	                      would silently undo the guarantee. plugin/pb/storepbv1 is
//	                      the store.v1 stubs, read optionally to learn which
//	                      columns are unique.
//
//	                      plugin/entity used to be a module of its own and is not
//	                      any more; the store repository folded it into the root.
//	                      The import path did not change, so nothing here did
//	                      either beyond dropping the vestigial requirement. See
//	                      docs/boundary-findings.md, finding 5.
//
//	                      Depending on the root module for one boolean is heavier
//	                      than it should be; see finding 3.
//
// Notably absent: runtime-go/cache. This plugin *emits* code that imports the
// runtime; it does not link against it. Only examples/ does.
//
// Everything here resolves from the module proxy. That was not true until
// recently and is worth recording: store is now tagged as
// github.com/the-protobuf-project/store v1.5.1, under its own module path, so
// this repository no longer needs a workspace to build. See
// docs/boundary-findings.md, finding 5.
//
// Never require an old pseudo-version of github.com/the-protobuf-project/store/plugin/entity.
// It was a nested module once, and old commits of it are still resolvable, so
// one of them puts two modules in the graph that both contain plugin/entity and
// every build fails with `ambiguous import`. The package comes from the store
// root module now. Require store, never the nested path.
//
// The indirect plugin/entity v0.1.0 below is the exception, and it is store's
// doing: since v1.10.0 store requires that tombstone release, which has no
// packages, so every consumer is lifted past the old pseudo-versions.
//
module github.com/the-protobuf-project/cache

go 1.26.5

require (
	buf.build/gen/go/the-protobuf-project/cache/protocolbuffers/go v1.36.12-20261205105023-cef6d5e4af98.2
	github.com/the-protobuf-project/protokit v1.4.6
	github.com/the-protobuf-project/store v1.12.0
	google.golang.org/genproto/googleapis/api v0.0.0-20261110000943-09e21b237f2c
	google.golang.org/protobuf v1.36.12
	gopkg.in/yaml.v3 v3.0.1
)

require (
	buf.build/gen/go/the-protobuf-project/store/grpc/go v1.6.2-00000000000000-892be01e8d45.1 // indirect
	buf.build/gen/go/the-protobuf-project/store/protocolbuffers/go v1.36.12-00000000000000-892be01e8d45.2 // indirect
	github.com/agnivade/levenshtein v1.2.2 // indirect
	github.com/bufbuild/protocompile v0.14.1 // indirect
	github.com/kr/text v0.2.0 // indirect
	github.com/the-protobuf-project/store/plugin/entity v0.1.0 // indirect
	github.com/the-protobuf-project/telemetry/telemetry-go v1.4.0 // indirect
	github.com/vektah/gqlparser/v2 v2.5.64 // indirect
	golang.org/x/net v0.62.0 // indirect
	golang.org/x/sync v0.25.0 // indirect
	golang.org/x/sys v0.50.0 // indirect
	golang.org/x/text v0.44.0 // indirect
	google.golang.org/genproto/googleapis/rpc v0.0.0-20261110000943-09e21b237f2c // indirect
	google.golang.org/grpc v1.85.0 // indirect
	gopkg.in/check.v1 v1.0.0-20201130134442-10cb98267c6c // indirect
)
