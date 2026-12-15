# AI & ML — Complete 210-Day Curriculum

**Student:** 12th Commerce graduate, no prior coding/math background · ~2 hours/day · IICL Advance Diploma in AI & ML (12 months)
**Format:** one standalone interactive HTML lesson per day (`dayN.html`), built one at a time as the student asks for it.

**Legend:** ✅ delivered (file exists in the zip) · 🔲 planned (not yet built)

> Pace is a guide, not a race. If a day feels heavy, the student can spend two real days on one lesson — the *numbering* stays the same.

## At a glance

| Days | Block | Status |
|---|---|---|
| 1–25 | Math foundations (algebra, stats/probability, linear algebra, calculus basics) | ✅ |
| 26–57 | Python programming + NumPy/Pandas/Matplotlib | ✅ |
| 58–85 | Machine learning: fundamentals, regression math, classification, unsupervised, review | ✅ |
| 86–98 | Deep learning: perceptron → backprop → CNN/RNN/Transformer → generative models → deployment | ✅ |
| 99–103 | Finish Phase 4: interpretability, real-code bridge, mini-capstone, gate check | 🔲 |
| 104–117 | Part A: Advanced classical ML (CV, tuning, boosting, ROC, imbalance, time series, recommenders) | 🔲 |
| 118–127 | Part B: SQL & data-analyst skills | 🔲 |
| 128–137 | Part C: Hands-on deep learning coding (PyTorch, optimizers) | 🔲 |
| 138–163 | Part D: NLP & LLMs (prompting, APIs, RAG, fine-tuning, agents, responsible AI) | 🔲 |
| 164–168 | Part E: Reinforcement learning intro | 🔲 |
| 169–190 | Part F: MLOps + three portfolio projects | 🔲 |
| 191–203 | Part G: Career prep & portfolio | 🔲 |
| 204–210 | Final review, capstone presentation, reflection | 🔲 |

## Why the plan differs from the very first draft

The original 210-day plan was written before the course started. As lessons were built, some topics grew deeper (more interactive, more math explained from scratch), and a few topics that real ML work depends on were missing from the first draft. The remaining days (99–210) deliberately fill those gaps:

- **Cross-validation, hyperparameter tuning, gradient boosting (XGBoost/LightGBM), ROC/AUC, advanced imbalance handling, pipelines** — core tabular-ML tools (Part A)
- **Time series and recommender systems** — very common in commerce/business settings (Part A)
- **SQL** — needed in almost every data role (Part B)
- **Running real code** (Colab/PyTorch) — the lessons so far use in-browser simulations to teach ideas; real coding fluency needs real practice (Day 100, Part C)
- **Classical NLP before LLMs, then prompting, APIs, RAG, agents** (Part D)
- **Reinforcement learning intro** — closes the loop on Day 58's three learning types (Part E)
- **Real portfolio projects and career prep** (Parts F–G)

The student/new chat should feel free to reorder or trim Parts based on the student's goals. **Check in around Day 101–103** about direction (e.g., more GenAI-heavy vs. more business-analytics-heavy) before building Day 104+.

## Note on cross-references inside older lessons

