// Data
const DATA = {
  phases: [
    { id: 1, title: "Understanding the AI SEO and Automation Service Landscape", description: "Learn about the current market, why clients need these services, and who the ideal clients are" },
    { id: 2, title: "Defining Your Service Offerings", description: "Choose which services to offer and how to package them into tiers" },
    { id: 3, title: "Pricing, Packaging, and Revenue Models", description: "Master the economics of AI SEO services and set profitable pricing" },
    { id: 4, title: "Selling and Onboarding Clients", description: "Build a repeatable sales process and client onboarding system" },
    { id: 5, title: "Delivery, Implementation, and Client Success", description: "Execute the 90-day success framework and prove ROI" },
    { id: 6, title: "Scaling Your Practice", description: "Build a team and systematize your operations" },
    { id: 7, title: "Advanced Services and Expansion", description: "Add premium services like GEO and expand into adjacent markets" }
  ],
  coreServices: [
    { name: "Keyword Research & Analysis", description: "AI-enhanced keyword identification and opportunity mapping", difficulty: "Beginner" },
    { name: "GEO - Generative Engine Optimization", description: "Optimize for AI search platforms (ChatGPT, Perplexity, Google AI)", difficulty: "Intermediate" },
    { name: "Content Optimization & Creation", description: "AI-assisted content creation and SEO optimization", difficulty: "Beginner" },
    { name: "Technical SEO Audit", description: "Website technical health assessment and automation", difficulty: "Advanced" },
    { name: "Link Building & Authority", description: "AI-enhanced link acquisition and domain authority", difficulty: "Intermediate" },
    { name: "Marketing Automation", description: "Workflow design and implementation for lead management", difficulty: "Intermediate" },
    { name: "Analytics & ROI Reporting", description: "Measurement systems and monthly performance reporting", difficulty: "Beginner" }
  ],
  tools: [
    { name: "Semrush AI", category: "Keyword Research", cost: "$120-240/month" },
    { name: "Ahrefs", category: "Competitive Analysis", cost: "$99-999/month" },
    { name: "Surfer SEO", category: "Content Optimization", cost: "$99-299/month" },
    { name: "Jasper", category: "Content Creation", cost: "$39-125/month" },
    { name: "Writesonic", category: "Content Creation", cost: "$20-200/month" },
    { name: "Zapier", category: "Automation", cost: "$19-299/month" },
    { name: "Make", category: "Automation", cost: "$0-299/month" },
    { name: "Google Analytics 4", category: "Analytics", cost: "Free" },
    { name: "Google Search Console", category: "Analytics", cost: "Free" },
    { name: "Screaming Frog", category: "Technical SEO", cost: "$199/year" }
  ],
  serviceTiers: [
    { name: "Audit & Strategy Only", price: "$2,000-5,000 (one-time)", services: ["Competitive analysis", "Keyword research", "Technical audit"] },
    { name: "SEO Essentials", price: "$2,500-4,000/month", services: ["Keyword research", "Content optimization", "Rank tracking", "Reporting"] },
    { name: "SEO + Content", price: "$4,000-7,000/month", services: ["Everything in Essentials", "2-4 blog posts/month", "Content calendar", "Technical audits"] },
    { name: "GEO + AI Search", price: "$6,000-12,000/month", services: ["Everything in SEO+Content", "AI Overviews optimization", "Entity strategy", "Schema implementation"] },
    { name: "Marketing Automation", price: "$3,000-8,000 (project) + $1,000-2,500/month", services: ["Workflow design", "Lead automation", "Email sequences", "Appointment reminders"] },
    { name: "Full-Stack AI Growth", price: "$10,000-25,000/month", services: ["All services", "SEO", "Content", "Automation", "Reporting", "Monthly strategy"] }
  ],
  clientSegments: [
    { name: "E-commerce & Retail", fit: "excellent", painPoints: ["Traffic generation", "Product discovery", "Conversion optimization"] },
    { name: "B2B SaaS", fit: "excellent", painPoints: ["Lead generation", "Sales cycle acceleration", "CAC reduction"] },
    { name: "Professional Services & Healthcare", fit: "excellent", painPoints: ["Client acquisition", "Compliance automation", "Lead qualification"] },
    { name: "Local Services & Multi-Location", fit: "excellent", painPoints: ["Local visibility", "Appointment management", "Review generation"] },
    { name: "Startups (pre $500K ARR)", fit: "poor", painPoints: ["Budget constraints", "Strategy pivots", "Limited analytics"] },
    { name: "Large Enterprises", fit: "moderate", painPoints: ["In-house team supplement", "Fresh perspective", "Emerging channels"] }
  ],
  salesChannels: [
    { name: "Referrals from network", effectiveness: "Very High", cac: "$2,000-4,000", timeframe: "Ongoing" },
    { name: "LinkedIn outreach", effectiveness: "High", cac: "$3,000-6,000", timeframe: "1-2 months" },
    { name: "Content marketing", effectiveness: "High (long-term)", cac: "$1,000-3,000", timeframe: "3-6 months" },
    { name: "Industry speaking", effectiveness: "Very High", cac: "$5,000-15,000", timeframe: "6-12 months" },
    { name: "Agency partnerships", effectiveness: "High", cac: "$2,000-4,000 (split)", timeframe: "3-6 months" }
  ],
  prerequisiteQuestions: [
    { id: 1, question: "Do you have consulting or agency experience?", type: "multiple_choice", options: ["Yes, 3+ years", "Yes, 1-2 years", "Some freelance work", "No, but motivated to learn"], points: [10, 7, 4, 2] },
    { id: 2, question: "What's your understanding of SEO fundamentals?", type: "scale", scale: "1-10", scalePoints: 10 },
    { id: 3, question: "Have you worked with marketing automation tools?", type: "multiple_choice", options: ["Yes, extensively", "Yes, some experience", "Familiar with concepts", "No experience"], points: [10, 7, 4, 1] },
    { id: 4, question: "Do you have existing client relationships?", type: "multiple_choice", options: ["Yes, 10+ active clients", "Yes, 3-9 clients", "Yes, 1-2 clients", "No, but have network"], points: [10, 8, 5, 3] },
    { id: 5, question: "Rate your technical comfort level (APIs, tools, automation)", type: "scale", scale: "1-10", scalePoints: 10 },
    { id: 6, question: "Monthly budget for tools/learning?", type: "multiple_choice", options: ["$500+/month", "$200-500/month", "$100-200/month", "Under $100/month"], points: [10, 8, 5, 2] },
    { id: 7, question: "Hours per week you can dedicate?", type: "multiple_choice", options: ["40+ hours", "20-40 hours", "10-20 hours", "5-10 hours"], points: [10, 8, 5, 2] },
    { id: 8, question: "What's your primary goal?", type: "multiple_choice", options: ["Build $100K+ annual revenue", "Add service to existing practice", "Test new market", "Explore opportunity"], points: [10, 8, 6, 4] },
    { id: 9, question: "Do you have sales experience?", type: "multiple_choice", options: ["Yes, strong track record", "Moderate sales experience", "Some experience", "No experience"], points: [10, 7, 4, 1] },
    { id: 10, question: "Willing to invest in learning new tools and frameworks?", type: "multiple_choice", options: ["Absolutely", "Yes, somewhat", "Maybe", "Uncertain"], points: [10, 8, 4, 1] }
  ]
};

// State management
const STATE = {
  currentStep: 'welcome',
  prerequisiteAnswers: {},
  prerequisiteScore: 0,
  qualified: false,
  currentPhase: 0,
  phaseAnswers: {},
  completedPhases: []
};

// Initialize app
function init() {
  renderApp();
}

// Main render function
function renderApp() {
  const app = document.getElementById('app');
  
  if (STATE.currentStep === 'welcome') {
    app.innerHTML = renderWelcome();
  } else if (STATE.currentStep === 'prerequisite') {
    app.innerHTML = renderPrerequisite();
  } else if (STATE.currentStep === 'results') {
    app.innerHTML = renderResults();
  } else if (STATE.currentStep === 'phases') {
    app.innerHTML = renderPhases();
  } else if (STATE.currentStep === 'action-plan') {
    app.innerHTML = renderActionPlan();
  }
  
  attachEventListeners();
}

