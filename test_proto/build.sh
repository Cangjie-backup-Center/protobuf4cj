cjpm build -i && protoc --plugin=target/release/bin/protoc-gen-cj -Itest_proto --cj_out=test_proto test_proto/*.proto test_proto/*/*.proto

if [ $? -ne 0 ]; then
    exit 1
fi

(cd test_proto && cjpm clean && cjpm test --show-all-output)
