-- liquibase formatted sql
-- changeset HALODB:1764329101599 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_primary_source_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_primary_source_ak.sql:null:13a9a931ddf67d8a51d9f2bfcd22615eb169e6dd:create

create index halodb.idx_adr_primary_source_ak on
    halodb.gom_e2br3_c_2_r (
        master_id,
        revision
    );

