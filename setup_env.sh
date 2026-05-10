ENV_NAME="recsys"
PYTHON_VERSION="3.12"

source "$(conda info --base)/etc/profile.d/conda.sh"

if ! conda env list | grep -q "$ENV_NAME"; then
  conda create -y -n "$ENV_NAME" python="$PYTHON_VERSION"
fi

conda activate "$ENV_NAME"

python --version
