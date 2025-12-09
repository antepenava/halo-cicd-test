-- liquibase formatted sql
-- changeset HALODB:1764329693758 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_smq_list_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_smq_list_load.sql:null:02820cf2d1eebdd30e34e04906b45c762589c3cd:create

create table halodb.meddra_smq_list_load (
    meddra_version     number(8, 1) not null enable,
    language_code      varchar2(5 char) not null enable,
    smq_code           number(20, 0) not null enable,
    smq_name           varchar2(4000 char) not null enable,
    smq_level          number(20, 0),
    smq_description    varchar2(4000 char),
    smq_source         varchar2(4000 char),
    smq_note           varchar2(4000 char),
    status             varchar2(100 char),
    smq_algorithm      varchar2(2000 char),
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

