-- liquibase formatted sql
-- changeset HALODB:1764329184574 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_pref_term_pt_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_pref_term_pt_name.sql:null:9129c86110cdd0c8063051294dce0786330cf721:create

create index halodb.idx_meddra_pref_term_pt_name on
    halodb.meddra_pref_term (
        pt_name
    );

