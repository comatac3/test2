import React from 'react';
import { Menu, Home, FileText, Briefcase, MessageSquare } from 'lucide-react';

const Sidebar = () => {
  return (
    <aside className="sidebar">
      <div className="sidebar-top">
        <button className="icon-btn menu-btn">
          <Menu size={24} color="#1A1A1A" />
        </button>
      </div>
      
      <nav className="sidebar-nav">
        <button className="icon-btn">
          <Home size={24} className="nav-icon" />
        </button>
        <button className="icon-btn active">
          <FileText size={24} className="nav-icon" />
        </button>
        <button className="icon-btn">
          <Briefcase size={24} className="nav-icon" />
        </button>
        <button className="icon-btn">
          <MessageSquare size={24} className="nav-icon" />
        </button>
      </nav>

      <div className="sidebar-bottom">
        <div className="avatar-small">
          <img src="https://i.pravatar.cc/150?u=a042581f4e29026024d" alt="User" />
        </div>
      </div>
    </aside>
  );
};

export default Sidebar;
