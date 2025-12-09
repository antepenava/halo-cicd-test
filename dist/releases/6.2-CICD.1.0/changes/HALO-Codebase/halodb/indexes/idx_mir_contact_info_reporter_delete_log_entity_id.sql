-- liquibase formatted sql
-- changeset HALODB:1764329204445 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_contact_info_reporter_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_contact_info_reporter_delete_log_entity_id.sql:null:85e8bb6f5c545da980601499a62e5fef6043e4e4:create

create index halodb.idx_mir_contact_info_reporter_delete_log_entity_id on
    halodb.mir_contact_info_reporter_delete_log (
        entity_id
    );

