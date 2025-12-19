# Project Python

This project demonstrate the use of CI/CD using Python as example

## Project Structure

```
.
├── main.py              # Main Python module with core functions
├── test_main.py         # Unit tests for the functions
├── .github/workflows/   # GitHub Actions CI/CD configuration
│   └── python-ci.yml    # CI/CD workflow definition
└── README.md            # This file
```

## Functions

The sample python function:

### `transpose(input)`
Transposes a 1D or 2D list.
- For 1D lists: Converts to column format
- For 2D lists: Standard matrix transpose

**Examples:**
```python
transpose(["a", "b", "c"])  # Returns: [["a"], ["b"], ["c"]]
transpose([[1, 2], [3, 4]])  # Returns: [[1, 3], [2, 4]]
```

## CI/CD Configuration

### GitHub Actions Workflow

The project includes a GitHub Actions workflow (`.github/workflows/python-ci.yml`) that automatically:

1. **Runs tests** on multiple Python versions (3.8-3.12)
2. **Performs linting** with pylint
3. **Simulates deployment** when pushing to main/master branches

### How to Configure

#### 1. Initial Setup

1. **Push to GitHub:**
   ```bash
   git init
   git add .
   git commit -m "Initial commit with CI/CD"
   git branch -M main
   git remote add origin https://github.com/yourusername/your-repo.git
   git push -u origin main
   ```

2. **Enable GitHub Actions:**
   - Go to your repository on GitHub
   - Click on the "Actions" tab
   - GitHub will automatically detect the workflow file

#### 2. Customizing the Workflow

##### Changing Python Versions
Edit `.github/workflows/python-ci.yml` and modify the `matrix.python-version` array:

```yaml
strategy:
  matrix:
    python-version: ["3.9", "3.10", "3.11"]  # Your preferred versions
```

##### Adding Dependencies
If your project has dependencies:

1. Create a `requirements.txt` file:
   ```bash
   pip freeze > requirements.txt
   ```

2. Uncomment the installation line in the workflow:
   ```yaml
   - name: Install dependencies
     run: |
       python -m pip install --upgrade pip
       pip install -r requirements.txt  # Remove the comment
   ```

##### Configuring Deployment
To add actual deployment steps, modify the `deploy` job in the workflow:

```yaml
deploy:
  runs-on: ubuntu-latest
  needs: [test, lint]
  if: github.event_name == 'push' && github.ref == 'refs/heads/main'
  
  steps:
  - uses: actions/checkout@v4
  
  - name: Deploy to Production
    run: |
      # Add your deployment commands here
      # Example: Deploy to AWS, Heroku, etc.
      echo "Deploying to production..."
```

### 3. Testing Locally

Before pushing changes, run tests locally:

Run the helper script:
```bash
./setup_ci_cd.sh
```

Or test manually:
```bash
# Run main script
python main.py

# Test the verification logic
TEST_OUTPUT=$(python -m unittest test_main.py 2>&1)
if echo "$TEST_OUTPUT" | grep -q "OK"; then echo "PASS"; else echo "FAIL"; fi

# Run all tests
python -m unittest test_main.py -v

# Run specific test
python -m unittest test_main.py.TestMainFunctions.test_scrambler

# Run with coverage (if installed)
pip install coverage
coverage run -m unittest test_main.py
coverage report
```

### 4. Monitoring CI/CD

- **View workflow runs:** GitHub repository → Actions tab
- **Check test results:** Click on individual workflow runs
- **Debug failures:** View logs for failed steps
- **Manual triggers:** Use the "Run workflow" button in GitHub Actions

## Workflow Details

### Test Job
- Runs on Ubuntu latest
- Tests against multiple Python versions
- Executes unit tests
- Verifies output matches expected results
- Fails if any test fails

### Lint Job
- Runs after tests pass
- Uses pylint for code quality
- Minimum score of 7.0 required
- Warnings don't fail the workflow

### Deploy Job
- Runs only on pushes to main/master
- Requires both test and lint jobs to pass
- Currently simulates deployment
- Customize with your deployment logic

## Adding New Tests

When adding new functions or features:

1. Add tests to `test_main.py`
2. Follow the unittest pattern
3. Include edge cases
4. Run tests locally before pushing
5. The CI will automatically validate

Example test addition:

```python
def test_new_function(self):
    """Test description"""
    result = new_function(input)
    expected = expected_output
    self.assertEqual(result, expected)
```

## Troubleshooting

### Common Issues

1. **Tests fail in CI but pass locally:**
   - Check Python version differences
   - Ensure all dependencies are installed
   - Look for environment-specific issues

2. **Workflow not running:**
   - Check file location: `.github/workflows/python-ci.yml`
   - Verify branch name matches workflow triggers
   - Check GitHub Actions permissions

3. **Linting failures:**
   - Run `pylint main.py` locally to see issues
   - Adjust pylint score threshold in workflow
   - Fix code style issues

### Debugging

To debug workflow issues:

1. Check workflow logs in GitHub
2. Add debug steps:
   ```yaml
   - name: Debug information
     run: |
       python --version
       ls -la
       cat main.py
   ```
3. Use `act` to run workflows locally (optional)

## Security Notes

- Never commit secrets to the repository
- Use GitHub Secrets for sensitive data
- Review third-party actions before use
- Keep dependencies updated

## Author
Yan Syafri Hidayat