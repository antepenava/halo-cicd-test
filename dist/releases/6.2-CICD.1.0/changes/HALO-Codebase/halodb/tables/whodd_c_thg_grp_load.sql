-- liquibase formatted sql
-- changeset HALODB:1764329729381 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_thg_grp_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_thg_grp_load.sql:null:7e53f71c53ce2db081a7b8ae97453196a8533ce0:create

create table halodb.whodd_c_thg_grp_load (
    thg_grp_id         varchar2(10 char),
    atc_code           varchar2(10 char),
    create_date        varchar2(8 char),
    off_atc_code       varchar2(1 char),
    med_prod_id        varchar2(10 char),
    language_code      varchar2(5 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    short_version      varchar2(20 char)
)
    parallel;

