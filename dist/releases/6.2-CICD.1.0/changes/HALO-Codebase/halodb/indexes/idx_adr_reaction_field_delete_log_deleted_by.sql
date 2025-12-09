-- liquibase formatted sql
-- changeset HALODB:1764329101736 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_reaction_field_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_reaction_field_delete_log_deleted_by.sql:null:833c04b97488a9fd276b4bbaf96741d497d39160:create

create index halodb.idx_adr_reaction_field_delete_log_deleted_by on
    halodb.adr_reaction_field_delete_log (
        deleted_by
    );

