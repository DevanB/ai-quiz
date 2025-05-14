export interface QuizType {
  id: number
  status: "active" | "completed"
}

export type QuizFormType = Omit<QuizType, 'id'>
