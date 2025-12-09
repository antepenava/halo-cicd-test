-- liquibase formatted sql
-- changeset HALODB:1764329261685 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_atc_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_atc_cd_id_pk.sql:null:2ba7aea6e8410aab9dd09d7fc9ddf9932da0e0fe:create

create unique index halodb.idx_whodd_c_atc_cd_id_pk on
    halodb.whodd_c_atc_cd (
        whodd_c_atc_cd_id
    );

