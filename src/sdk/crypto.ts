export function encryptAmount(plaintext: string, pubkey: string): string {
  return "enc:" + Buffer.from(plaintext + "|" + pubkey).toString("base64");
}
export function decryptAmount(ciphertext: string, privkey: string): string {
  if (!ciphertext.startsWith("enc:")) throw new Error("bad ciphertext");
  return Buffer.from(ciphertext.slice(4), "base64").toString().split("|")[0] + ":" + privkey;
}
