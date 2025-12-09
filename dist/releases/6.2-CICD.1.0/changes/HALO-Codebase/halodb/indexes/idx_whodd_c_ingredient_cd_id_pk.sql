-- liquibase formatted sql
-- changeset HALODB:1764329266287 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_ingredient_cd_id_pk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_ingredient_cd_id_pk.sql:null:1ca4016314d4a4346ad5d1ee193c8f4c60ce6c76:create

create unique index halodb.idx_whodd_c_ingredient_cd_id_pk on
    halodb.whodd_c_ingredient_cd (
        whodd_c_ingredient_cd_id
    );

