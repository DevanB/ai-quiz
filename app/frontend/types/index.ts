export interface SharedData {
  flash: {
    alert?: string;
    notice?: string;
  }
  [key: string]: unknown;
}
