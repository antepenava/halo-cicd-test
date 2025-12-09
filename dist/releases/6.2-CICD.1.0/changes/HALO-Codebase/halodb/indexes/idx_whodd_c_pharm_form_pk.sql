-- liquibase formatted sql
-- changeset HALODB:1764329272612 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharm_form_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharm_form_pk.sql:null:12b63d3688a40ac9ed49e0c979685b0abc5b2423:create

create unique index halodb.idx_whodd_c_pharm_form_pk on
    halodb.whodd_c_pharm_form (
        whodd_c_pharm_form_id
    );

