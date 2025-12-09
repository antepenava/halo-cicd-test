-- liquibase formatted sql
-- changeset HALODB:1764329695194 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_to_snomed_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_to_snomed_load.sql:null:52eaa56339fb828e8e9f83dbd935885420efa78f:create

create table halodb.meddra_to_snomed_load (
    meddra_llt_code    number,
    meddra_llt_name    varchar2(4000 char),
    snomed_ct_code     number,
    snomed_ct_fsn      varchar2(2000 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable
)
    parallel;

