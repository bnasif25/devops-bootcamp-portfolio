from datetime import datetime

user_input = input(
    "enter your goal and deadline (dd.mm.yyyy), separated by a colon\n"
    "example: learn kubernetes:24.12.2026\n"
)

input_list = user_input.split(":")
goal = input_list[0].strip()
deadline = input_list[1].strip()

deadline_date = datetime.strptime(deadline, "%d.%m.%Y")
today_date = datetime.today()
time_till = deadline_date - today_date

if time_till.total_seconds() < 0:
    print(f"the deadline for '{goal}' already passed ({-time_till.days} days ago)")
else:
    hours_till = int(time_till.total_seconds() / 3600)
    print(f"time remaining for '{goal}': {time_till.days} days ({hours_till} hours)")
