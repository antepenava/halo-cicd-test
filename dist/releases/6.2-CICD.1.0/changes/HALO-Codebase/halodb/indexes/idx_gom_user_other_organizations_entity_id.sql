-- liquibase formatted sql
-- changeset HALODB:1764329145256 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_user_other_organizations_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_user_other_organizations_entity_id.sql:null:905c3ade4d6ec70553bbeba858d6772ff579b368:create

create index halodb.idx_gom_user_other_organizations_entity_id on
    halodb.gom_user_other_organizations (
        entity_id
    );

