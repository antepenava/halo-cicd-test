-- liquibase formatted sql
-- changeset HALODB:1764329261179 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_substances_cd_whodd_b_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_substances_cd_whodd_b_new_version_id_e.sql:null:d92303553f519e5690e3926ff91bb8f373b7f98d:create

create index halodb.idx_whodd_b_substances_cd_whodd_b_new_version_id_e on
    halodb.whodd_b_substances_cd (
        whodd_b_new_version_id,
        entity_id
    );

