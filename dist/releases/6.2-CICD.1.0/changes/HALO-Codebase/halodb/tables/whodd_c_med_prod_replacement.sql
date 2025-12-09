-- liquibase formatted sql
-- changeset HALODB:1764329725961 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_med_prod_replacement.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_med_prod_replacement.sql:null:a9d5f2bae761875b337d596d803cd693eab75d92:create

create table halodb.whodd_c_med_prod_replacement (
    whodd_c_med_prod_replacement_id number default halo.seq_whodd_c_med_prod_replacement_pk.nextval not null enable,
    whodd_c_version_id              number not null enable,
    language_code                   varchar2(5 char) not null enable,
    med_prod_id_old                 varchar2(10 char) not null enable,
    year_quarter                    varchar2(3 char) not null enable,
    med_prod_id_new                 varchar2(10 char) not null enable,
    last_modified_date              timestamp(6) not null enable,
    entity_id                       number not null enable,
    row_hash                        number(10, 0)
)
    cache;

