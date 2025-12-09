-- liquibase formatted sql
-- changeset HALODB:1764329264174 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_full_mah_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_full_mah_e.sql:null:6a795b0bed3fe1527263c5dee98378604ccdac0d:create

create index halodb.idx_whodd_c_full_mah_e on
    halodb.whodd_c_full (
        mah,
        whodd_c_version_id,
        entity_id
    );

