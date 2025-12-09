-- liquibase formatted sql
-- changeset HALODB:1764329263379 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_date_changed_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_date_changed_e.sql:null:8af97c8b81e42ee02dbc87418831fbdb0a81e386:create

create index halodb.idx_whodd_c_full_date_changed_e on
    halodb.whodd_c_full (
        date_changed,
        whodd_c_version_id,
        entity_id
    );

