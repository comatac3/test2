import React from 'react';
import { MoreHorizontal, Send, Leaf } from 'lucide-react';

const ClientDetails = () => {
    return (
        <aside className="client-details">
            <div className="details-header">
                <button className="icon-btn">
                    <MoreHorizontal size={24} />
                </button>
            </div>

            <div className="profile-section">
                <h2>Isabella Donovan</h2>
            </div>

            <div className="summary-section">
                <h3>Client Summary</h3>
                <div className="stats-row">
                    <div className="stat-circle">
                        <div className="circle-chart" style={{ '--percentage': '73' }}>
                            <Leaf size={16} className="stat-icon" />
                        </div>
                        <div className="stat-text">
                            <span className="sc-val">73.1%</span>
                            <span className="sc-label">Retention Rate</span>
                        </div>
                    </div>
                    <div className="stat-circle">
                        <div className="circle-chart" style={{ '--percentage': '88' }}>
                            <Leaf size={16} className="stat-icon" />
                        </div>
                        <div className="stat-text">
                            <span className="sc-val">88.7%</span>
                            <span className="sc-label">Feedback Score</span>
                        </div>
                    </div>
                </div>
            </div>

            <div className="campaigns-section">
                <h3>Top Campaigns, Spent</h3>

                <div className="campaign-bar">
                    <div className="cb-info">
                        <span>Market Magnet</span>
                        <span>15.1%</span>
                    </div>
                    <div className="progress-bg">
                        <div className="progress-fill" style={{ width: '60%' }}></div>
                    </div>
                </div>

                <div className="campaign-bar">
                    <div className="cb-info">
                        <span>Strategic Stream</span>
                        <span>14.2%</span>
                    </div>
                    <div className="progress-bg">
                        <div className="progress-fill" style={{ width: '55%' }}></div>
                    </div>
                </div>

                <div className="campaign-bar">
                    <div className="cb-info">
                        <span>Code Canvas</span>
                        <span>12.4%</span>
                    </div>
                    <div className="progress-bg">
                        <div className="progress-fill" style={{ width: '40%' }}></div>
                    </div>
                </div>
            </div>

            <div className="info-section">
                <div className="info-block">
                    <label>Email</label>
                    <p>isabella@projectpulse.com</p>
                </div>
                <div className="info-block">
                    <label>Company</label>
                    <p>ProjectPulse</p>
                </div>
            </div>

            <div className="manager-section">
                <label>Manager</label>
                <div className="manager-card">
                    <img src="https://i.pravatar.cc/150?u=manager" alt="Manager" className="manager-avatar" />
                    <div className="manager-info">
                        <span className="m-name">Ann Williams</span>
                        <span className="m-email">ann.williams@unfold.com</span>
                    </div>
                    <button className="send-btn">
                        <Send size={16} />
                    </button>
                </div>
            </div>
        </aside>
    );
};

export default ClientDetails;
