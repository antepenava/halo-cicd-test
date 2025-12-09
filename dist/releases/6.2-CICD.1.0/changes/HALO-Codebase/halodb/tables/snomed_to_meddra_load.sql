-- liquibase formatted sql
-- changeset HALODB:1764329717148 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\snomed_to_meddra_load.sql
-- sqlcl_snapshot src/database/halodb/tables/snomed_to_meddra_load.sql:null:d6c33203094e22a6dc0c8822504103f0f2228394:create

create table halodb.snomed_to_meddra_load (
    snomed_ct_code     number,
    snomed_ct_fsn      varchar2(2000 char),
    meddra_llt_code    number,
    meddra_llt_name    varchar2(2000 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6)
)
    parallel;