// Welcome screen
function renderWelcome() {
  return `
    <div class="welcome-screen">
      <h1 class="welcome-title">AI SEO &amp; Automation Services Guide</h1>
      <p class="welcome-description">
        A comprehensive, interactive guide to building a profitable AI SEO and automation consulting practice.
        Complete the prerequisite assessment, work through 7 phases of learning, and receive a personalized action plan.
      </p>
      
      <div class="welcome-features">
        <div class="feature-card">
          <div class="feature-icon">📋</div>
          <h3 class="feature-title">Prerequisite Assessment</h3>
          <p class="feature-description">10 questions to determine if you're ready to offer these services</p>
        </div>
        
        <div class="feature-card">
          <div class="feature-icon">📚</div>
          <h3 class="feature-title">7 Learning Phases</h3>
          <p class="feature-description">From understanding the market to scaling your practice</p>
        </div>
        
        <div class="feature-card">
          <div class="feature-icon">✅</div>
          <h3 class="feature-title">Interactive Questions</h3>
          <p class="feature-description">Reflection questions after each phase to assess your readiness</p>
        </div>
        
        <div class="feature-card">
          <div class="feature-icon">🎯</div>
          <h3 class="feature-title">Personalized Action Plan</h3>
          <p class="feature-description">Get specific next steps based on your responses</p>
        </div>
      </div>
      
      <button class="btn btn-primary btn-large" onclick="startPrerequisite()">Start Assessment</button>
    </div>
  `;
}

// Prerequisite questionnaire
function renderPrerequisite() {
  const questions = DATA.prerequisiteQuestions;
  const currentQ = Object.keys(STATE.prerequisiteAnswers).length;
  const progress = (currentQ / questions.length) * 100;
  
  return `
    <div class="main-content">
      <div class="progress-bar-container">
        <div class="progress-label">
          <span>Prerequisite Assessment</span>
          <span>${currentQ} of ${questions.length}</span>
        </div>
        <div class="progress-bar">
          <div class="progress-fill" style="width: ${progress}%"></div>
        </div>
      </div>
      
      <div class="phase-header">
        <h1>Are You Ready to Offer AI SEO &amp; Automation Services?</h1>
        <p class="phase-description">
          Answer these 10 questions honestly to assess your readiness. Your answers will help determine
          if you should proceed with the full guide or focus on specific preparation areas first.
        </p>
      </div>
      
      ${questions.map((q, idx) => renderPrerequisiteQuestion(q, idx)).join('')}
      
      <div class="navigation">
        <button class="btn btn-secondary" onclick="backToWelcome()">Back</button>
        <button class="btn btn-primary" onclick="submitPrerequisite()" ${Object.keys(STATE.prerequisiteAnswers).length === questions.length ? '' : 'disabled'}>
          View Results
        </button>
      </div>
    </div>
  `;
}

function renderPrerequisiteQuestion(question, index) {
  const answered = STATE.prerequisiteAnswers[question.id] !== undefined;
  const value = STATE.prerequisiteAnswers[question.id];
  
  return `
    <div class="question-card">
      <h3 class="question-title">${index + 1}. ${question.question}</h3>
      ${renderQuestionInput(question, value)}
    </div>
  `;
}

function renderQuestionInput(question, value) {
  if (question.type === 'multiple_choice') {
    return `
      <div class="question-options">
        ${question.options.map((option, idx) => `
          <label class="option-label">
            <input 
              type="radio" 
              name="q${question.id}" 
              value="${idx}"
              ${value === idx ? 'checked' : ''}
              onchange="answerPrerequisite(${question.id}, ${idx})"
            >
            <span>${option}</span>
          </label>
        `).join('')}
      </div>
    `;
  } else if (question.type === 'scale') {
    const currentValue = value !== undefined ? value : 5;
    return `
      <div class="scale-input-container">
        <input 
          type="range" 
          class="scale-input" 
          min="1" 
          max="10" 
          value="${currentValue}"
          oninput="answerPrerequisite(${question.id}, parseInt(this.value))"
        >
        <div class="scale-labels">
          <span>1 - No knowledge</span>
          <span>10 - Expert</span>
        </div>
        <div class="scale-value">${currentValue}</div>
      </div>
    `;
  }
}

// Results screen
function renderResults() {
  const score = STATE.prerequisiteScore;
  let message, feedback, qualified, recommendations;
  
  if (score >= 70) {
    message = "Highly Qualified! 🎉";
    feedback = "You have a strong foundation to offer AI SEO and automation services. You're ready to dive into the full guide and start building your practice.";
    qualified = true;
    recommendations = [
      "Proceed to Phase 1 to understand the market landscape",
      "Start identifying your target client segment",
      "Consider which service tier you want to launch with first"
    ];
  } else if (score >= 50) {
    message = "Moderately Qualified 👍";
    feedback = "You have some of the foundations in place, but there are areas to strengthen. You can proceed with the guide, but pay special attention to the recommended focus areas.";
    qualified = true;
    recommendations = [
      "Focus on building your SEO fundamentals knowledge",
      "Start networking to build potential client relationships",
      "Dedicate time to learning key tools (start with free ones)",
      "Consider partnering with someone who has complementary skills"
    ];
  } else {
    message = "Not Yet Ready 📚";
    feedback = "While you're motivated, you need to build more foundational skills before offering these services professionally. Use the recommendations below to prepare.";
    qualified = false;
    recommendations = [
      "Take online courses in SEO fundamentals (Coursera, HubSpot Academy)",
      "Build your own website/project to practice SEO",
      "Start networking in the digital marketing community",
      "Gain experience with basic automation tools (Zapier, Make)",
      "Consider working with an agency or freelancer to gain experience",
      "Set a 3-6 month timeline to build skills, then retake this assessment"
    ];
  }
  
  STATE.qualified = qualified;
  
  return `
    <div class="main-content">
      <div class="results-container">
        <div class="results-score">${score} / 100</div>
        <h2 class="results-message">${message}</h2>
        <p class="results-feedback">${feedback}</p>
        
        <div class="recommendations">
          <h3 class="recommendations-title">Recommendations:</h3>
          <ul class="recommendations-list">
            ${recommendations.map(rec => `<li>${rec}</li>`).join('')}
          </ul>
        </div>
        
        <div style="margin-top: 24px; display: flex; gap: 12px; justify-content: center;">
          ${qualified ? `
            <button class="btn btn-primary btn-large" onclick="startPhases()">Continue to Guide</button>
          ` : ''}
          <button class="btn btn-secondary" onclick="restartAssessment()">Retake Assessment</button>
        </div>
      </div>
    </div>
  `;
}

// Phases screen
function renderPhases() {
  const phase = DATA.phases[STATE.currentPhase];
  const phaseProgress = (STATE.currentPhase / DATA.phases.length) * 100;
  const questionsAnswered = STATE.phaseAnswers[phase.id] ? Object.keys(STATE.phaseAnswers[phase.id]).length : 0;
  const phaseQuestions = getPhaseQuestions(phase.id);
  const allQuestionsAnswered = questionsAnswered === phaseQuestions.length;
  
  return `
    <div class="app-container">
      ${renderSidebar()}
      <div class="main-content">
        <div class="progress-bar-container">
          <div class="progress-label">
            <span>Overall Progress</span>
            <span>Phase ${STATE.currentPhase + 1} of ${DATA.phases.length}</span>
          </div>
          <div class="progress-bar">
            <div class="progress-fill" style="width: ${phaseProgress}%"></div>
          </div>
        </div>
        
        ${renderPhaseContent(phase)}
        
        <div style="margin-top: 48px; padding-top: 24px; border-top: 1px solid var(--color-border);">
          <h2 style="font-size: var(--font-size-2xl); margin-bottom: 16px;">Phase ${phase.id} Reflection Questions</h2>
          <p style="color: var(--color-text-secondary); margin-bottom: 24px;">
            Answer these questions to reflect on what you've learned and assess your readiness for this phase.
          </p>
          
          ${phaseQuestions.map((q, idx) => renderPhaseQuestion(q, idx, phase.id)).join('')}
        </div>
        
        <div class="navigation">
          <button class="btn btn-secondary" onclick="previousPhase()" ${STATE.currentPhase === 0 ? 'disabled' : ''}>
            Previous Phase
          </button>
          ${STATE.currentPhase < DATA.phases.length - 1 ? `
            <button class="btn btn-primary" onclick="nextPhase()" ${allQuestionsAnswered ? '' : 'disabled'}>
              Next Phase
            </button>
          ` : `
            <button class="btn btn-primary" onclick="completeGuide()" ${allQuestionsAnswered ? '' : 'disabled'}>
              Complete Guide
            </button>
          `}
        </div>
      </div>
    </div>
  `;
}

