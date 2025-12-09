-- liquibase formatted sql
-- changeset HALODB:1764329275917 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_sub_subid_cas_num_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_sub_subid_cas_num_ver_e.sql:null:51b4a4c226ad4113e6a27c22254aef8563f866da:create

create unique index halodb.idx_whodd_c_sub_subid_cas_num_ver_e on
    halodb.whodd_c_substance (
        substance_id,
        cas_number,
        whodd_c_version_id,
        entity_id
    );

