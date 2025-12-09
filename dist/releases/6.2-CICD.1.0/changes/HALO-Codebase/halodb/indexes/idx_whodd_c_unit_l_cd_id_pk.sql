-- liquibase formatted sql
-- changeset HALODB:1764329277769 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_unit_l_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_unit_l_cd_id_pk.sql:null:537392e9d5fee61f234b0e3cccbdc4cc24879ed1:create

create unique index halodb.idx_whodd_c_unit_l_cd_id_pk on
    halodb.whodd_c_unit_l_cd (
        whodd_c_unit_l_cd_id
    );

