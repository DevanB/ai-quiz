export interface QuestionType {
  id: number
  content: string
  options: Array<string>
  correct_option: string
  position: number
}


export type QuestionFormType = Omit<QuestionType, 'id'>
