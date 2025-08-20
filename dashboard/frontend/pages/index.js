import Head from 'next/head';
import { useState, useEffect } from 'react';

export default function Dashboard() {
  const [stats, setStats] = useState({
    totalQueries: 0,
    totalTokens: 0,
    totalCost: 0,
    activeUsers: 0
  });

  useEffect(() => {
    // TODO: Fetch dashboard stats from API
    // fetchDashboardStats();
  }, []);

  return (
    <div className="min-h-screen bg-gray-50">
      <Head>
        <title>AI Router Dashboard</title>
        <meta name="description" content="AI Router administration dashboard" />
      </Head>

      <main className="container mx-auto px-4 py-8">
        <h1 className="text-3xl font-bold text-gray-900 mb-8">
          AI Router Dashboard
        </h1>

        {/* Stats Cards */}
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
          <StatCard
            title="Total Queries"
            value={stats.totalQueries}
            icon="📊"
          />
          <StatCard
            title="Total Tokens"
            value={stats.totalTokens.toLocaleString()}
            icon="🔤"
          />
          <StatCard
            title="Total Cost"
            value={`$${stats.totalCost.toFixed(2)}`}
            icon="💰"
          />
          <StatCard
            title="Active Users"
            value={stats.activeUsers}
            icon="👥"
          />
        </div>

        {/* Charts and Analytics */}
        <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
          <div className="bg-white p-6 rounded-lg shadow">
            <h2 className="text-xl font-semibold mb-4">Usage Over Time</h2>
            <div className="h-64 flex items-center justify-center text-gray-500">
              Chart coming soon...
            </div>
          </div>
          
          <div className="bg-white p-6 rounded-lg shadow">
            <h2 className="text-xl font-semibold mb-4">Model Usage</h2>
            <div className="h-64 flex items-center justify-center text-gray-500">
              Chart coming soon...
            </div>
          </div>
        </div>
      </main>
    </div>
  );
}

function StatCard({ title, value, icon }) {
  return (
    <div className="bg-white p-6 rounded-lg shadow">
      <div className="flex items-center">
        <div className="text-2xl mr-3">{icon}</div>
        <div>
          <p className="text-sm font-medium text-gray-600">{title}</p>
          <p className="text-2xl font-bold text-gray-900">{value}</p>
        </div>
      </div>
    </div>
  );
}
