-- liquibase formatted sql
-- changeset HALODB:1764329145374 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_user_tok_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_user_tok_entity_id.sql:null:606e528e73e8a63c8d1095fe5711cc0288d6bc7d:create

create index halodb.idx_gom_user_tok_entity_id on
    halodb.gom_user_tok (
        entity_id
    );

