-- liquibase formatted sql
-- changeset HALODB:1764329277692 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_id_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_id_ver_e.sql:null:913bcdd305a3bda0eb6c72c679cdba3ea33f2e8e:create

create unique index halodb.idx_whodd_c_unit_id_ver_e on
    halodb.whodd_c_unit (
        unit_id,
        whodd_c_version_id,
        entity_id
    );

