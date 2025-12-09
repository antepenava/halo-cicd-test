-- liquibase formatted sql
-- changeset HALODB:1764329689287 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_hlt_pref_comp_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_hlt_pref_comp_load.sql:null:49ddc0857b8ba6338b5f916308a191b0acfc8481:create

create table halodb.meddra_hlt_pref_comp_load (
    meddra_version     number(8, 1) not null enable,
    language_code      varchar2(5 char) not null enable,
    hlt_code           number(8, 0) not null enable,
    pt_code            number(8, 0) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

