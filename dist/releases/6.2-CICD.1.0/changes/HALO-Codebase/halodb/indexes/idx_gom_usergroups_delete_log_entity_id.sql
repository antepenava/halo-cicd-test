-- liquibase formatted sql
-- changeset HALODB:1764329146071 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_usergroups_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_usergroups_delete_log_entity_id.sql:null:c4ffecf48975138c443a3bade7055bbe454e5634:create

create index halodb.idx_gom_usergroups_delete_log_entity_id on
    halodb.gom_usergroups_delete_log (
        entity_id
    );

