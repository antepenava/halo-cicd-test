-- liquibase formatted sql
-- changeset HALODB:1764329106419 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_term_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_term_entity_id.sql:null:12113449cf3753bcfccb2474a49a9196bef3d577:create

create index halodb.idx_gmdn_term_entity_id on
    halodb.gmdn_term (
        entity_id
    );

