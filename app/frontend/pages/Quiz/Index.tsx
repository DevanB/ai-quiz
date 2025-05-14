import { Button } from '@/components/ui/button'
import { Head, Link } from '@inertiajs/react'

export default function Index() {
  return (
    <>
      <Head title="AI Quiz" />
      <div className="bg-background flex min-h-svh flex-col items-center justify-center gap-6 p-6 md:p-10">
        <div className="w-full max-w-xl">
          <div className="flex flex-col justify-between items-center w-full h-full p-12 border rounded-lg">
            <h1 className="text-3xl font-bold tracking-tight text-gray-900 dark:text-white">Welcome to the AI Quiz</h1>
            <p className="text-lg text-gray-700 dark:text-gray-300 mt-4">You will be presented with a series of questions.</p>
            <p className="text-lg font-medium text-gray-800 dark:text-gray-200">Can you score 100%?</p>
            <Button className="px-8 text-lg mt-8 cursor-pointer" asChild>
              {/* TODO: setup Button to do POST to /quiz */}
              <Link href="/quiz/new">Begin</Link>
            </Button>
          </div>
        </div>
      </div>
    </>
  )
}
