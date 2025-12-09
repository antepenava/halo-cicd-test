-- liquibase formatted sql
-- changeset HALODB:1764329175705 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_hlgt_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_hlgt_name_u.sql:null:86f8ea5f8b21fbb3a5e7401fabe816a730ca9822:create

create index halodb.idx_meddra_full_hlgt_name_u on
    halodb.meddra_full (
        hlgt_name_u
    );

