-- liquibase formatted sql
-- changeset HALODB:1764329256961 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_dsrc_ref_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_dsrc_ref_code_ver_e.sql:null:e63ee8998842cb90c5009702b4ffb85f8f7700a0:create

create index halodb.idx_whodd_b_dsrc_ref_code_ver_e on
    halodb.whodd_b_dsource (
        reference_code,
        whodd_b_version_id,
        entity_id
    );

