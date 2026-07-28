import pandas as pd

# Excel file ka naam
excel_file = "D:\SANKALP\PERSPONAL\BUDGET\Money_Tracker.xlsx"

# College Expense sheet read karo
college = pd.read_excel(
    excel_file,
    sheet_name="College_Expense"
)

# Master Sheet read karo
master = pd.read_excel(
    excel_file,
    sheet_name="Mastersheet"
)

# CSV update karo
college.to_csv(r"D:\SANKALP\PERSPONAL\BUDGET\College_Expense.csv", index=False)

master.to_csv(r"D:\SANKALP\PERSPONAL\BUDGET\Mastersheet.csv", index=False)

print("✅ CSV Files Updated Successfully!")

print("\nCollege Expense Rows:", len(college))
print("Master Sheet Rows:", len(master))

print(college.columns.tolist())
print(master.columns.tolist())