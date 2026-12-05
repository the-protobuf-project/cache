// Package cachepbv1 is the cache.v1 option vocabulary at its GitHub import
// path. It forwards to the Buf SDK package, which owns the registration.
package cachepbv1

//go:generate go run ../../../internal/aliasgen -pkg cachepbv1 -out aliases.go buf.build/gen/go/the-protobuf-project/cache/protocolbuffers/go/cache/v1
