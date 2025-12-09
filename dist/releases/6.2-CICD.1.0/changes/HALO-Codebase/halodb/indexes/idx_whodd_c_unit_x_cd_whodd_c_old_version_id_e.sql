-- liquibase formatted sql
-- changeset HALODB:1764329278841 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_x_cd_whodd_c_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_x_cd_whodd_c_old_version_id_e.sql:null:0d47c56450441e19ce3c4ec200bd33bb68592e31:create

create index halodb.idx_whodd_c_unit_x_cd_whodd_c_old_version_id_e on
    halodb.whodd_c_unit_x_cd (
        whodd_c_old_version_id,
        entity_id
    );