function renderSidebar() {
  return `
    <div class="sidebar">
      <div class="sidebar-header">
        <h2 class="sidebar-title">Guide Progress</h2>
        <p class="sidebar-subtitle">Track your journey</p>
      </div>
      
      <ul class="phase-list">
        ${DATA.phases.map((phase, idx) => {
          const isActive = idx === STATE.currentPhase;
          const isCompleted = STATE.completedPhases.includes(phase.id);
          const status = isCompleted ? 'completed' : (isActive ? 'active' : '');
          
          return `
            <li class="phase-item ${status}" onclick="jumpToPhase(${idx})">
              <div class="phase-number">${phase.id}</div>
              <div class="phase-info">
                <div class="phase-title">${phase.title}</div>
                <div class="phase-status">
                  ${isCompleted ? 'Completed' : (isActive ? 'In Progress' : 'Not Started')}
                </div>
              </div>
            </li>
          `;
        }).join('')}
      </ul>
    </div>
  `;
}

function renderPhaseContent(phase) {
  const content = getPhaseContent(phase.id);
  
  return `
    <div class="phase-content">
      <div class="phase-header">
        <h1>Phase ${phase.id}: ${phase.title}</h1>
        <p class="phase-description">${phase.description}</p>
      </div>
      
      ${content}
    </div>
  `;
}

