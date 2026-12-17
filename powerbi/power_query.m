let
    Source = Csv.Document(File.Contents("C:\\YOUR\\PROJECT\\data\\loan_portfolio.csv"),
        [Delimiter=",", Columns=16, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Types = Table.TransformColumnTypes(Headers,{
        {"loan_id", type text},{"customer_id", type text},
        {"disbursement_date", type date},{"due_date", type date},
        {"region", type text},{"loan_product", type text},
        {"principal_kes", Int64.Type},{"tenure_days", Int64.Type},
        {"interest_rate", type number},{"interest_due_kes", Int64.Type},
        {"amount_paid_kes", Int64.Type},{"outstanding_kes", Int64.Type},
        {"loan_status", type text},{"days_past_due", Int64.Type},
        {"credit_score", Int64.Type},{"risk_band", type text}}),
    RemoveDuplicates = Table.Distinct(Types, {"loan_id"}),
    AddMonth = Table.AddColumn(RemoveDuplicates, "Disbursement Month",
        each Date.ToText([disbursement_date], "yyyy-MM"), type text)
in
    AddMonth