-- liquibase formatted sql
-- changeset HALODB:1764329115978 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_argus_icsr_transfer_log_table_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_argus_icsr_transfer_log_table_entity_id.sql:null:ceed3169b4867b1324c5a8bdce20595ab9f44a17:create

create index halodb.idx_gom_e2br3_argus_icsr_transfer_log_table_entity_id on
    halodb.gom_e2br3_argus_icsr_transfer_log_table (
        entity_id
    );

