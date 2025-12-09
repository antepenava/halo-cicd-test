-- liquibase formatted sql
-- changeset HALODB:1764329122590 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_entity_id.sql:null:4c5707d2628532ef120b0db9031bfa6fe5d3f975:create

create index halodb.idx_gom_e2br3_d_entity_id on
    halodb.gom_e2br3_d (
        entity_id
    );

