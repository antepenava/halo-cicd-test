-- liquibase formatted sql
-- changeset HALODB:1764329280648 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_generic_names_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_generic_names_cd_type_e.sql:null:c886db2f49379cd088970b39e7c8da9b1183b6ba:create

create index halodb.idx_whodd_crt_jp_generic_names_cd_type_e on
    halodb.whodd_crt_jp_generic_names_cd (
        cd_type,
        entity_id
    );

