CREATE DATABASE company ;
create table team(
    id_team serial primary key,
    team_name varchar(100)
);
create table employee (
    id_employee SERIAL PRIMARY KEY,
    first_name varchar(100),
    last_name varchar(100),
    contract_type varchar(100),
    salary int,
    team_id int,
    foreign key (team_id) references team (id_team)
);
create table leave(
    id_leave serial primary key,
    "start_date" timestamp,
    "end_date" timestamp,
    employee_id int ,
    foreign key (employee_id ) references employee  (id_employee)
);
/*Afficher l’id, first_name, last_name des employés qui n’ont pas d’équipe*/
select id_employee , first_name,last_name 
from employee left join team 
on employee.team_id= team.id_team
where team_id is null;
  --Affichez l’id, first_name, last_name des employés qui n’ont jamais pris de congé de leur vie.
select id_employee, first_name, last_name
from employee left join leave 
on employee.id_employee = leave.employee_id
where leave.employee_id is null;
  --Affichez les congés de tel sorte qu’on voie l’id du congé, le début du congé, la fin du congé, le nom & prénom de l’employé qui prend congé et le nom de son équipe.--
select id_leave, "start_date", "end_date", first_name, last_name,team_name
from employee
inner join team_id
on employee.team_id= team.id_team
inner join leave
on employee.id_employee= leave.employee_id;
--Affichez par le nombre d’employés par contract_type, vous devez afficher le type de contrat, et le nombre d’employés associé.
select contract_type count (id_employee)
from employee 
group by contract_type;
--Affichez le nombre d’employés en congé aujourd'hui. La période de congé s'étend de start_date inclus jusqu’à end_date inclus.
select off_employee As count (id_employee)
from employee inner join leave
on employee.id_employee= leave.employee_id
group by off_employee
--Affichez l’id, le nom, le prénom de tous les employés + le nom de leur équipe qui sont en congé aujourd’hui.
-- Pour rappel, la end_date est incluse dans le congé, l’employé ne revient que le lendemain
select id_employee, first_name , last_name ,"name"
from employee
inner join team
on employee.team_id=team.id_team
inner join leave
on employee;id_employee=leave.employee_id
where "strart_date">=current_date or end_date<=current_date
