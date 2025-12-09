-- liquibase formatted sql
-- changeset HALODB:1764329272672 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharm_form_text_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharm_form_text_ver_e.sql:null:7472eadd44811a39d40914ce0b40d9074aa07e65:create

create index halodb.idx_whodd_c_pharm_form_text_ver_e on
    halodb.whodd_c_pharm_form (
        form_text,
        whodd_c_version_id,
        entity_id
    );

