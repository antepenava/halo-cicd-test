-- liquibase formatted sql
-- changeset HALODB:1764329276325 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_substance_cd_whodd_c_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_substance_cd_whodd_c_old_version_id_e.sql:null:f8f539e277d599e0aed882c67e5892485a2deb25:create

create index halodb.idx_whodd_c_substance_cd_whodd_c_old_version_id_e on
    halodb.whodd_c_substance_cd (
        whodd_c_old_version_id,
        entity_id
    );

