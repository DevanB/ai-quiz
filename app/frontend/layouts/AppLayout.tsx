import { Toaster } from '@/components/ui/sonner';
import { SharedData } from '@/types';
import { Head, usePage } from '@inertiajs/react';
import { useEffect } from 'react';
import { toast } from 'sonner';

export default function AppLayout({ children, title }: { children: React.ReactNode; title?: string; }) {
  const { flash } = usePage<SharedData>().props;

  useEffect(() => {
    if (flash.alert) toast.error(flash.alert);
    if (flash.notice) toast(flash.notice)
    return
  }, [flash])

  return (
    <>
      <Toaster expand={false} position="top-center" />
      <Head title={title} />
      <div className="bg-background flex min-h-svh flex-col items-center justify-center gap-6 p-6 md:p-10">
        <div className="w-full max-w-xl">
          <div className="flex flex-col justify-between items-center w-full h-full p-12 border rounded-lg">
            {children}
          </div>
        </div>
      </div>
    </>
  );
}

