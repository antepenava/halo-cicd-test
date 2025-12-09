-- liquibase formatted sql
-- changeset HALODB:1764329272438 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_pharm_form_cd_whodd_c_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_pharm_form_cd_whodd_c_old_version_id_e.sql:null:556dc282143b3a1f1c7bfd1981aa7f14d402a53f:create

create index halodb.idx_whodd_c_pharm_form_cd_whodd_c_old_version_id_e on
    halodb.whodd_c_pharm_form_cd (
        whodd_c_old_version_id,
        entity_id
    );

