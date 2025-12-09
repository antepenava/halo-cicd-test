-- liquibase formatted sql
-- changeset HALODB:1764329260522 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_sub_cas_num_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_sub_cas_num_ver_e.sql:null:64b82f1152b559dc0f8ba65dbe5d663a19eaa96b:create

create unique index halodb.idx_whodd_b_sub_cas_num_ver_e on
    halodb.whodd_b_substances (
        cas_number,
        whodd_b_version_id,
        entity_id
    );

