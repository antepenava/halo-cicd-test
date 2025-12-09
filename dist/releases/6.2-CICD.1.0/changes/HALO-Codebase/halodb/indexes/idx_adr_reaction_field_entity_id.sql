-- liquibase formatted sql
-- changeset HALODB:1764329102006 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_reaction_field_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_reaction_field_entity_id.sql:null:ffcbed4dee01b5d6b0869ebf699407a64815bcf0:create

create index halodb.idx_adr_reaction_field_entity_id on
    halodb.adr_reaction_field (
        entity_id
    );

