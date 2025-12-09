-- liquibase formatted sql
-- changeset HALODB:1764329645002 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_collection_prd_last_approved_revision.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_collection_prd_last_approved_revision.sql:null:3173087e8f59fd974bb5a79e6ba9afd462d911bc:create

create table halodb.gom_collection_prd_last_approved_revision (
    master_id          number,
    language_code      varchar2(5 char),
    whodd_version      varchar2(50 char),
    latest_revision    number,
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default sys_context('halo_ctx', 'HALO_ENTITY_ID')
);