function getPhaseContent(phaseId) {
  const contents = {
    1: `
      <div class="content-section">
        <h2>The Current State of AI SEO</h2>
        <p>The SEO landscape is undergoing a massive transformation with the rise of AI-powered search engines and generative AI tools. Traditional SEO practices are being augmented—and in some cases replaced—by new strategies that account for how AI systems discover, understand, and recommend content.</p>
        
        <h3>Why This Matters Now</h3>
        <ul>
          <li><strong>Google's AI Overviews</strong> are appearing in 60%+ of search results, fundamentally changing how users find information</li>
          <li><strong>ChatGPT, Perplexity, and other AI platforms</strong> are becoming primary research tools for millions of users</li>
          <li><strong>Traditional SEO tactics alone</strong> are no longer sufficient to capture traffic and leads</li>
          <li><strong>Businesses are confused</strong> and need expert guidance on how to adapt</li>
        </ul>
        
        <h2>Why Clients Need These Services</h2>
        <p>Most businesses are facing several critical challenges:</p>
        
        <div class="info-grid">
          <div class="info-card">
            <h4>Declining Organic Traffic</h4>
            <p>AI Overviews and zero-click searches are reducing website visits by 20-40% in some industries.</p>
          </div>
          
          <div class="info-card">
            <h4>Confusion About AI Search</h4>
            <p>Companies don't know how to optimize for ChatGPT, Perplexity, or Google's Gemini.</p>
          </div>
          
          <div class="info-card">
            <h4>Manual Processes</h4>
            <p>Marketing teams are burning hours on repetitive tasks that could be automated.</p>
          </div>
          
          <div class="info-card">
            <h4>No Clear ROI</h4>
            <p>Many businesses can't effectively measure or prove the value of their SEO investments.</p>
          </div>
        </div>
        
        <h2>Market Segments &amp; Ideal Clients</h2>
        <p>Not all clients are created equal. Here are the market segments and their fit for AI SEO services:</p>
        
        ${DATA.clientSegments.map(segment => `
          <div class="info-card" style="margin-bottom: 16px;">
            <h4>${segment.name} - ${segment.fit === 'excellent' ? '✅ Excellent Fit' : segment.fit === 'moderate' ? '⚠️ Moderate Fit' : '❌ Poor Fit'}</h4>
            <p><strong>Pain Points:</strong> ${segment.painPoints.join(', ')}</p>
          </div>
        `).join('')}
        
        <h2>Competitive Landscape</h2>
        <p>You'll be competing with:</p>
        <ul>
          <li><strong>Traditional SEO Agencies:</strong> Slow to adapt, focused on old tactics</li>
          <li><strong>Freelance Consultants:</strong> Often lack comprehensive service offerings</li>
          <li><strong>Large Marketing Agencies:</strong> Expensive, bureaucratic, slow</li>
          <li><strong>DIY Tools &amp; Software:</strong> Limited effectiveness without expert guidance</li>
        </ul>
        <p><strong>Your Advantage:</strong> You can offer specialized, modern AI SEO expertise with personalized service at a competitive price point.</p>
      </div>
    `,
    2: `
      <div class="content-section">
        <h2>Core Service Menu</h2>
        <p>Here are the seven core services you can offer, organized by difficulty level:</p>
        
        ${DATA.coreServices.map(service => `
          <div class="info-card" style="margin-bottom: 16px;">
            <h4>${service.name} <span style="color: var(--color-text-secondary); font-size: var(--font-size-sm);">[${service.difficulty}]</span></h4>
            <p>${service.description}</p>
          </div>
        `).join('')}
        
        <h2>Service Tier Configurations</h2>
        <p>Package your services into clear tiers that meet different client needs and budgets:</p>
        
        ${DATA.serviceTiers.map(tier => `
          <div class="info-card" style="margin-bottom: 16px;">
            <h4>${tier.name}</h4>
            <p style="color: var(--color-primary); font-weight: var(--font-weight-semibold); margin-bottom: 8px;">${tier.price}</p>
            <p><strong>Includes:</strong> ${tier.services.join(', ')}</p>
          </div>
        `).join('')}
        
        <h2>How to Choose Your Starting Services</h2>
        <p>When launching your practice, consider:</p>
        <ul>
          <li><strong>Start with 2-3 core services</strong> you can deliver exceptionally well</li>
          <li><strong>Choose services that match your experience level</strong> (Beginner vs. Advanced)</li>
          <li><strong>Pick services with clear, measurable outcomes</strong> to demonstrate ROI</li>
          <li><strong>Consider your target market's needs</strong> (e.g., e-commerce needs different services than B2B SaaS)</li>
        </ul>
        
        <h2>Packaging for Different Client Types</h2>
        <p><strong>Small Businesses ($2,500-4,000/month):</strong> Focus on SEO Essentials with clear deliverables</p>
        <p><strong>Mid-Market ($4,000-10,000/month):</strong> SEO + Content or GEO + AI Search packages</p>
        <p><strong>Enterprise ($10,000+/month):</strong> Full-Stack AI Growth with comprehensive services</p>
      </div>
    `,
    3: `
      <div class="content-section">
        <h2>Pricing Psychology</h2>
        <p>Pricing is both art and science. Key principles:</p>
        <ul>
          <li><strong>Value-based pricing:</strong> Price based on outcomes and value delivered, not hours worked</li>
          <li><strong>Anchoring:</strong> Present higher-tier options first to make mid-tier seem more reasonable</li>
          <li><strong>Three-tier strategy:</strong> Most clients choose the middle option</li>
          <li><strong>Confidence matters:</strong> Your pricing signals your expertise level</li>
        </ul>
        
        <h2>Three Pricing Models</h2>
        
        <div class="info-card" style="margin-bottom: 16px;">
          <h4>1. Monthly Retainer Model</h4>
          <p><strong>Best for:</strong> Ongoing SEO, content, and optimization services</p>
          <p><strong>Pros:</strong> Predictable revenue, long-term client relationships, compounding results</p>
          <p><strong>Cons:</strong> Requires consistent delivery, scope creep risk</p>
          <p><strong>Typical Range:</strong> $2,500 - $15,000/month per client</p>
        </div>
        
        <div class="info-card" style="margin-bottom: 16px;">
          <h4>2. Project-Based Model</h4>
          <p><strong>Best for:</strong> Audits, strategy, one-time implementations</p>
          <p><strong>Pros:</strong> Clear scope, higher margins, easier to sell</p>
          <p><strong>Cons:</strong> Inconsistent revenue, constant sales cycle</p>
          <p><strong>Typical Range:</strong> $2,000 - $15,000 per project</p>
        </div>
        
        <div class="info-card" style="margin-bottom: 16px;">
          <h4>3. Hybrid Model (Recommended)</h4>
          <p><strong>Structure:</strong> Upfront project fee + monthly retainer</p>
          <p><strong>Example:</strong> $5,000 setup + $3,500/month ongoing</p>
          <p><strong>Why it works:</strong> Covers initial heavy lifting, ensures ongoing revenue</p>
        </div>
        
        <h2>Unit Economics</h2>
        <p>Understanding your costs and margins is critical:</p>
        
        <div class="info-card" style="background-color: var(--color-bg-2);">
          <h4>Cost of Delivery (Example)</h4>
          <p><strong>Your Time:</strong> $75-150/hour (depending on experience)</p>
          <p><strong>Tools:</strong> $200-500/month (Semrush, Ahrefs, automation tools)</p>
          <p><strong>Contractor Support:</strong> $25-50/hour (if needed)</p>
          <p><strong>Typical Margin:</strong> 60-70% if you do the work, 30-40% if you outsource</p>
        </div>
        
        <h2>Setting Your Pricing</h2>
        <p>Follow this framework:</p>
        <ol>
          <li><strong>Calculate your fully-loaded hourly rate</strong> (what you need to earn per hour to hit your income goals)</li>
          <li><strong>Estimate hours required</strong> for each service tier</li>
          <li><strong>Add 30-50% margin</strong> for expertise, risk, and value</li>
          <li><strong>Compare to market rates</strong> for your region and experience level</li>
          <li><strong>Adjust based on client value</strong> (larger companies can pay more)</li>
        </ol>
        
        <p><strong>Example Calculation:</strong></p>
        <ul>
          <li>Target annual income: $120,000</li>
          <li>Billable hours per year: 1,200 (25 hours/week)</li>
          <li>Required hourly rate: $100/hour</li>
          <li>SEO Essentials package requires 20 hours/month</li>
          <li>Base price: $2,000, market price: $2,500-4,000</li>
          <li>Your price: $3,500/month</li>
        </ul>
      </div>
    `,
    4: `
      <div class="content-section">
        <h2>The Sales Process</h2>
        <p>A repeatable sales process is essential for predictable growth. Here's the framework:</p>
        
        <h3>Stage 1: Lead Generation</h3>
        <p>Sources of qualified leads:</p>
        ${DATA.salesChannels.map(channel => `
          <div class="info-card" style="margin-bottom: 12px;">
            <h4>${channel.name}</h4>
            <p><strong>Effectiveness:</strong> ${channel.effectiveness} | <strong>CAC:</strong> ${channel.cac} | <strong>Timeframe:</strong> ${channel.timeframe}</p>
          </div>
        `).join('')}
        
        <h3>Stage 2: Initial Conversation</h3>
        <p>Your goal in the first call is to:</p>
        <ul>
          <li>Understand their business goals and challenges</li>
          <li>Identify their current SEO/marketing situation</li>
          <li>Qualify budget and decision-making authority</li>
          <li>Demonstrate expertise through insightful questions</li>
          <li>Schedule a follow-up for proposal presentation</li>
        </ul>
        
        <h3>Stage 3: Audit/Assessment (Optional)</h3>
        <p>Consider offering a paid or complimentary quick audit to:</p>
        <ul>
          <li>Demonstrate value upfront</li>
          <li>Identify specific opportunities</li>
          <li>Build credibility and trust</li>
          <li>Create urgency around problems you've found</li>
        </ul>
        
        <h3>Stage 4: Proposal &amp; Pricing</h3>
        <p>Present 2-3 service tier options with clear:</p>
        <ul>
          <li>Scope of work and deliverables</li>
          <li>Timeline and milestones</li>
          <li>Expected outcomes (traffic, leads, revenue)</li>
          <li>Investment required</li>
          <li>Next steps</li>
        </ul>
        
        <h3>Stage 5: Close &amp; Contract</h3>
        <p>Once they commit:</p>
        <ul>
          <li>Send a clear contract/MSA</li>
          <li>Collect deposit or first month payment</li>
          <li>Schedule kickoff meeting</li>
          <li>Begin onboarding process</li>
        </ul>
        
        <h2>Key Sales Metrics</h2>
        <div class="info-card" style="background-color: var(--color-bg-1);">
          <p><strong>Lead to Qualified Prospect:</strong> 30-50% (of leads you speak with are qualified)</p>
          <p><strong>Proposal to Close:</strong> 40-60% (of proposals result in clients)</p>
          <p><strong>Sales Cycle Length:</strong> 2-6 weeks for small/mid-market, 2-4 months for enterprise</p>
          <p><strong>Average Deal Size:</strong> $3,000-7,000/month for most consultants starting out</p>
        </div>
        
        <h2>Client Onboarding Process</h2>
        <p>First 30 days with a new client:</p>
        <ol>
          <li><strong>Kickoff Meeting:</strong> Set expectations, gather access credentials, align on goals</li>
          <li><strong>Discovery &amp; Audit:</strong> Analyze current state (website, content, competitors)</li>
          <li><strong>Strategy Document:</strong> Present your recommended approach and roadmap</li>
          <li><strong>Implementation Begins:</strong> Start executing on quick wins</li>
          <li><strong>First Check-in:</strong> Report early progress and next steps</li>
        </ol>
      </div>
    `,
    5: `
      <div class="content-section">
        <h2>The 90-Day Success Framework</h2>
        <p>Breaking client engagements into 90-day cycles creates clarity, momentum, and measurable results.</p>
        
        <h3>Month 1: Foundation &amp; Quick Wins</h3>
        <ul>
          <li>Complete comprehensive audit (technical, content, competitive)</li>
          <li>Fix critical technical SEO issues</li>
          <li>Implement basic tracking and analytics</li>
          <li>Optimize 5-10 high-priority pages</li>
          <li>Set up reporting dashboard</li>
          <li><strong>Goal:</strong> Show early momentum and build trust</li>
        </ul>
        
        <h3>Month 2: Strategic Implementation</h3>
        <ul>
          <li>Execute content calendar (4-8 pieces)</li>
          <li>Implement schema and structured data</li>
          <li>Begin link building outreach</li>
          <li>Optimize for AI Overviews (if GEO service)</li>
          <li>Set up marketing automation workflows (if included)</li>
          <li><strong>Goal:</strong> Build sustainable growth systems</li>
        </ul>
        
        <h3>Month 3: Optimization &amp; Scaling</h3>
        <ul>
          <li>Analyze what's working, double down</li>
          <li>Expand to additional keyword targets</li>
          <li>Refine content based on performance</li>
          <li>Advanced automation implementations</li>
          <li>Prepare 90-day results report</li>
          <li><strong>Goal:</strong> Demonstrate clear ROI and renewal</li>
        </ul>
        
        <h2>Technical Implementation Stack</h2>
        <p>The tools you'll need to deliver services:</p>
        
        ${DATA.tools.map(tool => `
          <div class="info-card" style="margin-bottom: 12px;">
            <h4>${tool.name} <span style="color: var(--color-text-secondary); font-size: var(--font-size-sm);">[${tool.category}]</span></h4>
            <p>${tool.cost}</p>
          </div>
        `).join('')}
        
        <h2>Monthly Delivery Cadence</h2>
        <p><strong>Week 1:</strong> Analysis, planning, and strategy review</p>
        <p><strong>Week 2-3:</strong> Execution and implementation</p>
        <p><strong>Week 4:</strong> Reporting, client check-in, next month planning</p>
        
        <h2>Measuring Success &amp; ROI</h2>
        <p>Track and report these metrics monthly:</p>
        <ul>
          <li><strong>Organic traffic:</strong> Sessions, users, pages/session</li>
          <li><strong>Rankings:</strong> Position changes for target keywords</li>
          <li><strong>Conversions:</strong> Leads, signups, sales from organic</li>
          <li><strong>Revenue impact:</strong> Attributed revenue from SEO (if trackable)</li>
          <li><strong>Content performance:</strong> Top pages, engagement metrics</li>
          <li><strong>AI visibility:</strong> Mentions in ChatGPT, Perplexity (for GEO clients)</li>
        </ul>
        
        <div class="info-card" style="background-color: var(--color-bg-3);">
          <h4>ROI Storytelling</h4>
          <p>Frame results in business terms:</p>
          <p>"We increased your organic leads by 47% this quarter, which at your $3,000 customer value means approximately $85,000 in new revenue opportunity."</p>
        </div>
      </div>
    `,
    6: `
      <div class="content-section">
        <h2>The Path to Scaling</h2>
        <p>Moving from solo consultant to a sustainable practice requires systems, team, and leverage.</p>
        
        <h2>Revenue Milestones</h2>
        
        <div class="info-card" style="margin-bottom: 16px;">
          <h4>Stage 1: Solo ($5K-15K/month)</h4>
          <p><strong>Clients:</strong> 2-4 retainer clients</p>
          <p><strong>You do:</strong> Everything - sales, delivery, reporting</p>
          <p><strong>Focus:</strong> Prove your model, refine processes</p>
        </div>
        
        <div class="info-card" style="margin-bottom: 16px;">
          <h4>Stage 2: Solo + Contractors ($15K-40K/month)</h4>
          <p><strong>Clients:</strong> 5-8 retainer clients</p>
          <p><strong>You do:</strong> Sales, strategy, client management</p>
          <p><strong>Team does:</strong> Content creation, technical implementation</p>
          <p><strong>Focus:</strong> Systematize delivery, delegate execution</p>
        </div>
        
        <div class="info-card" style="margin-bottom: 16px;">
          <h4>Stage 3: Small Agency ($40K-100K+/month)</h4>
          <p><strong>Clients:</strong> 10-20 retainer clients</p>
          <p><strong>You do:</strong> Strategy, sales leadership, key relationships</p>
          <p><strong>Team:</strong> Account managers, specialists, content team</p>
          <p><strong>Focus:</strong> Build brand, systematize sales, scale operations</p>
        </div>
        
        <h2>Team Building Roadmap</h2>
        <p><strong>First Hire: Content Writer/Creator</strong></p>
        <ul>
          <li>Frees up 10-15 hours per week</li>
          <li>Cost: $1,500-3,000/month (contractor) or $3,000-5,000/month (employee)</li>
          <li>Hire when: You have 4+ clients and content is your bottleneck</li>
        </ul>
        
        <p><strong>Second Hire: Technical SEO Specialist</strong></p>
        <ul>
          <li>Handles audits, implementations, troubleshooting</li>
          <li>Cost: $2,000-4,000/month (contractor) or $4,000-6,000/month (employee)</li>
          <li>Hire when: Technical work is limiting your client capacity</li>
        </ul>
        
        <p><strong>Third Hire: Account Manager</strong></p>
        <ul>
          <li>Manages client relationships, reporting, coordination</li>
          <li>Cost: $3,000-5,000/month (contractor) or $4,000-7,000/month (employee)</li>
          <li>Hire when: You have 8+ clients and client management is taking all your time</li>
        </ul>
        
        <h2>Systems to Implement</h2>
        <ul>
          <li><strong>CRM System:</strong> HubSpot, Pipedrive, or similar to track leads and sales</li>
          <li><strong>Project Management:</strong> Asana, ClickUp, or Monday.com for client work</li>
          <li><strong>Documentation:</strong> Notion or Confluence for processes and SOPs</li>
          <li><strong>Reporting:</strong> Automated dashboard (Data Studio, Looker, or custom)</li>
          <li><strong>Communication:</strong> Slack for internal team, dedicated channels for clients</li>
        </ul>
        
        <h2>Productizing Your Services</h2>
        <p>Create standardized packages that are easy to sell and deliver:</p>
        <ul>
          <li><strong>Fixed scope:</strong> Clear deliverables each month</li>
          <li><strong>Templatized processes:</strong> Same workflow for every client</li>
          <li><strong>Checklists and SOPs:</strong> Anyone on your team can execute</li>
          <li><strong>Automated reporting:</strong> Reduces manual work by 50%+</li>
        </ul>
        
        <div class="info-card" style="background-color: var(--color-bg-1);">
          <h4>Key Insight</h4>
          <p>The goal is to make yourself replaceable in delivery so you can focus on strategy, sales, and growth.</p>
        </div>
      </div>
    `,
    7: `
      <div class="content-section">
        <h2>GEO: Generative Engine Optimization</h2>
        <p>GEO is the next frontier in search optimization. As AI platforms like ChatGPT, Perplexity, Google Gemini, and Claude become primary research tools, businesses need to ensure their content is discovered and recommended by these systems.</p>
        
        <h3>What is GEO?</h3>
        <ul>
          <li>Optimizing content to be cited and referenced by AI systems</li>
          <li>Structuring information for AI comprehension and retrieval</li>
          <li>Building entity authority and topical expertise</li>
          <li>Creating content that AI platforms trust and recommend</li>
        </ul>
        
        <h3>GEO Implementation Checklist</h3>
        <ul>
          <li><strong>Entity Optimization:</strong> Clearly define what your business is, does, and serves</li>
          <li><strong>Structured Data:</strong> Comprehensive schema markup for all content types</li>
          <li><strong>Citation-Worthy Content:</strong> Authoritative, well-sourced, in-depth content</li>
          <li><strong>Topical Authority:</strong> Comprehensive coverage of your subject area</li>
          <li><strong>Brand Mentions:</strong> Get cited in trusted sources that AI systems reference</li>
        </ul>
        
        <h3>Why GEO is a Premium Service</h3>
        <p>GEO commands higher prices ($6K-12K/month) because:</p>
        <ul>
          <li>Few consultants understand it well yet (competitive advantage)</li>
          <li>It requires advanced technical and content expertise</li>
          <li>Results compound over time as AI systems learn to trust your brand</li>
          <li>It's proactive positioning for the future of search</li>
        </ul>
        
        <h2>Adjacent Service Expansion</h2>
        <p>Once you've mastered core SEO, consider expanding into:</p>
        
        <div class="info-card" style="margin-bottom: 16px;">
          <h4>Paid Search (SEM/PPC)</h4>
          <p>Natural complement to SEO, immediate results, high margins</p>
        </div>
        
        <div class="info-card" style="margin-bottom: 16px;">
          <h4>Conversion Rate Optimization</h4>
          <p>Maximize value from traffic you're already driving</p>
        </div>
        
        <div class="info-card" style="margin-bottom: 16px;">
          <h4>Email Marketing Automation</h4>
          <p>Nurture leads captured through SEO and content</p>
        </div>
        
        <div class="info-card" style="margin-bottom: 16px;">
          <h4>Social Media Management</h4>
          <p>Content repurposing and distribution</p>
        </div>
        
        <h2>Building Authority &amp; Thought Leadership</h2>
        <p>Position yourself as the go-to expert:</p>
        
        <h3>Content Marketing</h3>
        <ul>
          <li>Write case studies showcasing client results</li>
          <li>Publish LinkedIn posts on AI SEO trends</li>
          <li>Start a newsletter on AI search and automation</li>
          <li>Create YouTube videos explaining GEO concepts</li>
        </ul>
        
        <h3>Speaking &amp; Teaching</h3>
        <ul>
          <li>Speak at local marketing meetups</li>
          <li>Present webinars for business associations</li>
          <li>Teach workshops on AI SEO fundamentals</li>
          <li>Guest on marketing and business podcasts</li>
        </ul>
        
        <h3>Community Building</h3>
        <ul>
          <li>Join and contribute to marketing communities</li>
          <li>Answer questions on relevant forums and Reddit</li>
          <li>Build relationships with complementary service providers</li>
          <li>Create a referral partner network</li>
        </ul>
        
        <h2>Your 3-Year Vision</h2>
        <p>Think about where you want to be in 36 months:</p>
        
        <div class="info-card" style="background-color: var(--color-bg-5);">
          <h4>Lifestyle Practice</h4>
          <p>5-8 great clients, $180K-300K annual revenue, high margins, work 25 hours/week, minimal team</p>
        </div>
        
        <div class="info-card" style="background-color: var(--color-bg-6);">
          <h4>Small Agency</h4>
          <p>15-25 clients, $500K-1M annual revenue, team of 5-8, systematized delivery, you focus on strategy/sales</p>
        </div>
        
        <div class="info-card" style="background-color: var(--color-bg-7);">
          <h4>Product/Platform</h4>
          <p>Build software, tools, or educational products that scale beyond services</p>
        </div>
        
        <p>There's no "right" answer—choose what aligns with your personal and financial goals.</p>
      </div>
    `
  };
  
  return contents[phaseId] || '<p>Content coming soon...</p>';
}

