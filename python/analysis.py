"""Reproducible EDA for the Kenya lending portfolio project."""
from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data" / "loan_portfolio.csv"
OUT = ROOT / "python" / "outputs"
OUT.mkdir(parents=True, exist_ok=True)

df = pd.read_csv(DATA, parse_dates=["disbursement_date", "due_date"])
df = df.drop_duplicates(subset="loan_id")
df["collection_rate"] = df["amount_paid_kes"] / (df["principal_kes"] + df["interest_due_kes"])
df["par30_flag"] = df["days_past_due"] > 30
df["disbursement_month"] = df["disbursement_date"].dt.to_period("M").astype(str)

print("Rows:", len(df))
print("Disbursed (KES):", f'{df.principal_kes.sum():,.0f}')
print("Outstanding (KES):", f'{df.outstanding_kes.sum():,.0f}')
print("Default rate:", f'{(df.loan_status.eq("Defaulted").mean()*100):.2f}%')

sns.set_theme(style="whitegrid")
fig, ax = plt.subplots(figsize=(10, 5))
(df.groupby("disbursement_month").principal_kes.sum()/1_000_000).plot(kind="line", marker="o", ax=ax)
ax.set(title="Monthly Loan Disbursements", xlabel="Month", ylabel="KES millions")
fig.tight_layout(); fig.savefig(OUT / "monthly_disbursements.png", dpi=160); plt.close(fig)

fig, ax = plt.subplots(figsize=(9, 5))
sns.barplot(data=df, x="loan_product", y="outstanding_kes", estimator="sum", errorbar=None, ax=ax)
ax.set(title="Outstanding Exposure by Product", xlabel="", ylabel="KES")
ax.tick_params(axis="x", rotation=20)
fig.tight_layout(); fig.savefig(OUT / "outstanding_by_product.png", dpi=160); plt.close(fig)

fig, ax = plt.subplots(figsize=(8, 5))
sns.barplot(data=df, x="risk_band", y="outstanding_kes", estimator="sum",
            order=["Low", "Medium", "High"], errorbar=None, ax=ax)
ax.set(title="Outstanding Exposure by Risk Band", xlabel="Risk band", ylabel="KES")
fig.tight_layout(); fig.savefig(OUT / "exposure_by_risk.png", dpi=160); plt.close(fig)

df.groupby(["region","loan_product"], as_index=False).agg(
    loans=("loan_id","count"), disbursed_kes=("principal_kes","sum"),
    collected_kes=("amount_paid_kes","sum"), outstanding_kes=("outstanding_kes","sum")
).to_csv(OUT / "regional_product_summary.csv", index=False)
print("Outputs saved to", OUT)
