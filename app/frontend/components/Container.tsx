import { PropsWithChildren } from 'react'

export function Container({ children }: PropsWithChildren) {
  return (
    <div className="flex flex-col justify-between items-center w-full h-full p-5">
      {children}
    </div>
  )
}
