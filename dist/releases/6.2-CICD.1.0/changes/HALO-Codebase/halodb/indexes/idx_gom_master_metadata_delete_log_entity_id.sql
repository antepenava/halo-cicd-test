-- liquibase formatted sql
-- changeset HALODB:1764329132255 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_master_metadata_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_master_metadata_delete_log_entity_id.sql:null:605bc0225d1cb3a5e03a9cc3ccdcaef14cd15b0a:create

create index halodb.idx_gom_master_metadata_delete_log_entity_id on
    halodb.gom_master_metadata_delete_log (
        entity_id
    );