function getPhaseQuestions(phaseId) {
  const questions = {
    1: [
      { id: 1, question: "Which market segment resonates most with you and your existing network?", type: "select", options: DATA.clientSegments.map(s => s.name), followUp: true },
      { id: 2, question: "What are your top 3 competitors in your desired market?", type: "text", multiline: true },
      { id: 3, question: "What unique advantage could you bring to clients in your chosen niche?", type: "text", multiline: true },
      { id: 4, question: "Rate your confidence in understanding client pain points", type: "scale" },
      { id: 5, question: "What's your primary concern about entering this market?", type: "select", options: ["Too much competition", "Not enough expertise yet", "Don't know where to find clients", "Pricing and positioning", "Delivering results"] }
    ],
    2: [
      { id: 1, question: "Which 3 services would you start with?", type: "checkbox", options: DATA.coreServices.map(s => s.name), max: 3 },
      { id: 2, question: "Which service tier are you most excited about offering?", type: "select", options: DATA.serviceTiers.map(t => t.name) },
      { id: 3, question: "Do you have experience delivering any similar services? If yes, describe.", type: "text", multiline: true },
      { id: 4, question: "What potential challenges do you see in delivering these services?", type: "text", multiline: true },
      { id: 5, question: "Rate your understanding of each core service area (1-10)", type: "multi-scale", services: DATA.coreServices.map(s => s.name) }
    ],
    3: [
      { id: 1, question: "Which pricing model appeals to you most?", type: "select", options: ["Monthly Retainer", "Project-Based", "Hybrid (project + retainer)"] },
      { id: 2, question: "What monthly retainer range are you comfortable targeting?", type: "select", options: ["$2,000-3,500", "$3,500-5,000", "$5,000-7,500", "$7,500-10,000", "$10,000+"] },
      { id: 3, question: "What's your estimated fully-loaded hourly cost? (What you need to earn per hour)", type: "number", prefix: "$" },
      { id: 4, question: "How many hours per week can you dedicate to client work?", type: "number", suffix: "hours" },
      { id: 5, question: "Based on your hourly rate and available hours, what's your target monthly revenue?", type: "calculated" }
    ],
    4: [
      { id: 1, question: "What's your primary sales channel preference?", type: "checkbox", options: DATA.salesChannels.map(c => c.name) },
      { id: 2, question: "How many qualified leads do you currently have access to?", type: "number" },
      { id: 3, question: "Rate your sales closing confidence (1-10)", type: "scale" },
      { id: 4, question: "Do you have a sales process documented?", type: "select", options: ["Yes, fully documented", "Partially documented", "In my head only", "No process yet"], followUp: true },
      { id: 5, question: "Who in your network could be your first 3-5 clients? (Names or types)", type: "text", multiline: true }
    ],
    5: [
      { id: 1, question: "Can you commit to a 90-day engagement structure with clear milestones?", type: "select", options: ["Yes, absolutely", "Yes, with some flexibility", "Prefer different timeframe", "Not sure yet"] },
      { id: 2, question: "Which tools from the implementation stack are you already familiar with?", type: "checkbox", options: DATA.tools.map(t => t.name) },
      { id: 3, question: "Which tools do you need to learn or get training on?", type: "checkbox", options: DATA.tools.map(t => t.name) },
      { id: 4, question: "How will you track and report client ROI?", type: "text", multiline: true },
      { id: 5, question: "Rate your confidence in delivering these services start to finish (1-10)", type: "scale" }
    ],
    6: [
      { id: 1, question: "What's your 12-month revenue target?", type: "number", prefix: "$" },
      { id: 2, question: "Would you hire contractors or team members?", type: "select", options: ["Yes, definitely", "Yes, when needed", "Maybe", "No, prefer solo"] },
      { id: 3, question: "If yes to team, what role would you hire first?", type: "select", options: ["Content Writer/Creator", "Technical SEO Specialist", "Account Manager", "Sales/BD Person", "Virtual Assistant", "Other"] },
      { id: 4, question: "What systems do you need to put in place?", type: "checkbox", options: ["CRM for sales", "Project management", "Documentation/SOPs", "Automated reporting", "Team communication", "Client portal"] },
      { id: 5, question: "By month 12, how many total clients do you want to serve?", type: "number" }
    ],
    7: [
      { id: 1, question: "Are you interested in offering GEO as a premium service?", type: "select", options: ["Yes, very interested", "Yes, but need training first", "Maybe in the future", "No, not for me"] },
      { id: 2, question: "Which adjacent services interest you most?", type: "checkbox", options: ["Paid Search (PPC)", "Conversion Rate Optimization", "Email Marketing", "Social Media Management", "Content Marketing Strategy", "Marketing Analytics"] },
      { id: 3, question: "How will you establish authority in your niche?", type: "checkbox", options: ["Write case studies", "LinkedIn thought leadership", "Speaking at events", "Start a newsletter", "YouTube channel", "Podcast appearances"] },
      { id: 4, question: "What's your 3-year vision for this business? (100-200 words)", type: "text", multiline: true, minChars: 100 },
      { id: 5, question: "What's your #1 priority for the next 30 days?", type: "text", multiline: true }
    ]
  };
  
  return questions[phaseId] || [];
}

