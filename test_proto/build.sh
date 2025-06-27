(cd src/protoc && cjpm build -i --output protoc-gen-cj && cjpm install --name protoc-gen-cj --skip-build)

if [ $? -ne 0 ]; then
    exit 1
fi

protoc --plugin=target/release/bin/protoc-gen-cj -Itest_proto --cj_out=test_proto test_proto/*.proto test_proto/*/*.proto

if [ $? -ne 0 ]; then
    exit 2
fi

sed '1s/.*/package p0/' test_proto/default/e1.pb.cj > test_proto/p0/e1.pb.cj

(cd test_proto && cjpm test --show-all-output)
