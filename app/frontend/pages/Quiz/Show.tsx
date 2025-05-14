import { Head, Link } from '@inertiajs/react'
import Quiz from './Quiz'
import { QuizType } from './types'

interface ShowProps {
  quiz: QuizType
  flash: { notice?: string }
}

export default function Show({ quiz, flash }: ShowProps) {
  return (
    <>
      <Head title={`Quiz #${quiz.id}`} />

      <div className="mx-auto md:w-2/3 w-full px-8 pt-8">
        <div className="mx-auto">
          {flash.notice && (
            <p className="py-2 px-3 bg-green-50 mb-5 text-green-500 font-medium rounded-lg inline-block">
              {flash.notice}
            </p>
          )}

          <h1 className="font-bold text-4xl">Quiz #{quiz.id}</h1>

          <Quiz quiz={quiz} />

          <Link
            href={`/quiz/${quiz.id}/edit`}
            className="mt-2 rounded-lg py-3 px-5 bg-gray-100 inline-block font-medium"
          >
            Edit this quiz
          </Link>
          <Link
            href="/quiz"
            className="ml-2 rounded-lg py-3 px-5 bg-gray-100 inline-block font-medium"
          >
            Back to quiz
          </Link>
          <div className="inline-block ml-2">
            <Link
              href={`/quiz/${quiz.id}`}
              as="button"
              method="delete"
              className="mt-2 rounded-lg py-3 px-5 bg-gray-100 font-medium"
            >
              Destroy this quiz
            </Link>
          </div>
        </div>
      </div>
    </>
  )
}
