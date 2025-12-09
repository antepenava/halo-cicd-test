-- liquibase formatted sql
-- changeset HALODB:1764329128449 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_h_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_h_entity_id.sql:null:fa65bfbd002f34d4ec92210ef8c93d188c276baf:create

create index halodb.idx_gom_e2br3_h_entity_id on
    halodb.gom_e2br3_h (
        entity_id
    );

