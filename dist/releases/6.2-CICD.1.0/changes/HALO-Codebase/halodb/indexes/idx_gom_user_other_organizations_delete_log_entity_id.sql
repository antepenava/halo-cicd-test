-- liquibase formatted sql
-- changeset HALODB:1764329145124 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_user_other_organizations_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_user_other_organizations_delete_log_entity_id.sql:null:3ecc1e499f3ec1f86b77867dfc925ca13d1a72fe:create

create index halodb.idx_gom_user_other_organizations_delete_log_entity_id on
    halodb.gom_user_other_organizations_delete_log (
        entity_id
    );

