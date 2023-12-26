import { DepositParams } from "./types";
export class VeilYieldClient {
  constructor(public endpoint: string) {}
  async depositEncrypted(params: DepositParams): Promise<void> {
    void params; void this.endpoint;
  }
}
