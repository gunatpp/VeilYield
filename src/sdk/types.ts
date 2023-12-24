export type Ciphertext = string; // base64 or hex
export interface DepositParams { user: string; amountCiphertext: Ciphertext; metadata?: string; }
