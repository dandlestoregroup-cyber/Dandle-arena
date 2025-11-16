-- DANDLE ARENA™ Database Schema
-- Supabase PostgreSQL Schema

-- Create UUID extension if not exists
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Branches table
CREATE TABLE branches (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name TEXT NOT NULL,
  location TEXT,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Users table (Victory Champions, managers, admin, finance)
CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  email TEXT NOT NULL UNIQUE,
  full_name TEXT,
  username TEXT UNIQUE,
  role TEXT CHECK (role IN ('rep', 'manager', 'admin', 'finance')),
  branch_id UUID REFERENCES branches(id),
  has_completed_onboarding BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Orders table
CREATE TABLE orders (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  rep_id UUID REFERENCES users(id),
  product_sku TEXT NOT NULL,
  configuration JSONB,
  total_amount DECIMAL(10,2),
  rep_commission DECIMAL(10,2),
  manager_commission DECIMAL(10,2),
  status TEXT DEFAULT 'new' CHECK (status IN ('new', 'confirmed', 'processing', 'shipped', 'delivered')),
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Points tracking
CREATE TABLE points (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES users(id),
  action_type TEXT CHECK (action_type IN (
    'Closing a Deal',
    'Story Featured',
    '90%+ Quiz',
    'Action Challenge',
    'Submit Story',
    'Correct Quiz Answer',
    'Daily Login'
  )),
  points INTEGER,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Quiz questions
CREATE TABLE questions (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  day INTEGER CHECK (day IN (1, 2, 3, 4, 5)),
  question_text TEXT NOT NULL,
  options JSONB NOT NULL,
  correct_answer TEXT NOT NULL,
  explanation TEXT,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Quiz answers
CREATE TABLE quiz_answers (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES users(id),
  question_id UUID REFERENCES questions(id),
  answer TEXT,
  is_correct BOOLEAN,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Quiz progress
CREATE TABLE quiz_progress (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES users(id),
  day INTEGER,
  score INTEGER DEFAULT 0,
  completed_at TIMESTAMP
);

-- Action challenges
CREATE TABLE action_challenges (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES users(id),
  description TEXT NOT NULL,
  status TEXT DEFAULT 'pending' CHECK (status IN ('pending', 'approved', 'rejected')),
  approved_by UUID REFERENCES users(id),
  points_awarded INTEGER DEFAULT 0,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Stories submission
CREATE TABLE stories (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES users(id),
  title TEXT NOT NULL,
  content TEXT NOT NULL,
  is_featured BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Products table
CREATE TABLE products (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  sku TEXT UNIQUE NOT NULL,
  name TEXT NOT NULL,
  description TEXT,
  manual_price DECIMAL(10,2),
  power_price DECIMAL(10,2),
  features JSONB,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Leaderboard view
CREATE OR REPLACE VIEW leaderboard AS
SELECT
  u.id,
  u.full_name,
  u.username,
  b.name as branch_name,
  COALESCE(SUM(p.points), 0) as total_points,
  COUNT(DISTINCT o.id) as total_orders,
  COALESCE(SUM(o.rep_commission), 0) as total_commission
FROM users u
LEFT JOIN branches b ON u.branch_id = b.id
LEFT JOIN points p ON u.id = p.user_id
LEFT JOIN orders o ON u.id = o.rep_id
WHERE u.role = 'rep'
GROUP BY u.id, u.full_name, u.username, b.name
ORDER BY total_points DESC;

-- Enable Row Level Security (RLS)
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE points ENABLE ROW LEVEL SECURITY;
ALTER TABLE quiz_answers ENABLE ROW LEVEL SECURITY;
ALTER TABLE quiz_progress ENABLE ROW LEVEL SECURITY;
ALTER TABLE action_challenges ENABLE ROW LEVEL SECURITY;
ALTER TABLE stories ENABLE ROW LEVEL SECURITY;

-- RLS Policies

-- Users: Can read own profile, managers can read their branch users, admin can read all
CREATE POLICY users_policy ON users FOR ALL
USING (
  auth.uid() = id OR
  EXISTS (
    SELECT 1 FROM users
    WHERE id = auth.uid()
    AND role IN ('admin', 'manager')
  )
);

-- Orders: Reps can see own orders, managers/admin/finance can see all
CREATE POLICY orders_policy ON orders FOR ALL
USING (
  rep_id = auth.uid() OR
  EXISTS (
    SELECT 1 FROM users
    WHERE id = auth.uid()
    AND role IN ('admin', 'manager', 'finance')
  )
);

-- Points: Users can see own points, managers/admin can see all
CREATE POLICY points_policy ON points FOR SELECT
USING (
  user_id = auth.uid() OR
  EXISTS (
    SELECT 1 FROM users
    WHERE id = auth.uid()
    AND role IN ('admin', 'manager')
  )
);

-- Questions: Everyone can read questions
CREATE POLICY read_questions ON questions FOR SELECT USING (true);

-- Quiz answers: Users can see own answers, managers/admin can see all
CREATE POLICY quiz_answers_policy ON quiz_answers FOR ALL
USING (
  user_id = auth.uid() OR
  EXISTS (
    SELECT 1 FROM users
    WHERE id = auth.uid()
    AND role IN ('admin', 'manager')
  )
);

-- Quiz progress: Users can see own progress, managers/admin can see all
CREATE POLICY quiz_progress_policy ON quiz_progress FOR ALL
USING (
  user_id = auth.uid() OR
  EXISTS (
    SELECT 1 FROM users
    WHERE id = auth.uid()
    AND role IN ('admin', 'manager')
  )
);

-- Action challenges: Users can see own challenges, managers/admin can see all
CREATE POLICY action_challenges_policy ON action_challenges FOR ALL
USING (
  user_id = auth.uid() OR
  EXISTS (
    SELECT 1 FROM users
    WHERE id = auth.uid()
    AND role IN ('admin', 'manager')
  )
);

-- Stories: Everyone can read stories, users can create/update own
CREATE POLICY stories_read ON stories FOR SELECT USING (true);
CREATE POLICY stories_write ON stories FOR INSERT WITH CHECK (user_id = auth.uid());
CREATE POLICY stories_update ON stories FOR UPDATE USING (user_id = auth.uid());

-- Create indexes for performance
CREATE INDEX idx_orders_rep_id ON orders(rep_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_points_user_id ON points(user_id);
CREATE INDEX idx_points_action_type ON points(action_type);
CREATE INDEX idx_quiz_answers_user_id ON quiz_answers(user_id);
CREATE INDEX idx_action_challenges_user_id ON action_challenges(user_id);
CREATE INDEX idx_action_challenges_status ON action_challenges(status);
CREATE INDEX idx_stories_user_id ON stories(user_id);
CREATE INDEX idx_stories_featured ON stories(is_featured);

-- Create triggers for updated_at timestamps
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER update_orders_updated_at BEFORE UPDATE ON orders
FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_action_challenges_updated_at BEFORE UPDATE ON action_challenges
FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();