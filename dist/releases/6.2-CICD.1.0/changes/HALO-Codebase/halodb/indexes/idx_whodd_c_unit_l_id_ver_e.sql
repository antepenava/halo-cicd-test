-- liquibase formatted sql
-- changeset HALODB:1764329278160 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_l_id_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_l_id_ver_e.sql:null:7586c180bf626c7153e3ba1608ffa651882373c7:create

create unique index halodb.idx_whodd_c_unit_l_id_ver_e on
    halodb.whodd_c_unit_l (
        unit_id,
        whodd_c_version_id,
        entity_id
    );

