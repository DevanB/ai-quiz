export interface ResponseType {
  id: number
  selected_option: string
  correct: boolean
}

export type ResponseFormType = Omit<ResponseType, 'id' | 'correct'>
