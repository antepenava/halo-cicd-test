-- liquibase formatted sql
-- changeset HALODB:1764329182948 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_meddra_intl_ord_meddra_version.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_meddra_intl_ord_meddra_version.sql:null:5987f550fa2981f201acf724c83b9af57f9e53ce:create

create index halodb.idx_meddra_intl_ord_meddra_version on
    halodb.meddra_intl_ord (
        meddra_version
    );

