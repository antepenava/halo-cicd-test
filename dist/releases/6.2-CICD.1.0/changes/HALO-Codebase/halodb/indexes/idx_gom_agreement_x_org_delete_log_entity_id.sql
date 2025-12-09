-- liquibase formatted sql
-- changeset HALODB:1764329107964 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_agreement_x_org_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_agreement_x_org_delete_log_entity_id.sql:null:426b1f2b1e7e8aa67ae62a0ba4cf3fa519e8302e:create

create index halodb.idx_gom_agreement_x_org_delete_log_entity_id on
    halodb.gom_agreement_x_org_delete_log (
        entity_id
    );

