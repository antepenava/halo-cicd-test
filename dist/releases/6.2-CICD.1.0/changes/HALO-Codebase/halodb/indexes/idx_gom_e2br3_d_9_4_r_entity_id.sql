-- liquibase formatted sql
-- changeset HALODB:1764329122194 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_9_4_r_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_9_4_r_entity_id.sql:null:26a53402276b3cdacd4c5d492fd4d7a0f80ba679:create

create index halodb.idx_gom_e2br3_d_9_4_r_entity_id on
    halodb.gom_e2br3_d_9_4_r (
        entity_id
    );

