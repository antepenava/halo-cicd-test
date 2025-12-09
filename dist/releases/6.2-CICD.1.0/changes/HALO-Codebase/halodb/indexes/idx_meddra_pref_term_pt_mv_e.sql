-- liquibase formatted sql
-- changeset HALODB:1764329184514 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_pref_term_pt_mv_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_pref_term_pt_mv_e.sql:null:c800423b91ba2f10aa1d76f5474adfaa2b7ceae7:create

create index halodb.idx_meddra_pref_term_pt_mv_e on
    halodb.meddra_pref_term (
        pt_code,
        meddra_version,
        entity_id
    );

