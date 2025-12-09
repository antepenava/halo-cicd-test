-- liquibase formatted sql
-- changeset HALODB:1764329717071 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\snomed_to_meddra.sql
-- sqlcl_snapshot src/database/halodb/tables/snomed_to_meddra.sql:null:f9d0e1e5e73c5baf68404a0a25d6bba626759ea6:create

create table halodb.snomed_to_meddra (
    snomed_ct_code      number,
    snomed_ct_fsn       varchar2(2000 char),
    meddra_llt_code     number,
    meddra_llt_name     varchar2(2000 char),
    last_modified_date  timestamp(6) default current_timestamp not null enable,
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    snomed_to_meddra_id number default halo.seq_snomed_to_meddra_pk.nextval not null enable
)
    parallel;

