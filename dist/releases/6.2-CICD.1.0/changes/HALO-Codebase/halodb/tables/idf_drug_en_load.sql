-- liquibase formatted sql
-- changeset HALODB:1764329683207 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\idf_drug_en_load.sql
-- sqlcl_snapshot src/database/halodb/tables/idf_drug_en_load.sql:null:53c8d575382b45a508fb03497a1607bf67b103c2:create

create table halodb.idf_drug_en_load (
    release_version    number not null disable,
    release_file_type  varchar2(1 char) not null disable,
    maintenance_seq    number not null disable,
    maintenance_time   number,
    maintenance_flag   varchar2(1 char),
    drug_code          varchar2(50 char) not null disable,
    drug_name          varchar2(2000 char),
    jan_flag           number(1, 0),
    inn_flag           number(1, 0),
    loaded_timestamp   timestamp(6),
    last_modified_date timestamp(6) default current_timestamp not null disable,
    entity_id          number default 0 not null disable
)
no inmemory;