function renderPhaseQuestion(question, index, phaseId) {
  const answer = STATE.phaseAnswers[phaseId]?.[question.id];
  
  return `
    <div class="question-card">
      <h3 class="question-title">${index + 1}. ${question.question}</h3>
      ${renderPhaseQuestionInput(question, answer, phaseId)}
    </div>
  `;
}

function renderPhaseQuestionInput(question, value, phaseId) {
  if (question.type === 'select') {
    return `
      <select class="form-control" onchange="answerPhaseQuestion(${phaseId}, ${question.id}, this.value)">
        <option value="">-- Select an option --</option>
        ${question.options.map((opt, idx) => `
          <option value="${opt}" ${value === opt ? 'selected' : ''}>${opt}</option>
        `).join('')}
      </select>
      ${question.followUp && value ? `
        <textarea 
          class="textarea-input" 
          style="margin-top: 12px;" 
          placeholder="Please explain your choice..."
          onchange="answerPhaseQuestion(${phaseId}, ${question.id + 0.1}, this.value)"
        >${STATE.phaseAnswers[phaseId]?.[question.id + 0.1] || ''}</textarea>
      ` : ''}
    `;
  } else if (question.type === 'checkbox') {
    const selected = value || [];
    return `
      <div class="checkbox-group">
        ${question.options.map((opt, idx) => `
          <label class="checkbox-label">
            <input 
              type="checkbox" 
              value="${opt}"
              ${selected.includes(opt) ? 'checked' : ''}
              onchange="answerPhaseCheckbox(${phaseId}, ${question.id}, '${opt}', this.checked, ${question.max || 999})"
            >
            <span>${opt}</span>
          </label>
        `).join('')}
      </div>
    `;
  } else if (question.type === 'text') {
    if (question.multiline) {
      return `
        <textarea 
          class="textarea-input" 
          placeholder="Type your answer here..."
          onchange="answerPhaseQuestion(${phaseId}, ${question.id}, this.value)"
        >${value || ''}</textarea>
        ${question.minChars ? `<div style="font-size: var(--font-size-xs); color: var(--color-text-secondary); margin-top: 4px;">Minimum ${question.minChars} characters</div>` : ''}
      `;
    }
    return `
      <input 
        type="text" 
        class="text-input" 
        placeholder="Type your answer here..."
        value="${value || ''}"
        onchange="answerPhaseQuestion(${phaseId}, ${question.id}, this.value)"
      >
    `;
  } else if (question.type === 'number') {
    return `
      <div style="display: flex; align-items: center; gap: 8px;">
        ${question.prefix ? `<span style="font-weight: var(--font-weight-medium);">${question.prefix}</span>` : ''}
        <input 
          type="number" 
          class="number-input" 
          placeholder="Enter a number"
          value="${value || ''}"
          onchange="answerPhaseQuestion(${phaseId}, ${question.id}, parseFloat(this.value))"
          style="flex: 1;"
        >
        ${question.suffix ? `<span style="font-weight: var(--font-weight-medium);">${question.suffix}</span>` : ''}
      </div>
    `;
  } else if (question.type === 'scale') {
    const currentValue = value !== undefined ? value : 5;
    return `
      <div class="scale-input-container">
        <input 
          type="range" 
          class="scale-input" 
          min="1" 
          max="10" 
          value="${currentValue}"
          oninput="answerPhaseQuestion(${phaseId}, ${question.id}, parseInt(this.value))"
        >
        <div class="scale-labels">
          <span>1 - Low</span>
          <span>10 - High</span>
        </div>
        <div class="scale-value">${currentValue}</div>
      </div>
    `;
  } else if (question.type === 'multi-scale') {
    const values = value || {};
    return `
      <div style="display: flex; flex-direction: column; gap: 16px;">
        ${question.services.map((service, idx) => {
          const sValue = values[service] || 5;
          return `
            <div>
              <div style="font-weight: var(--font-weight-medium); margin-bottom: 8px; font-size: var(--font-size-sm);">${service}</div>
              <div style="display: flex; align-items: center; gap: 12px;">
                <input 
                  type="range" 
                  class="scale-input" 
                  min="1" 
                  max="10" 
                  value="${sValue}"
                  oninput="answerPhaseMultiScale(${phaseId}, ${question.id}, '${service}', parseInt(this.value))"
                  style="flex: 1;"
                >
                <span style="font-weight: var(--font-weight-bold); color: var(--color-primary); min-width: 24px; text-align: center;">${sValue}</span>
              </div>
            </div>
          `;
        }).join('')}
      </div>
    `;
  } else if (question.type === 'calculated') {
    // Calculate based on previous answers
    const hourlyRate = STATE.phaseAnswers[phaseId]?.[3] || 0;
    const hoursPerWeek = STATE.phaseAnswers[phaseId]?.[4] || 0;
    const monthlyTarget = hourlyRate * hoursPerWeek * 4.33;
    return `
      <div class="info-card" style="background-color: var(--color-bg-2);">
        <h4>Calculated Target</h4>
        <p style="font-size: var(--font-size-2xl); font-weight: var(--font-weight-bold); color: var(--color-primary); margin-top: 12px;">
          $${monthlyTarget.toFixed(0).replace(/\B(?=(\d{3})+(?!\d))/g, ",")}/month
        </p>
        <p style="color: var(--color-text-secondary); margin-top: 8px; font-size: var(--font-size-sm);">
          Based on $${hourlyRate}/hour × ${hoursPerWeek} hours/week
        </p>
      </div>
    `;
  }
}

