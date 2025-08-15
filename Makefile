PROTOC = protoc
PROTO_DIR = proto
GOOGLEAPIS = third_party/googleapis

all:
	$(PROTOC) \
		-I. \
		-I$(GOOGLEAPIS) \
		--go_out=paths=source_relative:. \
		--go-grpc_out=paths=source_relative:. \
		--grpc-gateway_out=paths=source_relative:. \
		$(PROTO_DIR)/action.proto
