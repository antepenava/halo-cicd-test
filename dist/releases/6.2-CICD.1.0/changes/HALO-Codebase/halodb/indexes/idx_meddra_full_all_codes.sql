-- liquibase formatted sql
-- changeset HALODB:1764329175214 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_full_all_codes.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_full_all_codes.sql:null:81ba1cb2575244ab0adae9d0738cdfacbc0dde73:create

create index halodb.idx_meddra_full_all_codes on
    halodb.meddra_full (
        meddra_version,
        language_code,
        soc_code,
        hlgt_code,
        hlt_code,
        pt_code,
        llt_code
    );

