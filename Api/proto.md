**dart命令**

> grpc
` protoc -I . --dart_out=grpc:rpc signal.proto`

> proto
`protoc --dart_out=./dart  *.proto `

**go命令**

> grpc
` protoc --proto_path=.  --go_out=.  --go_opt=paths=source_relative --go-grpc_out=. --go-grpc_opt=paths=source_relative signal.proto `

> proto
`protoc --go_out=. *.proto `