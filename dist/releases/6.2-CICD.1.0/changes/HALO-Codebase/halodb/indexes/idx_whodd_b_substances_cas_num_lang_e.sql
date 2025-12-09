-- liquibase formatted sql
-- changeset HALODB:1764329260832 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_substances_cas_num_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_substances_cas_num_lang_e.sql:null:292cd8c7bd004122cd4e37786ed2d85e4825d01f:create

create index halodb.idx_whodd_b_substances_cas_num_lang_e on
    halodb.whodd_b_substances (
        cas_number,
        language_code,
        entity_id
    );

