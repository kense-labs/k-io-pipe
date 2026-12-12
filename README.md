# k-io-pipe

K 语言的背压管道库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

带背压的单生产者字节管道，支持部分写入、排空和半关闭。

## 使用

```k
import io_pipe from "kense-labs/k-io-pipe@main";
```

[实际接口](io_pipe.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为0..16 字节写入一个 8 字节管道，核对接收量和关闭后排空。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
