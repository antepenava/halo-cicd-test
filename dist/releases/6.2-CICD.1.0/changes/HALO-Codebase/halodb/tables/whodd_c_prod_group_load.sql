-- liquibase formatted sql
-- changeset HALODB:1764329727542 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_prod_group_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_prod_group_load.sql:null:e108f714ac9626dc489d2fe050fdf743b9a1531e:create

create table halodb.whodd_c_prod_group_load (
    prd_grp_id         varchar2(10 char),
    prd_grp_name       varchar2(60 char),
    date_recorded      varchar2(8 char),
    language_code      varchar2(5 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    short_version      varchar2(20 char)
)
    parallel;

