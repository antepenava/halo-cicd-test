-- liquibase formatted sql
-- changeset HALODB:1764329136593 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_master_link_gom_attachment_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_master_link_gom_attachment_fk.sql:null:7ebe3ed6fb00d6691eb5e6f96b8eeb0a669d4f72:create

create index halodb.idx_gom_process_master_link_gom_attachment_fk on
    halodb.gom_attachment (
        master_id,
        revision
    );

