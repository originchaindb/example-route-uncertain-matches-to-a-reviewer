# Route uncertain matches to a reviewer

**Industrial design** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#4007) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#route-uncertain-matches-to-a-reviewer)

**Could the best match still be uncertain?** A furniture designer uses search to identify a handle. A high top score can hide a second result that is almost as close.

Imagine two runners finishing side by side. A tiny winning margin means the choice deserves another look even when both scores are high.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-route-uncertain-matches-to-a-reviewer.git
cd example-route-uncertain-matches-to-a-reviewer
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | top_score | runner_up |
| --- | --- | --- |
| A | 95 | 61 |
| B | 92 | 90 |
| C | 60 | 12 |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.parts` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, top_score - runner_up AS margin
FROM unishop.parts
ORDER BY id;
```

Subtract the next best score from the winner. B has only two points between its first two candidates.

### 2. Answer the question

```sql
SELECT id
FROM unishop.parts
WHERE top_score < 75 OR top_score - runner_up < 5
ORDER BY id;
```

Send a row to review if its score is low or its margin is small. B has a narrow margin and C has a weak score.

```json
[
  {
    "id": "B"
  },
  {
    "id": "C"
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

The cutoffs are invented for practice. Use examples labelled by reviewers to choose your own limits.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
