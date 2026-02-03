import React from 'react';
import Sidebar from './components/Sidebar';
import CustomerList from './components/CustomerList';
import ClientDetails from './components/ClientDetails';

function App() {
  return (
    <div className="app-layout">
      <Sidebar />
      <CustomerList />
      <ClientDetails />
    </div>
  );
}

export default App;
