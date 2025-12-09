-- liquibase formatted sql
-- changeset HALODB:1764329729099 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_thg_grp.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_thg_grp.sql:null:86125ac2f8c514fb5d965eb423480ac7e81ad186:create

create table halodb.whodd_c_thg_grp (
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
    whodd_c_thg_grp_id number default halo.seq_whodd_c_thg_grp_pk.nextval not null enable,
    whodd_c_version_id number not null enable,
    row_hash           number(10, 0)
)
    parallel;