// Action Plan
function renderActionPlan() {
  const allAnswers = STATE.phaseAnswers;
  const phaseScores = calculatePhaseScores();
  
  return `
    <div class="main-content">
      <div class="action-plan">
        <h2>🎯 Your Personalized Action Plan</h2>
        <p style="color: var(--color-text-secondary); margin-bottom: 32px;">
          Based on your responses across all 7 phases, here's your customized roadmap to launch and scale your AI SEO &amp; automation practice.
        </p>
        
        <h3>Readiness Assessment</h3>
        <div class="readiness-scores">
          ${DATA.phases.map((phase, idx) => `
            <div class="score-item">
              <div class="score-label">Phase ${phase.id}</div>
              <div class="score-value">${phaseScores[idx]}/10</div>
            </div>
          `).join('')}
        </div>
        
        ${generatePersonalizedInsights(allAnswers, phaseScores)}
        
        <h3>Next Steps (Priority Order)</h3>
        <ul class="next-steps-list">
          ${generateNextSteps(allAnswers, phaseScores).map(step => `<li>${step}</li>`).join('')}
        </ul>
        
        <h3>Recommended Service Launch</h3>
        ${generateServiceRecommendation(allAnswers)}
        
        <h3>Revenue Projections</h3>
        ${generateRevenueProjection(allAnswers)}
        
        <div class="export-actions">
          <button class="btn btn-primary" onclick="exportActionPlan()">Download Action Plan</button>
          <button class="btn btn-secondary" onclick="restartGuide()">Start Over</button>
        </div>
      </div>
    </div>
  `;
}

function calculatePhaseScores() {
  // Calculate readiness score for each phase based on answers
  const scores = [];
  DATA.phases.forEach((phase, idx) => {
    const questions = getPhaseQuestions(phase.id);
    const answers = STATE.phaseAnswers[phase.id] || {};
    let score = 0;
    let count = 0;
    
    questions.forEach(q => {
      const answer = answers[q.id];
      if (answer !== undefined && answer !== '') {
        if (q.type === 'scale') {
          score += answer;
          count++;
        } else if (q.type === 'multi-scale') {
          const vals = Object.values(answer);
          score += vals.reduce((a, b) => a + b, 0) / vals.length;
          count++;
        } else {
          score += 7; // Default score for answered question
          count++;
        }
      }
    });
    
    scores.push(count > 0 ? Math.round(score / count) : 5);
  });
  
  return scores;
}

function generatePersonalizedInsights(allAnswers, scores) {
  const avgScore = scores.reduce((a, b) => a + b, 0) / scores.length;
  let insight = '';
  
  if (avgScore >= 7) {
    insight = "<p><strong>✅ You're well-prepared!</strong> Your responses indicate strong readiness across most areas. Focus on execution and getting your first clients.</p>";
  } else if (avgScore >= 5) {
    insight = "<p><strong>⚠️ You have a solid foundation.</strong> There are a few areas to strengthen before launching, but you're on the right track.</p>";
  } else {
    insight = "<p><strong>📚 Keep building.</strong> Invest more time in learning and preparation before taking on clients professionally.</p>";
  }
  
  return `<div class="info-card" style="background-color: var(--color-bg-1); margin-bottom: 24px;">${insight}</div>`;
}

function generateNextSteps(allAnswers, scores) {
  const steps = [];
  
  // Find lowest scoring phases
  const lowestScore = Math.min(...scores);
  const lowestPhases = scores.map((s, i) => s === lowestScore ? i : -1).filter(i => i >= 0);
  
  // Add targeted recommendations
  if (scores[0] < 6) {
    steps.push("Deep dive into your target market segment. Research 5-10 potential clients and their specific pain points.");
  }
  
  if (scores[1] < 6) {
    steps.push("Choose your initial 3 services and create detailed service descriptions. Practice delivering them on a test project.");
  }
  
  if (scores[2] < 6) {
    steps.push("Finalize your pricing model. Create 3 clear service tiers with defined deliverables and pricing.");
  }
  
  if (scores[3] < 6) {
    steps.push("Build your sales process. Document your pitch, create a proposal template, and practice your presentation.");
  }
  
  if (scores[4] < 6) {
    steps.push("Set up your tool stack. Get accounts for essential tools and complete training/certification courses.");
  }
  
  if (scores[5] < 6) {
    steps.push("Create your scaling roadmap. Document when you'll hire and what systems you need to implement first.");
  }
  
  if (scores[6] < 6) {
    steps.push("Decide if GEO or adjacent services fit your strategy. If yes, invest in learning these advanced topics.");
  }
  
  // Add universal next steps
  steps.push("Reach out to your top 5 potential first clients this week. Schedule exploratory conversations.");
  steps.push("Set up a simple website or landing page explaining your services.");
  steps.push("Join 2-3 relevant online communities where your target clients hang out.");
  
  return steps.slice(0, 8); // Return top 8 steps
}

