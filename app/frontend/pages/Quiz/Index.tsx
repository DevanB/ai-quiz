import { Link } from '@inertiajs/react'
import { Button } from '@/components/ui/button'
import AppLayout from '@/layouts/AppLayout'

export default function Index() {
  return (
    <AppLayout title="AI Quiz">
      <h1 className="text-3xl font-bold tracking-tight text-gray-900 dark:text-white">Welcome to the AI Quiz</h1>
      <p className="text-lg text-gray-700 dark:text-gray-300 mt-4">You will be presented with a series of questions.</p>
      <p className="text-lg font-medium text-gray-800 dark:text-gray-200">Can you score 100%?</p>
      <Button className="px-8 text-lg mt-8 cursor-pointer" asChild>
        <Link href="/quiz" method="post" as="button">Begin</Link>
      </Button>
    </AppLayout>
  )
}
