-- liquibase formatted sql
-- changeset HALODB:1764329726142 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_med_prod_replacement_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_med_prod_replacement_load.sql:null:f5f81093c9aa654bfbe996eb37eec51f0c345570:create

create table halodb.whodd_c_med_prod_replacement_load (
    short_version      varchar2(20 char),
    language_code      varchar2(5 char),
    med_prod_id_old    varchar2(10 char),
    year_quarter       varchar2(3 char),
    med_prod_id_new    varchar2(10 char),
    last_modified_date timestamp(6),
    entity_id          number
)
    cache;

