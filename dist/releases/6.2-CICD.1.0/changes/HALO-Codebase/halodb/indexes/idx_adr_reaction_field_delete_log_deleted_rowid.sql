-- liquibase formatted sql
-- changeset HALODB:1764329101793 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_reaction_field_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_reaction_field_delete_log_deleted_rowid.sql:null:2ba370f6ffb11b100e9399c70ac076c4a75aade3:create

create index halodb.idx_adr_reaction_field_delete_log_deleted_rowid on
    halodb.adr_reaction_field_delete_log (
        deleted_rowid
    );

