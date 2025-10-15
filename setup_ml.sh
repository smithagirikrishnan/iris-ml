#!/bin/zsh

echo "🚀 Setting up ML project..."

# 1️⃣ Ensure a Projects folder exists and you own it
mkdir -p ~/Projects
sudo chown -R $USER ~/Projects

# 2️⃣ Create project folder
cd ~/Projects || exit
mkdir -p iris-ml
cd iris-ml || exit

# 3️⃣ Check for conda
if ! command -v conda &>/dev/null; then
  echo "⚠️  Conda not found. Installing Miniconda via Homebrew..."
  brew install --cask miniconda
  conda init zsh
  source ~/.zshrc
fi

# 4️⃣ Create & activate environment
if ! conda env list | grep -q "iris-ml-env"; then
  echo "📦 Creating conda environment (Python 3.11)..."
  conda create -n iris-ml-env python=3.11 -y
fi

echo "🔁 Activating environment..."
conda activate iris-ml-env

# 5️⃣ Install ML dependencies
echo "📚 Installing ML packages..."
pip install --upgrade pip
pip install numpy pandas scikit-learn matplotlib jupyter

# 6️⃣ Create a sample script
cat > train_model.py <<'EOF'
from sklearn.datasets import load_iris
from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestClassifier
from sklearn.metrics import accuracy_score

iris = load_iris()
X_train, X_test, y_train, y_test = train_test_split(
    iris.data, iris.target, test_size=0.2, random_state=42
)
model = RandomForestClassifier()
model.fit(X_train, y_train)
preds = model.predict(X_test)
print(f"✅ Accuracy: {accuracy_score(y_test, preds):.2f}")
EOF

# 7️⃣ Initialize Git (optional)
git init
echo -e "__pycache__/\n.ipynb_checkpoints/\n.env\n.venv\n*.pyc\n.DS_Store\n" > .gitignore

# 8️⃣ Launch VS Code or Cursor
if command -v code &>/dev/null; then
  code .
elif command -v cursor &>/dev/null; then
  cursor .
else
  echo "💡 Open this folder manually in VS Code or Cursor: ~/Projects/iris-ml"
fi

echo "🎉 Setup complete! You're ready to start coding in ~/Projects/iris-ml"

