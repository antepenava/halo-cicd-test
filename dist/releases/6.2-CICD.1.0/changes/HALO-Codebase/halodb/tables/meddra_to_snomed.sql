-- liquibase formatted sql
-- changeset HALODB:1764329695125 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_to_snomed.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_to_snomed.sql:null:233b4601195c48c8ac653b8605f5d36fe0147c76:create

create table halodb.meddra_to_snomed (
    meddra_llt_code     number,
    meddra_llt_name     varchar2(4000 char),
    snomed_ct_code      number,
    snomed_ct_fsn       varchar2(2000 char),
    last_modified_date  timestamp(6) default current_timestamp not null enable,
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    meddra_to_snomed_id number default halo.seq_meddra_to_snomed_pk.nextval not null enable
)
    parallel;

