# Generate Go, gRPC, and gRPC-Gateway code from a chosen .proto file.
# Example: make proto proto/todo/v1/todo.proto

PROTO_FILES := $(filter %.proto,$(MAKECMDGOALS))

.PHONY: proto $(PROTO_FILES)

proto: $(PROTO_FILES)
	@if [ -z "$(PROTO_FILES)" ]; then \
		echo "Usage: make proto proto/path/to/file.proto"; \
		exit 1; \
	fi

$(PROTO_FILES):
	@mkdir -p gen/go
	protoc \
	  --proto_path=proto \
	  --proto_path=third_party/googleapis \
	  --go_out=paths=source_relative:gen/go \
	  --go-grpc_out=paths=source_relative:gen/go \
	  --grpc-gateway_out=paths=source_relative:gen/go \
	  $@
