import { useForm } from '@inertiajs/react'
import { FormEvent } from 'react'
import { QuizFormType, QuizType } from './types'

// Temporary fix for InertiaFormProps not being exported from @inertiajs/react
type InertiaFormProps<TForm extends Record<string, any>> = ReturnType<typeof useForm<TForm>>

interface FormProps {
  quiz: QuizType
  onSubmit: (form: InertiaFormProps<QuizFormType>) => void
  submitText: string
}

export default function Form({ quiz, onSubmit, submitText }: FormProps) {
  const form = useForm<QuizFormType>({
  })
  const { data, setData, errors, processing } = form

  const handleSubmit = (e: FormEvent<HTMLFormElement>) => {
    e.preventDefault()
    onSubmit(form)
  }

  return (
    <form onSubmit={handleSubmit} className="contents">
      <div className="inline">
        <button
          type="submit"
          disabled={processing}
          className="rounded-lg py-3 px-5 bg-blue-600 text-white inline-block font-medium cursor-pointer"
        >
          {submitText}
        </button>
      </div>
    </form>
  )
}
