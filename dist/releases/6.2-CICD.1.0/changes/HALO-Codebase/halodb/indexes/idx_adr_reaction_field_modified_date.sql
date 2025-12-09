-- liquibase formatted sql
-- changeset HALODB:1764329102047 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_reaction_field_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_reaction_field_modified_date.sql:null:ac103928b26ddf1aea5016a000f28dc322118b03:create

create index halodb.idx_adr_reaction_field_modified_date on
    halodb.adr_reaction_field (
        last_modified_date
    );