function generateServiceRecommendation(allAnswers) {
  // Based on Phase 2 answers
  const phase2 = allAnswers[2] || {};
  const selectedServices = phase2[1] || [];
  const preferredTier = phase2[2];
  
  return `
    <div class="info-card" style="background-color: var(--color-bg-3);">
      <h4>Start with: ${preferredTier || 'SEO Essentials'}</h4>
      <p style="margin-top: 8px;">Based on your experience level and interests, launch with these services:</p>
      <ul style="margin-top: 8px; padding-left: 20px;">
        ${selectedServices.length > 0 ? selectedServices.slice(0, 3).map(s => `<li>${s}</li>`).join('') : '<li>Keyword Research & Analysis</li><li>Content Optimization</li><li>Analytics & Reporting</li>'}
      </ul>
      <p style="margin-top: 12px; color: var(--color-text-secondary); font-size: var(--font-size-sm);">
        Once you've delivered successfully to 3-5 clients, consider expanding your service offerings.
      </p>
    </div>
  `;
}

function generateRevenueProjection(allAnswers) {
  const phase3 = allAnswers[3] || {};
  const phase6 = allAnswers[6] || {};
  
  const hourlyRate = phase3[3] || 100;
  const hoursPerWeek = phase3[4] || 20;
  const targetClients = phase6[5] || 5;
  const retainerRange = phase3[2] || '$3,500-5,000';
  
  // Estimate average monthly revenue per client
  const avgRetainer = 4000; // Middle estimate
  
  const month3Revenue = avgRetainer * Math.min(targetClients, 2);
  const month12Revenue = avgRetainer * targetClients;
  
  return `
    <div class="revenue-projection">
      <div class="projection-row">
        <span class="projection-label">3-Month Target:</span>
        <span class="projection-value">$${month3Revenue.toFixed(0).replace(/\B(?=(\d{3})+(?!\d))/g, ",")}/month</span>
      </div>
      <div class="projection-row">
        <span class="projection-label">12-Month Target:</span>
        <span class="projection-value">$${month12Revenue.toFixed(0).replace(/\B(?=(\d{3})+(?!\d))/g, ",")}/month</span>
      </div>
      <div class="projection-row">
        <span class="projection-label">Annual Revenue (Year 1):</span>
        <span class="projection-value">$${((month3Revenue * 3 + month12Revenue * 9) / 12 * 12).toFixed(0).replace(/\B(?=(\d{3})+(?!\d))/g, ",")}</span>
      </div>
      <p style="color: var(--color-text-secondary); margin-top: 16px; font-size: var(--font-size-sm);">
        Based on ${targetClients} clients at ~$${avgRetainer}/month average retainer. Actual results will vary based on execution.
      </p>
    </div>
  `;
}

// Event handlers
function startPrerequisite() {
  STATE.currentStep = 'prerequisite';
  renderApp();
}

function backToWelcome() {
  STATE.currentStep = 'welcome';
  renderApp();
}

function answerPrerequisite(questionId, value) {
  STATE.prerequisiteAnswers[questionId] = value;
  renderApp();
}

function submitPrerequisite() {
  // Calculate score
  let totalScore = 0;
  DATA.prerequisiteQuestions.forEach(q => {
    const answer = STATE.prerequisiteAnswers[q.id];
    if (answer !== undefined) {
      if (q.type === 'scale') {
        totalScore += answer;
      } else if (q.type === 'multiple_choice') {
        totalScore += q.points[answer];
      }
    }
  });
  
  STATE.prerequisiteScore = totalScore;
  STATE.currentStep = 'results';
  renderApp();
}

function restartAssessment() {
  STATE.prerequisiteAnswers = {};
  STATE.prerequisiteScore = 0;
  STATE.currentStep = 'prerequisite';
  renderApp();
}

function startPhases() {
  STATE.currentStep = 'phases';
  STATE.currentPhase = 0;
  renderApp();
}

function jumpToPhase(index) {
  STATE.currentPhase = index;
  renderApp();
}

function answerPhaseQuestion(phaseId, questionId, value) {
  if (!STATE.phaseAnswers[phaseId]) {
    STATE.phaseAnswers[phaseId] = {};
  }
  STATE.phaseAnswers[phaseId][questionId] = value;
  renderApp();
}

function answerPhaseCheckbox(phaseId, questionId, value, checked, max) {
  if (!STATE.phaseAnswers[phaseId]) {
    STATE.phaseAnswers[phaseId] = {};
  }
  if (!STATE.phaseAnswers[phaseId][questionId]) {
    STATE.phaseAnswers[phaseId][questionId] = [];
  }
  
  const current = STATE.phaseAnswers[phaseId][questionId];
  
  if (checked) {
    if (current.length < max) {
      current.push(value);
    } else {
      alert(`You can select a maximum of ${max} options.`);
      renderApp();
      return;
    }
  } else {
    const index = current.indexOf(value);
    if (index > -1) {
      current.splice(index, 1);
    }
  }
  
  renderApp();
}

function answerPhaseMultiScale(phaseId, questionId, service, value) {
  if (!STATE.phaseAnswers[phaseId]) {
    STATE.phaseAnswers[phaseId] = {};
  }
  if (!STATE.phaseAnswers[phaseId][questionId]) {
    STATE.phaseAnswers[phaseId][questionId] = {};
  }
  STATE.phaseAnswers[phaseId][questionId][service] = value;
  renderApp();
}

function previousPhase() {
  if (STATE.currentPhase > 0) {
    STATE.currentPhase--;
    renderApp();
  }
}

function nextPhase() {
  // Mark current phase as completed
  const currentPhaseId = DATA.phases[STATE.currentPhase].id;
  if (!STATE.completedPhases.includes(currentPhaseId)) {
    STATE.completedPhases.push(currentPhaseId);
  }
  
  if (STATE.currentPhase < DATA.phases.length - 1) {
    STATE.currentPhase++;
    window.scrollTo(0, 0);
    renderApp();
  }
}

function completeGuide() {
  // Mark final phase as completed
  const currentPhaseId = DATA.phases[STATE.currentPhase].id;
  if (!STATE.completedPhases.includes(currentPhaseId)) {
    STATE.completedPhases.push(currentPhaseId);
  }
  
  STATE.currentStep = 'action-plan';
  window.scrollTo(0, 0);
  renderApp();
}

function exportActionPlan() {
  // Generate text version of action plan
  const scores = calculatePhaseScores();
  const avgScore = scores.reduce((a, b) => a + b, 0) / scores.length;
  
  let text = 'AI SEO & AUTOMATION SERVICES - PERSONALIZED ACTION PLAN\n';
  text += '='.repeat(60) + '\n\n';
  text += 'Readiness Assessment:\n';
  DATA.phases.forEach((phase, idx) => {
    text += `Phase ${phase.id}: ${scores[idx]}/10 - ${phase.title}\n`;
  });
  text += `\nOverall Readiness: ${avgScore.toFixed(1)}/10\n\n`;
  
  text += 'Next Steps:\n';
  const steps = generateNextSteps(STATE.phaseAnswers, scores);
  steps.forEach((step, idx) => {
    text += `${idx + 1}. ${step}\n`;
  });
  
  text += '\n' + '='.repeat(60) + '\n';
  text += 'Generated by AI SEO & Automation Services Guide\n';
  text += new Date().toLocaleDateString();
  
  // Create download
  const blob = new Blob([text], { type: 'text/plain' });
  const url = URL.createObjectURL(blob);
  const a = document.createElement('a');
  a.href = url;
  a.download = 'ai-seo-action-plan.txt';
  document.body.appendChild(a);
  a.click();
  document.body.removeChild(a);
  URL.revokeObjectURL(url);
}

function restartGuide() {
  if (confirm('Are you sure you want to start over? All progress will be lost.')) {
    STATE.currentStep = 'welcome';
    STATE.prerequisiteAnswers = {};
    STATE.prerequisiteScore = 0;
    STATE.qualified = false;
    STATE.currentPhase = 0;
    STATE.phaseAnswers = {};
    STATE.completedPhases = [];
    renderApp();
  }
}

function attachEventListeners() {
  // Event listeners are attached inline in the HTML
}

// Initialize on load
if (document.readyState === 'loading') {
  document.addEventListener('DOMContentLoaded', init);
} else {
  init();
}
