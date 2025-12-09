-- liquibase formatted sql
-- changeset HALODB:1764329101851 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_reaction_field_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_reaction_field_delete_log_deleted_timestamp.sql:null:9b7084e86819fb05c5b4ef9d45afb40e3d340e4d:create

create index halodb.idx_adr_reaction_field_delete_log_deleted_timestamp on
    halodb.adr_reaction_field_delete_log (
        deleted_timestamp
    );

