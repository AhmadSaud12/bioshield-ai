import { FC, ReactNode } from 'react';

interface LayoutProps {
  children: ReactNode;
  sidebar?: ReactNode;
  header?: ReactNode;
}

export const Layout: FC<LayoutProps> = ({ children, sidebar, header }) => {
  return (
    <div className="min-h-screen bg-slate-50">
      {header && (
        <header className="bg-white border-b border-slate-200 sticky top-0 z-50">
          {header}
        </header>
      )}
      <div className="flex">
        {sidebar && (
          <aside className="w-64 bg-white border-r border-slate-200 min-h-[calc(100vh-64px)] hidden md:block">
            {sidebar}
          </aside>
        )}
        <main className="flex-1 p-6">
          {children}
        </main>
      </div>
    </div>
  );
};
