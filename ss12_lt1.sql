create table ss12_lt1.customers
(
    customer_id serial primary key,
    name        varchar(50),
    email       varchar(50)
);

create table ss12_lt1.customer_log
(
    log_id        serial primary key,
    customer_name varchar(50),
    action_time   timestamp
);


create or replace function ss12_lt1.after_customer_log()
    returns trigger
as
$$
begin
    insert into ss12_lt1.customer_log (customer_name, action_time)
    values (new.name ,current_timestamp);
    return new;
end;
$$ language plpgsql;

create or replace trigger trg_after_customer_log after insert on ss12_lt1.customers
    for each row execute function ss12_lt1.after_customer_log();

insert into ss12_lt1.customers(name, email)
values ('Quan', 'quan123@gmail.com');