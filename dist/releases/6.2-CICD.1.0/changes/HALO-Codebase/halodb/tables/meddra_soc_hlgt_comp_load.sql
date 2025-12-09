-- liquibase formatted sql
-- changeset HALODB:1764329694431 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_soc_hlgt_comp_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_soc_hlgt_comp_load.sql:null:f0a5bd8e5db90aa1c8e35ed6347c7dfed90fd151:create

create table halodb.meddra_soc_hlgt_comp_load (
    meddra_version     number(8, 1) not null enable,
    language_code      varchar2(5 char) not null enable,
    soc_code           number(8, 0) not null enable,
    hlgt_code          number(8, 0) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

