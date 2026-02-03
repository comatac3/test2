import React, { useState } from 'react';
import { Search, FileText, Plus, MoreHorizontal, ChevronLeft, ChevronRight } from 'lucide-react';

const customers = [
    { id: 1, name: 'Joel Anderson', company: 'ProPeak', campaigns: 6, spent: '20,852' },
    { id: 2, name: 'Marcus Sullivan', company: 'Etero', campaigns: 11, spent: '28,745' },
    { id: 3, name: 'Aiden Mitchell', company: 'Emagnum', campaigns: 9, spent: '19,820' },
    { id: 4, name: 'Isabella Donovan', company: 'Project Pulse', campaigns: 8, spent: '35,214', active: true },
    { id: 5, name: 'John Carter', company: 'Arcbay', campaigns: 10, spent: '22,315' },
    { id: 6, name: 'Ethan Gallagher', company: 'Vitalverve', campaigns: 7, spent: '14,562' },
    { id: 7, name: 'Grace Robinson', company: 'Quantum', campaigns: 10, spent: '13,310' },
    { id: 8, name: 'Charlotte Hayes', company: 'Learnloom', campaigns: 12, spent: '16,540' },
    { id: 9, name: 'Matthew Kim', company: 'ZenithWell', campaigns: 4, spent: '10,937' },
];

const CustomerList = () => {
    return (
        <main className="customer-list">
            <header className="list-header">
                <span className="date-badge">MAR'24</span>
                <div className="header-actions">
                    <h1>Customers</h1>
                    <div className="action-buttons">
                        <button className="icon-btn search-btn">
                            <Search size={20} />
                        </button>
                        <button className="icon-btn file-btn">
                            <FileText size={20} />
                        </button>
                        <button className="icon-btn add-btn_primary">
                            <Plus size={20} color="white" />
                        </button>
                    </div>
                </div>
            </header>

            <div className="table-container">
                <div className="table-header">
                    <div className="col name">Name</div>
                    <div className="col company">Company</div>
                    <div className="col campaigns">Campaigns</div>
                    <div className="col spent">Spent, $</div>
                    <div className="col actions"></div>
                </div>

                <div className="table-body">
                    {customers.map((customer) => (
                        <div
                            key={customer.id}
                            className={`table-row ${customer.active ? 'active-row' : ''}`}
                        >
                            <div className="col name">{customer.name}</div>
                            <div className="col company">{customer.company}</div>
                            <div className="col campaigns">{customer.campaigns}</div>
                            <div className="col spent">{customer.spent}</div>
                            <div className="col actions">
                                <button className="more-btn">
                                    <MoreHorizontal size={20} color={customer.active ? 'white' : '#8B8B9B'} />
                                </button>
                            </div>
                        </div>
                    ))}
                </div>
            </div>

            <footer className="list-footer">
                <span className="results-count">1-9 of 1235 results</span>
                <div className="pagination">
                    <button className="page-nav"><ChevronLeft size={16} /></button>
                    <span className="page-number active">1</span>
                    <span className="page-number">2</span>
                    <span className="page-number">3</span>
                    <span className="page-number">4</span>
                    <span className="page-number">5</span>
                    <span className="dots">...</span>
                    <button className="page-nav"><ChevronRight size={16} /></button>
                </div>
            </footer>
        </main>
    );
};

export default CustomerList;
