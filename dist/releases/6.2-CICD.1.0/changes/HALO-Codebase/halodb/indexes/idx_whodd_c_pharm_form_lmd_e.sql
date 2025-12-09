-- liquibase formatted sql
-- changeset HALODB:1764329272554 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharm_form_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharm_form_lmd_e.sql:null:618391958d166f87b2755a1c8fbd7a766835e3c2:create

create index halodb.idx_whodd_c_pharm_form_lmd_e on
    halodb.whodd_c_pharm_form (
        last_modified_date,
        entity_id
    );

