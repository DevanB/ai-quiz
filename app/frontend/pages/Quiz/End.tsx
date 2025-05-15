import { Link } from '@inertiajs/react'
import { CheckCircle, XCircle } from "lucide-react"
import Confetti from 'react-confetti'
import { useWindowSize } from 'react-use'
import { Button } from '@/components/ui/button'
import AppLayout from '@/layouts/AppLayout'
import { QuestionType } from '../Question/types'
import { ResponseType } from '../Response/types'

interface QuestionAnswerType extends QuestionType, ResponseType { }

interface EndProps {
  score: number
  total_questions: number
  questions: Array<QuestionAnswerType>
}

export default function End({ score, total_questions, questions }: EndProps) {
  const { width, height } = useWindowSize();
  return (
    <AppLayout title="End :: AI Quiz">
      <Confetti
        width={width}
        height={height}
        run={(score / total_questions) * 100 > 60}
        recycle={false}
        numberOfPieces={400}
      />
      <h1 className="text-3xl font-bold tracking-tight text-gray-900 dark:text-white">
        You Scored {score} out of {total_questions}
      </h1>

      <div className="space-y-6 mt-8">
        {questions.map((question) => {
          return (
            <div key={question.id} className="text-left p-4 rounded-lg border border-gray-200 dark:border-gray-700">
              <div className="flex items-start gap-3">
                <div className="mt-1 flex-shrink-0">
                  {question.correct ? (
                    <CheckCircle className="h-5 w-5 text-green-500" />
                  ) : (
                    <XCircle className="h-5 w-5 text-red-500" />
                  )}
                </div>
                <div>
                  <p className="font-medium text-gray-900 dark:text-white">
                    {question.position}. {question.content}
                  </p>
                  <div className="mt-2 text-sm">
                    <p className="text-gray-500 dark:text-gray-400">
                      Your answer:{" "}
                      <span className="font-medium">
                        {question.selected_option}
                      </span>
                    </p>
                    {!question.correct && (
                      <p className="text-gray-500 dark:text-gray-400 mt-1">
                        Correct answer:{" "}
                        <span className="font-medium">{question.correct_option}</span>
                      </p>
                    )}
                  </div>
                </div>
              </div>
            </div>
          )
        })}
      </div>

      <Button className="w-full mt-8 py-6 text-lg cursor-pointer" asChild size="lg">
        <Link href="/quiz" method="post" as="button">Play Again</Link>
      </Button>
    </AppLayout>
  )
}
