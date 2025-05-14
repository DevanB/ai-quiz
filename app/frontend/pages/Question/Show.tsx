import { Button } from '@/components/ui/button'
import { QuestionType } from './types'
import AppLayout from '@/layouts/AppLayout'

import { useForm, usePage } from '@inertiajs/react'
import { FormEvent } from 'react'
import { ResponseFormType } from '../Response/types'

interface ShowProps {
  total_questions: number
  question: QuestionType
}

export default function Show({ total_questions, question }: ShowProps) {
  const { url } = usePage()
  const { data, setData, processing, post, transform, isDirty } = useForm<ResponseFormType>({
    selected_option: ''
  })

  const handleSubmit = (e: FormEvent<HTMLFormElement>) => {
    e.preventDefault()
    transform((data) => ({ response: data }))
    post(`${url}/responses`)
  }

  return (
    <AppLayout title={`Question #${question.position} :: AI Quiz`}>
      <div className="text-sm font-medium text-gray-500 dark:text-gray-400">
        Question {question.position} of {total_questions}
      </div>

      <p className="text-xl font-medium text-gray-900 dark:text-white">{question.content}</p>

      <form onSubmit={handleSubmit}>
        <div className="space-y-4 pt-4">
          {question.options.map((option) => (
            <Button
              type="button"
              key={option}
              onClick={() => setData('selected_option', option)}
              disabled={processing}
              className="w-full text-lg py-6 cursor-pointer"
              variant={data.selected_option === option ? "secondary" : "outline"}
            >
              {option}
            </Button>
          ))}
        </div>

        <Button
          type="submit"
          className="w-full mt-6 py-6 text-lg cursor-pointer"
          size="lg"
          disabled={!isDirty || processing}
        >
          Submit
        </Button>
      </form>
    </AppLayout >
  )
}
