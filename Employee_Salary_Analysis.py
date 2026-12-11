import csv
from pathlib import Path
from statistics import mean

DATA = Path(__file__).with_name('employees.csv')
SAMPLE = [(101,'Arun','IT',45000),(102,'Priya','HR',35000),(103,'Karthik','IT',60000),(104,'Meena','Finance',50000),(105,'Rahul','Finance',42000),(106,'Divya','HR',40000),(107,'Vijay','Operations',38000),(108,'Anjali','IT',55000)]

def load_employees():
    if not DATA.exists():
        with DATA.open('w', newline='', encoding='utf-8') as f:
            writer = csv.writer(f)
            writer.writerow(['id','name','department','salary'])
            writer.writerows(SAMPLE)
    with DATA.open(newline='', encoding='utf-8') as f:
        return [dict(id=int(r['id']), name=r['name'], department=r['department'], salary=float(r['salary'])) for r in csv.DictReader(f)]

def search(employees, name):
    return [e for e in employees if name.casefold() in e['name'].casefold()]

def report(employees):
    if not employees:
        print('No employee records.')
        return
    salaries = [e['salary'] for e in employees]
    print(f'Employees: {len(employees)} | Average salary: {mean(salaries):,.2f}')
    print(f'Highest salary: {max(salaries):,.2f}')
    groups = {}
    for e in employees:
        groups.setdefault(e['department'], []).append(e['salary'])
    for department, values in sorted(groups.items()):
        print(f'{department}: {len(values)} employees, average {mean(values):,.2f}, total {sum(values):,.2f}')
    print('Employees above average:')
    for e in sorted(employees, key=lambda e: e['salary'], reverse=True):
        if e['salary'] > mean(salaries):
            print(e['name'], e['salary'])

def main():
    try:
        employees = load_employees()
        report(employees)
        print('Search for Arun:', search(employees, 'Arun'))
    except (OSError, ValueError, KeyError) as error:
        print(f'Unable to read employee data: {error}')

if __name__ == '__main__':
    main()
