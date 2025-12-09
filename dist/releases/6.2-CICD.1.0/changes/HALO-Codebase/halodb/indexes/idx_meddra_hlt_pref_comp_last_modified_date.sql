-- liquibase formatted sql
-- changeset HALODB:1764329181609 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_hlt_pref_comp_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_hlt_pref_comp_last_modified_date.sql:null:c2009bb7b76c11c7105de608deed5f6539da0be3:create

create index halodb.idx_meddra_hlt_pref_comp_last_modified_date on
    halodb.meddra_hlt_pref_comp (
        last_modified_date
    );

