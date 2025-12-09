-- liquibase formatted sql
-- changeset HALODB:1764329278696 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_x_cd_unit_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_x_cd_unit_id_e.sql:null:a43c9803e6a9ded0a9ece0e032c5bc8f1fea47c9:create

create index halodb.idx_whodd_c_unit_x_cd_unit_id_e on
    halodb.whodd_c_unit_x_cd (
        unit_id,
        entity_id
    );