A few older lessons refer to earlier days by number and may be off by one in places (for example, Bayes' Theorem is **Day 11** and If/Else is **Day 29** in the delivered files, while some later lessons cite them as Day 12 and Day 30). When in doubt, use the numbering in the tables below — they were generated directly from the delivered files' titles. When building new lessons, cite days using these tables.

---

## PHASE 1 — MATH FOUNDATIONS (Days 1–25)

Algebra → statistics & probability → linear algebra → calculus basics. Everything later (cost functions, gradient descent, dot products, Bayes) leans on this.

| Day | Lesson | Status |
|---|---|---|
| 1 | Numbers, Variables & Linear Equations | ✅ |
| 2 | Functions, f(x) & Plotting by Hand | ✅ |
| 3 | Slope, Intercept & Graphs of Lines | ✅ |
| 4 | Exponents & Logarithms | ✅ |
| 5 | Week 1 Revision: Mixed Algebra Practice | ✅ |
| 6 | Mean, Median & Mode | ✅ |
| 7 | Variance & Standard Deviation | ✅ |
| 8 | Data Distributions & the Normal Curve | ✅ |
| 9 | Probability Basics | ✅ |
| 10 | Conditional Probability | ✅ |
| 11 | Bayes' Theorem | ✅ |
| 12 | Probability Practice Day | ✅ |
| 13 | Correlation vs. Causation | ✅ |
| 14 | Mixed Statistics Practice | ✅ |
| 15 | Phase 1 Complete: Full Revision | ✅ |
| 16 | What Is a Vector? | ✅ |
| 17 | Vector Addition & Scalar Multiplication | ✅ |
| 18 | What Is a Matrix? | ✅ |
| 19 | Matrix Multiplication | ✅ |
| 20 | The Dot Product | ✅ |
| 21 | Identity Matrix & Transpose | ✅ |
| 22 | Linear Algebra Practice Day | ✅ |
| 23 | What Is a Derivative? | ✅ |
| 24 | Gradients & Gradient Descent | ✅ |
| 25 | Phase 1 Final Self-Test | ✅ |

## PHASE 2 — PYTHON PROGRAMMING (Days 26–57)

Core Python → data structures → functions → files/exceptions → OOP → two mini-projects → NumPy, Pandas, Matplotlib → full data-workflow practice.

| Day | Lesson | Status |
|---|---|---|
| 26 | Install Python & VS Code, Hello World | ✅ |
| 27 | Variables & Data Types | ✅ |
| 28 | Operators | ✅ |
| 29 | If/Else Conditionals | ✅ |
| 30 | For Loops | ✅ |
| 31 | While Loops | ✅ |
| 32 | Break & Continue | ✅ |
| 33 | Loop Practice: Patterns & Sums | ✅ |
| 34 | Lists: Creating, Indexing & Slicing | ✅ |
| 35 | List Methods | ✅ |
| 36 | Tuples & Sets | ✅ |
| 37 | Dictionaries | ✅ |
| 38 | Functions: Defining, Calling, Parameters | ✅ |
| 39 | Return Values & Default Arguments | ✅ |
| 40 | *args & **kwargs | ✅ |
| 41 | Lambda Functions, map() & filter() | ✅ |
| 42 | String Manipulation | ✅ |
| 43 | File Handling | ✅ |
| 44 | Exception Handling | ✅ |
| 45 | Classes & Objects | ✅ |
| 46 | Constructors (__init__) | ✅ |
| 47 | Inheritance | ✅ |
| 48 | OOP Practice: Build a Library System | ✅ |
| 49 | Mini Project: Number Guessing Game | ✅ |
| 50 | Mini Project: Console To-Do List | ✅ |
| 51 | NumPy: Arrays & Vectorized Math | ✅ |
| 52 | Pandas: Series & DataFrames | ✅ |
| 53 | Pandas: Reading CSVs, Filtering & Sorting | ✅ |
| 54 | Missing & Imbalanced Data | ✅ |
| 55 | Matplotlib: Line & Bar Charts | ✅ |
| 56 | Scatter Plots & Histograms | ✅ |
| 57 | Full Data Workflow Practice | ✅ |

## PHASE 3 — MACHINE LEARNING (Days 58–85)

ML fundamentals → regression math → first real model → six classifiers → unsupervised learning → anomaly detection → full review.

| Day | Lesson | Status |
|---|---|---|
| 58 | What Is Machine Learning? | ✅ |
| 59 | The ML Workflow | ✅ |
| 60 | Train/Test Split, Overfitting & Underfitting | ✅ |
| 61 | Evaluation Metrics | ✅ |
| 62 | Feature Engineering: Encoding & Scaling | ✅ |
| 63 | ML Fundamentals Practice | ✅ |
| 64 | The Hypothesis & Cost Function | ✅ |
| 65 | Gradient Descent for Linear Regression | ✅ |
| 66 | Learning Rate & Convergence | ✅ |
| 67 | Multiple Linear Regression | ✅ |
| 68 | Polynomial Regression | ✅ |
| 69 | Regularization: Ridge & Lasso | ✅ |
| 70 | Regression Math Practice | ✅ |
| 71 | Your First Complete Model | ✅ |
| 72 | Logistic Regression | ✅ |
| 73 | K-Nearest Neighbors | ✅ |
| 74 | Decision Trees | ✅ |
| 75 | Random Forests | ✅ |
| 76 | Classifier Comparison Practice | ✅ |
| 77 | Naive Bayes | ✅ |
| 78 | Support Vector Machines | ✅ |
| 79 | Classification Capstone | ✅ |
| 80 | Unsupervised Learning: K-Means Clustering | ✅ |
| 81 | Hierarchical Clustering | ✅ |
| 82 | PCA: Dimensionality Reduction | ✅ |
| 83 | Unsupervised Learning Practice | ✅ |
| 84 | Anomaly Detection | ✅ |
| 85 | Phase 3 Comprehensive Review | ✅ |

## PHASE 4 — NEURAL NETWORKS & DEEP LEARNING (Days 86–98 delivered, continues to Day 103)

Perceptron → MLP → backprop → training practice → CNN/RNN/Transformer → regularization → transfer learning → checkpoint → generative models → deployment.

| Day | Lesson | Status |
|---|---|---|
| 86 | The Perceptron | ✅ |
| 87 | Multi-Layer Perceptrons | ✅ |
| 88 | Backpropagation | ✅ |
| 89 | Loss Curves, Batches & Epochs in Practice | ✅ |
| 90 | Convolutional Neural Networks | ✅ |
| 91 | Recurrent Neural Networks | ✅ |
| 92 | Transformers & Attention | ✅ |
| 93 | Dropout & Batch Normalization | ✅ |
| 94 | Transfer Learning & Pretrained Models | ✅ |
| 95 | Phase 4 Architectures Checkpoint | ✅ |
| 96 | Autoencoders | ✅ |
| 97 | VAEs & GANs | ✅ |
| 98 | Deploying & Monitoring Models | ✅ |

## PHASE 4 (continued) — FINISH DEEP LEARNING (Days 99–103)

Closes Phase 4 with interpretability, a real-code bridge, a mini-capstone, and a gate check.

| Day | Lesson | What it covers / interactive idea | Status |
|---|---|---|---|
| 99 | Model Interpretability: SHAP & LIME | Why black boxes are a problem (lending, healthcare, regulation); global vs. local explanations; permutation importance; SHAP as fair credit-splitting among features; LIME as a local linear surrogate. Interactive idea: a tiny model where the student computes exact Shapley values by enumerating feature coalitions. | 🔲 |
| 100 | Real-Python Bridge: Google Colab | IMPORTANT: so far, code has run in browser simulations. This day moves the student to a REAL environment (Colab): upload a CSV, rerun the Day 71 pipeline and Day 79 capstone in genuine sklearn, read real error messages. Interactive idea: guided checklist + 'common error decoder' (paste an error, see what it means). If the student already codes locally, make this a deeper Colab/GPU/Jupyter workflow day instead. | 🔲 |
| 101 | DL Mini-Capstone I: Image Classifier | Frame the problem, load a small image dataset, apply transfer learning (Day 94), train, read loss curves (Day 89). Interactive idea: a project planner with a decision checklist and a curve-diagnosis mini-game. | 🔲 |
| 102 | DL Mini-Capstone II: Evaluate, Explain, Plan Deployment | Confusion matrix on images, error analysis, Grad-CAM idea ('where did the CNN look?'), save the model, sketch the serving plan from Day 98, write a one-page summary. | 🔲 |
| 103 | Phase 4 Comprehensive Review (Gate Check, Days 58–102) | MILESTONE day (use Day 85/95 template): master map of Phases 3–4, 'choose the model + diagnose the problem' scenario game, 16 mixed problems, 16-question gate check. | 🔲 |

## PART A — ADVANCED CLASSICAL ML (Days 104–117)

Gap-fill: these are heavily used in real business ML (especially on tabular data) and were not covered in Phase 3. Cross-validation, tuning, boosting, ROC/AUC, imbalance handling, pipelines, time series, recommenders.

| Day | Lesson | What it covers / interactive idea | Status |
|---|---|---|---|
| 104 | Cross-Validation | Why one train/test split is noisy; k-fold and stratified k-fold; leakage inside CV (fit scaler inside each fold); cross_val_score. Interactive: animated k-fold splitter + score spread. | 🔲 |
| 105 | Hyperparameter Tuning: Grid & Random Search | Hyperparameters vs. parameters; GridSearchCV, RandomizedSearchCV; overfitting the validation set; nested thinking. Interactive: search-space heatmap on a real tiny model. | 🔲 |
| 106 | scikit-learn Pipelines & ColumnTransformer | Bundle encode → scale → model into one object; prevents leakage; saves cleanly for Day 98-style deployment. Interactive: pipeline builder. | 🔲 |
| 107 | Boosting I: AdaBoost & the Gradient Boosting Idea | Bagging (Day 75) vs. boosting: models fixing previous models' mistakes; residual-fitting view (links to Day 64 residuals). Interactive: watch boosting rounds reduce error step by step. | 🔲 |
| 108 | Boosting II: XGBoost & LightGBM in Practice | Why these dominate tabular competitions; key hyperparameters (learning rate, depth, n_estimators, subsample); early stopping (Day 89 link). Interactive: parameter explorer on a real boosted model. | 🔲 |
| 109 | Ensembles Summary: Bagging vs. Boosting vs. Stacking | When each wins; variance vs. bias framing; stacking/blending basics. | 🔲 |
| 110 | ROC Curves, AUC & Precision-Recall Curves | Threshold-free evaluation; when PR beats ROC (imbalance); link to Day 61 and Day 72 thresholds. Interactive: draggable threshold tracing the ROC curve live. | 🔲 |
| 111 | Imbalanced Data, Advanced | Class weights, SMOTE/oversampling (and why oversampling must happen inside CV folds), threshold tuning, cost-sensitive thinking; revisits Day 54 and Day 61. | 🔲 |
| 112 | Advanced Feature Engineering & Selection | Dates/time features, interactions, target encoding (and its leakage danger), binning, log transforms (Day 4), filter/wrapper/embedded selection (Day 69 Lasso link). | 🔲 |
| 113 | Time Series I: Trend, Seasonality & Time-Based Splits | Why random splits break time series; decomposition; train on past, test on future. Interactive: decomposition explorer. | 🔲 |
| 114 | Time Series II: Forecasting | Lag/rolling features + ML models; ARIMA/Prophet at a conceptual level; forecast error metrics (MAE/MAPE); link to Day 91 RNNs. Interactive: forecast vs. actual with adjustable lags. | 🔲 |
| 115 | Recommender Systems | Content-based vs. collaborative filtering; user-item matrix (Day 18); similarity (Day 20); matrix factorization idea; cold-start problem. Interactive: tiny recommender on a user-item grid. | 🔲 |
| 116 | Practice Day: Tabular ML, Mixed | Practice-day template: 12 mixed problems across Days 104–115, progress tracker. | 🔲 |
| 117 | Checkpoint: Advanced Classical ML Review | Milestone-style review with 'pick the technique' scenario game. | 🔲 |

## PART B — SQL & DATA-ANALYST SKILLS (Days 118–127)

Gap-fill: nearly every business data role (and most ML jobs) needs SQL. Commerce background makes this a natural strength to build.

| Day | Lesson | What it covers / interactive idea | Status |
|---|---|---|---|
| 118 | Databases & SQL Basics: SELECT, WHERE | Tables, rows, columns, primary keys; SELECT/FROM/WHERE/ORDER BY/LIMIT; compare with Pandas filtering (Day 53). Interactive: in-browser SQL playground (e.g., sql.js from cdnjs) on a small sales database. | 🔲 |
| 119 | Aggregation: GROUP BY & HAVING | COUNT/SUM/AVG/MIN/MAX; GROUP BY vs. Pandas groupby; WHERE vs. HAVING. Business queries on sales/customers. | 🔲 |
| 120 | JOINs | INNER/LEFT/RIGHT/FULL joins; one-to-many; join mistakes that silently duplicate rows. Interactive: Venn-style join visualizer + live results. | 🔲 |
| 121 | Subqueries & CTEs | Nested queries, WITH clauses for readable multi-step analysis. | 🔲 |
| 122 | Window Functions | ROW_NUMBER, RANK, running totals, LAG/LEAD (links to time-series lag features, Day 114). | 🔲 |
| 123 | SQL + Pandas Together | pd.read_sql, pushing work to the database vs. Pandas, building an ML feature table from SQL. | 🔲 |
| 124 | SQL Practice Day: Business Queries | Practice-day template: 12 realistic business questions (revenue by region, churn cohorts, top customers). | 🔲 |
| 125 | Real-World Data Cleaning | Dates, duplicates, inconsistent categories, outliers, unit mismatches; documenting cleaning decisions. | 🔲 |
| 126 | A Systematic EDA Workflow | Repeatable checklist: shape, types, missingness, distributions, relationships, target leakage hunt; profiling tools. | 🔲 |
| 127 | Data Storytelling & Dashboards | Chart choice, seaborn/plotly, telling a business story with data; dashboard concepts. Revisits Days 55–56. | 🔲 |

## PART C — HANDS-ON DEEP LEARNING CODING (Days 128–137)

Phase 4 taught the ideas with in-browser demos. This part builds real coding fluency in PyTorch (and Keras comparisons) on Colab.

| Day | Lesson | What it covers / interactive idea | Status |
|---|---|---|---|
| 128 | PyTorch I: Tensors & Autograd | Tensors vs. NumPy arrays (Day 51); autograd computing gradients automatically (Day 88 made real). Interactive: manual-vs-autograd gradient comparison. | 🔲 |
| 129 | PyTorch II: Building & Training an MLP | nn.Module, loss, optimizer, the training loop line by line; map each line to Days 64–65, 87–88. | 🔲 |
| 130 | PyTorch III: A CNN for Image Classification | Conv/pool/flatten in code; shapes tracking (the #1 beginner stumbling block). Interactive: tensor-shape calculator through a CNN. | 🔲 |
| 131 | Data Loading & Augmentation | Dataset/DataLoader, batching (Day 89), image augmentation as regularization (Day 93 link). | 🔲 |
| 132 | Optimizers: Momentum, RMSprop & Adam | Finally explain what 'adam' has meant in all the Keras snippets. Interactive: race optimizers on a loss surface. | 🔲 |
| 133 | Learning-Rate Schedules, Initialization & Training Tricks | LR decay/warmup, weight init, gradient clipping (Day 91 vanishing/exploding link), mixed precision at a glance. | 🔲 |
| 134 | Sequence Models in Practice | LSTM/GRU on text or time-series data in real code; padding, masking, embeddings layer. | 🔲 |
| 135 | Experiment Hygiene: Seeds, Reproducibility, GPUs | Random seeds, saving checkpoints, logging runs, using GPU on Colab, avoiding 'it worked once' results. | 🔲 |
| 136 | Practice Day: Deep Learning Coding | Practice-day template: shape puzzles, loop debugging, read-the-curve exercises. | 🔲 |
| 137 | Checkpoint: Hands-On Deep Learning Review | Milestone-style review + scenario game. | 🔲 |

## PART D — NLP & LARGE LANGUAGE MODELS (Days 138–163)

Classical NLP first (so embeddings and Transformers make sense), then modern LLM skills: prompting, APIs, RAG, fine-tuning, agents, multimodal, responsible AI.

| Day | Lesson | What it covers / interactive idea | Status |
|---|---|---|---|
| 138 | NLP Basics: Text Preprocessing & Tokenization | Lowercasing, stop words, stemming/lemmatization, tokens vs. words; why tokenization matters for LLMs later. | 🔲 |
| 139 | Bag of Words & TF-IDF | Turning text into numbers; TF-IDF intuition (log from Day 4); sparse vectors. Interactive: live TF-IDF calculator. | 🔲 |
| 140 | Text Classification with Classical ML | Spam/sentiment with Naive Bayes (Day 77) and logistic regression (Day 72) on TF-IDF features. | 🔲 |
| 141 | Word Embeddings & Cosine Similarity | word2vec idea (words as vectors, Day 16); cosine similarity from the dot product (Day 20). Interactive: embedding-arithmetic explorer on a small hand-built vector set (label ILLUSTRATIVE if not computed). | 🔲 |
| 142 | Sentence Embeddings & Semantic Search | Embedding whole sentences; nearest-neighbor search (Day 73 link); foundation for RAG. | 🔲 |
| 143 | Pretrained Transformers with Hugging Face | pipelines for sentiment, NER, summarization; model hubs; using BERT-style models (Day 92 link). | 🔲 |
| 144 | Fine-Tuning a Transformer for Classification | Transfer learning (Day 94) applied to text; small-data fine-tuning; evaluation. | 🔲 |
| 145 | NLP Practice Day | Practice-day template across Days 138–144. | 🔲 |
| 146 | What LLMs Are: Next-Token Prediction & Context Windows | Autoregressive generation, tokens, context window, temperature/sampling intuition (softmax from Day 92). Interactive: next-token probability sampler with temperature slider. | 🔲 |
| 147 | How LLMs Are Trained | Pretraining, instruction tuning, RLHF at a conceptual level; why scale matters; honest limits of what's publicly known. | 🔲 |
| 148 | LLM Capabilities & Limits | Hallucination, knowledge cutoffs, reasoning limits, why confident wrong answers happen; verifying outputs. | 🔲 |
| 149 | Prompt Engineering I | Clear instructions, roles, examples (zero/few-shot), output formatting. Interactive: prompt critique game. | 🔲 |
| 150 | Prompt Engineering II | Chain-of-thought, decomposition, structured/JSON outputs, system prompts, prompt injection awareness. | 🔲 |
| 151 | Using LLM APIs in Practice | Real client code, messages format, temperature/top-p, token counting and cost thinking, error handling, rate limits. (Check current provider docs — APIs change.) | 🔲 |
| 152 | Evaluating LLM Outputs | Test sets of prompts, rubric grading, LLM-as-judge and its biases, regression testing prompts. | 🔲 |
| 153 | Practice/Checkpoint: Prompting & APIs | Practice-day template. | 🔲 |
| 154 | RAG I: Chunking, Embeddings & Vector Search | Why RAG exists (Day 148 limits); chunking strategies; similarity search. | 🔲 |
| 155 | RAG II: Vector Databases & Building the Pipeline | Index, retrieve, stuff context, generate; a working minimal pipeline. | 🔲 |
| 156 | RAG III: Evaluation & Failure Modes | Retrieval quality vs. generation quality, grounding/citations, common failures. | 🔲 |
| 157 | Prompting vs. RAG vs. Fine-Tuning | Decision framework (extends Day 94); LoRA/PEFT concept; cost and maintenance tradeoffs. | 🔲 |
| 158 | AI Agents & Tool Use I | Function calling, tools, the observe-think-act loop. | 🔲 |
| 159 | AI Agents & Tool Use II | Multi-step workflows, memory, guardrails, why agents fail, human-in-the-loop. | 🔲 |
| 160 | Multimodal Models & Diffusion Models | Vision-language models; diffusion intuition (name-dropped on Day 97); generation vs. understanding. | 🔲 |
| 161 | Responsible AI I: Bias & Fairness | Where bias enters (data, labels, metrics); fairness metrics at a conceptual level; lending/hiring examples. | 🔲 |
| 162 | Responsible AI II: Safety, Security, Privacy & Regulation | Prompt injection, data leakage, privacy basics, overview of AI/data-protection regulation (e.g., EU AI Act; India's DPDP Act) — verify current status when teaching. | 🔲 |
| 163 | Checkpoint: Generative AI Review | Milestone-style review + 'choose prompting/RAG/fine-tuning/agent' scenario game. | 🔲 |

## PART E — REINFORCEMENT LEARNING INTRO (Days 164–168)

Closes the loop on Day 58's three learning types, and links to RLHF and business decision-making (bandits, A/B testing).

| Day | Lesson | What it covers / interactive idea | Status |
|---|---|---|---|
| 164 | RL Basics: Agent, Environment, Reward | States, actions, rewards, policies; exploration vs. exploitation. | 🔲 |
| 165 | Q-Learning on a Grid World | Q-table, Bellman update (builds on gradient-style incremental updates). Interactive: live trainable grid-world agent. | 🔲 |
| 166 | Deep RL at a Glance | DQN and policy gradients conceptually; why RL is hard and data-hungry. | 🔲 |
| 167 | Bandits, A/B Testing & RL in Business | Multi-armed bandits for pricing/ad testing; RLHF link to Day 147. | 🔲 |
| 168 | RL Practice & Checkpoint | Practice-day template. | 🔲 |

## PART F — MLOPS & PORTFOLIO PROJECTS (Days 169–190)

Turn skills into shippable work: tooling days first, then three end-to-end portfolio projects.

| Day | Lesson | What it covers / interactive idea | Status |
|---|---|---|---|
| 169 | Git & GitHub for ML Work | Commits, branches, pull requests, .gitignore for data/models; hands-on in a real repo. | 🔲 |
| 170 | Experiment Tracking | Why notebooks lose history; MLflow / Weights & Biases concepts; comparing runs. | 🔲 |
| 171 | Serving a Model with FastAPI (Hands-On) | Make Day 98's serving sketch real: run a local API, call it, test it. | 🔲 |
| 172 | Docker & Containers | Why 'works on my machine' fails; packaging a model service. | 🔲 |
| 173 | Cloud Basics for ML | Overview of major cloud ML options, cost awareness, free tiers; when NOT to use the cloud. | 🔲 |
| 174 | Monitoring, CI/CD & Automated Retraining | Extends Day 98: drift alerts, scheduled retraining, rollback. | 🔲 |
| 175 | MLOps Checkpoint | Practice/review template. | 🔲 |
| 176 | Project 1 (Tabular Business Case) — Day 1: Framing & EDA | Pick a commerce-flavored problem (churn, credit risk, sales forecasting); define success metric BEFORE modeling (Day 79 lesson). | 🔲 |
| 177 | Project 1 — Day 2: Features & Baselines | Pipelines (Day 106), baseline, simple models. | 🔲 |
| 178 | Project 1 — Day 3: Tuning, Evaluation & Interpretation | CV (104), boosting (108), SHAP (99), threshold choice tied to business cost. | 🔲 |
| 179 | Project 1 — Day 4: Write-Up & Deployment Plan | Business write-up (1–2 pages), README, saved pipeline, API stub. | 🔲 |
| 180 | Project 2 (Deep Learning) — Day 1: Problem & Data | Image or text task; data quality and splits. | 🔲 |
| 181 | Project 2 — Day 2: Transfer-Learning Model | Build, train, track experiments (170). | 🔲 |
| 182 | Project 2 — Day 3: Evaluation & Error Analysis | Loss curves, confusion matrix, failure case review, interpretability. | 🔲 |
| 183 | Project 2 — Day 4: Write-Up & Demo | Short demo app/notebook + README. | 🔲 |
| 184 | Project 3 (GenAI App) — Day 1: Define the RAG Use Case | Choose a document set (e.g., a business policy or product catalog); success criteria. | 🔲 |
| 185 | Project 3 — Day 2: Ingestion & Retrieval | Chunking, embeddings, vector store. | 🔲 |
| 186 | Project 3 — Day 3: Generation & Prompting | Prompt design, grounding, citations. | 🔲 |
| 187 | Project 3 — Day 4: Evaluation & Failure Handling | Test question set, hallucination checks, guardrails. | 🔲 |
| 188 | Project 3 — Day 5: Demo & Write-Up | Simple UI, README, limitations section. | 🔲 |
| 189 | Project Polish Day | Fix READMEs, clean repos, add screenshots, reproducibility check. | 🔲 |
| 190 | Projects Showcase Review | Walk through all three projects as if presenting; identify the best two for the portfolio. | 🔲 |

## PART G — CAREER PREP & PORTFOLIO (Days 191–203)

Framing a commerce background plus ML skills as a strength; interview readiness calibrated to what this course actually covers.

| Day | Lesson | What it covers / interactive idea | Status |
|---|---|---|---|
| 191 | Portfolio Strategy & GitHub Profile | What recruiters look at; picking and ordering projects. | 🔲 |
| 192 | README & Case-Study Writing | Problem → approach → result → limits; business-first language. | 🔲 |
| 193 | Resume for ML from a Commerce Background | Turning domain knowledge into an advantage; project-focused resume structure. | 🔲 |
| 194 | LinkedIn & Online Presence | Profile, posting about projects, networking basics. | 🔲 |
| 195 | Kaggle & Competitions: How to Start | Using Kaggle to practice; reading winning notebooks; avoiding leaderboard obsession. | 🔲 |
| 196 | Interview Prep I: Statistics & Math Questions | Questions drawn from Phase 1 (Bayes, variance, distributions, dot products, gradients). | 🔲 |
| 197 | Interview Prep II: ML Concept Questions | Overfitting, metrics, regularization, bias-variance, model choice — explained out loud. | 🔲 |
| 198 | Interview Prep III: Coding & SQL Questions | Pandas/SQL/Python exercises at an entry level. | 🔲 |
| 199 | Interview Prep IV: Case Questions & Business Sense | Framing ML problems, metrics tied to cost, 'would you even use ML here?' | 🔲 |
| 200 | Mock Interview Day | Timed mixed-question mock with self-scoring. | 🔲 |
| 201 | The Roles Landscape | Data analyst vs. data scientist vs. ML engineer vs. AI engineer vs. analytics engineer; which skills map to which (no salary claims — check current market sources). | 🔲 |
| 202 | Staying Current | Reading papers gently, newsletters, communities, how to evaluate hype. | 🔲 |
| 203 | Certifications, Diploma Alignment & Next Learning Paths | Aligning with the IICL diploma; what to learn after this plan. | 🔲 |

## FINAL WRAP-UP (Days 204–210)

Spaced full-course review, final presentation, reflection.

| Day | Lesson | What it covers / interactive idea | Status |
|---|---|---|---|
| 204 | Full Review: Math & Python | Phase 1–2 recall + spaced practice. | 🔲 |
| 205 | Full Review: Classical ML | Phase 3 + Part A recall. | 🔲 |
| 206 | Full Review: Deep Learning | Phase 4 + Part C recall. | 🔲 |
| 207 | Full Review: GenAI, RL & MLOps | Part D–F recall. | 🔲 |
| 208 | Final Capstone Presentation Prep | Choose best project; rehearse a 5-minute explanation for a non-technical audience. | 🔲 |
| 209 | Final Capstone Presentation Day | Present as if to an employer; self-critique. | 🔲 |
| 210 | Reflection & Personal Roadmap | What was hardest, what was most exciting; a personalized 6-month 'what next' plan written with the student. | 🔲 |

---

## Running rules for every future lesson (summary — full detail in HANDOFF_AND_ROADMAP.md)

1. One day at a time, only when the student asks ("day 99").
2. Same visual theme and lesson structure as the delivered files; reconnect each concept to earlier days **by number**, using the tables above.
3. Interactive tools should perform real computation whenever feasible; tag anything simplified as ILLUSTRATIVE.
4. Be honest about limitations and uncertainty; keep checking facts that change over time (APIs, regulations, tools) before teaching them.
5. Practice days roughly every 6–8 days; milestone/review days at the end of each block.
