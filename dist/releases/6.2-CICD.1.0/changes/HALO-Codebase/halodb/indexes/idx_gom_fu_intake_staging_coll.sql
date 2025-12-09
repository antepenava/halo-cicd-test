-- liquibase formatted sql
-- changeset HALODB:1764329129939 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_fu_intake_staging_coll.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_fu_intake_staging_coll.sql:null:393e5975702a689d19b1edb21bea597d41034345:create

create index halodb.idx_gom_fu_intake_staging_coll on
    halodb.gom_fu_intake_staging (
        collection_id
    );

