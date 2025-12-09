-- liquibase formatted sql
-- changeset HALODB:1764329255416 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_countries_cd_whodd_b_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_countries_cd_whodd_b_old_version_id_e.sql:null:0a073be225ef3caade355df53c9e5fcb1211e768:create

create index halodb.idx_whodd_b_countries_cd_whodd_b_old_version_id_e on
    halodb.whodd_b_countries_cd (
        whodd_b_old_version_id,
        entity_id
    );

