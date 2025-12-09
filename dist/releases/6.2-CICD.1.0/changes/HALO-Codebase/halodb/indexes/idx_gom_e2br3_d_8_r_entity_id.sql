-- liquibase formatted sql
-- changeset HALODB:1764329121071 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_8_r_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_8_r_entity_id.sql:null:0dd71f54fc8c81e6c665a9e450964116c3fb23b8:create

create index halodb.idx_gom_e2br3_d_8_r_entity_id on
    halodb.gom_e2br3_d_8_r (
        entity_id
    );

