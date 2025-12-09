-- liquibase formatted sql
-- changeset HALODB:1764329097694 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_process_master_linked_records_linkedfk.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_process_master_linked_records_linkedfk.sql:null:0789d88bf33511efb02ee632e02d9ff13834cbca:create

create index halodb.gom_process_master_linked_records_linkedfk on
    halodb.gom_process_master_linked_records (
        linked_master_id,
        linked_revision
    );

