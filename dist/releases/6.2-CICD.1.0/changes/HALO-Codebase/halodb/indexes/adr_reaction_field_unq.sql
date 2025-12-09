-- liquibase formatted sql
-- changeset HALODB:1764329091273 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\adr_reaction_field_unq.sql
-- sqlcl_snapshot src/database/halodb/indexes/adr_reaction_field_unq.sql:null:5dd65541b11a3649068ea4a42231ee7bf05c1298:create

create unique index halodb.adr_reaction_field_unq on
    halodb.adr_reaction_field (
        adr_reaction_id,
        field_name,
        entity_id
    );

