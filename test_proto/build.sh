(cd src/protoc && cjpm build -V --output protoc-gen-cj && cjpm install --name protoc-gen-cj --skip-build)

if [ $? -ne 0 ]; then
    exit 1
fi

protoc --plugin=target/release/bin/protoc-gen-cj -Itest_proto --cj_out=test_proto test_proto/*.proto

if [ $? -ne 0 ]; then
    exit 2
fi

(cd test_proto && cjpm build)
