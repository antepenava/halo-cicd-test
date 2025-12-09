-- liquibase formatted sql
-- changeset HALODB:1764329101903 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_reaction_field_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_reaction_field_delete_log_entity_id.sql:null:54e3b5b013d7ae8b4fcb5085bee8e591ca0ecca9:create

create index halodb.idx_adr_reaction_field_delete_log_entity_id on
    halodb.adr_reaction_field_delete_log (
        entity_id
    );

