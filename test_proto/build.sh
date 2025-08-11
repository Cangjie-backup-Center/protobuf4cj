set -e

# 编译protoc-gen-cj插件
cjpm build -i 

# 生成cj/ts/dts 
# cj_opt.tsout: 受cj_out环境变量影响 实际的输出目录=cj_out+cj_opt.tsout 
# es_out: 单独的环境变量
protoc --plugin=target/release/bin/protoc-gen-cj -Itest_proto --cj_out=test_proto --cj_opt=tsout=tsout --es_out=test_proto/tsout --java_out=test_proto/javaout  test_proto/*.proto test_proto/*/*.proto

# 删除多余的js
find ./test_proto -type f -name "*.js" | while read file; do
  rm "$file"
done

# 处理dts
find ./test_proto -type f -name "*.d.ts" | while read file; do
    # 删除多余信息
    sed -i '/bufbuild/d; /GenFile/d; /GenMessage/d; /GenEnum/d; s/Message<".*"> &//' "$file"
    # dts平铺
    mv "$file" test_proto/tsout || true
done


# 注释interop 便于 cjpm test
pattern="@Interop\\[ArkTS\\] \\/\\*InteropJsonFunc\\*\\/"
replacement="//&"
pattern1="import ohos\.ark_interop_macro.*"
replacement1="//&"
pattern2="import ohos\.ark_interop.*"
replacement2="//&"
find ./test_proto -type f -name "*.cj" | while read file; do
  sed -i.bak -e "s|$pattern|$replacement|" -e "s|$pattern1|$replacement1|" -e "s|$pattern2|$replacement2|" "$file"
done
# 测试cj代码
(cd test_proto && cjpm clean && cjpm test --show-all-output)


# 测试ts代码
