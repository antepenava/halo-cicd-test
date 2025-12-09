-- liquibase formatted sql
-- changeset HALODB:1764329105941 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_ct_x_term_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_ct_x_term_entity_id.sql:null:8239b9fee7d21741039a1db471b4965f6cd420e2:create

create index halodb.idx_gmdn_ct_x_term_entity_id on
    halodb.gmdn_ct_x_term (
        entity_id
    );

