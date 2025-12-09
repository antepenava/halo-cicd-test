-- liquibase formatted sql
-- changeset HALODB:1764329639776 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\crs_gom_process_master_linked_records.sql
-- sqlcl_snapshot src/database/halodb/tables/crs_gom_process_master_linked_records.sql:null:70fd599a12bd7a6e5f03636309224791e3fea114:create

create table halodb.crs_gom_process_master_linked_records (
    id                 number,
    master_id          number,
    linked_master_id   number,
    link_type_id       number,
    reason             varchar2(4000 char),
    revision           number,
    last_modified_date timestamp(6),
    entity_id          number,
    linked_revision    number
);

