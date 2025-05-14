export interface QuizType {
  id: number
}

export type QuizFormType = Omit<QuizType, 'id'>
