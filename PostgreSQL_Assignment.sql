create database conservation_db;

create table rangers (ranger_id serial primary key, name varchar(50) not null, region varchar(50) not null);

insert into rangers (name, region)
    values 
        ('Alice Green', 'Northern Hills'),
        ('Bob White', 'River Delta'),
        ('Carol King', 'Mountain Range');

create table species (species_id serial primary key, common_name varchar(100) not null , scientific_name varchar(100) not null, discovery_date date not null , conservation_status varchar(100) not null);

insert into species (common_name, scientific_name, discovery_date, conservation_status)
    values
        ('Snow Leopard', 'Panthera uncia', '1775-01-01', 'Endangered'),
        ('Bengal Tiger', 'Panthera tigris tigris', '1758-01-01', 'Endangered'),
        ('Red Panda', 'Ailurus fulgens', '1825-01-01', 'Vulnerable'),
        ('Asiatic Elephant', 'Elephas maximus indicus', '1758-01-01', 'Endangered');
    
create table sightings 
    (
        sighting_id serial primary key,
        ranger_id int references rangers(ranger_id) not null, 
        species_id int references species(species_id) not null,
        sighting_time timestamp not null, 
        location varchar(100) not null, 
        notes varchar(250)
    )

insert into sightings (ranger_id, species_id, sighting_time, location, notes)
    values
        (1, 1, '2024-05-10 07:45:00', 'Peak Ridge', 'Camera trap image captured'),
        (2, 2, '2024-05-12 16:20:00', 'Bankwood Area', 'Juvenile seen'),
        (3, 3, '2024-05-15 09:10:00', 'Bamboo Grove East', 'Feeding observed'),
        (2, 1, '2024-05-18 18:30:00', 'Snowfall Pass', NULL );



--No. 1
insert into rangers (name, region)
    values ('Derek Fox', 'Coastal Plains');

--No. 2
select count(distinct species_id) as unique_species_count from sightings;

--No. 3
select * from sightings
    where location like '%Pass';

--No. 4
select name, total_sightings from (select ranger_id, count(*) as total_sightings from sightings group by ranger_id)
    inner join rangers using(ranger_id);

--No. 5
select common_name from species
    where not species_id in (select distinct species_id from sightings);

--No. 6
select common_name, sighting_time, name from sightings 
    inner join species using(species_id)
    inner join rangers using(ranger_id)  
    order by sighting_time desc limit 2;

--No. 7
update species
    set conservation_status = 'Historic'
        where extract(year from discovery_date) < 1800;

--No. 8
select sighting_id,
    case
        when extract(hour from sighting_time) between 4 and 11 then 'Morning'
        when extract(hour from sighting_time) between 12 and 17 then 'Afternoon'
        when extract(hour from sighting_time) between 18 and 20 then 'Evening'
        else 'Night'
    end as time_of_day from sightings;

--No. 9
delete from rangers
where not ranger_id in(select distinct ranger_id from sightings);
