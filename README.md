修改`test_proto/example.proto` 添加要测试的message

在readme目录 执行`./test_proto/build.sh`会
1. 编译protobuf4cj
2. 使用编译出的插件编译`test_proto/*.proto`
3. 编译test_proto下生成的cj文件